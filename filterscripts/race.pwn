#define FILTERSCRIPT

#include <a_samp>
#include <a_npc>

#define COLOR 0x33CCFFAA
#define MAX_CHECKPOINTS 300
#define COLOR_AQUA 0x7CFC00AA
enum checkinfo
{
Float:cx,
Float:cy,
Float:cz
};
new M[MAX_CHECKPOINTS][checkinfo];
new piazzamento[MAX_PLAYERS];
new gareggiando[MAX_PLAYERS];
new Timer[MAX_PLAYERS];
new record = 0;
new Posizione[MAX_PLAYERS];
new numcheck = 0;
new arrivo = 1;
new LTime[MAX_PLAYERS][MAX_CHECKPOINTS];
new Text:ritardo;
new Text:anticipo;
forward One();
forward Two();
forward Three();
forward Four();
forward Five();
forward GoGoGo();
forward PiazzaCheckpoint(playerid);
forward Gara(playerid);
forward DestroyRace();
forward Distacco(playerid);

new const CommandAccessList[][] =
{
	{"Simon_Josh"},
	{"Cruz_Annan"},
    {"Debil_Debin"},
    {"john_Loko"}
};

stock isDeveloper(playerid)
{
	for(new i; i < sizeof(CommandAccessList); i++)
	{
	    if(strcmp(GetPlayerNameEx(playerid), CommandAccessList[i][0], true) == 0) return 1;
	}
	return 0;
}

GetPlayerNameEx(playerid)
{
	new
		name[MAX_PLAYER_NAME];

	GetPlayerName(playerid, name, sizeof(name));
	return name;
}

public OnFilterScriptInit()
{
	print("\n--------------------------------------");
	print(" Local Race Filterscript by Team NCRP");
	print(" 	LOADED");
	print("--------------------------------------\n");
	return 1;
}

public OnFilterScriptExit()
{
	return 1;
}

public OnPlayerConnect(playerid)
{
	SendClientMessage(playerid, COLOR, "This server uses 'Local Race Filterscript', created by Team NCRP");
	piazzamento[playerid] = 0;
	gareggiando[playerid] = 0;
	Timer[playerid] = 0;
	Posizione[playerid] = 0;
	return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
	return 1;
}

public OnPlayerSpawn(playerid)
{
	return 1;
}

public OnPlayerDeath(playerid, killerid, reason)
{
	return 1;
}

public OnVehicleSpawn(vehicleid)
{
	return 1;
}

public OnVehicleDeath(vehicleid, killerid)
{
	return 1;
}

public OnPlayerText(playerid, text[])
{
	return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
	if (strcmp("/lracefs", cmdtext, true, 10) == 0)
	{
		if(isDeveloper(playerid))
		{
		if(piazzamento[playerid] == 0)
		{
		if(numcheck >= 1) return SendClientMessage(playerid, COLOR, "Use /racedelete before creating a new race!");
		SendClientMessage(playerid, COLOR, "Press FIRE key to take coordinates of a checkpoint");
		SendClientMessage(playerid, COLOR, "Repeat the command to finish the race or");
		SendClientMessage(playerid, COLOR, "/racedelete to delete it");
		piazzamento[playerid] = 1;
		return 1;
		}
		else
		{
		SendClientMessage(playerid, COLOR, "Type /startrace to start the race!");
		piazzamento[playerid] = 0;
		return 1;
		}
		}
		return SendClientMessage(playerid, COLOR, "You are not an Developer!");
	}
	if(strcmp("/startrace", cmdtext, true, 10) == 0)
	{
	if(isDeveloper(playerid))
	{
	if(piazzamento[playerid] == 1) return SendClientMessage(playerid, COLOR, "You need to end the race first with /lracefs");
	if(numcheck <= 1) return SendClientMessage(playerid, COLOR, "You need to plant 2 or more checkpoints");
	SendClientMessageToAll(COLOR, "The race will start soon!");
	arrivo = 1;
	for(new i = 0; i < MAX_PLAYERS; i++)
	{
	TogglePlayerControllable(i, 0);
	gareggiando[i] = 0;
	SetTimer("Five", 1000, 0);
	SetTimer("Four", 2000, 0);
	SetTimer("Three", 3000, 0);
	SetTimer("Two", 4000, 0);
	SetTimer("One", 5000, 0);
	SetTimer("GoGoGo", 6000, 0);
	Gara(i);
	}
	return 1;
	}
	return SendClientMessage(playerid, COLOR, "You are not an Developer!");
	}
	if(strcmp("/racedelete", cmdtext, true, 10) == 0)
	if(isDeveloper(playerid))
	{
	SendClientMessage(playerid, COLOR, "Race deleted!");
	piazzamento[playerid] = 0;
	return DestroyRace();
	}
	return 0;
}

