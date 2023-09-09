/********************************************************************************/
/*>>>>>>>>>>>>>>>>>>>>>>>>>>>SCRIPT BY RJRYT<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<*/
/********************************************************************************/
/********************************************************************************/
/************************** Version :- V1 ***************************************/
/******************** Don't Remove Developer Credits ****************************/
/********************************************************************************/
/********************************************************************************/

/*-------- [ Defining as Filterscript ] --------*/
#define FILTERSCRIPT

/*-------- [ Needed includes ] --------*/
#include <a_samp>
#include <crashdetect>
#include <sscanf2>
#include <streamer>
#include <FCNPC>
#include <zcmd>
#include <colandreas>
#include <mapandreas>

/*-------- [ Used to disable the function recurison warning. ] --------*/
#pragma disablerecursion

#define SAN_ANDREAS
#define COLOR_TOMATO                    0xFF6347FF
#define COLOR_WHITE                     0xFFFFFFFF
#define COLOR_PURPLE                    0xC2A2DAFF
#define C_TOMATO                        "{FF6347}"
#define C_WHITE                         "{FFFFFF}"
#define C_PURPLE                        "{C2A2DA}"

/*-------- [ Maximium bodygaurds per player ] --------*/
#define MAX_BODYGUARDS      5  
#define BG_INVALID_SLOT_ID -1

native IsValidVehicle(vehicleid);

/*-------- [ Command access list of administrators ] --------*/
new CommandAccessList[][] =
{
	{"Simon_Josh"},
	{"Cruz_Annan"},
	{"Dark_Devil"}
};

static 
    bool:gNPCFromFS[MAX_PLAYERS];

stock hk_FCNPC_Create(const name[])
{
    new
        npcid = FCNPC_Create(name);

    if(FCNPC_IsValid(npcid))
    {
        gNPCFromFS[npcid] = true;
    }

    return npcid;
}

#if defined _ALS_FCNPC_Create
    #undef FCNPC_Create
#else
    #define _ALS_FCNPC_Create
#endif
#define FCNPC_Create hk_FCNPC_Create
stock Float:frandom(Float:max)
{
	return floatdiv(float(random(0)), floatdiv(float(cellmax), max));
}

new
	gPlayerGuardNpc[MAX_PLAYERS][MAX_BODYGUARDS],
	gGuardNpcSlot[MAX_PLAYERS], 
	gGuardNpcPlayer[MAX_PLAYERS], 
	gGuardFollowTimer[MAX_PLAYERS], 
	gGuardFollowTarget[MAX_PLAYERS], 
    gGuardSkin[MAX_PLAYERS],
    bool:gTrainedGuard[MAX_PLAYERS] = {false, ...},
    bool:gGuardAIMode[MAX_PLAYERS] = {false, ...},
	PlayerText3D:gGuardNpcText3D[MAX_PLAYERS];

new
    gLoadedNPCs = 0,

    gNPC_CurPlaybackFile[MAX_PLAYERS][32],
    bool:gPlayerRecording[MAX_PLAYERS] = {false, ...},
    bool:gNPCLoadingRecord[MAX_PLAYERS] = {false, ...},
    bool:gNPCStartingPlayback[MAX_PLAYERS] = {false, ...},
    bool:gNPCStartingPlaybackLoop[MAX_PLAYERS] = {false, ...},
    bool:gNPCRunningNode[MAX_PLAYERS] = {false, ...},
    gNPCRunningNodeId[MAX_PLAYERS] = {0, ...},
    bool:gNPCRunningNodesLoop[MAX_PLAYERS] = {false, ...},
    gNPCRunningNodesVeh[MAX_PLAYERS] = {-1, ...},
    gNPCMaxDeathCount[MAX_PLAYERS] = {0, ...},

    bool:gPlayerNPCLabelShown[MAX_PLAYERS] = {false, ...},
    Text3D:gPlayerNPCLabel[MAX_PLAYERS][MAX_PLAYERS] = {{Text3D:INVALID_STREAMER_ID, ...}, ...};

public OnFilterScriptExit()
{
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(FCNPC_IsValid(i) && gNPCFromFS[i])
        {
            FCNPC_Destroy(i);
            gNPCFromFS[i] = false;
        }
    }
    /*-------- [ Close all nodes ] --------*/
	for (new i = 0; i < FCNPC_MAX_NODES; i++) {
		if (FCNPC_IsNodeOpen(i)) {
			FCNPC_CloseNode(i);
		}
	}
    return 1;
}
GetPlayerNameEx(playerid)
{
	new
		name[MAX_PLAYER_NAME];

	GetPlayerName(playerid, name, sizeof(name));
	return name;
}
stock isDeveloper(playerid)
{
	for(new i; i < sizeof(CommandAccessList); i++)
	{
	    if(strcmp(GetPlayerNameEx(playerid), CommandAccessList[i][0], true) == 0) return 1;
	}
	return 0;
}

public OnFilterScriptInit()
{
    print("\n");
    print(" |=============================|");
    print(" |                             |");
    print(" |     NPC Controller v1       |");
    print(" |         by RJRYT            |");
    print(" |                             |");
    print(" |=============================|");
    print("\n");
    for (new playerid; playerid < MAX_PLAYERS; playerid++) {
		for (new slot; slot < MAX_BODYGUARDS; slot++) {
			gPlayerGuardNpc[playerid][slot] = INVALID_PLAYER_ID;
		}
		gGuardNpcSlot[playerid] = BG_INVALID_SLOT_ID;
		gGuardNpcPlayer[playerid] = INVALID_PLAYER_ID;
		gGuardFollowTimer[playerid] = 0;
		gGuardFollowTarget[playerid] = INVALID_PLAYER_ID;
	}
	if(!CA_Init()) printf("[CAB]: No data loaded.");
	else printf("[CAB]: ColAndreas Map loaded.");

    /*-------- [ Open all nodes ] --------*/
	for (new i = 0; i < FCNPC_MAX_NODES; i++) {
		if (!FCNPC_IsNodeOpen(i) && !FCNPC_OpenNode(i)) {
			printf("[Error]: Failed to open node %d from (scriptfiles/FCNPC/nodes/NODES%d.DAT)", i, i);
			return 0;
		}
	}
    return 1;
}

/*-------- [ Skin Validation ] --------*/
stock IsValidSkin(skinid)
{
    if(!(0 <= skinid <= 311) || skinid == 74)
    {
        return false;
    }
    return true;
}

public OnPlayerConnect(playerid)
{
    gPlayerRecording[playerid] =
    gPlayerNPCLabelShown[playerid] = false;
    for(new i = 999; i >= 500; i--)
    {
        if(FCNPC_IsValid(i)) FCNPC_ShowInTabListForPlayer(i, playerid);
    }
    return 1;
}

public FCNPC_OnReachDestination(npcid)
{
	BG_SetFollowTimer(npcid);
}

