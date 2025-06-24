/*====================[FS] Actor System v10.0==================================
_____________ When publishing, please indicate the author Oleg_Petrow ______________

  +==========+ +==========+ +==========+ +==========+    +======+  +==+      +==+     +==+
  ||        || ||                ||      ||        ||  //       \\  \  \     |  |    /  /
  ||        || ||                ||      ||        || ||         ||  \  \    |  |   /  /
  ||=========+ |+========+       ||      ||=\\======+ ||         ||   \  \   |  |  /  /
  ||           ||                ||      ||   \\      ||         ||    \  \  |  | /  /
  ||           ||                ||      ||     \\     \\       //      \  \/   \/  /
  ||           |+=========+      ||      ||       \\    +======+         \_________/

	Updates in version 1.1:
	- No need for dc_cmd and mxINI includes.

	Updates in version 2.0:
	- Added actor rotation system.
	- Fixed a major bug with deleting actors.
	- Now when deleting, all actors are updated.
	- A limit has been placed on the creation of actors (maximum number: 50).
	- Added a function to save actors. They are saved in the scriptfiles folder. File: op_actors.pwn
	- Shows skin number in "Change skin"
	
	Updates in version 3.0:
	- Added the function of changing the virtual world of the actor.
	- When creating an actor, he is given a virtual world the same as the player.
	- Now the /actor command is only available to Rcon administrator.
	- The maximum number of actors is now 100.
	- Now using the script is more convenient (I mean the dialogue)
	- Due to the point above, the number of lines and the number of dialogues have decreased.
	
	Update in version 3.1:
	- Fixed a small bug with the virtual world
	
	Update in version 4.0:
	- Now when saving, the actor's virtual world is also saved.
	- Added "move actor" function.
	- In the actor control menu you can set the actor's animation. This is a trial version so far, so only animations from the DANCING library are available.
	- When saving actors, their animations are also saved.
	
	Update in version 4.1:
	- Added 3 animation libraries.

	Update in version 4.2:
	- Added 3 more animation libraries.
	
	Update in version 5.0:
	- Now the maximum number of actors is equal to its limit in the SA-MP client (1000 actors).
	- Fixed a small bug when creating an actor in one place.
	- Now instead of the 'Space' key you need to press 'c' (by default - to crouch). The reason for this is that players run on the Space key, and it is not convenient to use.
	- You can't create an actor while sitting in a car.
	- Now the actor is created not in the distance from you, but in your place. After the actor is created - you are TPshit at a distance of a meter from the actor.
	- You can't move/rotate the actor while sitting in the car.
	- Now mxINI include is needed again (as in version 1.0, but it was useless there).
	- Now the "Save Actors" function is not for insertion into the mod.
	- Added a function for loading actors - they are loaded after saving (item above).
	- Fixed text errors.
	- Added the function to delete all actors.
	
	Update in version 5.1:
	- Fixed a major bug with commands (many server commands did not work).
	- Fixed a bug with deleting all actors (it didn't delete before).
	
	Update in version 6.0:
	- Added names to actors. Names are displayed above the actor's head (just like the player's nickname).
	- Added name change.
	- Standard names (given when creating an actor): male - Olezhka; female - Olechka.
	- Added function to change name color.
	- Standard color (when created) - white.
	- Added saving/loading colors.
	
	Update in version 6.1:
	- Now, when viewing actors, if the actors have not been created, it will say something like "Actors have not been created yet."
	- The same, but with deletion and saving.
	
	Update in version 6.2:
	- Fixed a bug with deleting an actor (his name remained above his head).
	
	Update in version 7.0:
	- Added random color selection when creating an actor (previously the first color was only white).
	- Actor names are now given from files located in scriptfiles.
	- Male skins are given male names (from the file "OP_Actors_Names_M.cfg")
	- Female skins are given female names (from the file "OP_Actors_Names_W.cfg")
	- Now, if there are no files in scriptfiles: "OP_Actors.cfg", "OP_Actors_Names_M.cfg" and "OP_Actors_Names_W.cfg", then these files will be created automatically.
	
	Update in version 8.0:
	- If some numbers (between the smallest and largest) are missing in the files with names, these numbers will be created automatically when the mod is launched.
	- Fixed a minor bug in version 7.0 (when files were not closed by the system after creation)
	- When disconnecting a script from the server (via RCON or shutting down the server), actors and their names (which are in 3D text above them) are now automatically deleted
	
	Update in version 8.1:
	- Now when viewing all actors, their names will be shown.
	
	Update in version 9.0:
	- Added change of the number of names.
	- Added 'Settings' to the 'Menu' item.
	- Added a function to show/hide the actor's name to the settings menu.
	- Added a function to display the actor's ID along with the name (in square brackets, like the player's ID) - you can enable and disable it in the settings.
	- The "Move Actor" and "Rotate Actor" items have been combined into one section.
	- In the new section "Move/Rotate actor" the function of Moving and Rotating the actor simultaneously has been added.

	Update in version 9.1:
	- Now it is much easier to configure the actor system for the server. Your mod should have about 30 empty dialogs in a row. That is, the dialog numbers should not be used.
	- I commented my code a little.
	
	Update in version 9.2:
	- Fixed all color errors.
	- Minor improvements in the name creation menu.
	
	Update in version 10.0:
	- Updated design of the 'Settings' section.
	- Made a return to the settings dialog.
	- Added notification after changing the number of names.
	- Fixed a bug with female names.
	- The function for changing the number of names has been supplemented with a division into the type of names (male, female, male and female).
	- Fixed a bug with deleting the actor's 3D text.
	- Fixed a bug where when changing the name or color of an actor, the actor's ID was removed (if the ID display was enabled).
	- Now you don't need to search for 25 free dialog IDs in a row for the script to work correctly. All windows are now shown in one dialog.
	- Added a couple of new colors.
	Regarding the code:
	- Changed names of some variables.
	- Some parts of the code have been commented.

																																																												*/

#pragma warning disable 239
#pragma warning disable 214

#include <a_samp> // Standard SA:MP include
#include <a_actor> // Include for working with actors
#include <mxINI> // Include for working with files

#define COLOR_WHITE 0xFFFFFFAA // Do not touch!
#define DACT 15194 // Change for your server. This value is a dialogue that should be free (should not be in your mod or third-party FS).

new Max_ActorID = -1; // Do not touch!
new Number_Names_Male = 10; // Do not touch!
new Number_Names_Female = 10; // Do not touch!
new bool:show_name = true; // Show actor's nickname when loading script (true - enable | false - disable)
new bool:show_id = false; // Show actor number when loading script (true - enable | false - disable)

enum aInfo // Actor array
{
	aID, // Actor ID
	aSkin, // Actor's skin ID
	Float:aPosX, // Actor's X coordinate
	Float:aPosY, // Actor's Y coordinate
	Float:aPosZ, // Z coordinate of the actor
	Float:aPosA, // Actor rotation angle coordinate (Angle)
	aVirt, // Virtual world of the actor
	bool:aSex, // Actor's gender
	aColor, // Actor's nickname color
	aName[MAX_PLAYER_NAME], // Actor name
	Text3D:Text3D // ID of the actor's 3D text
};
new ActorInfo[MAX_ACTORS][aInfo]; // Variable for working with actor arrays

forward ShowPlayerDialog_CheckForAC(playerid, dialogid, style, caption[], info[], button1[], button2[]);
public ShowPlayerDialog_CheckForAC(playerid, dialogid, style, caption[], info[], button1[], button2[])
{
	ShowPlayerDialog(playerid, DACT, style, caption, info, button1, button2);
	SetPVarInt(playerid, "DACT", dialogid - DACT);
	return 1;
}

/*-------- [ Command access list of administrators ] --------*/
new CommandAccessList[][] =
{
	{"Simon_Josh"},
	{"Cruz_Annan"}
};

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
stock CloseDialog(playerid)
{
	DeletePVar(playerid, "DACT");
	return 0;
}

#define ShowPlayerDialog ShowPlayerDialog_CheckForAC