public Gara(playerid)
{
if(gareggiando[playerid] == numcheck -1)
SetPlayerRaceCheckpoint(playerid, 1, M[gareggiando[playerid]][cx], M[gareggiando[playerid]][cy], M[gareggiando[playerid]][cz], 0.0, 0.0, 0.0, 8.0);
else
SetPlayerRaceCheckpoint(playerid, 0, M[gareggiando[playerid]][cx], M[gareggiando[playerid]][cy], M[gareggiando[playerid]][cz], M[gareggiando[playerid]+1][cx], M[gareggiando[playerid]+1][cy], M[gareggiando[playerid]+1][cz], 8.0);
new i = 0;
for(new j = 0; j < MAX_PLAYERS; j++)
{
if (gareggiando[j] >= gareggiando[playerid])
i++;
}
return 1;
}

public Distacco(playerid)
{
new giveplayer;
new gplname[MAX_PLAYER_NAME];
new plname[MAX_PLAYER_NAME];
new string[256];
for(new i = 0; i < MAX_PLAYERS; i++)
{
if(Posizione[i] == Posizione[playerid] -1)
giveplayer = i;
}
new range  = LTime[giveplayer][gareggiando[giveplayer]]-LTime[playerid][gareggiando[playerid]];
new Min,Sec,MS;
ConvertTime(range,Min,Sec,MS);
TextDrawHideForPlayer(playerid, ritardo);
TextDrawHideForPlayer(giveplayer, anticipo);
GetPlayerName(giveplayer, gplname, sizeof(gplname));
GetPlayerName(playerid, plname, sizeof(plname));
format(string, sizeof(string), "~r~Gap to %s: +%02d:%02d.%03d",gplname,Min,Sec,MS/100);
ritardo = TextDrawCreate(320.00, 380.00, string);
TextDrawSetOutline(ritardo, 0);
TextDrawFont(ritardo, 3);
TextDrawSetProportional(ritardo, 2);
TextDrawAlignment(ritardo, 2);
TextDrawShowForPlayer (playerid, ritardo);
format(string, sizeof(string), "~n~~g~Gap to %s: -%02d:%02d.%03d",plname,Min,Sec,MS/100);
anticipo = TextDrawCreate(320.00, 380.00, string);
TextDrawSetOutline(anticipo, 0);
TextDrawFont(anticipo, 3);
TextDrawSetProportional(anticipo, 2);
TextDrawAlignment(anticipo, 2);
TextDrawShowForPlayer (giveplayer, anticipo);
return 1;
}

public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
	return 1;
}

public OnPlayerExitVehicle(playerid, vehicleid)
{
	return 1;
}

public OnPlayerStateChange(playerid, newstate, oldstate)
{
	return 1;
}

public OnPlayerEnterCheckpoint(playerid)
{
	return 1;
}

public OnPlayerLeaveCheckpoint(playerid)
{
	return 1;
}

public OnPlayerEnterRaceCheckpoint(playerid)
{
	new plname[MAX_PLAYER_NAME];
	new string[200];
	new giveplayer;
	for(new i = 0; i < MAX_PLAYERS; i++)
    {
    if(Posizione[i] == Posizione[playerid] -1)
    giveplayer = i;
    }
    DisablePlayerRaceCheckpoint(playerid);
    new Min,Sec,MS;
    if(gareggiando[playerid] == numcheck -1)
    {
    GetPlayerName(playerid, plname, sizeof(plname));
    //printff("%02d:%02d.%01d",Min,Sec,MS/100);
    if(arrivo == 1)
    {
    Timer[playerid]=GetTickCount()-Timer[playerid];
    ConvertTime(Timer[playerid],Min,Sec,MS);
    format(string, sizeof(string), "%s has won the race! %02d:%02d.%03d",plname,Min,Sec,MS/100);
    SendClientMessageToAll(COLOR, string);
    PlayerPlaySound(playerid, 1058, 0.0, 0.0, 0.0);
    TextDrawHideForPlayer(playerid, ritardo);
    TextDrawHideForPlayer(giveplayer, anticipo);
    TextDrawHideForPlayer(playerid, ritardo);
    TextDrawHideForPlayer(giveplayer, anticipo);
    if(record == 0)	record = Timer[playerid];
	if(Timer[playerid] < record)
	{
	record = Timer[playerid];
	format(string, sizeof(string), "New record by %s!!! %02d:%02d.%03d",plname,Min,Sec,MS/100);
	SendClientMessageToAll(COLOR_AQUA, string);
	}
    }
    else
    {
    Timer[playerid]=GetTickCount()-Timer[playerid];
    ConvertTime(Timer[playerid],Min,Sec,MS);
    format(string, sizeof(string), "%s is arrived in %d° position in %02d:%02d.%03d",plname,arrivo, Min,Sec,MS/100);
    SendClientMessageToAll(COLOR, string);
    PlayerPlaySound(playerid, 1169, 0.0, 0.0, 0.0);
    TextDrawHideForPlayer(playerid, ritardo);
    TextDrawHideForPlayer(giveplayer, anticipo);
    TextDrawHideForPlayer(playerid, ritardo);
    TextDrawHideForPlayer(giveplayer, anticipo);
    }
    SendClientMessageToAll(COLOR, string);
    arrivo ++;
    return 1;
    }
    if(gareggiando[playerid] < numcheck)
    {
    gareggiando[playerid] ++;
    PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
    LTime[playerid][gareggiando[playerid]] = GetTickCount() - Timer[playerid];
    ConvertTime(LTime[playerid][gareggiando[playerid]],Min,Sec,MS);
    new i = 0;
    for(new j = 0; j < MAX_PLAYERS; j++)
    {
    if (gareggiando[j] >= gareggiando[playerid])
    i++;
    }
    Posizione[playerid] = i;
    Distacco(playerid);
    Gara(playerid);
    }
	return 1;
}