public FCNPC_OnChangeNode(npcid, newnodeid, oldnodeid)
{
    /*-------- [ Validate the node zone ] --------*/
 	return IsValidZone(newnodeid) ? 1 : 0;
}
public FCNPC_OnFinishNode(npcid, nodeid)
{
    if(gNPCRunningNodesLoop[npcid])
    {
        if(gNPCRunningNodesVeh[npcid] != -1 && IsValidVehicle(gNPCRunningNodesVeh[npcid])){
            FCNPC_PutInVehicle(npcid, gNPCRunningNodesVeh[npcid], 0);
            FCNPC_PlayNode(npcid, gNPCRunningNodeId[npcid], .speed = 1.0 + frandom(1.0));
        }else{
            FCNPC_PlayNode(npcid, gNPCRunningNodeId[npcid], FCNPC_MOVE_TYPE_WALK);
        }
    }
    return 1;
}
public OnPlayerDisconnect(playerid, reason)
{
    if(gPlayerRecording[playerid])
    {
        StopRecordingPlayerData(playerid);
    }

    if(gNPCLoadingRecord[playerid] || gNPCStartingPlayback[playerid])
    {
        FCNPC_StopPlayingPlayback(playerid);
    }
    gNPCLoadingRecord[playerid] = false;
    gNPC_CurPlaybackFile[playerid][0] = EOS;
    for(new i = 0; i < MAX_PLAYERS; i++)
    {
        if(IsValidDynamic3DTextLabel(gPlayerNPCLabel[playerid][i]))
        {
            DestroyDynamic3DTextLabel(gPlayerNPCLabel[playerid][i]);
            gPlayerNPCLabel[playerid][i] = Text3D:INVALID_STREAMER_ID;    
        }

        if(IsValidDynamic3DTextLabel(gPlayerNPCLabel[i][playerid]))
        {
            DestroyDynamic3DTextLabel(gPlayerNPCLabel[i][playerid]);
            gPlayerNPCLabel[i][playerid] = Text3D:INVALID_STREAMER_ID;
        }
    }
        
    gNPCStartingPlayback[playerid] = false;
    gNPCStartingPlaybackLoop[playerid] = false;

    if (!BG_IsValid(playerid)) {
		for (new slot; slot < MAX_BODYGUARDS; slot++) {
			if (BG_IsValidSlot(playerid, slot)) {
				BG_Delete(playerid, slot);
			}
		}
	}
    return 1;
}
/*-------- [ Called when a recorded playback finished ] --------*/
public FCNPC_OnFinishPlayback(npcid)
{
    if(gNPCLoadingRecord[npcid])
    {
        gNPCLoadingRecord[npcid] = false;
        FCNPC_Destroy(npcid);
    }

    if(gNPCStartingPlayback[npcid])
    {
        if(gNPCStartingPlaybackLoop[npcid])
        {
            FCNPC_StartPlayingPlayback(npcid, gNPC_CurPlaybackFile[npcid]);
        }
        else
        {
            gNPCStartingPlayback[npcid] = false;
            FCNPC_StopPlayingPlayback(npcid);
            for(new i = GetPlayerPoolSize(); i >= 0; i --)
            {
                UpdatePlayerNPCLabel(i);
            }
        }
    }
    return 1;
}
CMD:bg(playerid, params[])
{
    return cmd_bodyguard(playerid, params);
}
CMD:bodyguard(playerid, params[])
{
    if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
    new
        option[32];
    sscanf(params, "s[32]s[144]", option, params);

    if(isnull(option))
    {
        SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard(bg) [option]");
        SendClientMessage(playerid, COLOR_TOMATO, "OPTION: "C_WHITE"train, load, stop, follow, unfollow, ai");
        SendClientMessage(playerid, COLOR_TOMATO, "OPTION: "C_WHITE"enter, exit, shoot, aim, reset, melee, stopmelee");
        return 1;
    }
    if(!strcmp(option, "train", true))
    {
        new npcid;
        if(sscanf(params, "i", npcid)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard train [npcid]");
        }
        if(!FCNPC_IsValid(npcid)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }
        if(gNPCLoadingRecord[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }
        if(gNPCRunningNode[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing node playback.");
        }
        if(gNPCStartingPlayback[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing recorded playback.");
        }
        if(gTrainedGuard[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC is a trained bodyguard.");
        }
        gTrainedGuard[npcid] = true;
        gGuardSkin[npcid] = FCNPC_GetSkin(npcid);
        FCNPC_SetSkin(npcid, random(4) + 163);
        new string[144];
        format(string, sizeof(string), "[ ! ] NPC ID %i "C_WHITE"has been trained to bodyguard. Now can call him", npcid);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "load", true))
    {
        new npcid;
        if(sscanf(params, "i", npcid)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard load [npcid]");
        }
        if(!FCNPC_IsValid(npcid)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }
        if(gNPCLoadingRecord[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }
        if(gNPCRunningNode[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing node playback.");
        }
        if(gNPCStartingPlayback[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing recorded playback.");
        }
        if(!gTrainedGuard[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC is not a trained bodyguard.");
        }
        new ret = BG_Add(playerid, npcid);
		if (ret < 0) {
			if (ret == -1) {
				SendClientMessage(playerid, -1, "{CC0000}Error: {FFFFFF}Maximum bodyguards allowed per player is reached.");
			} else if (ret == -2) {
				SendClientMessage(playerid, -1, "{CC0000}Error: {FFFFFF}No slots available.");
			} else {
				SendClientMessage(playerid, -1, "{CC0000}Error: {FFFFFF}Unknown error.");
			}
			return 1;
		}
        new Float:player_x, Float:player_y, Float:player_z;
        GetPlayerPos(playerid, player_x, player_y, player_z);
        FCNPC_SetPosition(npcid, player_x+0.2, player_y+0.2, player_z);
		FCNPC_SetAngleToPlayer(npcid, playerid);
		FCNPC_SetVirtualWorld(npcid, GetPlayerVirtualWorld(playerid));
		FCNPC_SetInterior(npcid, GetPlayerInterior(playerid));
		FCNPC_SetWeapon(npcid, random(3) + 22);
		FCNPC_UseInfiniteAmmo(npcid, true);
		FCNPC_SetArmour(npcid, 80);
		FCNPC_SetFightingStyle(npcid, random(4) + 3);

		new label_text[2 + 3 + 1];
		format(label_text, sizeof(label_text), "[%d]", BG_GetSlotByID(npcid));
		gGuardNpcText3D[npcid] = CreatePlayer3DTextLabel(playerid, label_text, 0xFFFFFFFF, 0.0, 0.0, 0.0, 5.0, npcid);
        new string[144];
        format(string, sizeof(string), "[ ! ] NPC ID %i "C_WHITE"has ready as your bodyguard.", npcid);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "stop", true))
    {
        new slot;
        if(sscanf(params, "i", slot)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard stop [slot]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        BG_Delete(playerid, slot);
    }
    else if(!strcmp(option, "follow", true))
    {
        new slot, targetid = -1;
        if(sscanf(params, "iI(-1)", slot, targetid)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard follow [slot] [opt: targetid]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(targetid != -1 && !IsPlayerConnected(targetid)) return SendClientMessage(playerid, COLOR_TOMATO,  "Target player didn't connected.");
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        if(targetid == -1) targetid = playerid;
        BG_FollowPlayer(playerid, slot, targetid);
    }
    else if(!strcmp(option, "unfollow", true))
    {
        new slot;
        if(sscanf(params, "i", slot)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard unfollow [slot]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        BG_UnFollowPlayer(playerid, slot);
    }
    else if(!strcmp(option, "ai", true))
    {
        new slot, value[4];
        if(sscanf(params, "is[4]", slot, value)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard ai [slot] [no/off]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        new bool:enable;

        if(!strcmp(value, "on", true))
        {
            enable = true;
        }
        else if(!strcmp(value, "off", true))
        {
            enable = false;
        }
        else
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can only put the state to 'on' or 'off'.");
        }
        BG_AIMode(playerid, slot, enable);
    }
    else if(!strcmp(option, "enter", true))
    {
        new slot, vehicleid, seat;
        if(sscanf(params, "iii", slot, vehicleid, seat)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard enter [slot] [vehicleid] [seat]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(!IsValidVehicle(vehicleid)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid vehicle id.");
        }
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        BG_UnFollowPlayer(playerid, slot);
        BG_EnterVehicle(playerid, slot, vehicleid, seat);
    }
    else if(!strcmp(option, "exit", true))
    {
        new slot;
        if(sscanf(params, "i", slot)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard exit [slot]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        BG_ExitVehicle(playerid, slot);
    }
    else if(!strcmp(option, "shoot", true))
    {
        new slot, targetid;
        if(sscanf(params, "ii", slot, targetid)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard shoot [slot] [targetid]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(!IsPlayerConnected(targetid)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's player not connected.");
        }
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        BG_Shoot(playerid, slot, targetid);
    }
    else if(!strcmp(option, "aim", true))
    {
        new slot, targetid;
        if(sscanf(params, "ii", slot, targetid)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard aim [slot] [targetid]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(!IsPlayerConnected(targetid)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's player not connected.");
        }
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        BG_Aim(playerid, slot, targetid);
    }
    else if(!strcmp(option, "reset", true))
    {
        new slot;
        if(sscanf(params, "i", slot)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard shoot [slot]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        BG_AimReset(playerid, slot);
    }
    if(!strcmp(option, "melee", true))
    {
        new slot;
        if(sscanf(params, "i", slot)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard melee [slot]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        BG_Melee(playerid, slot);
    }
    if(!strcmp(option, "stopmelee", true))
    {
        new slot;
        if(sscanf(params, "i", slot)){
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /bodyguard stopmelee [slot]");
        }
        if(!BG_IsValidSlot(playerid, slot)){
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid bodyguard.");
        }
        if(BG_IsOnAIMode(playerid, slot)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's NPC is on AI mode. (Not need this)");
        BG_MeleeStop(playerid, slot);
    }
    return 1;
}

CMD:rec(playerid, params[])
{
    return cmd_record(playerid, params);
}

CMD:record(playerid, option[])
{
    if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
    new
        params[128];
    sscanf(option, "s[32]s[128]", option, params);

    if(isnull(option))
    {
        SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /(rec)ord [option]");
        SendClientMessage(playerid, COLOR_TOMATO, "OPTION: "C_WHITE"start, stop, load");
        return 1;
    }

    if(!strcmp(option, "start", true))
    {
        if(gPlayerRecording[playerid] == true)
        {
            SendClientMessage(playerid, COLOR_TOMATO, "You are currently recording.");
            return 1;
        }

        if(isnull(params))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /(rec)ord start [filename]");
            return 1;
        }

        if(strlen(params) >= 32)
        {
            SendClientMessage(playerid, COLOR_TOMATO, "Recording playback name must be below 32 characters.");
            return 1;
        }

        if(strfind("/", params) != -1)
        {
            SendClientMessage(playerid, COLOR_TOMATO, "You can't add '/' to the filename.");
            return 1;
        }

        gPlayerRecording[playerid] = true;

        if(GetPlayerState(playerid) == PLAYER_STATE_DRIVER)
        {
            StartRecordingPlayerData(playerid, PLAYER_RECORDING_TYPE_DRIVER, params);
            SendClientMessage(playerid, COLOR_TOMATO, "[ ! ] "C_WHITE"Recording playback has been started: "C_TOMATO"PLAYER_RECORDING_TYPE_DRIVER");
        }
        else if(GetPlayerState(playerid) == PLAYER_STATE_ONFOOT)
        {
            StartRecordingPlayerData(playerid, PLAYER_RECORDING_TYPE_ONFOOT, params);
            SendClientMessage(playerid, COLOR_TOMATO, "[ ! ] "C_WHITE"Recording playback has been started: "C_TOMATO"PLAYER_RECORDING_TYPE_ONFOOT");
        }
        else
        {
            StartRecordingPlayerData(playerid, PLAYER_RECORDING_TYPE_NONE, params);
            SendClientMessage(playerid, COLOR_TOMATO, "[ ! ] "C_WHITE"Recording playback has been started: "C_TOMATO"PLAYER_RECORDING_TYPE_NONE");
        }

        new
            file_name_str[144];
        format(file_name_str, sizeof(file_name_str), "[ ! ] "C_WHITE"File name: %s", params);
        SendClientMessage(playerid, COLOR_TOMATO, file_name_str);
    }
    else if(!strcmp(option, "stop", true))
    {
        if(gPlayerRecording[playerid] == false)
        {
            SendClientMessage(playerid, COLOR_TOMATO, "You are not recording.");
            return 1;
        }

        StopRecordingPlayerData(playerid);
        gPlayerRecording[playerid] = false;

        SendClientMessage(playerid, COLOR_TOMATO, "[ ! ] "C_WHITE"Recording playback has been "C_TOMATO"stopped.");
    }
    else if(!strcmp(option, "load", true))
    {
        new
            file_name[32],
            vehicleid;

        if(sscanf(params, "s[32]I(-1)", file_name, vehicleid))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /(rec)ord load [filename] [opt: vehicleid]");
            return 1;
        }

        if(strlen(file_name) >= 32)
        {
            SendClientMessage(playerid, COLOR_TOMATO, "Recording playback name must be below 32 characters.");
            return 1;
        }

        if(strfind(file_name, "/") != -1)
        {
            SendClientMessage(playerid, COLOR_TOMATO, "You can't add '/' to the filename.");
            return 1;
        }

        if(vehicleid != -1 && !IsValidVehicle(vehicleid))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "That is an invalid vehicle!");
            return 1;
        }

        new
            file_full_name[128];
        
        format(file_full_name, sizeof(file_full_name), "%s.rec", file_name);
        if(!fexist(file_full_name))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "You can't select an invalid recording file.");
            return 1;
        }

        new
            npc_name[MAX_PLAYER_NAME],
            npcid;

        format(npc_name, sizeof(npc_name), "NCRPBot_%i", gLoadedNPCs);
        npcid = FCNPC_Create(npc_name);
        gLoadedNPCs ++;

        FCNPC_Spawn(npcid, GetPlayerSkin(playerid), 0.0, 0.0, 0.0);
        ShowNPCOnTab(npcid);
        SetPlayerColor(npcid,COLOR_TOMATO);
        FCNPC_SetInvulnerable(npcid, true);
        if(vehicleid != -1)
        {
            FCNPC_PutInVehicle(npcid, vehicleid, 0);
        }
        
        FCNPC_SetPlayingPlaybackPath(npcid, "scriptfiles/");
        FCNPC_StartPlayingPlayback(npcid, file_name);
        format(gNPC_CurPlaybackFile[npcid], sizeof(gNPC_CurPlaybackFile[]), file_name);
        for(new i = GetPlayerPoolSize(); i >= 0; i --)
        {
            UpdatePlayerNPCLabel(i);
        }

        gNPCLoadingRecord[npcid] = true;

        format(file_full_name, sizeof(file_full_name), "[ ! ] "C_WHITE"NPC "C_TOMATO"%s"C_WHITE" is loading recording file "C_TOMATO"%s.rec", npc_name, file_name);
        SendClientMessage(playerid, COLOR_TOMATO, file_full_name);
    }
    else
    {
        SendClientMessage(playerid, COLOR_TOMATO, "Invalid parameters!");
    }
    return 1;
}
stock ShowActionBubble(playerid, text[], {Float, _}:...)
{
	static
		args,
		str[192];

	if ((args = numargs()) <= 2)
	{
		SetPlayerChatBubble(playerid, text, COLOR_PURPLE, 25.0, 6000);
	}
	else
	{
		while (--args >= 2)
		{
			#emit LCTRL 5
			#emit LOAD.alt args
			#emit SHL.C.alt 2
			#emit ADD.C 12
			#emit ADD
			#emit LOAD.I
			#emit PUSH.pri
		}
		#emit PUSH.S text
		#emit PUSH.C 192
		#emit PUSH.C str
		#emit LOAD.S.pri 8
		#emit ADD.C 4
		#emit PUSH.pri
		#emit SYSREQ.C format
		#emit LCTRL 5
		#emit SCTRL 4

		SetPlayerChatBubble(playerid, str, COLOR_PURPLE, 25.0, 6000);

		#emit RETN
	}
	return 1;
}
public FCNPC_OnDestroy(npcid)
{
    BG_DeleteByID(npcid);
    return 1;
}
public FCNPC_OnDeath(npcid, killerid, reason)
{
    new str[230];
    format(str, sizeof(str), "[ ! ] Bot %s has killed by %s.", GetPlayerNameEx(npcid), GetPlayerNameEx(killerid));
    SendClientMessageToAll(COLOR_TOMATO, str);
    FCNPC_Respawn(npcid);
    gNPCMaxDeathCount[npcid] ++;
    if(gNPCMaxDeathCount[npcid] > 10){
        gNPCMaxDeathCount[npcid] = 0;
        FCNPC_SetInvulnerable(npcid, true);
        ShowActionBubble(npcid, "Iam invulnerable... ");
    }
    return 1;
}

UpdatePlayerNPCLabel(playerid)
{
    if(
            !IsPlayerConnected(playerid)
        ||  !gPlayerNPCLabelShown[playerid])
    {
        return;
    }

    new
        string[128];

    for(new i = GetPlayerPoolSize(); i >= 0; i --)
    {
        if(IsValidDynamic3DTextLabel(gPlayerNPCLabel[playerid][i]))
        {
            DestroyDynamic3DTextLabel(gPlayerNPCLabel[playerid][i]);
            gPlayerNPCLabel[playerid][i] = Text3D:INVALID_STREAMER_ID;
        }

        if(!FCNPC_IsValid(i))
        {
            continue;
        }

        if(!isnull(gNPC_CurPlaybackFile[i]))
        {
            format(string, sizeof(string), "NPCID %i\nPlayback: %s.rec", i, gNPC_CurPlaybackFile[i]);
        }
        else if(gNPCRunningNode[i]){
            format(string, sizeof(string), "NPCID %i\nPlayback: Node %d", i, gNPCRunningNodeId[i]);
        }
        else
        {
            format(string, sizeof(string), "NPCID %i", i);
        }
        
        gPlayerNPCLabel[playerid][i] = CreateDynamic3DTextLabel(
            string, 
            COLOR_TOMATO, 
            0.0, 
            0.0, 
            0.0, 
            75.0, 
            i, 
            .playerid = playerid
        );
    }
}

CMD:npc(playerid, params[])
{
    if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
    new
        option[32];
    sscanf(params, "s[32]s[144]", option, params);

    if(isnull(option))
    {
        SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc [option]");
        SendClientMessage(playerid, COLOR_TOMATO, "OPTION: "C_WHITE"dl, create, destroy, skin, anim");
        SendClientMessage(playerid, COLOR_TOMATO, "OPTION: "C_WHITE"get, clearanim, weapon, killable");
        SendClientMessage(playerid, COLOR_TOMATO, "OPTION: "C_WHITE"startpb, stoppb, pausepb, resumepb");
        SendClientMessage(playerid, COLOR_TOMATO, "OPTION: "C_WHITE"loadnode, stopnode, pausenode, resumenode");
        return 1;
    }

    if(!strcmp(option, "dl", true))
    {
        if(gPlayerNPCLabelShown[playerid])
        {
            gPlayerNPCLabelShown[playerid] = false;
            SendClientMessage(playerid, COLOR_TOMATO, "[ ! ] "C_WHITE"NPC dl has been disabled.");

            for(new i = GetPlayerPoolSize(); i >= 0; i--)
            {
                if(!FCNPC_IsValid(i))
                {
                    continue;
                }

                if(IsValidDynamic3DTextLabel(gPlayerNPCLabel[playerid][i]))
                {
                    DestroyDynamic3DTextLabel(gPlayerNPCLabel[playerid][i]);
                }
                gPlayerNPCLabel[playerid][i] = Text3D:INVALID_STREAMER_ID;
            }
        }
        else
        {
            gPlayerNPCLabelShown[playerid] = true;
            SendClientMessage(playerid, COLOR_TOMATO, "[ ! ] "C_WHITE"NPC dl has been enabled.");

            UpdatePlayerNPCLabel(playerid);
        }
    }
    else if(!strcmp(option, "loadnode", true))
    {
        new npcid, nodeid, loop[4], vehicleid;
        if(sscanf(params, "iis[4]I(-1)", npcid, nodeid, loop, vehicleid))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc loadnode [npcid] [nodeid] [Loop- yes|no] [opt: vehicleid]");
            return 1;
        }
        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }
        if(gNPCStartingPlayback[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing recorded playback.");
        }
        if(!IsValidZone(nodeid)) return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid Node index.");
        if(gTrainedGuard[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC is a trained bodyguard.");
        }
        new
            bool:is_loop;

        if(!strcmp(loop, "yes", true))
        {
            is_loop = true;
        }
        else if(!strcmp(loop, "no", true))
        {
            is_loop = false;
        }
        else
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can only put the loop to 'yes' or 'no'.");
        }
        if(vehicleid != -1 && !IsValidVehicle(vehicleid))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "That is an invalid vehicle!");
            return 1;
        }
        if(FCNPC_IsPlayingNode(npcid)) return SendClientMessage(playerid, COLOR_TOMATO, "That's npc is running on another node.");
        new point, vehnodes, pednodes, navinodes;
        FCNPC_GetNodeInfo(nodeid, vehnodes, pednodes, navinodes);
        if(vehicleid != -1){
            point = random(vehnodes - 1);
            FCNPC_SetNodePoint(nodeid, point);
            FCNPC_PutInVehicle(npcid, vehicleid, 0);
            FCNPC_PlayNode(npcid, nodeid, .speed = 1.0 + frandom(1.0));

            gNPCRunningNodesLoop[npcid] = is_loop;
            gNPCRunningNodeId[npcid] = nodeid;
            gNPCRunningNodesVeh[npcid] = vehicleid;
            gNPCRunningNode[npcid] = true;

            new string[144];
            format(string, sizeof(string), "[ ! ] Node %d "C_WHITE"has been applied to NPC ID %i. Loop: "C_TOMATO"%s"C_WHITE" State: "C_TOMATO"Driving", nodeid, npcid, is_loop ? "Yes" : "No");
            SendClientMessage(playerid, COLOR_TOMATO, string);
        }else{
            point = random(pednodes - 1) + vehnodes + 1;
			FCNPC_SetNodePoint(nodeid, point);
			FCNPC_PlayNode(npcid, nodeid, FCNPC_MOVE_TYPE_WALK);

            gNPCRunningNodesLoop[npcid] = is_loop;
            gNPCRunningNodeId[npcid] = nodeid;
            gNPCRunningNodesVeh[npcid] = -1;
            gNPCRunningNode[npcid] = true;

            for(new i = GetPlayerPoolSize(); i >= 0; i --)
            {
                UpdatePlayerNPCLabel(i);
            }

            new string[144];
            format(string, sizeof(string), "[ ! ] Node %d "C_WHITE"has been applied to NPC ID %i. Loop: "C_TOMATO"%s"C_WHITE" State: "C_TOMATO"Walking", nodeid, npcid, is_loop ? "Yes" : "No");
            SendClientMessage(playerid, COLOR_TOMATO, string);
        }
    }
    else if(!strcmp(option, "stopnode", true))
    {
        new npcid, var;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc stopnode [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }
        if(!gNPCRunningNode[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC was not starting any node playback.");
        }
        if(gNPCStartingPlayback[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing recorded playback.");
        }
        FCNPC_PausePlayingNode(npcid);
        FCNPC_StopPlayingNode(npcid);
        if(FCNPC_IsPlayingNode(npcid)) FCNPC_StopPlayingNode(npcid);

        var = gNPCRunningNodeId[npcid];
        gNPCRunningNodesLoop[npcid] = false;
        gNPCRunningNodeId[npcid] = -1;
        gNPCRunningNode[npcid] = false;

        for(new i = GetPlayerPoolSize(); i >= 0; i --)
        {
            UpdatePlayerNPCLabel(i);
        }

        new string[144];
        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i has been stopped from playing "C_TOMATO"node %d", npcid, var);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "pausenode", true))
    {
        new
            npcid;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc pausenode [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }
        if(!gNPCRunningNode[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC was not starting any node playback.");
        }
        if(gNPCStartingPlayback[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing recorded playback.");
        }
        FCNPC_PausePlayingNode(npcid);
        new string[144];
        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i has been paused from playing "C_TOMATO"node %d", npcid, gNPCRunningNodeId[npcid]);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "resumenode", true))
    {
        new
            npcid;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc resumenode [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }
        if(!gNPCRunningNode[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC was not starting any node playback.");
        }
        if(gNPCStartingPlayback[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing recorded playback.");
        }
        FCNPC_ResumePlayingNode(npcid);
        new string[144];
        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i has been resume from playing "C_TOMATO"node %d", npcid, gNPCRunningNodeId[npcid]);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "create", true))
    {
        new
            skinid, name[MAX_PLAYER_NAME];

        if(sscanf(params, "is[24]", skinid, name))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc create [skin id] [Name | random]");
            return 1;
        }

        if(!IsValidSkin(skinid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "That's an invalid skin index.");
        }
        new
            npc_name[MAX_PLAYER_NAME+20],
            npcid;
        if(!strcmp(name, "random", true)) {
            format(npc_name, sizeof(npc_name), "%s", getRandomRPName());
        }else{
            format(npc_name, sizeof(npc_name), "%s", name);
        }
        npcid = FCNPC_Create(npc_name);

        if(!FCNPC_IsValid(npcid))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "There is an error led to NPC failed to create.");
            return 1;
        }
        gLoadedNPCs ++;
        FCNPC_SetInvulnerable(npcid, true);

        new
            Float:x,
            Float:y,
            Float:z,
            string[144];

        GetPlayerPos(playerid, x, y, z);
        FCNPC_Spawn(npcid, skinid, x, y, z);
        ShowNPCOnTab(npcid);
        SetPlayerColor(npcid,COLOR_TOMATO);
        FCNPC_SetInterior(npcid, GetPlayerInterior(playerid));
        FCNPC_SetVirtualWorld(npcid, GetPlayerVirtualWorld(playerid));
        for(new i = GetPlayerPoolSize(); i >= 0; i --)
        {
            UpdatePlayerNPCLabel(i);
        }

        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i (%s) has been created.", npcid, npc_name);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "destroy", true))
    {
        new
            npcid;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc destroy [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        FCNPC_Destroy(npcid);

        new
            string[144];
        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i has been destroyed.", npcid);
        SendClientMessage(playerid,  COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "startpb", true))
    {
        new
            npcid,
            file_name[32],
            loop[4],
            vehicleid;

        if(sscanf(params, "is[32]s[4]I(-1)", npcid, file_name, loop, vehicleid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc startpb [npcid] [file_name] [loop: yes/no] [opt: vehicleid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        if(gNPCRunningNode[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "Now That NPC was playing node playback.");
        }

        if(gTrainedGuard[npcid]){
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC is a trained bodyguard.");
        }

        if(strlen(file_name) >= 32)
        {
            SendClientMessage(playerid, COLOR_TOMATO, "Recording playback name must be below 32 characters.");
            return 1;
        }

        if(strfind(file_name, "/") != -1)
        {
            SendClientMessage(playerid, COLOR_TOMATO, "You can't add '/' to the filename.");
            return 1;
        }

        new
            bool:is_loop;

        if(!strcmp(loop, "yes", true))
        {
            is_loop = true;
        }
        else if(!strcmp(loop, "no", true))
        {
            is_loop = false;
        }
        else
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can only put the loop to 'yes' or 'no'.");
        }

        if(vehicleid != -1 && !IsValidVehicle(vehicleid))
        {
            SendClientMessage(playerid, COLOR_TOMATO, "That is an invalid vehicle!");
            return 1;
        }

        if(vehicleid != -1)
        {
            FCNPC_PutInVehicle(npcid, vehicleid, 0);
        }
        FCNPC_SetPlayingPlaybackPath(npcid, "scriptfiles/");
        FCNPC_StartPlayingPlayback(npcid, file_name);
        format(gNPC_CurPlaybackFile[npcid], sizeof(gNPC_CurPlaybackFile[]), file_name);
        for(new i = GetPlayerPoolSize(); i >= 0; i --)
        {
            UpdatePlayerNPCLabel(i);
        }
        gNPCStartingPlayback[npcid] = true;
        gNPCStartingPlaybackLoop[npcid] = is_loop;

        new
            string[144];
        format(string, sizeof(string), "[ ! ] %s.rec "C_WHITE"has been applied to NPC ID %i. Loop: "C_TOMATO"%s", file_name, npcid, is_loop ? "Yes" : "No");
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "stoppb", true))
    {
        new
            npcid;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc stoppb [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        if(!gNPCStartingPlayback[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC was not starting any playback.");
        }

        new
            string[144];
        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i has been stopped from playing "C_TOMATO"%s.rec", npcid, gNPC_CurPlaybackFile[npcid]);
        SendClientMessage(playerid, COLOR_TOMATO, string);

        FCNPC_PausePlayingPlayback(npcid);
        FCNPC_StopPlayingPlayback(npcid);
        gNPCStartingPlayback[npcid] = false;
        gNPC_CurPlaybackFile[npcid][0] = EOS;

        for(new i = GetPlayerPoolSize(); i >= 0; i --)
        {
            UpdatePlayerNPCLabel(i);
        }
    }
    else if(!strcmp(option, "pausepb", true))
    {
        new
            npcid;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc pausepb [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        if(!gNPCStartingPlayback[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC was not starting any playback.");
        }

        FCNPC_PausePlayingPlayback(npcid);

        new
            string[144];
        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i has been paused from playing "C_TOMATO"%s.rec", npcid, gNPC_CurPlaybackFile[npcid]);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "resumepb", true))
    {
        new
            npcid;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc resumepb [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        if(!gNPCStartingPlayback[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "That NPC was not starting any playback.");
        }

        FCNPC_ResumePlayingPlayback(npcid);

        new
            string[144];
        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i has been resumed playing "C_TOMATO"%s.rec", npcid, gNPC_CurPlaybackFile[npcid]);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "anim", true))
    {
        new
            npcid,
            animlib[32],
            animname[32],
            Float:fDelta,
            loop,
            lockx, 
            locky,
            freeze,
            time;

        if(sscanf(params, "is[32]s[32]fiiiii", npcid, animlib, animname, fDelta, loop, lockx, locky, freeze, time))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc anim [npcid] [animlib] [animname] [fDelta (4.0)] [loop] [lockx] [locky] [freeze] [time]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        FCNPC_ApplyAnimation(
            npcid, 
            animlib, 
            animname, 
            fDelta, 
            loop, 
            lockx, 
            locky, 
            freeze, 
            time);

        new
            string[144];
        format(string, sizeof(string), "[ ! ] "C_WHITE"Animation (%s, %s, %.1f, %i, %i, %i, %i, %i) applied to NPC ID %i.", animlib, animname, fDelta, loop, lockx, locky, freeze, time, npcid);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "clearanim", true))
    {
        new
            npcid;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc clearanim [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        FCNPC_ApplyAnimation(npcid, "CARRY", "crry_prtial", 4.0, 0, 1, 1, 0, 0);

        new
            string[144];

        format(string, sizeof(string), "[ ! ] "C_WHITE"Animation cleared for NPC ID %i.", npcid);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "skin", true))
    {
        new
            npcid,
            skinid;

        if(sscanf(params, "ii", npcid, skinid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc skin [npcid] [skinid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        if(!IsValidSkin(skinid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select an invalid skin index.");
        }

        FCNPC_SetSkin(npcid, skinid);

        new
            string[144];

        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i skin has been changed to ID %i.", npcid, skinid);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "weapon", true))
    {
        new
            npcid,
            weaponid;

        if(sscanf(params, "ik<weapon>", npcid, weaponid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc weapon [npcid] [weaponid/weapon name]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        if(weaponid == -1)
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select an invalid weapon index.");
        }

        FCNPC_SetWeapon(npcid, weaponid);

        new
            string[144];

        format(string, sizeof(string), "[ ! ] "C_WHITE"NPC ID %i weapon has been set to %W.", npcid, weaponid);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else if(!strcmp(option, "killable", true))
    {
        new
            npcid, kill[4];

        if(sscanf(params, "is[4]", npcid, kill))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc killable [npcid] [on / off]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }
        new bool:Enabled;

        if(!strcmp(kill, "on", true))
        {
            Enabled = true;
        }
        else if(!strcmp(kill, "off", true))
        {
            Enabled = false;
        }
        else
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can only put the value to 'on' or 'off'.");
        }
        if(Enabled){
            FCNPC_SetInvulnerable(npcid, true);
            new string[144];
            format(string, sizeof(string), "[ ! ] "C_TOMATO"You have enabled Invulnerable of NPC ID %i.", npcid);
            SendClientMessage(playerid, COLOR_TOMATO, string);
        }else{
            FCNPC_SetInvulnerable(npcid, false);
            new string[144];
            format(string, sizeof(string), "[ ! ] "C_TOMATO"You have disabled Invulnerable of NPC ID %i.", npcid);
            SendClientMessage(playerid, COLOR_TOMATO, string);
        }
    }
    else if(!strcmp(option, "get", true))
    {
        new
            npcid;

        if(sscanf(params, "i", npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /npc get [npcid]");
        }

        if(!FCNPC_IsValid(npcid))
        {
            return SendClientMessage(playerid, COLOR_TOMATO,  "That's an invalid NPC index.");
        }

        if(gNPCLoadingRecord[npcid])
        {
            return SendClientMessage(playerid, COLOR_TOMATO, "You can't select NPC loaded from '/record'.");
        }

        new
            Float:x,
            Float:y,
            Float:z;

        GetPlayerPos(playerid, x, y, z);
        FCNPC_SetPosition(npcid, x, y, z);
        FCNPC_SetInterior(npcid, GetPlayerInterior(playerid));
        FCNPC_SetVirtualWorld(npcid, GetPlayerVirtualWorld(playerid));

        new
            string[144];

        format(string, sizeof(string), "[ ! ] "C_TOMATO"You have teleported NPC ID %i to you.", npcid);
        SendClientMessage(playerid, COLOR_TOMATO, string);
    }
    else
    {
        SendClientMessage(playerid, COLOR_TOMATO, "Invalid parameters!");
    }
    return 1;
}
public FCNPC_OnWeaponShot(npcid, weaponid, hittype, hitid, Float:fX, Float:fY, Float:fZ)
{
    return 1;
}
public FCNPC_OnTakeDamage(npcid, issuerid, Float:amount, weaponid, bodypart)
{
    return 1;
}
public FCNPC_OnGiveDamage(npcid, damagedid, Float:amount, weaponid, bodypart)
{
    return 1;
}
public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
    // new playerid = gGuardNpcPlayer[npcid], targetid = gGuardFollowTarget[npcid], slot = gGuardNpcSlot[npcid];
    // new slot = BG_GetSlotByUser(playerid, npcid);
    // if(ispassenger){

    // }else{

    // }
}

CMD:anim(playerid, const params[])
{
    if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
    new
        animlib[32],
        animname[32],
        Float:fDelta,
        loop,
        lockx,
        locky,
        freeze,
        time;

    if(sscanf(params, "s[32]s[32]fiiiii", animlib, animname, fDelta, loop, lockx, locky, freeze, time))
    {
        return SendClientMessage(playerid, COLOR_TOMATO, "USAGE: /anim [library] [name] [delta (4.0)] [loop] [lockx] [locky] [freeze] [time]");
    }

    ApplyAnimation(
        playerid, 
        animlib, 
        animname, 
        fDelta, 
        loop, 
        lockx, 
        locky, 
        freeze, 
        time, 
        1);

    new
        string[144];

    format(string, sizeof(string), "You have applied an animation: "C_TOMATO"%s, %s, %.1f, %i, %i, %i, %i, %i",
        animlib,
        animname,
        fDelta,
        loop,
        lockx,
        locky,
        freeze,
        time);
    SendClientMessage(playerid, COLOR_WHITE, string);

    return 1;
}
/*-------- [ Name array used to genetate random rp names ] --------*/
new const randFirstname[] =
{
	"Alex", "Blake", "Hayden", "Devin", "Jane", "John", "Austin", "Richy", "Richard", "Alexander",
	"Salem", "Daisy", "Janey", "Casey", "Orlando", "Jake", "Kevin", "Faze", "India", "Vene", "Demorgan", "Jazzy", "Dori", "Jess", "Linda",
	"Dave", "Jessica", "Masey", "Rose", "Romeo", "Juliet", "Ben", "Lenny", "Kayle", "Emily", "Tori", "Michael", "Mike", "Mikey", "Christian", "Josh", "Travis",
	"Dulles", "William", "Stephen", "Peter", "Quin", "Raze", "Morgan", "Oliver", "Madison", "Mark", "Robin", "Tyler", "Sophie", "Sophia", "Brianna", "Azure", "Steely", "Lee",
	"Ray", "Harry", "Ralph", "Anthony", "Alan", "Shawn", "Kanye", "Kane", "Stephanie", "Kimmy", "Kim" "Fox", "Bob", "Adore", "Lexi", "Rex", "Hex", "Xav", "Wally", "Stone", "Kate", "Katie", "Patrick", "James", "Thomas", "Hank",
	"George", "David", "Dori", "Dante", "Jordan", "Arnold"
};
/*-------- [ You can add more names ] --------*/
new const randLastname[] =
{
	"Craig", "Jones", "Johnson", "Kennedy", "Hinson", "Doe", "Silva", "Nigeria", "Branche", "Erickson", "Defolt", "Morgan",
	"Stalovsky", "Box", "Wards", "Sanders", "Williams", "Trump", "Nixon", "Jackson", "Houston", "Hilfiger", "Gucci", "Washington", "Clinton",
	"Cromwell", "Prime", "Connor", "ONeil", "Rose", "Ginger", "Dodge", "McKing", "Guerreo", "Jackson", "Cartel", "Devil", "Rolex", "Street", "Molintino",
	"Martin", "Stone", "Henderson", "Brady", "Wilkinson"
};

getRandomRPName()
{
	new a, b, name[90];
	a = random(sizeof(randFirstname));
	b = random(sizeof(randLastname));

	if(strcmp(randFirstname[a], randLastname[b], true) != 0)
	{
	    format(name, sizeof(name), "%s_%s", randFirstname[a], randLastname[b]);
		if(strlen(name) < MAX_PLAYER_NAME)
   		{
		    return name;
   		}
	}
 	return getRandomRPName();
}

stock ShowNPCOnTab(npcid)
{
    new i;
    for(i=0; i<MAX_PLAYERS; i++) {
        if(IsPlayerConnected(i)) FCNPC_ShowInTabListForPlayer(npcid, i);
    }
}

/*-------- [ BodyGuard section ] --------*/
stock IsValidZone(zoneid)
{
#if defined SAN_ANDREAS
	return zoneid > 0 && zoneid < FCNPC_MAX_NODES;
#elseif defined LOS_SANTOS
	return (zoneid >= 5 && zoneid <= 7) || (zoneid >= 12 && zoneid <= 15) || (zoneid >= 20 && zoneid <= 23);
#elseif defined SAN_FIERRO
	return zoneid == 17 || (zoneid >= 24 && zoneid <= 26) || (zoneid >= 32 && zoneid <= 24)  || (zoneid >= 40 && zoneid <= 41);
#elseif defined LAS_VENTURAS
	return (zoneid >= 38 && zoneid <= 39) || (zoneid >= 45 && zoneid <= 47) || (zoneid >= 53 && zoneid <= 55) || (zoneid >= 61 && zoneid <= 63);
#else
	return false;
#endif
}

/*-------- [ Vehicle functions ] --------*/
stock BG_EnterVehicle(playerid, slot, vehicleid, seat)
{
	new npcid = gPlayerGuardNpc[playerid][slot];
	FCNPC_EnterVehicle(npcid, vehicleid, seat, FCNPC_MOVE_TYPE_RUN);
    ShowActionBubble(npcid, "Nice Vehicle. heee...");
}

stock BG_ExitVehicle(playerid, slot)
{
	new npcid = gPlayerGuardNpc[playerid][slot];
	FCNPC_ExitVehicle(npcid);
    ShowActionBubble(npcid, "OK i exit the vehicle.");
}

/*-------- [ Aim functions ] --------*/
stock BG_Aim(playerid, slot, targetid)
{
	new npcid = gPlayerGuardNpc[playerid][slot];
	FCNPC_AimAtPlayer(npcid, targetid);
    ShowActionBubble(npcid, "Handsup %s.", GetPlayerNameEx(targetid));
}

stock BG_Shoot(playerid, slot, targetid)
{
	new npcid = gPlayerGuardNpc[playerid][slot];
	FCNPC_AimAtPlayer(npcid, targetid, .shoot = true);
    ShowActionBubble(npcid, "I will kill you %s.", GetPlayerNameEx(targetid));
}

stock BG_AimReset(playerid, slot)
{
	new npcid = gPlayerGuardNpc[playerid][slot];
	FCNPC_StopAim(npcid);
}

/*-------- [ Melee functions ] --------*/
stock BG_Melee(playerid, slot)
{
	BG_MeleeStop(playerid, slot);

	new npcid = gPlayerGuardNpc[playerid][slot];
	SetPVarInt(npcid, "bg_last_weapon", FCNPC_GetWeapon(npcid));
	FCNPC_SetWeapon(npcid, 0);

	FCNPC_MeleeAttack(npcid, .fighting_style = true);
    ShowActionBubble(npcid, "Iam on Power !!");
}

stock BG_MeleeStop(playerid, slot)
{
	new npcid = gPlayerGuardNpc[playerid][slot];
	FCNPC_SetWeapon(npcid, GetPVarInt(npcid, "bg_last_weapon"));
	FCNPC_StopAttack(npcid);
    ShowActionBubble(npcid, "Do you get afraid about me ?");
}

/*-------- [ Follow functions ] --------*/
stock BG_SetFollowTimer(npcid)
{
	if (gGuardFollowTarget[npcid] != INVALID_PLAYER_ID) {
		gGuardFollowTimer[npcid] = SetTimerEx("BG_SetFollowPosition", 300, true, "ii", npcid, gGuardFollowTarget[npcid]);
	}
}

stock BG_FollowPlayer(playerid, slot, targetid)
{
	BG_UnFollowPlayer(playerid, slot);

	new npcid = gPlayerGuardNpc[playerid][slot];
	gGuardFollowTarget[npcid] = targetid;

	new isgo = BG_SetFollowPosition(npcid, targetid);
	if (!isgo) {
		BG_SetFollowTimer(npcid);
	}
    ShowActionBubble(npcid, "Following %s.", GetPlayerNameEx(targetid));
}
stock BG_AIMode(playerid, slot, bool:enable = false)
{
    new npcid = gPlayerGuardNpc[playerid][slot];
    gGuardAIMode[npcid] = enable;
    if(enable){
        ShowActionBubble(npcid, "AI Mode on."); 
        BG_FollowPlayer(playerid, slot, playerid); 
    }else ShowActionBubble(npcid, "AI Mode off.");
}
stock BG_IsOnAIMode(playerid, slot)
{
    return gGuardAIMode[gPlayerGuardNpc[playerid][slot]];
}
stock BG_UnFollowPlayer(playerid, slot)
{
	new npcid = gPlayerGuardNpc[playerid][slot];

	if (gGuardFollowTimer[npcid] != 0) {
		KillTimer(gGuardFollowTimer[npcid]);
		gGuardFollowTimer[npcid] = 0;
	}

	if (gGuardFollowTarget[npcid] == INVALID_PLAYER_ID) {
		return 0;
	}

	gGuardFollowTarget[npcid] = INVALID_PLAYER_ID;
    ShowActionBubble(npcid, "Not Following anyone.");
	return 1;
}

forward BG_SetFollowPosition(npcid, playerid);
public BG_SetFollowPosition(npcid, playerid)
{
	new
		Float:pos_x,
		Float:pos_y,
		Float:pos_z,
		Float:min_distance,
		Float:range,
		Float:speed;

	GetPlayerPos(playerid, pos_x, pos_y, pos_z);

	if (FCNPC_GetVehicleID(npcid) != INVALID_VEHICLE_ID) {
		min_distance = -3.0;
		range = -min_distance + 1.0;
		speed = 5;
	} else {
		min_distance = -1.0;
		range = -min_distance + 0.5;
		speed = FCNPC_MOVE_SPEED_AUTO;
	}

	if (!IsPlayerInRangeOfPoint(npcid, range, pos_x, pos_y, pos_z)) {
		FCNPC_GoToPlayer(npcid, playerid, .speed = speed, .min_distance = min_distance, .pathfinding = FCNPC_MOVE_PATHFINDING_RAYCAST, .mode = FCNPC_MOVE_MODE_COLANDREAS);
		KillTimer(gGuardFollowTimer[npcid]);
		gGuardFollowTimer[npcid] = 0;
		return 1;
	}
	return 0;
}

/*-------- [ Add/Delete functions ] --------*/
stock BG_Add(playerid, npcid)
{
	new slot = BG_GetFreeSlot(playerid);
	if (slot == BG_INVALID_SLOT_ID) {
		return -1;
	}
	if (npcid == INVALID_PLAYER_ID) {
		return -2;
	}
	gPlayerGuardNpc[playerid][slot] = npcid;
	gGuardNpcPlayer[npcid] = playerid;
	gGuardNpcSlot[npcid] = slot;
    ShowActionBubble(npcid, "Now iam a bodyguard.");
	return 1;
}

stock BG_Delete(playerid, slot)
{
	new npcid = gPlayerGuardNpc[playerid][slot];

	BG_UnFollowPlayer(playerid, slot);
	DeletePlayer3DTextLabel(playerid, gGuardNpcText3D[npcid]);

    gTrainedGuard[npcid] = false;
    FCNPC_SetSkin(npcid, gGuardSkin[npcid]);

	gPlayerGuardNpc[playerid][slot] = INVALID_PLAYER_ID;
	gGuardNpcPlayer[npcid] = INVALID_PLAYER_ID;
	gGuardNpcSlot[npcid] = BG_INVALID_SLOT_ID;
    gGuardAIMode[npcid] = false;
    ShowActionBubble(npcid, "Now iam not a bodyguard.");
}

stock BG_DeleteByID(npcid)
{
	new playerid = gGuardNpcPlayer[npcid];
	new slot = gGuardNpcSlot[npcid];

	BG_Delete(playerid, slot);
}

/*-------- [ Slot functions ] --------*/
stock BG_IsValidSlot(playerid, slot)
{
	if (slot < 0 || slot > sizeof(gPlayerGuardNpc[])) {
		return false;
	}
	return gPlayerGuardNpc[playerid][slot] != INVALID_PLAYER_ID;
}

stock BG_IsValid(npcid)
{
	return FCNPC_IsValid(npcid) && gGuardNpcSlot[npcid] != BG_INVALID_SLOT_ID;
}

stock BG_GetSlotByUser(playerid, npcid)
{
	for (new slot; slot < sizeof(gPlayerGuardNpc[]); slot++) {
		if (gPlayerGuardNpc[playerid][slot] == npcid) {
			return slot;
		}
	}
	return BG_INVALID_SLOT_ID;
}

stock BG_GetFreeSlot(playerid)
{
	for (new slot; slot < sizeof(gPlayerGuardNpc[]); slot++) {
		if (gPlayerGuardNpc[playerid][slot] == INVALID_PLAYER_ID) {
			return slot;
		}
	}
	return BG_INVALID_SLOT_ID;
}

stock BG_GetSlotByID(npcid)
{
	return gGuardNpcSlot[npcid];
}

/*-------- [ END OF CODING ] --------*/