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
#include <streamer>

#pragma warning disable 239
#pragma warning disable 214

#define COLOR_WHITE                     0xFFFFFFFF

new isGhostRider[MAX_PLAYERS], ghostFire[MAX_PLAYERS][2], ghostExp[MAX_PLAYERS]; // Ghost Rider Objects
new isTransforming;

forward Step1(vehicleid); forward Step2(vehicleid); forward Step3(vehicleid); forward Step4(vehicleid);
forward Step5(vehicleid); forward Step6(vehicleid); forward Step7(vehicleid);

GetPlayerNameEx(playerid)
{
	new
		name[MAX_PLAYER_NAME];

	GetPlayerName(playerid, name, sizeof(name));
	return name;
}

new CommandAccessList[][] =
{
	{"Simon_Josh"},
	{"Cruz_Annan"},
    {"Raju_Annan"}
};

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
	print("\n--------------------------------------");
	print(" Super vehicles by rjryt");
	print("--------------------------------------\n");

	return 1;
}

public OnFilterScriptExit()
{
	return 1;
}

public OnPlayerConnect(playerid)
{
	return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
	if(isGhostRider[playerid] == 1)
	{
	    DestroyObject(ghostFire[playerid][0]);
    	DestroyObject(ghostFire[playerid][1]);
	    DestroyObject(ghostExp[playerid]);
	    RemovePlayerAttachedObject(playerid,0); RemovePlayerAttachedObject(playerid,1);
	}
	return 1;
}

public OnPlayerSpawn(playerid)
{
	return 1;
}

