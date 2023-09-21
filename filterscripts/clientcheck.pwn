/*
* Client check filterscript by RJRYT
*/
#define FILTERSCRIPT

#include <a_samp>

native SendClientCheck(playerid, type, arg, offset, size);
forward OnClientCheckResponse(playerid, type, arg, response);

public OnFilterScriptInit()
{
    print("\n");
    printf("|==================================|");
    printf("| Client check fs by RJRYT Loaded. |");
    printf("|==================================|");
    print("\n");
	return 1;
}

public OnFilterScriptExit()
{
	return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientCheck(playerid, 0x48, 0, 0, 2);
	return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
	return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
	return 0;
}

public OnClientCheckResponse(playerid, type, arg, response)
{
    printf("OnClientCheckResponse: %d:- %d, %s, %s",playerid, type, arg, response);
    switch(type)
    {
        case 0x48:
        {
            SetPVarInt(playerid, "NotAndroid", 1);
            SendClientMessage(playerid, 0xC2A2DAFF, "[Server]: You are loggined in a mobile");
        }
        default:
        {
            SendClientMessage(playerid, 0xC2A2DAFF, "[Server]: You are loggined in a Computer");
        }
    }
    return 1;
}