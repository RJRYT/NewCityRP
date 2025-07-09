#define FILTERSCRIPT

#pragma warning disable 239
#pragma warning disable 214

#include <a_samp>
#include <socket>
#include <sscanf2>

#define RECONNECT_INTERVAL 30000 // 30s
#define MAX_RECONNECT_ATTEMPTS 5
#define MAX_CMD_LEN 64
#define MAX_PARAMS_LEN 256

#define SOCKET_SERVER_IP "172.232.124.96"
// #define SOCKET_SERVER_IP "127.0.0.1"
#define SOCKET_SERVER_PORT 5134

new Socket:SocketHandle = Socket:INVALID_SOCKET;
new ReconnectTimer;
new ReconnectAttempts = 0;

// === Connection Logic ===
stock bool:ConnectToTCPServer()
{
    if (SocketHandle == Socket:INVALID_SOCKET) SocketHandle = socket_create(TCP);
    if (SocketHandle == Socket:INVALID_SOCKET)
    {
        print("[SocketFS] Failed to create socket");
        return false;
    }

    if (!socket_connect(SocketHandle, SOCKET_SERVER_IP, SOCKET_SERVER_PORT))
    {
        print("[SocketFS] Failed to connect to TCP server");
        socket_destroy(SocketHandle);
        SocketHandle = Socket:INVALID_SOCKET;
        return false;
    }

    print("[SocketFS] Connected to TCP server");
    ReconnectAttempts = 0;
    KillTimer(ReconnectTimer);
    return true;
}

// === Initialization ===
public OnFilterScriptInit()
{
    print("[SocketFS] Initializing...");

    if (!ConnectToTCPServer())
    {
        print("[SocketFS] Initial connection failed.");
        ReconnectTimer = SetTimer("CheckConnection", RECONNECT_INTERVAL, true);
    }
    return 1;
}

// === TCP Data Handler ===
public onSocketAnswer(Socket:id, const data[], data_len)
{
    // 0) Basic checks: valid socket, non-empty data
    if (id != SocketHandle || data_len <= 0) return 1;

    // 1) Buffer the incoming data safely
    new buffer[512];
    new len = (data_len >= sizeof buffer - 1) ? sizeof buffer - 1 : data_len;

    for (new i = 0; i < len; i++) {
    buffer[i] = data[i];
    }
    buffer[len] = '\0';

    // Remove any trailing \n or \r to sanitize input
    while (len > 0 && (buffer[len - 1] == '\n' || buffer[len - 1] == '\r')) {
        buffer[--len] = '\0';
    }

    if (len == 0) return 1; // Ignore empty messages after trimming

    // 2) Must start with '/'
    if (buffer[0] != '/') return 1;

    // 3) Extract command (after slash, up to first space or end)
    new command[MAX_CMD_LEN];
    new spacePos = strfind(buffer, " ");
    if (spacePos == -1) {
        // no params
        strmid(command, buffer, 1, strlen(buffer), sizeof command);
    } else {
        strmid(command, buffer, 1, spacePos, sizeof command);
    }

    // 4) Validate command: must only contain a-z, A-Z, 0-9 (no spaces or symbols)
    for (new i = 0; command[i] != '\0'; i++) {
        if (!(('a' <= command[i] <= 'z') || ('A' <= command[i] <= 'Z') || ('0' <= command[i] <= '9'))) {
            printf("[SocketFS] Invalid characters in command: \"%s\"", command);
            return 1;
        }
    }

    // 5) Extract params or default
    new params[MAX_PARAMS_LEN];
    if (spacePos == -1) {
        // no params → sentinel \1
        params[0] = '\1';
        params[1] = EOS;
    } else {
        // everything after the space
        strmid(params, buffer, spacePos+1, strlen(buffer), sizeof params);
        for (new i = 0; i < strlen(params); i++) {
            if (params[i] == '%') params[i] = '#';
            if (params[i] == '\n' || params[i] == '\r' || params[i] == '\t') params[i] = ' '; // safety
        }
        // trim any trailing whitespace
        new plen = strlen(params);
        while (plen>0 && params[plen-1] <= ' ') {
            params[--plen] = EOS;
        }
        if (plen==0) {
            params[0] = '\1';
            params[1] = EOS;
        }
    }

    // 6) log (except ping)
    if (!strcmp(command, "ping", true)) {
        new response[] = "pong:\n";
        if (SocketHandle != Socket:INVALID_SOCKET && is_socket_valid(SocketHandle))
            socket_send(SocketHandle, response, strlen(response));
        return 1;
    }
    printf("[TCP CMD] Command: %s | Params: %s", command, params);

    // 7) Dispatch to main script
    CallRemoteFunction("OnRemoteCommandReceived", "ss", command, params);
    return 1;
}

// === TCP Disconnection Handler ===
public onSocketClose(Socket:id)
{
    if (id == SocketHandle)
    {
        print("[SocketFS] Socket closed by remote server.");

        if (SocketHandle != Socket:INVALID_SOCKET)
        {
            socket_destroy(SocketHandle);
            SocketHandle = Socket:INVALID_SOCKET;
        }

        ReconnectTimer = SetTimer("CheckConnection", RECONNECT_INTERVAL, true);
    }
    return 1;
}

// === Reconnect Handler ===
forward CheckConnection();
public CheckConnection()
{
    if (SocketHandle == Socket:INVALID_SOCKET || !is_socket_valid(SocketHandle))
    {
        if (ReconnectAttempts >= MAX_RECONNECT_ATTEMPTS)
        {
            print("[SocketFS] Max reconnect attempts reached. Giving up.");
            KillTimer(ReconnectTimer);
            return 0;
        }

        printf("[SocketFS] Attempting reconnect (%d/%d)...",
               ReconnectAttempts + 1, MAX_RECONNECT_ATTEMPTS);

        if (SocketHandle != Socket:INVALID_SOCKET)
        {
            socket_destroy(SocketHandle);
            SocketHandle = Socket:INVALID_SOCKET;
        }

        if (!ConnectToTCPServer())
        {
            ReconnectAttempts++; // Only increase if reconnect fails
        }
    }
    return 1;
}

// === Response Helper ===
forward SendTCPResponse(const msg[]);
public SendTCPResponse(const msg[])
{
    if (SocketHandle == Socket:INVALID_SOCKET) return 1;

    new cleaned[192], idx = 0;

    // Sanitize message
    for (new i = 0; msg[i] != EOS && idx < sizeof(cleaned) - 1; i++)
    {
        switch (msg[i])
        {
            case '\n', '\r', '\t', '\v', '\b', '>': cleaned[idx++] = ' ';
            default:
            {
                if (msg[i] >= 32 && msg[i] <= 126)  // Printable ASCII only
                    cleaned[idx++] = msg[i];
                else
                    cleaned[idx++] = ' ';
            }
        }
    }
    cleaned[idx] = EOS;

    new buffer[256];
    format(buffer, sizeof buffer, "response:%s\n", cleaned);
    socket_send(SocketHandle, buffer, strlen(buffer));
    printf("[SocketFS] Sent response to server: %s", buffer);

    return 1;
}

// === Shutdown ===
public OnFilterScriptExit()
{
    KillTimer(ReconnectTimer);
    if (SocketHandle != Socket:INVALID_SOCKET)
    {
        socket_destroy(SocketHandle);
        SocketHandle = Socket:INVALID_SOCKET;
    }
    print("[SocketFS] Shutting down.");
    return 1;
}