public OnPlayerDeath(playerid, killerid, reason)
{
	if(isGhostRider[playerid] == 1)
	{
	    isGhostRider[playerid] = 0;
	    DestroyObject(ghostFire[playerid][0]);
    	DestroyObject(ghostFire[playerid][1]);
	    DestroyObject(ghostExp[playerid]);
	    RemovePlayerAttachedObject(playerid,0); RemovePlayerAttachedObject(playerid,1);
	}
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

public OnPlayerCommandText(playerid, cmdtext[])
{
	if (strcmp("/ghostrider", cmdtext, true, 10) == 0)
	{
        if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
		if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 463)
		{
		    if(isGhostRider[playerid] == 0)
		    {
			    isGhostRider[playerid] = 1;
			    new Float:pPos[3]; GetPlayerPos(playerid,pPos[0],pPos[1],pPos[2]);
			    SetPlayerSkin(playerid,122);
			    ghostExp[playerid] = CreateObject(18685,pPos[0],pPos[1],pPos[2],0,0,0,300.0);
			    SetPlayerAttachedObject(playerid,1,1254,2,0.055999,0.001000,0.000000,0.000000,86.899993,0.000000,0.887000,1.295000,0.984000);
			    SetPlayerAttachedObject(playerid,0,18693,2,-1.554999,0.027000,-0.212999,0.000000,82.100021,0.000000,1.000000,1.000000,1.000000);
	  			ghostFire[playerid][0] = CreateObject(18689,0.0,0.0,-1000.0,0.0,0.0,0.0,300.0);
			    AttachObjectToVehicle(ghostFire[playerid][0], GetPlayerVehicleID(playerid), 0.000, 0.609, -1.810, 0.000, 0.000, 0.000);
			    ghostFire[playerid][1] = CreateObject(18689,0.0,0.0,-1000.0,0.0,0.0,0.0,300.0);
			    AttachObjectToVehicle(ghostFire[playerid][1], GetPlayerVehicleID(playerid), 0.000, -1.370, -1.810, 0.000, 0.000, 0.000);
			}
			else
			{
			    isGhostRider[playerid] = 0;
			    DestroyObject(ghostFire[playerid][0]);
			    DestroyObject(ghostFire[playerid][1]);
			    DestroyObject(ghostExp[playerid]);
			}
		}
		else SendClientMessage(playerid,-1,"(!) You are not on a Freeway motorcycle!");
		return 1;
	}
	if (strcmp("/supertaxi", cmdtext, true, 10) == 0)
	{
        if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
		if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 560)
		{
		    if(isTransforming == 0)
		    {
				isTransforming = 1;
    			new tmpobjid = CreateObject(19311,0.0,0.0,-1000.0,0.0,0.0,0.0,300.0);
    			AttachObjectToVehicle(tmpobjid, GetPlayerVehicleID(playerid), 0.000, -0.290, 0.920, 0.000, 0.000, 0.000);
				SetTimerEx("Step1",1500,false,"i",GetPlayerVehicleID(playerid));
				PlayerPlaySound(playerid,1133,0,0,0);
		    }
		    else SendClientMessage(playerid,-1,"(!) Please wait!");
		}
		else SendClientMessage(playerid,-1,"(!) You are not in a Sultan!");
		return 1;
	}
	if (strcmp("/ufo", cmdtext, true, 10) == 0)
	{
        if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
		if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 520)
		{
			LinkVehicleToInterior(GetPlayerVehicleID(playerid),1);
  			new tmpobjid = CreateObject(18846,0.0,0.0,-1000.0,0.0,0.0,0.0,300.0);
		    AttachObjectToVehicle(tmpobjid, GetPlayerVehicleID(playerid), 0.000, -0.760, -1.280, 0.000, 0.000, 0.000);
		    tmpobjid = CreateObject(19134,0.0,0.0,-1000.0,0.0,0.0,0.0,300.0);
		    AttachObjectToVehicle(tmpobjid, GetPlayerVehicleID(playerid), 0.000, -0.740, 0.679, 0.000, 90.000, 90.000);
		}
		else SendClientMessage(playerid,-1,"(!) You are not in a Hydra!");
		return 1;
	}
    if (strcmp("/batmobile", cmdtext, true, 10) == 0)
	{
        if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
        if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 568)
		{
            new tmpobjid, carvid = GetPlayerVehicleID(playerid);
            tmpobjid = CreateDynamicObject(2985,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", -13421773);
            SetDynamicObjectMaterial(tmpobjid, 1, -1, "none", "none", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.007, 1.331, -0.099, 81.100, 0.000, 90.000);
            tmpobjid = CreateDynamicObject(2985,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.005, 1.331, -0.049, -82.500, 0.000, 90.000);
            tmpobjid = CreateDynamicObject(1003,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -0.799, 0.719, 0.000, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 9583, "bigshap_sfw", "shipceiling_sfw", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 1.591, -0.005, -7.599, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 9583, "bigshap_sfw", "shipceiling_sfw", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -0.329, 0.744, 360.000, 180.000, 0.000);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 9583, "bigshap_sfw", "shipceiling_sfw", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.606, 1.233, -0.215, 0.000, 250.000, 13.400);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 9583, "bigshap_sfw", "shipceiling_sfw", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.607, 1.226, -0.196, 0.000, 110.000, -14.000);
            tmpobjid = CreateDynamicObject(1145,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 1.642, 0.019, -7.199, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(1593,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.650, 0.120, -0.300, 0.000, 90.000, 0.000);
            tmpobjid = CreateDynamicObject(1593,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.650, 0.120, -0.300, 0.000, -90.000, 0.000);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 9583, "bigshap_sfw", "shipceiling_sfw", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.465, -0.231, 0.418, 15.000, 107.699, -14.200);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 9583, "bigshap_sfw", "shipceiling_sfw", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.401, -0.227, 0.429, 15.000, 73.100, 13.699);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 14584, "ab_abbatoir01", "ab_vent1", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.030, 0.536, 0.381, 400.000, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 9583, "bigshap_sfw", "shipceiling_sfw", -13421773);
            SetDynamicObjectMaterial(tmpobjid, 1, 2917, "a51_crane", "girder2_grey_64HV", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 1.091, 0.095, 14.300, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(1116,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -1.510, -0.640, 0.000, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(19846,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 9583, "bigshap_sfw", "shipceiling_sfw", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -1.335, 0.391, 42.599, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(19601,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", -13421773);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 2.069, -0.490, 0.000, 0.000, 180.000);
        }
		else SendClientMessage(playerid,-1,"(!) Vehicle must be a banito(568)");
		return 1;
    }
    if (strcmp("/slamvan", cmdtext, true, 10) == 0)
	{
        if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
		if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 535)
		{
            new tmpobjid, carvid = GetPlayerVehicleID(playerid);
  			AddVehicleComponent(carvid, 1118);
            AddVehicleComponent(carvid, 1010);
            AddVehicleComponent(carvid, 1079);
            AddVehicleComponent(carvid, 1087);
            AddVehicleComponent(carvid, 1116);
            AddVehicleComponent(carvid, 1109);
            ChangeVehiclePaintjob(carvid, 1);

            tmpobjid = CreateDynamicObject(19917,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 1.686, -0.149, -4.899, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(2232,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 1, 16640, "a51", "sl_metalwalk", -10092544);
            SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "metpat64", -10092544);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.590, -1.699, 0.219, 270.000, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(2232,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 1, 16640, "a51", "sl_metalwalk", -10092544);
            SetDynamicObjectMaterial(tmpobjid, 2, 16640, "a51", "metpat64", -10092544);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.590, -1.699, 0.219, -90.000, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(19816,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 1, 10023, "bigwhitesfe", "clubpole_SFw", -10092544);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.130, -1.930, 0.459, 90.000, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(19816,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 1, 10023, "bigwhitesfe", "clubpole_SFw", -10092544);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.130, -1.930, 0.459, 90.000, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(2715,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterialText(tmpobjid, 0, "NOS", 100, "Ariel", 20, 1, -16777216, 0, 1);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.150, -2.000, 0.509, 90.000, 0.000, 90.000);
            tmpobjid = CreateDynamicObject(2715,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterialText(tmpobjid, 0, "NOS", 100, "Ariel", 20, 1, -16777216, 0, 1);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.110, -2.000, 0.509, 90.000, 0.000, 90.000);
            tmpobjid = CreateDynamicObject(1003,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -2.230, 0.480, 0.000, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 0.490, 0.819, 0.000, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.510, 0.490, 0.819, 0.000, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.510, 0.490, 0.819, 0.000, 0.000, 0.000);
		}
		else SendClientMessage(playerid,-1,"(!) Vehicle must be a slamvan(535)");
		return 1;
	}
    if (strcmp("/sabre", cmdtext, true, 10) == 0)
	{
        if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
		if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 475)
		{
            new tmpobjid, carvid = GetPlayerVehicleID(playerid);
  			AddVehicleComponent(carvid, 1010);
            AddVehicleComponent(carvid, 1079);
            tmpobjid = CreateDynamicObject(920,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 2917, "a51_crane", "girder2_grey_64HV", 0);
            SetDynamicObjectMaterial(tmpobjid, 1, 16322, "a51_stores", "metalic128", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 1.310, 0.090, 0.000, 0.000, 270.000);
            tmpobjid = CreateDynamicObject(1143,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", -16777216);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.040, 2.001, 0.230, -4.899, 90.000, 90.000);
            tmpobjid = CreateDynamicObject(1001,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -2.531, 0.170, 0.000, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(1113,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.943, -0.023, -0.590, 0.000, 0.000, -10.000);
            tmpobjid = CreateDynamicObject(1113,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.845, -0.041, -0.590, 0.000, 0.000, 10.000);
            tmpobjid = CreateDynamicObject(1113,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.883, 0.209, -0.590, 0.000, 0.000, 10.000);
            tmpobjid = CreateDynamicObject(1113,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.981, 0.226, -0.590, 0.000, 0.000, -10.000);
            tmpobjid = CreateDynamicObject(1113,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -1.013, 0.506, -0.590, 0.000, 0.000, -10.000);
            tmpobjid = CreateDynamicObject(1113,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.915, 0.489, -0.590, 0.000, 0.000, 10.000);
            tmpobjid = CreateDynamicObject(2715,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterialText(tmpobjid, 0, "69", 10, "Ariel", 35, 1, -16777216, 0, 1);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -0.390, 0.659, 91.199, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(1116,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 2.484, -0.406, 4.599, 0.000, 0.000);
		}
		else SendClientMessage(playerid,-1,"(!) Vehicle must be a sabre(475)");
		return 1;
	}
    if (strcmp("/linerunner", cmdtext, true, 10) == 0)
	{
        if(!isDeveloper(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "You dont have acces to here.");
		if(GetVehicleModel(GetPlayerVehicleID(playerid)) == 403)
		{
            new tmpobjid, carvid = GetPlayerVehicleID(playerid);
  			tmpobjid = CreateDynamicObject(1503,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 5150, "wiresetc_las2", "ganggraf01_LA_m", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, 5.104, -0.818, 13.899, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(1503,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 5150, "wiresetc_las2", "ganggraf01_LA_m", 0);
            SetDynamicObjectMaterial(tmpobjid, 1, 1560, "7_11_door", "cj_sheetmetal2", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.510, 4.733, -0.731, 15.000, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(1503,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 5150, "wiresetc_las2", "ganggraf01_LA_m", 0);
            SetDynamicObjectMaterial(tmpobjid, 1, 1560, "7_11_door", "cj_sheetmetal2", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.510, 4.733, -0.731, 14.999, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(1897,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -1.067, 3.937, 0.000, 270.000, 0.000, -171.399);
            tmpobjid = CreateDynamicObject(1897,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 1.067, 3.937, 0.000, -90.000, 0.000, 169.999);
            tmpobjid = CreateDynamicObject(1025,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -1.361, 0.000, 0.560, 0.000, 0.000, 180.000);
            tmpobjid = CreateDynamicObject(2993,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 1, 2047, "cj_ammo_posters", "cj_flag2", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.830, 2.212, 1.430, 0.000, 0.000, 270.000);
            tmpobjid = CreateDynamicObject(2993,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 1, 2047, "cj_ammo_posters", "cj_flag2", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.830, 2.212, 1.430, 0.000, 0.000, -90.000);
            tmpobjid = CreateDynamicObject(19843,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 14584, "ab_abbatoir01", "ab_vent1", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.410, 2.471, 0.860, 99.999, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(19843,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 14584, "ab_abbatoir01", "ab_vent1", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.410, 2.471, 0.860, 100.199, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(920,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, -1, "none", "none", -26215);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.440, 3.020, 0.760, 0.000, 0.000, 270.000);
            tmpobjid = CreateDynamicObject(19589,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 8147, "vgsselecfence", "vgsSmetalgate01", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.060, -2.611, 2.060, 180.000, 0.000, 90.000);
            tmpobjid = CreateDynamicObject(19868,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -1.191, -1.561, -1.140, 0.000, 0.000, 90.000);
            tmpobjid = CreateDynamicObject(19868,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 1.191, -1.561, -1.140, 0.000, 0.000, -90.000);
            tmpobjid = CreateDynamicObject(2985,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -3.229, -0.490, 0.000, 0.000, 270.000);
            tmpobjid = CreateDynamicObject(2395,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(tmpobjid, 0, 1560, "7_11_door", "cj_sheetmetal2", 0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 1.390, -3.849, -0.100, -90.000, 0.000, 90.000);
            tmpobjid = CreateDynamicObject(1593,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.000, -4.269, -1.120, 0.000, -90.000, 90.000);
            tmpobjid = CreateDynamicObject(1593,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 1.368, -0.390, -0.980, 0.000, 90.000, 0.000);
            tmpobjid = CreateDynamicObject(1593,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -1.368, -0.390, -0.980, 0.000, -90.000, 0.000);
            tmpobjid = CreateDynamicObject(1327,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -0.190, -2.650, 2.039, 0.000, 90.000, 0.000);
            tmpobjid = CreateDynamicObject(3015,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.650, -2.360, -0.050, 0.000, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(1042,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, -1.410, -2.890, -1.130, 0.000, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(1099,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 1.391, -2.880, -1.100, 0.000, 0.000, 0.000);
            tmpobjid = CreateDynamicObject(2673,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(tmpobjid, carvid, 0.230, -3.730, -0.030, 0.000, 0.000, 0.000);
		}
		else SendClientMessage(playerid,-1,"(!) Vehicle must be a linerunner(403)");
		return 1;
	}
	return 0;
}

public Step1(vehicleid)
{
    AddVehicleComponent(vehicleid, 1139);
    SetTimerEx("Step2",500,false,"i",vehicleid);
	return 1;
}
public Step2(vehicleid)
{
    AddVehicleComponent(vehicleid, 1031);
    AddVehicleComponent(vehicleid, 1030);
    SetTimerEx("Step3",1500,false,"i",vehicleid);
	return 1;
}
public Step3(vehicleid)
{
    AddVehicleComponent(vehicleid, 1029);
    SetTimerEx("Step4",1500,false,"i",vehicleid);
	return 1;
}
public Step4(vehicleid)
{
    AddVehicleComponent(vehicleid, 1079);
    SetTimerEx("Step5",1500,false,"i",vehicleid);
	return 1;
}
public Step5(vehicleid)
{
    AddVehicleComponent(vehicleid, 1169);
    SetTimerEx("Step6",1500,false,"i",vehicleid);
	return 1;
}
public Step6(vehicleid)
{
    AddVehicleComponent(vehicleid, 1140);
    SetTimerEx("Step7",1500,false,"i",vehicleid);
	return 1;
}
public Step7(vehicleid)
{
	AddVehicleComponent(vehicleid, 1010);
    AddVehicleComponent(vehicleid, 1087);
    isTransforming = 0;
	return 1;
}

public OnPlayerEnterVehicle(playerid, vehicleid, ispassenger)
{
	return 1;
}

public OnPlayerExitVehicle(playerid, vehicleid)
{
	if(isGhostRider[playerid] == 1)
	{
	    isGhostRider[playerid] = 0;
	    DestroyObject(ghostFire[playerid][0]);
    	DestroyObject(ghostFire[playerid][1]);
	    DestroyObject(ghostExp[playerid]);
	    RemovePlayerAttachedObject(playerid,0); RemovePlayerAttachedObject(playerid,1);
	}
	return 1;
}


public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
	return 1;
}


public OnPlayerUpdate(playerid)
{
	return 1;
}