stock GetActorPol(actor)
{
	switch(ActorInfo[actor][aSkin])
	{
		case 1..8,14..30,32..38,42..52,57..62,66..68,70..74,78..84,86,94..128,132..137,142..147,149,153..156,158..168,170,171,173..177,179..189,200,202..204,206,208..213,217,220..223,227..230,234..236,239..242,247..250,252..255,258..262,264..297,299..305,310,311: return ActorInfo[actor][aSex] = false;
		case 9..13,31,39..41,53..56,63..65,69,75.77,85,87..93,129..131,138..141,148,150..152,157,169,172,178,190..199,201,205,207,214..216,218,219,224..226,231..233,237,238,243..246,251,256,257,263,298,306..309: return ActorInfo[actor][aSex] = true;
	}
	return false;
}
public OnFilterScriptInit() // Load the script
{
	print("+----------------------------------------------------+");
	print("| Actor System | Version: 10.0 |");
	print("|____________________________________________________|");
	
	new opf = ini_openFile("OP_Actors_Names_M.cfg");
	if(opf < 0)
	{
	    new opfc = ini_createFile("OP_Actors_Names_M.cfg");
	    ini_setInteger(opfc, "MAXMN", 10);
		for(new i; i<Number_Names_Male; i++)
		{
		    new string[3];
		    format(string, sizeof(string), "%d", i);
		    ini_setString(opfc, string, "");
		}
		ini_closeFile(opfc);
		print("[OP_Actors] File \"OP_Actors_Names_M.cfg\" was not found.");
		print("[OP_Actors] The file \"OP_Actors_Names_M.cfg\" was created by the system.");
	}
	else
	{
		ini_getInteger(opf, "MAXMN", Number_Names_Male);
		if(Number_Names_Male < 10) Number_Names_Male = 10, ini_setInteger(opf, "MAXMN", 10);
		for(new i; i<Number_Names_Male; i++)
		{
		    new string[4], p[MAX_PLAYER_NAME];
		    format(string, sizeof(string), "%d", i);
		    ini_getString(opf, string, p);
	    	if(!strlen(p)) ini_setString(opf, string, "");
		}
		print("[OP_Actors] File \"OP_Actors_Names_M.cfg\" loaded successfully.");
	}
	ini_closeFile(opf);
	opf = ini_openFile("OP_Actors_Names_W.cfg");
	if(opf < 0)
	{
	    new opfc = ini_createFile("OP_Actors_Names_W.cfg");
	    ini_setInteger(opfc, "MAXWN", 10);
		for(new i; i<Number_Names_Female; i++)
		{
		    new string[3];
		    format(string, sizeof(string), "%d", i);
		    ini_setString(opfc, string, "");
		}
		ini_closeFile(opfc);
		print("[OP_Actors] File \"OP_Actors_Names_W.cfg\" was not found.");
		print("[OP_Actors] The file \"OP_Actors_Names_W.cfg\" was created by the system.");
	}
	else
	{
		ini_getInteger(opf, "MAXWN", Number_Names_Female);
		if(Number_Names_Female < 10) Number_Names_Female = 10, ini_setInteger(opf, "MAXWN", 10);
		for(new i; i<Number_Names_Female; i++)
		{
		    new string[4], p[MAX_PLAYER_NAME];
		    format(string, sizeof(string), "%d", i);
		    ini_getString(opf, string, p);
	    	if(!strlen(p)) ini_setString(opf, string, "");
		}
		print("[OP_Actors] File \"OP_Actors_Names_W.cfg\" loaded successfully.");
	}
	ini_closeFile(opf);
	LoadActors();
	return 1;
}
public OnFilterScriptExit() // Exit the script
{
	for(new i; i <= Max_ActorID; i++)
	{
		DestroyActor(i);
		if(show_name == true) Delete3DTextLabel(ActorInfo[i][Text3D]);
	}
	for(new i; i < GetMaxPlayers(); i++)
	{
		DeletePVar(i, "DACT");
		DeletePVar(i, "DACT+21");
	}
	return 1;
}
stock LoadActors() // Load actors
{
	new iniFile = ini_openFile("OP_Actors.cfg");
	if(iniFile < 0)
	{
		new timeFile = ini_createFile("OP_Actors.cfg");
		new string[7];
		format(string, sizeof(string), "MAXACT");
		ini_setInteger(timeFile, string, Max_ActorID);
		ini_closeFile(timeFile);
		print("[OP_Actors] File \"OP_Actors.cfg\" was not found.");
		print("[OP_Actors] The file \"OP_Actors.cfg\" was created by the system.");
		return 1;
	}
	ini_getInteger(iniFile, "MAXACT",Max_ActorID);
	for(new i = 0; i <= Max_ActorID; i++)
	{
	    new string[50];
	    format(string, sizeof(string), "[%d] aID", i);
		ini_getInteger(iniFile, string, ActorInfo[i][aID]);
	    format(string, sizeof(string), "[%d] aSkin", i);
		ini_getInteger(iniFile, string, ActorInfo[i][aSkin]);
	    format(string, sizeof(string), "[%d] aVirt", i);
		ini_getInteger(iniFile, string, ActorInfo[i][aVirt]);
	    format(string, sizeof(string), "[%d] aPosX", i);
		ini_getFloat(iniFile, string, ActorInfo[i][aPosX]);
	    format(string, sizeof(string), "[%d] aPosY", i);
		ini_getFloat(iniFile, string, ActorInfo[i][aPosY]);
	    format(string, sizeof(string), "[%d] aPosZ", i);
		ini_getFloat(iniFile, string, ActorInfo[i][aPosZ]);
	    format(string, sizeof(string), "[%d] aPosA", i);
		ini_getFloat(iniFile, string, ActorInfo[i][aPosA]);
	    format(string, sizeof(string), "[%d] aColor", i);
		ini_getInteger(iniFile, string, ActorInfo[i][aColor]);
		format(string, sizeof(string), "[%d] aName", i);
		new nameact[MAX_PLAYER_NAME];
		ini_getString(iniFile, string,nameact);
		format(ActorInfo[i][aName], MAX_PLAYER_NAME, "%s", nameact);
		CreateActor(ActorInfo[i][aSkin], ActorInfo[i][aPosX], ActorInfo[i][aPosY], ActorInfo[i][aPosZ], ActorInfo[i][aPosA]);
		SetActorVirtualWorld(i, ActorInfo[i][aVirt]);
		LoadActorAnim(i);
		if(show_name == true)
		{
			if(show_id == false) ActorInfo[i][Text3D] = Create3DTextLabel(ActorInfo[i][aName], SetActorColor(i,true), ActorInfo[i][aPosX], ActorInfo[i][aPosY], ActorInfo[i][aPosZ]+1.1, 15.0, ActorInfo[i][aVirt], 1);
			else
			{
				new str[MAX_PLAYER_NAME+8];
				format(str, sizeof(str), "%s [%d]", ActorInfo[i][aName], i);
				ActorInfo[i][Text3D] = Create3DTextLabel(str, SetActorColor(i,true), ActorInfo[i][aPosX], ActorInfo[i][aPosY], ActorInfo[i][aPosZ]+1.1, 15.0, ActorInfo[i][aVirt], 1);
			}
		}
	}
	printf("%d actors loaded!",Max_ActorID+1);
	ini_closeFile(iniFile);
	return 1;
}
stock SaveActors() // Save actors
{
	new iniFile = ini_openFile("OP_Actors.cfg");
	ini_setInteger(iniFile, "MAXACT", Max_ActorID);
	for(new i = 0; i <= Max_ActorID; i++)
	{
	    new string[50];
	    format(string, sizeof(string), "[%d] aID", i);
		ini_setInteger(iniFile, string, ActorInfo[i][aID]);
	    format(string, sizeof(string), "[%d] aSkin", i);
		ini_setInteger(iniFile, string, ActorInfo[i][aSkin]);
	    format(string, sizeof(string), "[%d] aVirt", i);
		ini_setInteger(iniFile, string, ActorInfo[i][aVirt]);
	    format(string, sizeof(string), "[%d] aPosX", i);
		ini_setFloat(iniFile, string, ActorInfo[i][aPosX]);
	    format(string, sizeof(string), "[%d] aPosY", i);
		ini_setFloat(iniFile, string, ActorInfo[i][aPosY]);
	    format(string, sizeof(string), "[%d] aPosZ", i);
		ini_setFloat(iniFile, string, ActorInfo[i][aPosZ]);
	    format(string, sizeof(string), "[%d] aPosA", i);
		ini_setFloat(iniFile, string, ActorInfo[i][aPosA]);
	    format(string, sizeof(string), "[%d] aName", i);
		ini_setString(iniFile, string, ActorInfo[i][aName]);
	    format(string, sizeof(string), "[%d] aColor", i);
		ini_setInteger(iniFile, string, ActorInfo[i][aColor]);
	}
	print("All actors were saved successfully!");
	ini_closeFile(iniFile);
	return 1;
}
stock SetActorColor(actor, bool:type)
{
	new color;
	switch(type)
	{
	    case true:
	    {
			switch(ActorInfo[actor][aColor])
			{
			    case 0: color = 0xFFFFFFFF;
				case 1: color = 0x0000FFFF;
				case 2: color = 0x000000FF;
				case 3: color = 0xFF0000FF;
				case 4: color = 0xFFFF00FF;
				case 5: color = 0x00FF00FF;
				case 6: color = 0x000066FF;
				case 7: color = 0xFF66FFFF;
				case 8: color = 0x009900FF;
				case 9: color = 0x00FFFFFF;
				case 10: color = 0xFF8C00FF;
				case 11: color = 0x006400FF;
				default: color = 0xFFFFFFFF;
			}
			return color;
		}
		case false:
		{
		    new rand = random(10);
			ActorInfo[actor][aColor] = rand;
		    switch(rand)
		    {
			    case 0: color = 0xFFFFFFFF;
				case 1: color = 0x0000FFFF;
				case 2: color = 0x000000FF;
				case 3: color = 0xFF0000FF;
				case 4: color = 0xFFFF00FF;
				case 5: color = 0x00FF00FF;
				case 6: color = 0x000066FF;
				case 7: color = 0xFF66FFFF;
				case 8: color = 0x009900FF;
				case 9: color = 0x00FFFFFF;
				case 10: color = 0xFF8C00FF;
				case 11: color = 0x006400FF;
				default: color = 0xFFFFFFFF;
		    }
			return color;
		}
	}
	return false;
}
stock GetName(actor)
{
	new string[64], rname = random(10);
	switch(ActorInfo[actor][aSex])
	{
	    case false:
	    {
			new OPAct = ini_openFile("OP_Actors_Names_M.cfg"), nameact[MAX_PLAYER_NAME];
			format(string, sizeof(string), "%d", rname);
			ini_getString(OPAct, string, nameact);
			format(ActorInfo[actor][aName], MAX_PLAYER_NAME, "%s", nameact);
			ini_closeFile(OPAct);
			if(!strlen(ActorInfo[actor][aName])) format(ActorInfo[actor][aName], 7, "Olezhka");
	    }
	    case true:
		{
			new OPAct = ini_openFile("OP_Actors_Names_W.cfg"), nameact[MAX_PLAYER_NAME];
			format(string, sizeof(string), "%d", rname);
			ini_getString(OPAct, string, nameact);
			format(ActorInfo[actor][aName], MAX_PLAYER_NAME, "%s", nameact);
			ini_closeFile(OPAct);
			if(!strlen(ActorInfo[actor][aName])) format(ActorInfo[actor][aName], 7, "Subject");
		}
	}
	if(show_name == true)
	{
		if(show_id == false) ActorInfo[actor][Text3D] = Create3DTextLabel(ActorInfo[actor][aName], SetActorColor(actor,false), ActorInfo[actor][aPosX], ActorInfo[actor][aPosY], ActorInfo[actor][aPosZ]+1.1, 15.0, ActorInfo[actor][aVirt], 1);
		else
		{
			new str[MAX_PLAYER_NAME+8];
			format(str, sizeof(str), "%s [%d]", ActorInfo[actor][aName], actor);
			ActorInfo[actor][Text3D] = Create3DTextLabel(str, SetActorColor(actor,false), ActorInfo[actor][aPosX], ActorInfo[actor][aPosY], ActorInfo[actor][aPosZ]+1.1, 15.0, ActorInfo[actor][aVirt], 1);
		}
	}
	return 1;
}

