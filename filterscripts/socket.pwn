#define FILTERSCRIPT

#pragma warning disable 239
#pragma warning disable 214

#include <a_samp>     // your core includes
#include <socket>     // pBlueG Socket plugin include
#include <sscanf2>

#define MAX_CMD_LEN 64
#define MAX_PARAMS_LEN 256

new Socket:SocketHandle = Socket:INVALID_SOCKET;

// When the filterscript is loaded
public OnFilterScriptInit()
{
    print("[SocketFS] Initializing...");

    // 1) Create a TCP socket
    SocketHandle = socket_create(TCP);
    if (SocketHandle == Socket:INVALID_SOCKET) {
        print("[SocketFS] Failed to create socket");
        return 0;
    }

    // 2) Connect to the Node.js server
    if (!socket_connect(SocketHandle, "172.232.124.96", 5134)) {
        print("[SocketFS] Failed to connect to Node.js");
        socket_destroy(SocketHandle);
        SocketHandle = Socket:INVALID_SOCKET;
        return 0;
    }

    // Optional: adjust max clients if you plan to listen
    // socket_set_max_connections(SocketHandle, 10);

    print("[SocketFS] Socket created, connecting...");

    // Schedule a greeting 1 second later to ensure the TCP handshake is complete
    SetTimer("SendGreeting", 1000, false);
    return 1;
}

forward SendGreeting();
public SendGreeting()
{
    if (SocketHandle != Socket:INVALID_SOCKET) {
        new msg[] = "Hello from Pawn on init\n";
        socket_send(SocketHandle, msg, strlen(msg));
        print("[SocketFS] Sent initial greeting");
    }
    return 1; 
}

// Fired when the remote TCP server sends *any* initial data (or just acknowledges)
// This is your “connected” signal.
public onSocketAnswer(Socket:id, const data[], data_len)
{
    if (id != SocketHandle) return 1;

    new buffer[512];
    new len = (data_len >= sizeof buffer) ? sizeof buffer - 1 : data_len;
    memcpy(buffer, data, 0, len * cellbits);
    buffer[len] = '\0';

    new command[MAX_CMD_LEN];
    new params[MAX_PARAMS_LEN];

    // Find position of first colon
    new colonPos = strfind(buffer, ":");
    if (colonPos != -1) {
        strmid(command, buffer, 0, colonPos, sizeof command);
        strmid(params, buffer[colonPos + 1], 0, sizeof params);
        // Replace all remaining ":" in params with " "
        for (new i = 0; i < strlen(params); i++) {
            if (params[i] == ':') params[i] = ' ';
        }
    } else {
        // No colon, whole thing is command
        strpack(command, buffer);
        params[0] = EOS;
    }

    printf("[CMD] Command: %s | Params: %s", command, params);

    HandleRemoteCommand(command, params);
    return 1;
}

// Cleanup when the filterscript is unloaded
public OnFilterScriptExit()
{
    if (SocketHandle != Socket:INVALID_SOCKET) {
        socket_destroy(SocketHandle);
    }
    print("[SocketFS] Shutting down.");
    return 1;
}

stock HandleRemoteCommand(cmd[], params[])
{
    if (strcmp(cmd, "addmoney", true) == 0) {
        new playerid, amount;
        if (sscanf(params, "dd", playerid, amount) == 0) {
            GivePlayerMoney(playerid, amount);
        }
    }
    else if (strcmp(cmd, "announce", true) == 0) {
        SendClientMessageToAll(-1, params);
    }
    else if (strcmp(cmd, "reloadsettings", true) == 0) {
        //LoadMySettings();
    }
    else {
        printf("[CMD] Unknown command: %s", cmd);
    }
}
