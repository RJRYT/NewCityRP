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
    SocketHandle = socket_create(TCP);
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
    return true;
}

// === Initialization ===
public OnFilterScriptInit()
{
    print("[SocketFS] Initializing...");

    if (!ConnectToTCPServer())
    {
        print("[SocketFS] Initial connection failed.");
    }

    ReconnectTimer = SetTimer("CheckConnection", RECONNECT_INTERVAL, true);
    return 1;
}

// === TCP Data Handler ===
public onSocketAnswer(Socket:id, const data[], data_len)
{
    if (id != SocketHandle) return 1;

    new buffer[512];
    new len = (data_len >= sizeof buffer - 1) ? sizeof buffer - 1 : data_len;
    for (new i = 0; i < len; i++) buffer[i] = data[i];
    buffer[len] = '\0';

    new command[MAX_CMD_LEN], params[MAX_PARAMS_LEN];
    new colonPos = strfind(buffer, ":");
    if (colonPos != -1)
    {
        strmid(command, buffer, 0, colonPos, sizeof command);
        strmid(params, buffer[colonPos + 1], 0, sizeof params);

        // Replace remaining colons with space
        for (new i = 0; i < strlen(params); i++) {
            if (params[i] == ':') params[i] = ' ';
        }
    }
    else
    {
        strpack(command, buffer);
        params[0] = EOS;
    }


    if (strcmp(command, "ping", true) != 0) printf("[TCP CMD] Command: %s | Params: %s", command, params);
    if (strcmp(command, "ping", true) == 0)
    {
        new response[] = "pong:\n";
        socket_send(SocketHandle, response, strlen(response));
    }
    else  {
        CallRemoteFunction("OnRemoteCommandReceived", "ss", command, params);
    }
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
    if (SocketHandle != Socket:INVALID_SOCKET)
    {
        new buffer[256];
        format(buffer, sizeof buffer, "response:%s\n", msg);
        socket_send(SocketHandle, buffer, strlen(buffer));
        printf("[SocketFS] Sent response to server: %s", buffer);
    }
    return 1;
}

// === Shutdown ===
public OnFilterScriptExit()
{
    if (SocketHandle != Socket:INVALID_SOCKET)
    {
        socket_destroy(SocketHandle);
        SocketHandle = Socket:INVALID_SOCKET;
    }
    print("[SocketFS] Shutting down.");
    return 1;
}
