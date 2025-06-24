#define FILTERSCRIPT

#pragma warning disable 239
#pragma warning disable 214

#include <a_samp>
#include <socket>

new Socket:ServerSocket = Socket:INVALID_SOCKET;

// Fired when filterscript loads
public OnFilterScriptInit()
{
    print("[SocketSrv] Initializing TCP server…");

    // 1) Create a TCP socket
    ServerSocket = socket_create(TCP);
    if (ServerSocket == Socket:INVALID_SOCKET) {
        print("[SocketSrv] ERROR: socket_create() failed");
        return 0;
    }

    // 2) Bind to all interfaces
    if (!socket_bind(ServerSocket, INADDR_ANY)) {
        print("[SocketSrv] ERROR: socket_bind() failed");
        socket_destroy(ServerSocket);
        return 0;
    }

    // 3) Start listening on port 7000
    if (!socket_listen(ServerSocket, 7000)) {
        print("[SocketSrv] ERROR: socket_listen() failed");
        socket_destroy(ServerSocket);
        return 0;
    }

    // 4) Allow up to 3 simultaneous connections
    socket_set_max_connections(ServerSocket, 3);

    print("[SocketSrv] Listening on port 7000");
    return 1;
}

// When a remote client (e.g. Node.js) connects
public onSocketRemoteConnect(Socket:id, const remote_client[], remote_clientid)
{
    if (id != ServerSocket) return 1;
    new ip[32];
    get_remote_client_ip(id, remote_clientid, ip);
    printf("[SocketSrv] Client #%d connected from %s", remote_clientid, ip);
    return 1;
}

// When that client sends data
public onSocketReceiveData(Socket:id, remote_clientid, const data[], data_len)
{
    if (id != ServerSocket) return 1;

    // Copy to a null-terminated buffer
    new buf[512];
    new len = (data_len >= sizeof buf) ? sizeof buf - 1 : data_len;
    memcpy(buf, data, 0, len * cellbits);
    buf[len] = '\0';

    printf("[SocketSrv] From client #%d: %s", remote_clientid, buf);

    // Echo back an acknowledgement
    new ack[64];
    format(ack, sizeof ack, "ACK from SA-MP: received %d bytes\n", data_len);
    socket_sendto_remote_client(id, remote_clientid, ack);

    return 1;
}

// When the client disconnects
public onSocketRemoteDisconnect(Socket:id, remote_clientid)
{
    if (id != ServerSocket) return 1;
    printf("[SocketSrv] Client #%d disconnected", remote_clientid);
    return 1;
}

// Clean up on shutdown
public OnFilterScriptExit()
{
    if (ServerSocket != Socket:INVALID_SOCKET) {
        socket_stop_listen(ServerSocket);
        socket_destroy(ServerSocket);
    }
    print("[SocketSrv] Server stopped");
    return 1;
}