stock Settings(playerid)
{
	new string[250];
	format(string, sizeof string, "List of random names\t\nChanging the number of names\t{81DAF5}М{FFFFFF} = %d | {81DAF5}F{FFFFFF} = %d\nActor names\t%s\nActor numbers(IDs)\t%s", Number_Names_Male, Number_Names_Female, (show_name == true) ? ("{01DF01}Enabled{FFFFFF}") : ("{FE2E2E}Disabled{FFFFFF}"), (show_id == true) ? ("{01DF01}Enabled{FFFFFF}") : ("{FE2E2E}Disabled{FFFFFF}"));
    ShowPlayerDialog (playerid, DACT+22, DIALOG_STYLE_TABLIST, "Settings", string,"Next","Back");
	return 1;
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	if(dialogid != DACT) return 0;
    switch(GetPVarInt(playerid, "DACT"))
    {
        case 0:
        {
	        if(!response) return CloseDialog(playerid);
			switch(listitem)
			{
				case 0:
				{
				    if(IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You can't create an actor while sitting in a vehicle!");
					ShowPlayerDialog (playerid, DACT+1, DIALOG_STYLE_INPUT, "Create an actor", "Enter the skin number that the actor will have!", "Next", "Back");
				}
				case 1:
				{
        			if(Max_ActorID < 0) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Actors not created yet!");
					new string[32], stringer[2000];
				    for(new i = 0; i <= Max_ActorID; i++)
				    {
					    format(string, sizeof(string), "%s[%d]\n", ActorInfo[i][aName], i);
					    strcat(stringer, string);
				    }
					ShowPlayerDialog (playerid, DACT+26, DIALOG_STYLE_LIST, "Select an actor", stringer, "Next", "Previous");
				}
				case 2:
				{
				    if(Max_ActorID < 0) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] No actors were created!");
				    for(new i = 0; i <= Max_ActorID; i++)
				    {
				        DestroyActor(i);
						if(show_name == true) Delete3DTextLabel(ActorInfo[i][Text3D]);
				    }
				    Max_ActorID = -1;
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] All actors removed!");
				}
				case 3:
				{
				    if(Max_ActorID < 0) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Actors not created yet!");
				    SaveActors();
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] All actors saved. The next time you launch the mod together with the script, the actors will be loaded.");
				}
				case 4: Settings(playerid);
			}
		}
	    case 1:
		{
	        if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
	        if(Max_ActorID >= 999) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You already have the maximum number of actors!");
			if(!strlen(inputtext)) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Invalid skin number!");
			if(strval(inputtext) < 1 || strval(inputtext) > 311) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Invalid skin number!");
			new Float: pX, Float: pY, Float: pZ, Float: pA, Float: pXx, Float: pYy, Float: pZz;
			GetPlayerPos(playerid, pX, pY, pZ);
			for(new i = 0; i <= Max_ActorID; i++)
			{
				GetActorPos(i, pXx, pYy, pZz);
				if(pX == pXx && pY == pYy) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Actor already exists at this location!");
			}
			GetPlayerFacingAngle(playerid, pA);
			new string[160];
			Max_ActorID = CreateActor(strval(inputtext), pX, pY, pZ, pA);
			ActorInfo[Max_ActorID][aID] = Max_ActorID;
			ActorInfo[Max_ActorID][aSkin] = strval(inputtext);
			ActorInfo[Max_ActorID][aVirt] = GetPlayerVirtualWorld(playerid);
			ActorInfo[Max_ActorID][aPosX] = pX;
			ActorInfo[Max_ActorID][aPosY] = pY;
			ActorInfo[Max_ActorID][aPosZ] = pZ;
			ActorInfo[Max_ActorID][aPosA] = pA;
			SetActorVirtualWorld(Max_ActorID, ActorInfo[Max_ActorID][aVirt]);
			LoadActorAnim(Max_ActorID);
			SetPlayerPos(playerid, pX, pY+1, pZ);
			GetActorPol(Max_ActorID);
			GetName(Max_ActorID);
			SendClientMessage(playerid, 0x00FFFFFF, "You have created an actor.");
			format(string, 160, "{00FFFF}Number: {FFFFFF}%d{FF0000} | {00FFFF}Name: {FFFFFF}%s{FF0000} | {00FFFF}Virtual world: {FFFFFF}%d", Max_ActorID, ActorInfo[Max_ActorID][aName], ActorInfo[Max_ActorID][aVirt]);
			SendClientMessage(playerid, COLOR_WHITE, string);
	    }
		case 2:
		{
		    if(!response) return CloseDialog(playerid);
			new i = GetPVarInt(playerid, "actor");
		    switch(listitem)
		    {
		        case 0:
				{
				    if(GetPlayerState(playerid) != PLAYER_STATE_DRIVER) return SetPlayerPos(playerid, ActorInfo[i][aPosX], ActorInfo[i][aPosY]+2, ActorInfo[i][aPosZ]);
					SetVehiclePos(GetPlayerVehicleID(playerid), ActorInfo[i][aPosX], ActorInfo[i][aPosY]+3, ActorInfo[i][aPosZ]);
				}
				case 1: ShowPlayerDialog (playerid, DACT+3, DIALOG_STYLE_INPUT, "Change actor skin", "Enter skin number", "Change", "Back");
				case 2:
				{
	                DestroyActor(i);
					if(show_name == true) Delete3DTextLabel(ActorInfo[i][Text3D]);
				    for(new o = 0; o <= Max_ActorID; o++)
				    {
				        if(o <= i) continue;
						DestroyActor(o);
						ActorInfo[o-1][aID] = CreateActor(ActorInfo[o][aSkin], ActorInfo[o][aPosX], ActorInfo[o][aPosY], ActorInfo[o][aPosZ], ActorInfo[o][aPosA]);
						ActorInfo[o-1][aSkin] = ActorInfo[o][aSkin];
						ActorInfo[o-1][aVirt] = ActorInfo[o][aVirt];
						ActorInfo[o-1][aPosX] = ActorInfo[o][aPosX];
						ActorInfo[o-1][aPosY] = ActorInfo[o][aPosY];
						ActorInfo[o-1][aPosZ] = ActorInfo[o][aPosZ];
						ActorInfo[o-1][aPosA] = ActorInfo[o][aPosA];
						ActorInfo[o-1][aColor] = ActorInfo[o][aColor];
						format(ActorInfo[o-1][aName], MAX_PLAYER_NAME, ActorInfo[o][aName]);
						SetActorVirtualWorld(ActorInfo[o-1][aID], ActorInfo[o-1][aVirt]);
						if(show_name == true)
						{
							Delete3DTextLabel(ActorInfo[o][Text3D]);
							if(show_id == false) ActorInfo[o-1][Text3D] = Create3DTextLabel(ActorInfo[o-1][aName], SetActorColor(o-1,true), ActorInfo[o-1][aPosX], ActorInfo[o-1][aPosY], ActorInfo[o-1][aPosZ]+1.1, 15.0, ActorInfo[o-1][aVirt], 1);
							else
							{
								new str[MAX_PLAYER_NAME+8];
								format(str, sizeof(str), "%s [%d]", ActorInfo[o-1][aName], o-1);
								ActorInfo[o-1][Text3D] = Create3DTextLabel(str, SetActorColor(o-1,true), ActorInfo[o-1][aPosX], ActorInfo[o-1][aPosY], ActorInfo[o-1][aPosZ]+1.1, 15.0, ActorInfo[o-1][aVirt], 1);
							}
						}
						LoadActorAnim(o-1);
				    }
				    Max_ActorID --;
	        		SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have successfully deleted the actor. All actors have been updated!");
				}
				case 3: ShowPlayerDialog (playerid, DACT+25, DIALOG_STYLE_LIST, "Rotate/Move Actor", "Rotate Actor\nMove Actor\nRotate and Move Actor", "Select", "Back");
				case 4: ShowPlayerDialog (playerid, DACT+4, DIALOG_STYLE_INPUT, "Changing actor's virtual world", "Enter actor's virtual world \n\nvirtual world cannot be less than 0 and greater than 1000.", "Next", "Previous");
				case 5: ShowPlayerDialog (playerid, DACT+5, DIALOG_STYLE_LIST, "Animations","Clear animation\nDANCING\nBAR\nBEACH\nBOMBER\nBUDDY\nCAMERA\nped","Next","Previous");
				case 6:
				{
				    if(show_name == false) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have disabled showing names!");
					ShowPlayerDialog(playerid, DACT+13, DIALOG_STYLE_INPUT, "Change actor name", "Enter new name", "Next", "Cancel");
				}
				case 7:
				{
				    if(show_name == false) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have disabled showing names!");
					ShowPlayerDialog (playerid, DACT+14, DIALOG_STYLE_LIST, "Actor name color","{FFFFFF}White\n{0000FF}Blue\n{000000}Black\n{FF0000}Red\n{FFFF00}Yellow\n{00FF00}Bright green\n{000066}Dark blue\n{FF66FF}Pink\n{008000}Green\n{00FFFF}Light blue\n{FF8C00}Orange\n{006400}Dark green","Next","Cancel");
				}
		 	}
		}
	    case 3:
	    {
	        if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			if(!strlen(inputtext) || strval(inputtext) < 1 || strval(inputtext) > 311) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Invalid skin number!");
			new i = GetPVarInt(playerid, "actor"), string[100];
			DestroyActor(i);
			CreateActor(strval(inputtext), ActorInfo[i][aPosX], ActorInfo[i][aPosY], ActorInfo[i][aPosZ], ActorInfo[i][aPosA]);
			SetActorVirtualWorld(i, ActorInfo[i][aVirt]);
			ActorInfo[i][aSkin] = strval(inputtext);
			LoadActorAnim(i);
			format(string, sizeof(string), "[{0000FF}OP_Actor{FFFFFF}] New actor skin number {00FF00}%d{FFFFFF}: {FF0000}%d",i, ActorInfo[i][aSkin]);
			SendClientMessage(playerid, COLOR_WHITE, string);
	    }
		case 4:
		{
			if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			if(!strlen(inputtext) || strval(inputtext) < 0 || strval(inputtext) > 1000) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Invalid virtual world number!");
			new i = GetPVarInt(playerid, "actor"), string[100];
			SetActorVirtualWorld(i, strval(inputtext));
			ActorInfo[i][aVirt] = strval(inputtext);
			if(show_name == true)
			{
				Delete3DTextLabel(ActorInfo[i][Text3D]);
				if(show_id == false) ActorInfo[i][Text3D] = Create3DTextLabel(ActorInfo[i][aName], SetActorColor(i,true), ActorInfo[i][aPosX], ActorInfo[i][aPosY], ActorInfo[i][aPosZ]+1.1, 15.0, ActorInfo[i][aVirt], 1);
				else
				{
					new str[MAX_PLAYER_NAME+8];
					format(str, sizeof(str), "%s [%d]", ActorInfo[i][aName], i);
					ActorInfo[i][Text3D] = Create3DTextLabel(str, SetActorColor(i,true), ActorInfo[i][aPosX], ActorInfo[i][aPosY], ActorInfo[i][aPosZ]+1.1, 15.0, ActorInfo[i][aVirt], 1);
				}
			}
			format(string, sizeof(string), "[{0000FF}OP_Actor{FFFFFF}] New virtual world of actor number {00FF00}%d{FFFFFF}: {FF0000}%d",i, ActorInfo[i][aVirt]);
			SendClientMessage(playerid, COLOR_WHITE, string);
			LoadActorAnim(i);
		}
		case 5:
		{
			if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			new i = GetPVarInt(playerid, "actor");
			switch(listitem)
			{
			    case 0: ClearActorAnimations(i);
			    case 1: ShowPlayerDialog (playerid, DACT+6, DIALOG_STYLE_LIST, "Select animation | {FF0000}DANCING","bd_clap\nbd_clap1\ndance_loops\nDAN_Down_A\nDAN_Left_A\nDAN_Loop_A\nDA N_Right_A\nDAN_Up_A\ndnce_M_a\ndnce_M_b\ndnce_M_c\ndnce_M_d\ndnce_M_e","Forward","Back");
				case 2: ShowPlayerDialog (playerid, DACT+7, DIALOG_STYLE_LIST, "Select animation | {FF0000}BAR","Barcustom_loop\nBARman_idle\nBarserve_bottle\nBarserve_give\nBarserve_glass\nBarserve_loop\ndnk_stndF_loop\ndnk_stndM_loop","Next","Previous");
				case 3: ShowPlayerDialog (playerid, DACT+8, DIALOG_STYLE_LIST, "Select animation | {FF0000}BEACH","bather\nLay_Bac_Loop\nParkSit_M_loop\nParkSit_W_loop\nSitnWait_loop_W","Next","Previous");
				case 4: ShowPlayerDialog (playerid, DACT+9, DIALOG_STYLE_LIST, "Select animation | {FF0000}BOMBER","BOM_Plant\nBOM_Plant_Loop","Next","Previous");
				case 5: ShowPlayerDialog (playerid, DACT+10, DIALOG_STYLE_LIST, "Select animation | {FF0000}BUDDY", "buddy_crouchfire\nbuddy_crouchreload\nbuddy_fire","Next","Previous");
				case 6: ShowPlayerDialog(playerid, DACT+11, DIALOG_STYLE_LIST, "ShowPlayerDialog|{FF0000}CAMERA", "camcrch_cmon\ncamcrch_idleloop\ncamcrch_stay\ncamcrch_to_camstnd\ncamstnd_cmon\ncamstnd_idleloop\ncamstnd_lkabt","default","default");
				case 7: ShowPlayerDialog (playerid, DACT+12, DIALOG_STYLE_LIST, "Выберите анимацию | {FF0000}ped", "WALK_armed\nWALK_civi\nWALK_csaw\nWalk_DoorPartial\nWALK_drunk\nWALK_fat\nWALK_fatold\nWALK_gang1\nWALK_gang2\nWALK_old\nWALK_player\nWALK_rocket\nWALK_shuffle\nWALK_start\nWALK_start_armed\nWALK_start_csaw\nWALK_start_rocket\nWalk_Wuzi\nWEAPON_crouch\nXPRESSscratch\nsprint_civi\nsprint_panic\nSprint_Wuzi","Далее","Назад");
			}
		}
		case 6:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			new i = GetPVarInt(playerid, "actor");
		    switch(listitem)
		    {
		        case 0: ApplyActorAnimation(i, "DANCING", "bd_clap", 4.1, 1, 0, 0, 0, 0);
		        case 1: ApplyActorAnimation(i, "DANCING", "bd_clap1", 4.1, 1, 0, 0, 0, 0); 
		        case 2: ApplyActorAnimation(i, "DANCING", "dance_loop", 4.1, 1, 0, 0, 0, 0); 
		        case 3: ApplyActorAnimation(i, "DANCING", "DAN_Down_A", 4.1, 1, 0, 0, 0, 0);
		        case 4: ApplyActorAnimation(i, "DANCING", "DAN_Left_A", 4.1, 1, 0, 0, 0, 0);
		        case 5: ApplyActorAnimation(i, "DANCING", "DAN_Loop_A", 4.1, 1, 0, 0, 0, 0);
		        case 6: ApplyActorAnimation(i, "DANCING", "DAN_Right_A", 4.1, 1, 0, 0, 0, 0); 
		        case 7: ApplyActorAnimation(i, "DANCING", "DAN_Up_A", 4.1, 1, 0, 0, 0, 0);
		        case 8: ApplyActorAnimation(i, "DANCING", "dnce_M_a", 4.1, 1, 0, 0, 0, 0); 
		        case 9: ApplyActorAnimation(i, "DANCING", "dnce_M_b", 4.1, 1, 0, 0, 0, 0);
		        case 10: ApplyActorAnimation(i, "DANCING", "dnce_M_c", 4.1, 1, 0, 0, 0, 0);
		        case 11: ApplyActorAnimation(i, "DANCING", "dnce_M_d", 4.1, 1, 0, 0, 0, 0); 
		        case 12: ApplyActorAnimation(i, "DANCING", "dnce_M_e", 4.1, 1, 0, 0, 0, 0);
		    }
		}
		case 7:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			new i = GetPVarInt(playerid, "actor");
			switch(listitem)
			{
			    case 0: ApplyActorAnimation(i, "BAR", "Barcustom_loop", 4.1, 1, 0, 0, 0, 0); 
			    case 1: ApplyActorAnimation(i, "BAR", "BARman_idle", 4.1, 1, 0, 0, 0, 0); 
			    case 2: ApplyActorAnimation(i, "BAR", "Barserve_bottle", 4.1, 1, 0, 0, 0, 0); 
			    case 3: ApplyActorAnimation(i, "BAR", "Barserve_give", 4.1, 1, 0, 0, 0, 0); 
			    case 4: ApplyActorAnimation(i, "BAR", "Barserve_glass", 4.1, 1, 0, 0, 0, 0); 
			    case 5: ApplyActorAnimation(i, "BAR", "Barserve_loop", 4.1, 1, 0, 0, 0, 0);
			    case 6: ApplyActorAnimation(i, "BAR", "dnk_stndF_loop", 4.1, 1, 0, 0, 0, 0); 
			    case 7: ApplyActorAnimation(i, "BAR", "dnk_stndM_loop", 4.1, 1, 0, 0, 0, 0);
			}
		}
		case 8:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			new i = GetPVarInt(playerid, "actor");
		    switch(listitem)
		    {
		        case 0: ApplyActorAnimation(i, "BEACH", "bather", 4.1, 1, 0, 0, 0, 0); 
		        case 1: ApplyActorAnimation(i, "BEACH", "Lay_Bac_Loop", 4.1, 1, 0, 0, 0, 0);
		        case 2: ApplyActorAnimation(i, "BEACH", "ParkSit_M_loop", 4.1, 1, 0, 0, 0, 0); 
		        case 3: ApplyActorAnimation(i, "BEACH", "ParkSit_W_loop", 4.1, 1, 0, 0, 0, 0);
		        case 4: ApplyActorAnimation(i, "BEACH", "SitnWait_loop_W", 4.1, 1, 0, 0, 0, 0);
			}
		}
		case 9:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
		    new i = GetPVarInt(playerid, "actor");
		    switch(listitem)
		    {
		        case 0: ApplyActorAnimation(i, "BOMBER", "BOM_Plant", 4.1, 1, 0, 0, 0, 0);
		        case 1: ApplyActorAnimation(i, "BOMBER", "BOM_Plant_Loop", 4.1, 1, 0, 0, 0, 0); 
		    }
		}
		case 10:
		{
			if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			new i = GetPVarInt(playerid, "actor");
			switch(listitem)
			{
			    case 0: ApplyActorAnimation(i, "BUDDY", "buddy_crouchfire", 4.1, 1, 0, 0, 0, 0);
			    case 1: ApplyActorAnimation(i, "BUDDY", "buddy_crouchreload", 4.1, 1, 0, 0, 0, 0); 
			    case 2: ApplyActorAnimation(i, "BUDDY", "buddy_fire", 4.1, 1, 0, 0, 0, 0);
			}
		}
		case 11:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			new i = GetPVarInt(playerid, "actor");
		    switch(listitem)
		    {
		        case 0: ApplyActorAnimation(i, "CAMERA", "camcrch_cmon", 4.1, 1, 0, 0, 0, 0); 
		        case 1: ApplyActorAnimation(i, "CAMERA", "camcrch_idleloop", 4.1, 1, 0, 0, 0, 0); 
		        case 2: ApplyActorAnimation(i, "CAMERA", "camcrch_stay", 4.1, 1, 0, 0, 0, 0);
		        case 3: ApplyActorAnimation(i, "CAMERA", "camcrch_to_camstnd", 4.1, 1, 0, 0, 0, 0);
		        case 4: ApplyActorAnimation(i, "CAMERA", "camstnd_cmon", 4.1, 1, 0, 0, 0, 0);
		        case 5: ApplyActorAnimation(i, "CAMERA", "camstnd_idleloop", 4.1, 1, 0, 0, 0, 0);
		        case 6: ApplyActorAnimation(i, "CAMERA", "camstnd_lkabt", 4.1, 1, 0, 0, 0, 0); 
		        case 7: ApplyActorAnimation(i, "CAMERA", "camstnd_to_camcrch", 4.1, 1, 0, 0, 0, 0);
	     	}
		}
		case 12:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			new i = GetPVarInt(playerid, "actor");
		    switch(listitem)
		    {
		        case 0: ApplyActorAnimation(i, "ped", "WALK_armed", 4.1, 0, 0, 0, 0, 0);
		        case 1: ApplyActorAnimation(i, "ped", "WALK_civi", 4.1, 0, 0, 0, 0, 0); 
		        case 2: ApplyActorAnimation(i, "ped", "WALK_csaw", 4.1, 0, 0, 0, 0, 0);
		        case 3: ApplyActorAnimation(i, "ped", "Walk_DoorPartial", 4.1, 0, 0, 0, 0, 0); 
		        case 4: ApplyActorAnimation(i, "ped", "WALK_drunk", 4.1, 0, 0, 0, 0, 0); 
		        case 5: ApplyActorAnimation(i, "ped", "WALK_fat", 4.1, 0, 0, 0, 0, 0);
		        case 6: ApplyActorAnimation(i, "ped", "WALK_fatold", 4.1, 0, 0, 0, 0, 0);
		        case 7: ApplyActorAnimation(i, "ped", "WALK_gang1", 4.1, 0, 0, 0, 0, 0);
		        case 8: ApplyActorAnimation(i, "ped", "WALK_gang2", 4.1, 0, 0, 0, 0, 0);
		        case 9: ApplyActorAnimation(i, "ped", "WALK_old", 4.1, 0, 0, 0, 0, 0);
		        case 10: ApplyActorAnimation(i, "ped", "WALK_player", 4.1, 0, 0, 0, 0, 0);
		        case 11: ApplyActorAnimation(i, "ped", "WALK_rocket", 4.1, 0, 0, 0, 0, 0);
		        case 12: ApplyActorAnimation(i, "ped", "WALK_shuffle", 4.1, 0, 0, 0, 0, 0); 
		        case 13: ApplyActorAnimation(i, "ped", "WALK_start", 4.1, 0, 0, 0, 0, 0); 
		        case 14: ApplyActorAnimation(i, "ped", "WALK_start_armed", 4.1, 0, 0, 0, 0, 0);
		        case 15: ApplyActorAnimation(i, "ped", "WALK_start_csaw", 4.1, 0, 0, 0, 0, 0);
		        case 16: ApplyActorAnimation(i, "ped", "WALK_start_rocket", 4.1, 0, 0, 0, 0, 0); 
		        case 17: ApplyActorAnimation(i, "ped", "Walk_Wuzi", 4.1, 0, 0, 0, 0, 0); 
		        case 18: ApplyActorAnimation(i, "ped", "WEAPON_crouch", 4.1, 0, 0, 0, 0, 0);
		        case 19: ApplyActorAnimation(i, "ped", "XPRESSscratch", 4.1, 0, 0, 0, 0, 0); 
		        case 20: ApplyActorAnimation(i, "ped", "sprint_civi", 4.1, 0, 0, 0, 0, 0);
		        case 21: ApplyActorAnimation(i, "ped", "sprint_panic", 4.1, 0, 0, 0, 0, 0); 
		        case 22: ApplyActorAnimation(i, "ped", "Sprint_Wuzi", 4.1, 0, 0, 0, 0, 0);
	     	}
		}
		case 13:
		{
			if(!response) return CloseDialog(playerid);
		    if(!strlen(inputtext)) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have not entered anything!");
		    new actor = GetPVarInt(playerid, "actor"), Float:axX, Float:ayY, Float:azZ, string[100];
		    GetActorPos ( actor , axX , ayY , azZ ) ;
			if(show_name == true)
			{
				if(show_id == false) Update3DTextLabelText(ActorInfo[actor][Text3D], SetActorColor(actor,true), inputtext);
				else
				{
					new str[MAX_PLAYER_NAME+8];
					format(str, sizeof(str), "%s [%d]", inputtext, actor);
					Update3DTextLabelText(ActorInfo[actor][Text3D], SetActorColor(actor,true), str);
				}
			}
			format(string, sizeof(string), "[{0000FF}OP_Actor{FFFFFF}] You have changed the actor's name. New name: %s.", inputtext);
			SendClientMessage(playerid, COLOR_WHITE, string);
			format(ActorInfo[actor][aName], MAX_PLAYER_NAME, inputtext);
		}
		case 14:
		{
			if(!response) return CloseDialog(playerid);
			new actor = GetPVarInt(playerid, "actor"), string[100];
			switch(listitem)
			{
			    case 0: ActorInfo[actor][aColor] = 0, format(string, sizeof(string), "You have selected white name color for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 1: ActorInfo[actor][aColor] = 1, format(string, sizeof(string), "You have chosen {0000FF}blue color{FFFFFF} for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 2: ActorInfo[actor][aColor] = 2, format(string, sizeof(string), "You have chosen {000000}black color{FFFFFF} for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 3: ActorInfo[actor][aColor] = 3, format(string, sizeof(string), "You have chosen {FF0000}red color{FFFFFF} for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 4: ActorInfo[actor][aColor] = 4, format(string, sizeof(string), "You have chosen {FFFF00}yellow color{FFFFFF} for name of actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 5: ActorInfo[actor][aColor] = 5, format(string, sizeof(string), "You have chosen {00FF00}bright green color{FFFFFF} for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 6: ActorInfo[actor][aColor] = 6, format(string, sizeof(string), "You have chosen {000066}dark blue color{FFFFFF} for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 7: ActorInfo[actor][aColor] = 7, format(string, sizeof(string), "You have chosen {FF66FF}pink color {FFFFFF} for name of actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 8: ActorInfo[actor][aColor] = 8, format(string, sizeof(string), "You have chosen {009900}green color{FFFFFF} for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			    case 9: ActorInfo[actor][aColor] = 9, format(string, sizeof(string), "You have chosen {00FFFF}blue color{FFFFFF} for name of actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
				case 10: ActorInfo[actor][aColor] = 10, format(string, sizeof(string), "You have chosen {FF8C00}orange color{FFFFFF} for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
				case 11: ActorInfo[actor][aColor] = 11, format(string, sizeof(string), "You have chosen {006400}dark green color{FFFFFF} for actor {FF0000}%d", actor), SendClientMessage(playerid, COLOR_WHITE, string);
			}
			if(show_name == true)
			{
				if(show_id == false) Update3DTextLabelText(ActorInfo[actor][Text3D], SetActorColor(actor,true), inputtext);
				else
				{
					new str[MAX_PLAYER_NAME+8];
					format(str, sizeof(str), "%s [%d]", inputtext, actor);
					Update3DTextLabelText(ActorInfo[actor][Text3D], SetActorColor(actor,true), str);
				}
			}
		}
		case 15:
		{
		    if(!response) return CloseDialog(playerid), Settings(playerid);
		    switch(listitem)
		    {
		        case 0:
		        {
					new opf = ini_openFile("OP_Actors_Names_M.cfg");
					if(opf < 0)
					{
					    new opfc = ini_createFile("OP_Actors_Names_M.cfg");
					    ini_setInteger(opfc, "MAXMN", 10);
						for(new i; i<Number_Names_Male; i++)
						{
						    new string[3];
						    format(string, sizeof(string), "%d", i);
						    ini_setString(opfc, string, "");
						}
						ini_closeFile(opfc);
						SetPVarInt(playerid, "polname", 0);
						ShowPlayerDialog (playerid, DACT+16, DIALOG_STYLE_LIST, "List of male names | Click for settings","-\n-\n-\n-\n-\n-\n-\n-\n-\n-","Next","Previous");
					}
					else
					{
						ini_getInteger(opf, "MAXMN", Number_Names_Male);
						if(Number_Names_Male < 10) Number_Names_Male = 10, ini_setInteger(opf, "MAXMN", 10);
						new p[4], name[MAX_PLAYER_NAME], stringer[800];
						for(new i; i<Number_Names_Male; i++)
						{
							new string[50];
						    format(p, sizeof(p), "%d", i);
						    ini_getString(opf, p, name);
					    	if(!strlen(name)) format(string, 4, "-\n");
					    	else format(string, sizeof(string), "%s\n", name);
					    	strcat(stringer, string);
						}
						SetPVarInt(playerid, "polname", 0);
						ShowPlayerDialog (playerid, DACT+18, DIALOG_STYLE_LIST, "List of male names | Click for settings", stringer,"Next","Back");
					}
					ini_closeFile(opf);
		        }
		        default:
		        {
					new opf = ini_openFile("OP_Actors_Names_W.cfg");
					if(opf < 0)
					{
					    new opfc = ini_createFile("OP_Actors_Names_W.cfg");
					    ini_setInteger(opfc, "MAXWN", 10);
						for(new i; i<Number_Names_Female; i++)
						{
						    new string[3];
						    format(string, sizeof(string), "%d", i);
						    ini_setString(opfc, string, "");
						}
						ini_closeFile(opfc);
						SetPVarInt(playerid, "polname", 1);
						ShowPlayerDialog (playerid, DACT+16, DIALOG_STYLE_LIST, "List of female names | Click for settings","-\n-\n-\n-\n-\n-\n-\n-\n-\n-", "Next","Previous");
					}
					else
					{
						ini_getInteger(opf, "MAXWN", Number_Names_Female);
						if(Number_Names_Female < 10) Number_Names_Female = 10, ini_setInteger(opf, "MAXWN", 10);
						new p[4], name[MAX_PLAYER_NAME], stringer[800];
						for(new i; i<Number_Names_Female; i++)
						{
							new string[50];
						    format(p, sizeof(p), "%d", i);
						    ini_getString(opf, p, name);
					    	if(!strlen(name)) format(string, 4, "-\n");
					    	else format(string, sizeof(string), "%s\n", name);
					    	strcat(stringer, string);
						}
						SetPVarInt(playerid, "polname", 1);
						ShowPlayerDialog (playerid, DACT+18, DIALOG_STYLE_LIST, "List of female names | Click for settings", stringer,"Next","Back");
					}
					ini_closeFile(opf);
		        }
		    }
		}
		case 16:
		{
		    if(!response) return CloseDialog(playerid), Settings(playerid);
		    switch(GetPVarInt(playerid, "polname"))
		    {
		        case 0:
				{
					for(new i; i<Number_Names_Male; i++)
					{
					    new zagol[50];
					    format(zagol, sizeof(zagol), "Number: %d | Name: -", i);
					    if(listitem == i) SetPVarInt(playerid, "NameStr",i), ShowPlayerDialog (playerid, DACT+17, DIALOG_STYLE_INPUT, zagol, "Enter a new male name","Enter","Back");
					}
					ShowPlayerDialog (playerid, DACT+15, DIALOG_STYLE_LIST, "List of random names", "Male names\nFemale names", "Next", "Previous");
				}
				default:
				{
					for(new i; i<Number_Names_Female; i++)
					{
					    new zagol[50];
					    format(zagol, sizeof(zagol), "Number: %d | Name: -", i);
					    if(listitem == i) SetPVarInt(playerid, "NameStr",i), ShowPlayerDialog (playerid, DACT+17, DIALOG_STYLE_INPUT, zagol, "Enter new female name","Enter","Back");
					}
					ShowPlayerDialog (playerid, DACT+15, DIALOG_STYLE_LIST, "List of random names", "Male names\nFemale names", "Next", "Previous");
				}
		    }
		}
		case 17:
		{
		    if(!response) return CloseDialog(playerid), Settings(playerid);
		    if(!strlen(inputtext)) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have not entered anything!");
		    if(strlen(inputtext) < 2 || strlen(inputtext) > 24) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] The name length cannot be less than 2 or more than 24 characters.");
			switch(GetPVarInt(playerid, "polname"))
			{
				case 0:
				{
					new OPFile = ini_openFile("OP_Actors_Names_M.cfg");
					if(OPFile < 0)
					{
					    new OPFileM = ini_createFile("OP_Actors_Names_M.cfg");
						ini_setInteger(OPFileM, "MAXMN", 10);
						for(new i; i<Number_Names_Male; i++)
						{
						    new string[4];
						    format(string, sizeof(string), "%d", i);
							if(i == GetPVarInt(playerid, "NameStr")) ini_setString(OPFileM, string, inputtext);
							else ini_setString(OPFileM, string, "");
							ini_closeFile(OPFileM);
						}
						ini_closeFile(OPFile);
						new string[100];
						format(string, sizeof(string), "[{0000FF}OP_Actor{FFFFFF}] You added a male name: %s | String: %d", inputtext, GetPVarInt(playerid, "NameStr"));
						SendClientMessage(playerid, COLOR_WHITE, string);
						return 0;
					}
					else
					{
					    new string[100];
						format(string, 5, "%d", GetPVarInt(playerid, "NameStr"));
						ini_setString(OPFile, string, inputtext);
						format(string, sizeof(string), "[{0000FF}OP_Actor{FFFFFF}] You added a male name: %s | String: %d", inputtext, GetPVarInt(playerid, "NameStr"));
						SendClientMessage(playerid, COLOR_WHITE, string);
						return 0;
					}
				}
				default:
				{
					new OPFile = ini_openFile("OP_Actors_Names_W.cfg");
					if(OPFile < 0)
					{
					    new OPFileM = ini_createFile("OP_Actors_Names_W.cfg");
						ini_setInteger(OPFileM, "MAXWN", 10);
						for(new i; i<Number_Names_Female; i++)
						{
						    new string[4];
						    format(string, sizeof(string), "%d", i);
							if(i == GetPVarInt(playerid, "NameStr")) ini_setString(OPFileM, string, inputtext);
							else ini_setString(OPFileM, string, "");
							ini_closeFile(OPFileM);
						}
						ini_closeFile(OPFile);
						new string[100];
						format(string, sizeof(string), "[{0000FF}OP_Actor{FFFFFF}] You added a female name: %s | String: %d", inputtext, GetPVarInt(playerid, "NameStr"));
						SendClientMessage(playerid, COLOR_WHITE, string);
						return 0;
					}
					else
					{
					    new string[100];
						format(string, 5, "%d", GetPVarInt(playerid, "NameStr"));
						ini_setString(OPFile, string, inputtext);
						format(string, sizeof(string), "[{0000FF}OP_Actor{FFFFFF}] You added a female name: %s | String: %d", inputtext, GetPVarInt(playerid, "NameStr"));
						SendClientMessage(playerid, COLOR_WHITE, string);
						return 0;
					}
				}
			}
      	}
		case 18:
		{
		    if(!response) return CloseDialog(playerid), Settings(playerid);
			switch(GetPVarInt(playerid, "polname"))
			{
			    case 0:
			    {
			        for(new i; i<Number_Names_Male; i++) if(listitem == i) SetPVarInt(playerid, "NameStr", i);
			    }
			    default:
			    {
			        for(new i; i<Number_Names_Female; i++) if(listitem == i) SetPVarInt(playerid, "NameStr", i);
			    }
			}
			ShowPlayerDialog (playerid, DACT+19, DIALOG_STYLE_LIST, "Select action", "Change name\nDelete name", "Next", "Back");
      	}
		case 19:
		{
		    if(!response) return CloseDialog(playerid), Settings(playerid);
		    switch(listitem)
		    {
				case 0: ShowPlayerDialog (playerid, DACT+20, DIALOG_STYLE_INPUT, "Change name", "Enter new name", "Next", "Previous");
				case 1:
				{
					switch(GetPVarInt(playerid, "polname"))
					{
					    case 0:
				    	{
							new OPFile = ini_openFile("OP_Actors_Names_M.cfg");
							if(OPFile < 0)
							{
								new OPFileM = ini_createFile("OP_Actors_Names_M.cfg");
								ini_setInteger(OPFileM, "MAXMN", 10); Number_Names_Male = 10;
								for(new i; i<Number_Names_Male;i++)
								{
								    new str[4];
								    format(str, sizeof(str), "%d", i);
								    ini_setString(OPFileM, str, "");
								}
								ini_closeFile(OPFileM);
							}
							else
							{
								new str[4];
								format(str, sizeof(str), "%d", GetPVarInt(playerid, "NameStr"));
								SendClientMessage(playerid, -1, str);
								ini_setString(OPFile, str, "");
							}
							ini_closeFile(OPFile);
					    }
						default:
						{
							new OPFile = ini_openFile("OP_Actors_Names_W.cfg");
							if(OPFile < 0)
							{
								new OPFileW = ini_createFile("OP_Actors_Names_W.cfg");
								ini_setInteger(OPFileW, "MAXWN", 10); Number_Names_Female = 10;
								for(new i; i<Number_Names_Female;i++)
								{
								    new str[4];
								    format(str, sizeof(str), "%d", i);
								    ini_setString(OPFileW, str, "");
								}
								ini_closeFile(OPFileW);
							}
							else
							{
								new str[4];
								format(str, sizeof(str), "%d", GetPVarInt(playerid, "NameStr"));
								SendClientMessage(playerid, -1, str);
								ini_setString(OPFile, str, "");
							}
							ini_closeFile(OPFile);
						}
					}
				}
			}
			Settings(playerid);
      	}
		case 20:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
		    if(!strlen(inputtext)) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have not entered anything!");
		    if(strlen(inputtext) < 2 || strlen(inputtext) > 24) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] The name cannot be less than 2 and more than 24 characters!");
			switch(GetPVarInt(playerid, "polname"))
			{
			    case 0:
			    {
					new OPFile = ini_openFile("OP_Actors_Names_M.cfg");
					if(OPFile < 0)
					{
						new OPFileM = ini_createFile("OP_Actors_Names_M.cfg");
						ini_setInteger(OPFileM, "MAXMN", 10); Number_Names_Male = 10;
						for(new i; i<Number_Names_Male;i++)
						{
						    new str[4];
						    format(str, sizeof(str), "%d", i);
						    if(GetPVarInt(playerid, "NameStr") == i) ini_setString(OPFileM, str, inputtext);
						    else ini_setString(OPFileM, str, "");
						}
						ini_closeFile(OPFileM);
					}
					else
					{
						new str[4];
						format(str, sizeof(str), "%d", GetPVarInt(playerid, "NameStr"));
						ini_setString(OPFile, str, inputtext);
					}
					ini_closeFile(OPFile);
					new stringer[150];
					format(stringer, sizeof(stringer), "[{0000FF}OP_Actor{FFFFFF}] You have successfully changed male name number %d. New name: %s", GetPVarInt(playerid, "NameStr"), inputtext);
					SendClientMessage(playerid, COLOR_WHITE, stringer);
					return 0;
			    }
			    default:
			    {
					new OPFile = ini_openFile("OP_Actors_Names_W.cfg");
					if(OPFile < 0)
					{
						new OPFileW = ini_createFile("OP_Actors_Names_W.cfg");
						ini_setInteger(OPFileW, "MAXWN", 10); Number_Names_Female = 10;
						for(new i; i<Number_Names_Female;i++)
						{
						    new str[4];
						    format(str, sizeof(str), "%d", i);
						    if(GetPVarInt(playerid, "NameStr") == i) ini_setString(OPFileW, str, inputtext);
						    else ini_setString(OPFileW, str, "");
						}
						ini_closeFile(OPFileW);
					}
					else
					{
						new str[4];
						format(str, sizeof(str), "%d", GetPVarInt(playerid, "NameStr"));
						ini_setString(OPFile, str, inputtext);
					}
					ini_closeFile(OPFile);
					new stringer[150];
					format(stringer, sizeof(stringer), "[{0000FF}OP_Actor{FFFFFF}] You have successfully changed the female name number %d. New name: %s", GetPVarInt(playerid, "NameStr"), inputtext);
					SendClientMessage(playerid, COLOR_WHITE, stringer);
					return 0;
			    }
			}
   		}
		case 21:
		{
		    if(!response) return CloseDialog(playerid), Settings(playerid);
			if(!strlen(inputtext)) return ShowPlayerDialog (playerid, DACT+21, DIALOG_STYLE_INPUT, "Change number of names","{FFFFFF}You want to change the number of names.\nThe number can ONLY be greater than 10.\n\nEnter the maximum number of names!", "Next","Previous");
			if(strval(inputtext) < 10) return ShowPlayerDialog (playerid, DACT+21, DIALOG_STYLE_INPUT, "Change number of names","{FFFFFF}You want to change the number of names.\n{FF0000}The number can ONLY be greater than 10.\n\n{FFFFFF}Enter the maximum number of names!", "Next","Previous");
			if(GetPVarInt(playerid, "DACT+21") == 1 || GetPVarInt(playerid, "DACT+21") == 3) Number_Names_Male = strval(inputtext);
			if(GetPVarInt(playerid, "DACT+21") == 2 || GetPVarInt(playerid, "DACT+21") == 3) Number_Names_Female = strval(inputtext);
			if(GetPVarInt(playerid, "DACT+21") == 1 || GetPVarInt(playerid, "DACT+21") == 3)
			{
				new OPFile = ini_openFile("OP_Actors_Names_M.cfg");
				if(OPFile < 0)
				{
					new OPFileW = ini_createFile("OP_Actors_Names_M.cfg");
					ini_setInteger(OPFileW, "MAXMN", strval(inputtext));
					for(new i; i<Number_Names_Male;i++)
					{
					    new str[4];
					    format(str, sizeof(str), "%d", i);
					    if(GetPVarInt(playerid, "NameStr") == i) ini_setString(OPFileW, str, inputtext);
					    else ini_setString(OPFileW, str, "");
					}
					ini_closeFile(OPFileW);
				}
				else ini_setInteger(OPFile, "MAXMN", strval(inputtext)), ini_closeFile(OPFile);
			}
			if(GetPVarInt(playerid, "DACT+21") == 2 || GetPVarInt(playerid, "DACT+21") == 3)
			{
				new OPFile = ini_openFile("OP_Actors_Names_W.cfg");
				if(OPFile < 0)
				{
					new OPFileW = ini_createFile("OP_Actors_Names_W.cfg");
					ini_setInteger(OPFileW, "MAXWN", strval(inputtext));
					for(new i; i<Number_Names_Female;i++)
					{
					    new str[4];
					    format(str, sizeof(str), "%d", i);
					    if(GetPVarInt(playerid, "NameStr") == i) ini_setString(OPFileW, str, inputtext);
					    else ini_setString(OPFileW, str, "");
					}
					ini_closeFile(OPFileW);
				}
				else ini_setInteger(OPFile, "MAXWN", strval(inputtext)), ini_closeFile(OPFile);
			}
			
			new string[150];
			format(string, sizeof string, "[{0000FF}OP_Actor{FFFFFF}] You changed the number of %s names to {0000FF}%d", (GetPVarInt(playerid, "DACT+21") == 1) ? ("male") : ((GetPVarInt(playerid, "DACT+21") == 2) ? ("female") : ("male and female")), strval(inputtext));
			SendClientMessage(playerid, COLOR_WHITE, string);
			DeletePVar(playerid, "DACT+21");
			Settings(playerid);
   		}
		case 22:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
			switch(listitem)
			{
				case 0: ShowPlayerDialog (playerid, DACT+15, DIALOG_STYLE_LIST, "List of random names", "Male names\nFemale names", "Next", "Previous");
				case 1: ShowPlayerDialog (playerid, DACT+23, DIALOG_STYLE_LIST, "Change number of names", "Change number of male names\nChange number of female names\nChange number of male and female names", "Next", "Back");
				case 2:
				{
					if(show_name == true) show_name = false;
					else show_name = true;
					Settings(playerid);
				}
				case 3:
				{
					if(show_id == true) show_id = false;
					else show_id = true;
					Settings(playerid);
				}
			}
   		}
   		case 23:
   		{
   		    if(!response) return CloseDialog(playerid), Settings(playerid);
   		    switch(listitem)
   		    {
   		        case 0: SetPVarInt(playerid, "DACT+21", 1), ShowPlayerDialog (playerid, DACT+21, DIALOG_STYLE_INPUT, "Change number of names","You want to change the number of male names.\nThe number can ONLY be greater than 10.\n\nEnter the maximum number of names!", "Next","Previous");
   		        case 1: SetPVarInt(playerid, "DACT+21", 2), ShowPlayerDialog (playerid, DACT+21, DIALOG_STYLE_INPUT, "Change number of names","You want to change the number of female names.\nThe number can ONLY be greater than 10.\n\nEnter the maximum number of names!", "Next","Previous");
   		        case 2: SetPVarInt(playerid, "DACT+21", 3), ShowPlayerDialog (playerid, DACT+21, DIALOG_STYLE_INPUT, "Change number of names","You want to change the number of names.\nThe number can ONLY be greater than 10.\n\nEnter the maximum number of names!", "Next","Previous");
   		    }
   		}
		case 25:
		{
		    if(!response) return CloseDialog(playerid), OnPlayerCommandText(playerid, "/actor");
		    if(IsPlayerInAnyVehicle(playerid)) return SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Cannot be used in vehicle!");
		    switch(listitem)
		    {
		    	case 0:
				{
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Stand at the angle you want to see the actor!");
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] After you stand at this angle - press 'c' (default - crouch)!");
				}
				case 1:
				{
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Stand at the place where you want to move the actor!");
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] After you stand in that place - press 'c' (default - crouch)!");
				}
				case 2:
				{
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Stand at the place where you want to move the actor!");
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Select a new actor rotation angle!");
					SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] To save the actor's position, press 'c' (default - crouch)!");
				}
			}
			SetPVarInt(playerid, "vbor", listitem+1);
   		}
		case 26:
		{
	        if(!response) return CloseDialog(playerid);
		  	new string[100];
	        for(new i = 0; i <= Max_ActorID; i++)
	        {
	            if(listitem == i)
	            {
					SetPVarInt(playerid, "actor", i);
	                format(string, sizeof(string), "Actor number {FF0000}%d{FFFFFF} | Name: {FF0000}%s", i, ActorInfo[i][aName]);
	            }
	        }
			ShowPlayerDialog (playerid, DACT+2, DIALOG_STYLE_LIST, string, "Teleport to actor\nChange actor's skin\nDelete actor\nMove/Rotate actor\nChange actor's virtual world\nAdd animation to actor\nChange actor's name\nChange name color", "Next", "Back");
   		}
	}
	return 0;
}
forward LoadActorAnim(actor);
public LoadActorAnim(actor)
{
	ApplyActorAnimation(actor, "DANCING", "null", 0.0, 0, 0, 0, 0, 0);
	ApplyActorAnimation(actor, "BAR", "null", 0.0, 0, 0, 0, 0, 0);
	ApplyActorAnimation(actor, "BEACH", "null", 0.0, 0, 0, 0, 0, 0);
	ApplyActorAnimation(actor, "CAMERA", "null", 0.0, 0, 0, 0, 0, 0);
	ApplyActorAnimation(actor, "DANCING", "null", 0.0, 0, 0, 0, 0, 0);
	ApplyActorAnimation(actor, "CAMERA", "null", 0.0, 0, 0, 0, 0, 0);
	ApplyActorAnimation(actor, "ped", "null", 0.0, 0, 0, 0, 0, 0);
	ApplyActorAnimation(actor, "BOMBER", "null", 0.0, 0, 0, 0, 0, 0);
	ApplyActorAnimation(actor, "BUDDY", "null", 0.0, 0, 0, 0, 0, 0);
	return 1;
}
public OnPlayerKeyStateChange(playerid, newkeys, oldkeys)
{
    if(newkeys == KEY_CROUCH && GetPVarInt(playerid, "vbor") > 0)
    {
        if(IsPlayerInAnyVehicle(playerid)) return DeletePVar(playerid, "vbor") && DeletePVar(playerid, "actor") && SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] Cannot be used in vehicle!");
        new actor = GetPVarInt(playerid, "actor");
        new Float:fx, Float:fy, Float:fz, Float:fa;
		GetPlayerPos(playerid, fx, fy, fz);
		GetPlayerFacingAngle(playerid, fa);
		DestroyActor(actor);
		switch(GetPVarInt(playerid, "vbor"))
		{
			case 1:
			{
				CreateActor(ActorInfo[actor][aSkin], ActorInfo[actor][aPosX], ActorInfo[actor][aPosY], ActorInfo[actor][aPosZ], fa);
				ActorInfo[actor][aPosA] = fa;
		        SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have successfully rotated the actor!");
			}
			case 2:
			{
				SetPlayerPos(playerid, fx, fy+1, fz);
				CreateActor(ActorInfo[actor][aSkin], fx, fy, fz, ActorInfo[actor][aPosA]);
				ActorInfo[actor][aPosX] = fx;
				ActorInfo[actor][aPosY] = fy;
				ActorInfo[actor][aPosZ] = fz;
				if(show_name == true)
				{
					Delete3DTextLabel(ActorInfo[actor][Text3D]);
					if(show_id == false) ActorInfo[actor][Text3D] = Create3DTextLabel(ActorInfo[actor][aName], SetActorColor(actor,true), ActorInfo[actor][aPosX], ActorInfo[actor][aPosY], ActorInfo[actor][aPosZ]+1.1, 15.0, ActorInfo[actor][aVirt], 1);
					else
					{
						new str[MAX_PLAYER_NAME+8];
						format(str, sizeof(str), "%s [%d]", ActorInfo[actor][aName], actor);
						ActorInfo[actor][Text3D] = Create3DTextLabel(str, SetActorColor(actor,true), ActorInfo[actor][aPosX], ActorInfo[actor][aPosY], ActorInfo[actor][aPosZ]+1.1, 15.0, ActorInfo[actor][aVirt], 1);
					}
				}
		        SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have successfully moved the actor!");
			}
			case 3:
			{
				SetPlayerPos(playerid, fx, fy+1, fz);
				CreateActor(ActorInfo[actor][aSkin], fx, fy, fz, fa);
				ActorInfo[actor][aPosX] = fx;
				ActorInfo[actor][aPosY] = fy;
				ActorInfo[actor][aPosZ] = fz;
				ActorInfo[actor][aPosA] = fa;
				if(show_name == true)
				{
					Delete3DTextLabel(ActorInfo[actor][Text3D]);
					if(show_id == false) ActorInfo[actor][Text3D] = Create3DTextLabel(ActorInfo[actor][aName], SetActorColor(actor,true), ActorInfo[actor][aPosX], ActorInfo[actor][aPosY], ActorInfo[actor][aPosZ]+1.1, 15.0, ActorInfo[actor][aVirt], 1);
					else
					{
						new str[MAX_PLAYER_NAME+8];
						format(str, sizeof(str), "%s [%d]", ActorInfo[actor][aName], actor);
						ActorInfo[actor][Text3D] = Create3DTextLabel(str, SetActorColor(actor,true), ActorInfo[actor][aPosX], ActorInfo[actor][aPosY], ActorInfo[actor][aPosZ]+1.1, 15.0, ActorInfo[actor][aVirt], 1);
					}
				}
		        SendClientMessage(playerid, COLOR_WHITE, "[{0000FF}OP_Actor{FFFFFF}] You have successfully moved and rotated the actor!");
			}
		}
		LoadActorAnim(actor);
		SetActorVirtualWorld(actor, ActorInfo[actor][aVirt]);
		DeletePVar(playerid, "actor");
		DeletePVar(playerid, "vbor");
	}
	return 1;
}
public OnPlayerCommandText(playerid, cmdtext[])
{
	if(!strcmp(cmdtext, "/actor", true))
	{
		if(!isDeveloper(playerid)) return 1;
		ShowPlayerDialog (playerid, DACT, DIALOG_STYLE_LIST, "Actors from NCRP", "Create a new actor\nView the list of actors\nDelete all actors\nSave all actors\nSettings", "Next", "Exit");
		return 1;
	}
	return 0;
}