public OnPlayerLeaveRaceCheckpoint(playerid)
{
	return 1;
}

public OnRconCommand(cmd[])
{
	return 1;
}

public OnPlayerRequestSpawn(playerid)
{
	return 1;
}

public OnObjectMoved(objectid)
{
	return 1;
}

public OnPlayerObjectMoved(playerid, objectid)
{
	return 1;
}

public OnPlayerPickUpPickup(playerid, pickupid)
{
	return 1;
}

public OnVehicleMod(playerid, vehicleid, componentid)
{
	return 1;
}

public OnVehiclePaintjob(playerid, vehicleid, paintjobid)
{
	return 1;
}

public OnVehicleRespray(playerid, vehicleid, color1, color2)
{
	return 1;
}

public OnPlayerSelectedMenuRow(playerid, row)
{
	return 1;
}

public OnPlayerExitedMenu(playerid)
{
	return 1;
}

public OnPlayerInteriorChange(playerid, newinteriorid, oldinteriorid)
{
	return 1;
}

public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	if(newkeys == KEY_FIRE)
    {
    if(piazzamento[playerid] > 0)
    {
    PiazzaCheckpoint(playerid);
    }
	}
	return 1;
}

public PiazzaCheckpoint(playerid)
{
new Float:plocx,Float:plocy,Float:plocz;
GetPlayerPos(playerid, plocx, plocy, plocz);
new string[300];
format(string, sizeof(string), "Checkpoint registered: %f, %f, %f", plocx, plocy, plocz);
SendClientMessage(playerid, COLOR, string);
new i = piazzamento[playerid]-1;
M[i][cx] = plocx;
M[i][cy] = plocy;
M[i][cz] = plocz;
numcheck ++;
piazzamento[playerid] ++;
PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
return 1;
}

public DestroyRace()
return numcheck = 0;

public OnRconLoginAttempt(ip[], password[], success)
{
	return 1;
}

public OnPlayerUpdate(playerid)
{
	return 1;
}

public OnPlayerStreamIn(playerid, forplayerid)
{
	return 1;
}

public OnPlayerStreamOut(playerid, forplayerid)
{
	return 1;
}

public OnVehicleStreamIn(vehicleid, forplayerid)
{
	return 1;
}

public OnVehicleStreamOut(vehicleid, forplayerid)
{
	return 1;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	return 1;
}

public OnPlayerClickPlayer(playerid, clickedplayerid, source)
{
	return 1;
}

public Five()
{
	GameTextForAll("~w~5",2000,3);
	return 1;
}

public Four()
{
	GameTextForAll("~w~5~n~~b~4",2000,3);
	return 1;
}

public Three()
{
	GameTextForAll("~w~5~n~~b~4~n~~y~3",2000,3);
	return 1;
}

public Two()
{
	GameTextForAll("~w~5~n~~b~4~n~~y~3~n~~p~2",2000,3);
	return 1;
}

public One()
{
	GameTextForAll("~w~5~n~~b~4~n~~y~3~n~~p~2~n~~r~1",2000,3);
 	return 1;
}

public GoGoGo()
{
	GameTextForAll("~w~5~n~~b~4~n~~y~3~n~~p~2~n~~r~1~n~~g~GO!",2000,3);
	for(new i = 0; i < MAX_PLAYERS; i++)
	{
	TogglePlayerControllable(i, 1);
	Timer[i]=GetTickCount();
 	}return 1;
}

stock ConvertTime(Milliseconds,&rMin,&rS,&rMS)
{
    rMin=Milliseconds/60000;
    Milliseconds-=rMin*60000;
    rS=Milliseconds/1000;
    Milliseconds-=rS*10;
    rMS=Milliseconds;
}