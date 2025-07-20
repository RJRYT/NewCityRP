
DCMD:ahelp(author, channel, params[])
{
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON))
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
	static string[1000], title[50];
    format(title, sizeof(title), "NCRP All Commands");
    format(string, sizeof(string), "```\nhelp, dcchaton, dcchatoff, wh, unwh, saveall, ban, unban, oban, kick,\
	sendtomall, chat, tab, revive, setstatus, setupdc, link, info, pinfo,\
	setupverify, setuplogger, rjryt, whinfo, createvoucher, createcoupon,\
	findaccbydc, findaccbyig, say, listvoucher, ahelp\n```");
    new DCC_Embed:embed = DCC_CreateEmbed(title, string);
    DCC_SetEmbedColor(embed, 0x0000FFFF);
    DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    DCC_SetEmbedFooter(embed, "Developed by RJRYT & BO$$");
    return DCC_SendChannelEmbedMessage(channel, embed);
}
DCMD:help(author, channel, params[])
{
    static string[2000], title[50];
    format(title, sizeof(title), "New City Roleplay Discord Commands");
    format(string, sizeof(string), "```\n\
	1. !wh (to whitelist a player; Usage !wh [username])\n\n\
	2. !dcchaton(dcchatoff) (To enable or disable dcchat)\n\n\
	3. !revive (to revive a player; Usage !revive [tagetid])\n\n\
	4. !saveall (To save game)\n\n\
	5. !ban (To ban a player; Usage !ban[targetid][reason] )\n\n\
	6. !unban (To unban a user; Usage !unban [username])\n\n\
	7. !sendtomall (Teleport a player to Mall; Usage !sendtomall [id])\n\n\
	8. !tab (to view members)\n\n\
	9. !kick (to kick a player; Usage !kick [id][reason])\n\n\
	10. !chat (to chat with a player; Usage !chat [id][msg])\n\n\
	11. !unwh(un unwhitelist an account; Usage !unwh[username])\n\n\
	12. !setstatus (To set status of bot)\n\n\
	13. !info (to get serverinfo) \n\n\
	14. !pinfo (get player info; Usage !pinfo [playerid] )\n\n\
	15. !oban (to ban offline player; Usage !oban[username][reason])\n\n\
	16. !setupverify (to setup discord verification)\n\n\
	17. !setuplogger (to setup discord logger for server)\n\n\
	18. !link (to connect your account with discord; Usage !link [ig-name] [dc id])\n\n```");
    new DCC_Embed:embed = DCC_CreateEmbed(title, string);
    DCC_SetEmbedColor(embed, 0x0000FFFF);
    DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    DCC_SetEmbedFooter(embed, "Developed by RJRYT & BO$$");
    return DCC_SendChannelEmbedMessage(channel, embed);
}

DCMD:dcchaton(author, channel, params[])
{
    new user_name[32+1];
	DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	foreach(new i : Player)
	{
	    PI[i][dcchating] = 1;
	}
    SAM(COLOR_PURPLE, "[DISCORD]"GREEN"%s: "YELLOW"Discord chat is now enabled.", user_name);
    DCC_SendChannelMessage(channel, "> /dcchat Command is now enabled.");
	return 1;
}

DCMD:dcchatoff(author, channel, params[])
{
    new user_name[32+1];
	DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	foreach(new i : Player)
	{
	    PI[i][dcchating] = 0;
	}
	SAM(COLOR_PURPLE, "[DISCORD]"GREEN"%s: "YELLOW"Discord chat is disabled", user_name);
    DCC_SendChannelMessage(channel, "> /dcchat Command is now disabled.");
	return 1;
}

DCMD:wh(author, channel, params[])
{
	new username[MAX_PLAYER_NAME], playerid;
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "s[24]", username))
	{
	     new string[128];
         format(string, sizeof(string), "> Usage: !wh [username]");
         DCC_SendChannelMessage(channel, string);
         return 1;
	}
	new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT locked FROM users WHERE username = '%e'", username);
	mysql_tquery(connectionID, queryBuffer, "OnAdminDCLockAccount", "iss", playerid, username, ch);
	return 1;
}
	

DCMD:unwh(author, channel, params[])
{
	new username[MAX_PLAYER_NAME], playerid;
	if(channel != DCC_FindChannelById(Dcc_Whitelist) && channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "s[24]", username))
	{
	     new string[128];
         format(string, sizeof(string), "> Usage: !unwh [username]");
         DCC_SendChannelMessage(channel, string);
         return 1;
	}
	new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT locked FROM users WHERE username = '%e'", username);
	mysql_tquery(connectionID, queryBuffer, "OnAdminDCUnLockAccount", "iss", playerid, username, ch);
	return 1;
}
DCMD:saveall(author, channel, params[])
{
    new user_name[32+1];
	DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog) && channel != DCC_FindChannelById(Dcc_Whitelist))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	foreach(new i : Player)
	{
	    SavePlayerVariables(i);
	    SM(i, COLOR_PURPLE, "[Discord]: "YELLOW"%s has saved all player accounts.", user_name);
	}
	SaveServerInfo();
	new string[128];
    format(string, sizeof(string), "> Discord: %s has saved all player accounts.", user_name);
    SendEmbedMsg(channel, "New City Roleplay", string);
	return 1;
}
DCMD:ban(author, channel, params[])
{
	new targetid, reason[128];
	new user_name[32+1];
	DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "is[128]", targetid, reason))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !ban [targetid] [reason]");
	    return 1;
	}
	if(!IsPlayerSpawned(targetid))
    {
	    DCC_SendChannelMessage(channel, "> The player specified is either not spawned, or spectating.");
	    return 1;
    }
	new szString[128];
	format(szString, sizeof(szString), "> Discord: %s banned %s (uid: %i), reason: %s", user_name, GetPlayerNameEx(targetid), PI[targetid][pID], reason);
	SendEmbedMsg(channel, "New City RP Moderation", szString);
	SMA(COLOR_PURPLE, "[Discord]: "YELLOW"%s was banned by %s, reason: %s", GetRPName(targetid), user_name, reason);
	BanPlayer(targetid, user_name, reason);
	return 1;
}
DCMD:unban(author, channel, params[])
{
	new username[MAX_PLAYER_NAME];
	new user_name[32+1];
    DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "s[24]", username))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !unban [username]");
	    return 1;
	}
    new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT id, permanent FROM bans WHERE username = '%e'", username);
	mysql_tquery(connectionID, queryBuffer, "OnDCUnbanUser", "ss", username,ch);
	return 1;
}

DCMD:oban(author, channel, params[])
{
	new username[MAX_PLAYER_NAME], reason[128];
	new user_name[32+1];
    DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "s[24]s[128]", username, reason))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !oban [username] [reason]");
	    return 1;
	}
    new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT ip, uid FROM users WHERE username = '%e'", username);
	mysql_tquery(connectionID, queryBuffer, "OnDCOfflineBan", "ssss", user_name, username, reason,ch);
	return 1;
}

DCMD:kick(author, channel, params[])
{
	new targetid, reason[128];
	new user_name[32+1];
	DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "is[128]", targetid, reason))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !kick [targetid] [reason]");
	    return 1;
	}
	if(!IsPlayerSpawned(targetid))
    {
	    DCC_SendChannelMessage(channel, "> The player specified is either not spawned, or spectating.");
	    return 1;
    }
	new szString[128];
	format(szString, sizeof(szString), "> Discord: %s is kicked %s (uid: %i), reason: %s", user_name, GetPlayerNameEx(targetid), PI[targetid][pID], reason);
	DCC_SendChannelMessage(channel, szString);
	SMA(COLOR_PURPLE, "[Discord]: "YELLOW"%s was kicked by %s, reason: %s", GetRPName(targetid), user_name, reason);
	KickPlayer(targetid);
	return 1;
}
DCMD:sendtomall(author, channel, params[])
{
	new targetid, playerid;
	new user_name[32+1];
    DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "i", targetid))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !sendtomall [targetid]");
	    return 1;
	}
	if(!IsPlayerSpawned(targetid))
	{
	    DCC_SendChannelMessage(channel, "> The player specified is either not spawned, or spectating.");
	    return 1;
	}
	if(PI[targetid][pJailType])
	{
	    DCC_SendChannelMessage(channel, "> This player is in jail so you can't teleport them.");
	    return 1;
	}
	if(PI[targetid][pPaintball] > 0 && PI[playerid][pPaintball] == 0)
	{
	    DCC_SendChannelMessage(channel, "> That player is currently in the paintball arena.");
	    return 1;
	}

    TeleportToCoords(targetid, 1129.6364,-1425.1180,15.7969,357.0000, 0, 0);

    SM(targetid, COLOR_GREY2, "[Discord] : "YELLOW"%s has sent you to "GREEN"Mall.", user_name);
    new szString[128];
	format(szString, sizeof(szString), "> Discord: %s was teleported to mall by %s.", GetRPName(targetid), user_name);
	DCC_SendChannelMessage(channel, szString);
	return 1;
}
DCMD:chat(author, channel, params[])
{
    new targetid, msg[2000];
	new user_name[32+1];
    DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "us[128]", targetid, msg))
	{
		DCC_SendChannelMessage(channel, "> Usage: !chat [targetid] [message]");
		return 1;
	}
	if(!IsPlayerSpawned(targetid))
    {
	    DCC_SendChannelMessage(channel, "> The player specified is either not spawned, or spectating.");
	    return 1;
    }
	if(PI[targetid][dcchating] == 0)
	{
	    DCC_SendChannelMessage(channel, "> Dcchatting is disabled for that player.");
	    return 1;
	}
	if(GetPVarInt(targetid, "AppDiscordActive") == 1)
	{
		new str[50];
		format(str, sizeof(str), "%s says:", user_name);
		PlayerTextDrawSetString(targetid, PhoneDiscordScreenMainTD[targetid][41], str);
		PlayerTextDrawSetString(targetid, PhoneDiscordScreenMainTD[targetid][42], msg);
	}else{
		SM(targetid, COLOR_PURPLE, "[Discord] "TEAL"%s:"GREEN" %s", user_name, msg);
    	SM(targetid, COLOR_PINK, "[Discord]: "YELLOW"you can reply to discord with"GREEN" /dcchat.");
	}
    new szString[128];
	format(szString, sizeof(szString), "> Discord: %s was send messages to %s.", user_name, GetRPName(targetid));
	DCC_SendChannelMessage(channel, szString);
	return 1;
}

DCMD:tab(author, channel, params[])
{
    if(channel != DCC_FindChannelById(Dcc_TabChannel) && channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	new string[MAX_PLAYER_NAME * 80], title[80], count = 0, name[MAX_PLAYER_NAME+1];
    strcat(string, "```\nID\t  Name\t    Level\t    Ping");
    foreach(Player, i)
    {
        if(IsPlayerConnected(i))
        {
            count++;
            GetPlayerName(i, name, sizeof(name));
            format(string, sizeof(string), "%s\n%d\t    %s\t    %d\t    %d", string, i, name, GetPlayerScore(i), GetPlayerPing(i));
        }
    }
    format(title, sizeof(title), " New City Roleplay  |  Players Online: %d", count);
	format(string, sizeof(string), "%s\n```", string);
    new DCC_Embed:embed = DCC_CreateEmbed(title, string);
    DCC_SetEmbedColor(embed, 0x0000FFFF);
    DCC_SetEmbedFooter(embed, "NEW CITY ROLEPLAY "VERSION"");
    DCC_SendChannelEmbedMessage(channel, embed);
    return 1;
}

DCMD:revive(author, channel, params[])
{
    new user_name[32+1];
    new targetid;
	DCC_GetUserName(author, user_name);
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "i", targetid))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !revive [playerid]");
	    return 1;
	}
	if(!IsPlayerConnected(targetid))
	{
	    DCC_SendChannelMessage(channel, "> The player specified is disconnected.");
	    return 1;
	}
	if(!PI[targetid][pInjured])
	{
	    DCC_SendChannelMessage(channel, "> The player specified is not injured.");
	    return 1;
	}

	PI[targetid][pInjured] = 0;
	PI[targetid][pHunger] = 100;
	PI[targetid][pHungerTimer] = 0;
    PI[targetid][pThirst] = 100;
	PI[targetid][pThirstTimer] = 0;
    TogglePlayerControllable(targetid, 1);
	SetPlayerHealth(targetid, 100.0);
	ClearAnimations(targetid, 1);
	TextDrawHideForPlayer(targetid, Wasted[0]);
	TextDrawHideForPlayer(targetid, Wasted[1]);
	TextDrawHideForPlayer(targetid, Wasted[2]);
	if(PI[targetid][pAcceptedEMS] != INVALID_PLAYER_ID)
	{
	    PI[targetid][pAcceptedEMS] = INVALID_PLAYER_ID;
	}
	GivePlayerCash(targetid, -1000, "Revive", "Bill", "GlobalVault", -1, "Revived by discord bot");
	AddToTaxVault(1000);
	ApplyAnimationEx(targetid, "PED", "getup_front", 4.0, 0, 1, 1, 0, 0);
	SCM(targetid, COLOR_YELLOW, "You have been revived by an "GREEN"discord bot!");
	SAM(COLOR_PURPLE, "[DISCORD]"YELLOW"AdmCmd: "TEAL"%s has revived %s.", user_name, GetRPName(targetid));
    new Strings[170];
	format(Strings, sizeof(Strings), "> AdmCmd: %s has revived %s.", user_name, GetRPName(targetid));
    DCC_SendChannelMessage(channel, Strings);
	return 1;
}

DCMD:say(author, channel, params[])
{
    if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
    if(sscanf(params, "s[128]", params))
    {
        DCC_SendChannelMessage(channel, "`Usage: !say [Your message]`");
        return 1;
    }
    SendEmbedMsg(channel, "New City Roleplay[NCRP] "VERSION"", params);
    return 1;
}

DCMD:setstatus(author, channel, params[])
{
    new msg[500];
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "s[124]", msg))
	{
		DCC_SendChannelMessage(channel, "> Usage: !setstatus [status]");
		return 1;
	}
	DCC_SendChannelMessage(channel, "> success");
	DCC_SetBotActivity(msg);
	return 1;
}

DCMD:setupdc(author, channel, params[])
{
	new username[MAX_PLAYER_NAME], discord[32 + 1],dcid[36];
	if(channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "s[24]s[36]", username,dcid))
	{
		DCC_SendChannelMessage(channel, "> Usage: !setupdc [username] [user discord id]");
		return 1;
	}
    new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
    new DCC_User:user = DCC_FindUserById(dcid);
    DCC_GetUserName(user, discord);
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username FROM users WHERE username = '%e'", username);
	mysql_tquery(connectionID, queryBuffer, "Setupdc", "ssss", username,dcid,discord,ch);
	return 1;
}
/*
DCMD:verify(author, channel, params[])
{
	new username[MAX_PLAYER_NAME], discord[32 + 1],dcid[21];
	new DCC_Guild:guild = DCC_FindGuildById(Dcc_Guild);
    new DCC_Role:role = DCC_FindRoleById(Dcc_WhRole);
	new bool:hasRole;
	
	if(channel != DCC_FindChannelById(Dcc_Whitelist) && channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "s[24]", username))
	{
		DCC_SendChannelMessage(channel, "> Usage: !verify [in-game name]");
		return 1;
	}
    DCC_GetUserName(author, discord);
    DCC_GetUserId(author, dcid, sizeof(dcid));
    DCC_HasGuildMemberRole(guild, author, role, hasRole);
	if(hasRole)
    {
        DCC_SendChannelMessage(channel, "> Your account is already conneceted to another account.");
        return 1;
    }
    new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	//if(user == DCC_INVALID_USER) return DCC_SendChannelMessage(channel, "> Please give me a valid discord user id");
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username, locked FROM users WHERE username = '%e'", username);
	mysql_tquery(connectionID, queryBuffer, "LinkDiscord", "ssss", username,dcid,discord,ch);
	return 1;
}*/

DCMD:link(author, channel, params[])
{
	new username[MAX_PLAYER_NAME], discord[32 + 1],dcid[36];
	new DCC_Guild:guild = DCC_FindGuildById(Dcc_Guild);
    new DCC_Role:role = DCC_FindRoleById(Dcc_WhRole);
    new DCC_Role:StaffRole = DCC_FindRoleById(Dcc_StaffRole);
	new bool:hasRole, bool:hasStaffRole;
	if(guild == DCC_INVALID_GUILD) return DCC_SendChannelMessage(channel, "> Guild id for whitelist is not setuped correctly. use !setupverify");
    if(role == DCC_INVALID_ROLE) return DCC_SendChannelMessage(channel, "> whitelist role id for whitelist is not setuped correctly. use !setupverify");
    if(StaffRole == DCC_INVALID_ROLE) return DCC_SendChannelMessage(channel, "> staff role id for whitelist is not setuped correctly. use !setupverify");

	DCC_HasGuildMemberRole(guild, author, StaffRole, hasStaffRole);
	if(channel != DCC_FindChannelById(Dcc_Whitelist) && channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && !hasStaffRole)
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to ncrp discord staff");
		return 1;
	}
	if(sscanf(params, "s[24]s[36]", username,dcid))
	{
		DCC_SendChannelMessage(channel, "> Usage: !link [in-game name] [discord user id]");
		return 1;
	}
	new DCC_User:user = DCC_FindUserById(dcid);
    DCC_GetUserName(user, discord);
    DCC_HasGuildMemberRole(guild, user, role, hasRole);
	if(hasRole)
    {
        DCC_SendChannelMessage(channel, "> This discord account is already whitelisted.");
        return 1;
    }
    new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	if(user == DCC_INVALID_USER) return DCC_SendChannelMessage(channel, "> Please give me a valid discord user id");
    mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT username, locked FROM users WHERE username = '%e'", username);
	mysql_tquery(connectionID, queryBuffer, "LinkDiscord", "ssss", username,dcid,discord,ch);
	return 1;
}

DCMD:info(author, channel, params[])
{
    new username[32+1], str[1500], title[50], footer[200], count;
    DCC_GetUserName(author, username);
    if(channel != DCC_FindChannelById(Dcc_ModLog) && channel != DCC_FindChannelById(Dcc_Whitelist) && channel != DCC_FindChannelById(Dcc_TabChannel))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	foreach(Player, i)
    {
        if(IsPlayerConnected(i))
        {
            count++;
        }
    }
	format(footer, sizeof(footer), "Checked by %s | %s", username, GetDate());
	format(title, sizeof(title), "New City RolePlay "VERSION"");
	format(str, sizeof(str), "> **Name:**\n`New City Roleplay`\n> **Version:**\n`"VERSION"`\n> **Map:**\n`Kerala`\n> **Language:**\n`Malayalam/English`\n> **Time:**\n`%s`\n> **Players:**\n`%d`\n> **Website:**\n`"SERVER_URL"`\n\n\n", GetDate(), count);
	new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    DCC_SetEmbedColor(embed, 0x0000FFFF);
    DCC_SetEmbedFooter(embed, footer);
    DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    return DCC_SendChannelEmbedMessage(channel, embed);
}

DCMD:pinfo(author, channel, params[])
{
    new username[32+1], targetid, str[1500], title[50], footer[200];
    DCC_GetUserName(author, username);
    if(channel != DCC_FindChannelById(Dcc_TabChannel) && channel != DCC_FindChannelById(Dcc_ModLog))
	{
	    DCC_SendChannelMessage(channel, "> This command only work in specific channel");
		return 1;
	}
	if(sscanf(params, "i", targetid))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !pinfo [playerid]");
	    return 1;
	}
	if(!IsPlayerConnected(targetid))
	{
	    DCC_SendChannelMessage(channel, "> The player specified is disconnected.");
	    return 1;
	}
	format(footer, sizeof(footer), "New City Roleplay | Checked by %s | %s", username, GetDate());
	format(title, sizeof(title), "Info of %s", GetRPName(targetid));
	format(str, sizeof(str), "```\nName: %s (%i)\nDiscordName: %s\nPlayer Id: %d\nIp: %s\nLocation: %s\n```", GetRPName(targetid), targetid, PI[targetid][pDiscordName], PI[targetid][pID], GetPlayerIP(targetid), GetPlayerZoneName(targetid));
	new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    DCC_SetEmbedColor(embed, 0x0000FFFF);
    DCC_SetEmbedFooter(embed, footer);
    DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    return DCC_SendChannelEmbedMessage(channel, embed);
}



DCMD:setupverify(author, channel, params[])
{
	new username[32+1], choice, channelid[36], str[1500], title[50], footer[200], name[20];
    DCC_GetUserName(author, username);
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
    if(sscanf(params, "is[36]", choice, channelid))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !setupverify [choice] [Id]");
	    DCC_SendChannelMessage(channel, "Avilable Choice: \n1. Guild Id\n2. Whitelist Role\n3. WhiteList Channel\n4. Command channel\n5. Tab channel\n6. Announcement channel\n7. Staff role\n8. Admin chat");
	    return 1;
	}
	switch(choice)
	{
	    case 1: {
	        new DCC_Guild:gld;
	    	gld = DCC_FindGuildById(channelid);
	    	if(gld == DCC_INVALID_GUILD) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid guild id");
	    		return 1;
	    	}
	    	DCC_GetGuildName(gld, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccGuild = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_Guild = channelid;
			main();

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Verification Setup");
			format(str, sizeof(str), "```\nThe Guild id for Discord verification is added sucessfully for NCRP.\nGuild Name: %s\nGuild Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 2: {
            new DCC_Role:role;
	    	role = DCC_FindRoleById(channelid);
	    	if(role == DCC_INVALID_ROLE) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid role id");
	    		return 1;
	    	}
	    	DCC_GetRoleName(role, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccWhRole = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_WhRole = channelid;
			main();

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Verification Setup");
			format(str, sizeof(str), "```\nThe whitelist Role id for Discord verification is added sucessfully for NCRP.\nRole Name: %s\nRole Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 3: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccWhitelist = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_Whitelist = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now ingame whitelist can only done from here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Verification Setup");
			format(str, sizeof(str), "```\nThe whitelist channel id for Discord verification is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 4: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccModLog = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_ModLog = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now commands can only done from here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Verification Setup");
			format(str, sizeof(str), "```\nThe command channel id for Discord verification is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 5: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccTabChannel = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_TabChannel = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now ingame players count can only check from here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Verification Setup");
			format(str, sizeof(str), "```\nThe Tab channel id for Discord verification is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 6: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccAnnounce = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_Announce = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now ingame announcement can only done from here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Verification Setup");
			format(str, sizeof(str), "```\nThe ingame announcement channel id for Discord verification is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 7: {
            new DCC_Role:role;
	    	role = DCC_FindRoleById(channelid);
	    	if(role == DCC_INVALID_ROLE) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid role id");
	    		return 1;
	    	}
	    	DCC_GetRoleName(role, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccStaffRole = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_StaffRole = channelid;
			main();

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Verification Setup");
			format(str, sizeof(str), "```\nThe Staff Role id for Discord verification is added sucessfully for NCRP.\nRole Name: %s\nRole Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
		case 8: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccAdmin = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_Achat = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now ingame admin announcement can only done from here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Verification Setup");
			format(str, sizeof(str), "```\nThe ingame admin announcement channel id for Discord verification is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    default: {
	    	DCC_SendChannelMessage(channel, "`Please provide a valid choice to continue.`");
	    	return 1;
	    }
	}
	return 1;
}

DCMD:setuplogger(author, channel, params[])
{
	new username[32+1], choice, channelid[36], str[1500], title[50], footer[200], name[20];
    DCC_GetUserName(author, username);
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
    if(sscanf(params, "is[36]", choice, channelid))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !setuplogger [choice] [Id]");
	    DCC_SendChannelMessage(channel, "Avilable Choice: \n1. cheats logging\n2. Discord report logging\n3. cash transfer logging\n4. admin logging\n5. faction logging\n6. gang logging\n7. command logger\n8. global chat logger\n9. db error logger\n10. Other logger\n11. kill logger\n12. wepon logger");
	    return 1;
	}
	switch(choice)
	{
	    case 1: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccCheatLog = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_CheatLog = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now Cheats logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe cheats logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 2: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccReport = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_Report = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now Dc Report logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe Dc report logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 3: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccCashLog = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_CashLog = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From currency logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe cash transfer logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 4: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccAdminLog = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_AdminLog = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now admin logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe Admin logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 5: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccFactionLog = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_FactionLog = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now faction logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe faction logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 6: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccGangChat = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_GangChat = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now gang logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe gang logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 7: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccCmdLog = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_CmdLog = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now command logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe command logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 8: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccGChat = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_GChat = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now global chat logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe global chat logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 9: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccSqlError = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_SqlError = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now Db Error logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe database logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 10: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccLogs = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_Logs = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now other logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    case 11: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET DccKillLog = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_KillLog = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now kill logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Logger");
			format(str, sizeof(str), "```\nThe kill logger channel id for Discord logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
		case 12: {
	        new DCC_Channel:ch;
	    	ch = DCC_FindChannelById(channelid);
	    	if(ch == DCC_INVALID_CHANNEL) {
	    		DCC_SendChannelMessage(channel, "> Please provide a valid channel id");
	    		return 1;
	    	}
	    	DCC_GetChannelName(ch, name);

	    	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "UPDATE server_info SET weplog = '%e' WHERE id = 1", channelid);
			mysql_tquery(connectionID, queryBuffer);
			Dcc_wep_Logs = channelid;
			main();
			DCC_SendCheckMessage(channelid, "From Now Wepon give logs with post here.");

	        format(footer, sizeof(footer), "New City Roleplay | Done by %s | %s", username, GetDate());
			format(title, sizeof(title), "NCRP Discord Wepon Logger");
			format(str, sizeof(str), "```\nThe logger channel id for Discord wepon logging is added sucessfully for NCRP.\nChannel Name: %s\nChannel Id: %s\n```", name, channelid);
			new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    		DCC_SetEmbedColor(embed, 0x0000FFFF);
    		DCC_SetEmbedFooter(embed, footer);
    		DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    		return DCC_SendChannelEmbedMessage(channel, embed);
	    }
	    default: {
	    	DCC_SendChannelMessage(channel, "`Please provide a valid choice to continue.`");
	    	return 1;
	    }
	}
	return 1;
}


DCMD:whinfo(author, channel, params[])
{
    new username[32+1], str[2000], title[50], footer[200], name[50];
    DCC_GetUserName(author, username);
    new DCC_Channel:ch, DCC_Guild:guild, DCC_Role:role;
    if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
	strcat(str, "**__NCRP Whitelist Information__\n");
	guild = DCC_FindGuildById(Dcc_Guild);
	if(guild == DCC_INVALID_GUILD) strcat(str, "\n> Guild:  `Not Setuped`\n");
	else {
	    DCC_GetGuildName(guild, name);
		strcat(str, "\n> Guild:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	role = DCC_FindRoleById(Dcc_WhRole);
	if(role == DCC_INVALID_ROLE) strcat(str, "\n> Whitelist Role:  `Not Setuped`\n");
	else {
	    DCC_GetRoleName(role, name);
		strcat(str, "\n> Whitelist Role:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	role = DCC_FindRoleById(Dcc_StaffRole);
	if(role == DCC_INVALID_ROLE) strcat(str, "\n> Staff Role:  `Not Setuped`\n");
	else {
	    DCC_GetRoleName(role, name);
		strcat(str, "\n> Staff Role:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	ch = DCC_FindChannelById(Dcc_TabChannel);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Tab Channel:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Tab Channel:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	ch = DCC_FindChannelById(Dcc_Whitelist);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Whitelist Channel:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Whitelist Channel:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	ch = DCC_FindChannelById(Dcc_Announce);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Announce Channel:   `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Announce Channel:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	ch = DCC_FindChannelById(Dcc_ModLog);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Command Channel:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Command Channel:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	strcat(str, "\n\n__NCRP Discord Logger Information__\n");
	ch = DCC_FindChannelById(Dcc_CheatLog);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Cheat Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Cheat Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_Report);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> DC Report Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> DC Report Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	ch = DCC_FindChannelById(Dcc_CashLog);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Cash transfer Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Cash transfer Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_AdminLog);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Admin Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Admin Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_FactionLog);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Faction Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Faction Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_GangChat);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Gang Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Gang Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_CmdLog);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Command Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Command Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_GChat);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> G Chat Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> G Chat Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_SqlError);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> DB error Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> DB error Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_Logs);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Other Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Other Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
    ch = DCC_FindChannelById(Dcc_KillLog);
	if(ch == DCC_INVALID_CHANNEL) strcat(str, "\n> Kill Log:  `Not Setuped`\n");
	else {
	    DCC_GetChannelName(ch, name);
		strcat(str, "\n> Kill Log:  `");
		strcat(str, name);
		strcat(str, "`\n");
	}
	strcat(str, "**");
	format(footer, sizeof(footer), "Checked by %s | %s", username, GetDate());
	format(title, sizeof(title), "NCRP Whitelisting & Logger Information");
	new DCC_Embed:embed = DCC_CreateEmbed(title, str);
    DCC_SetEmbedColor(embed, 0x0000FFFF);
    DCC_SetEmbedFooter(embed, footer);
    DCC_SetEmbedImage(embed, "https://rjryt.github.io/images/ncrpbanner.gif");
    return DCC_SendChannelEmbedMessage(channel, embed);
}
DCMD:createvoucher(author, channel, params[])
{
	new choice, count = 0, code, type, str[300], item;
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
    if(sscanf(params, "iii", item, choice, count))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !createvoucher [type] [choice] [value]");
	    DCC_SendChannelMessage(channel, "```\n\
		Avilable Type: \n1. Public\n2. Private\n\n\
		Avilable Choice: \n1. 1 month platinum vip\n2. 1 month gold vip\n3. 1 month silver vip\n4. 1 month bronze vip\n5. gold voucher\n6. Diamond voucher\n7. WhiteMoney Voucher\n8. BlackMoney Voucher\n9. House Voucher\n10. Business voucher\n11. normal car voucher\n12. normal bike voucher\n13. Sport vehicle voucher\n14. Rare vehicle voucher\n\n\
		Avilable Value: \nIG account Uid for type \'private\'\nVoucher Limit(count of how many user can redeem code) for type \'public\'\n\
		\n```");
	    return 1;
	}
	switch(item) {
	    case 1: {
	    	//public
			switch(choice)
			{
	    		case VOUCHER_VIP_PLATINUM..VOUCHER_RARE_VEHICLE: {
	        		code = Random(11111, 99999);
	        		type = choice;
					if(!count) count = 1;
	        
	        		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO `vouchers` (`code`, `type`, `count`, `multiple`) VALUES('%i', '%i', '0', '%i')", code, type, count);
        			mysql_tquery(connectionID, queryBuffer);
	        
	        		format(str, sizeof(str), "> **New %s is generated with max claim limit %d**\n> **Voucher code:** || %d ||", GetVoucherType(type), count, code);
	        		DCC_SendChannelMessage(channel, str);
	        		return 1;
	    		}
	    		default: {
	    		    return DCC_SendChannelMessage(channel, "> Please enter a valid option.");
	    		}
			}
		}
		case 2: {
			//private
		    switch(choice)
			{
	    		case VOUCHER_VIP_PLATINUM..VOUCHER_RARE_VEHICLE: {
	        		code = Random(11111, 99999);
	        		type = choice;
					if(!count) return DCC_SendChannelMessage(channel, "`Please enter player uid, Usage: !createvoucher [type] [choice] [player uid]\nTip: Uid can take by using the command __!findacc__.`");

	        		mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO `vouchers` (`code`, `type`, `count`, `owner`) VALUES('%i', '%i', '0', '%i')", code, type, count);
        			mysql_tquery(connectionID, queryBuffer);

	        		format(str, sizeof(str), "> **New %s is generated for the user %d**\n> **Voucher Code:** || %d ||", GetVoucherType(type), count, code);
	        		DCC_SendChannelMessage(channel, str);
	        		return 1;
	    		}
	    		default: {
	    		    return DCC_SendChannelMessage(channel, "> Please enter a valid option.");
	    		}
			}
		}
		default: {
		    return DCC_SendChannelMessage(channel, "> Please enter a valid type.");
		}
	}
	return 1;
}
DCMD:createcoupon(author, channel, params[])
{
	new choice, count, str[100], itemname[24];
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
    if(sscanf(params, "iis[24]", choice, count, itemname))
	{
	    DCC_SendChannelMessage(channel, "> Usage: !createcoupon [choice] [max claim count] [Coupon name]");
	    DCC_SendChannelMessage(channel, "```\n\
		Avilable Choice: \n1. 1 month platinum vip\n2. 1 month gold vip\n3. 1 month silver vip\n4. 1 month bronze vip\n5. gold voucher\n6. Diamond voucher\n7. WhiteMoney Voucher\n8. BlackMoney Voucher\n9. House Voucher\n10. Business voucher\n11. normal car voucher\n12. normal bike voucher\n13. Sport vehicle voucher\n14. Rare vehicle voucher\n\n\
		The maximum Claim Count must be between 5 to 30\n\nThe coupon name need atleat 5 characters.\
		\n```");
	    return 1;
	}
	switch(choice)
	{
		case VOUCHER_VIP_PLATINUM..VOUCHER_RARE_VEHICLE: {
			if(!count) count = 1;

			mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "INSERT INTO `vouchers` (`Coupon`, `multiple`, `type`) VALUES('%s', '%i', '%i')", itemname, count, choice);
			mysql_tquery(connectionID, queryBuffer);

			format(str, sizeof(str), "> **New Coupon %s is generaged with max claim limit %d.**\n> **Code:**|| %s ||", GetVoucherType(choice), count, itemname);
			DCC_SendChannelMessage(channel, str);
			return 1;
		}
		default: {
 			return DCC_SendChannelMessage(channel, "> Please enter a valid choice.");
		}
	}
	return 1;
}
DCMD:findaccbydc(author, channel, params[])
{
	new user[MAX_PLAYER_NAME];
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
	if(sscanf(params, "s[24]", user))
	{
         DCC_SendChannelMessage(channel, "> Usage: !findaccbydc [mention]");
         return 1;
	}
	strdel(user, 0, 2);
	strdel(user, 18, 19);
	new DCC_User:User = DCC_FindUserById(user);
	if(User == DCC_INVALID_USER) return DCC_SendChannelMessage(channel, "> Please mention a valid discord user");
	new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT `uid`, `username` FROM `users` WHERE `discordid` = '%s'", user);
	mysql_tquery(connectionID, queryBuffer, "DCC_FindAccount", "ss", user, ch);
	return 1;
}
DCMD:findaccbyig(author, channel, params[])
{
	new user[MAX_PLAYER_NAME];
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
	if(sscanf(params, "s[24]", user))
	{
         DCC_SendChannelMessage(channel, "> Usage: !findaccbyig [ingame name]");
         return 1;
	}
	new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	mysql_format(connectionID, queryBuffer, sizeof(queryBuffer), "SELECT `uid`, `discordid`, `discordname` FROM `users` WHERE `username` = '%e'", user);
	mysql_tquery(connectionID, queryBuffer, "DCC_FindAccountByIg", "ss", user, ch);
	return 1;
}
DCMD:listvoucher(author, channel, params[])
{
	if(author != DCC_FindUserById(Dcc_RJRYT) && author != DCC_FindUserById(Dcc_BOSS) && author != DCC_FindUserById(Dcc_DRAGON) )
	{
	    DCC_SendChannelMessage(channel, "> This command only permitted to developers");
		return 1;
	}
	new ch[DCC_ID_SIZE];
	DCC_GetChannelId(channel, ch, sizeof(ch));
	mysql_tquery(connectionID, "SELECT * FROM `vouchers`", "ListVouchers", "s", ch);
	return 1;
}
DCMD:rjryt(author, channel, params[])
{
    if(author != DCC_FindUserById(Dcc_RJRYT)) return 1;
    SendMessageToDiscord(Dcc_CmdLog, "`Test...cmd logs` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_CmdLog, "`Test...announce` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_GChat, "`Test...g chat` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_SqlError, "`Test...sql` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_Logs, "`Test...other logs` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_wep_Logs, "`Test...wep logs` <@"Dcc_RJRYT">");\
    SendMessageToDiscord(Dcc_Whitelist, "`Test...mod log & cmds` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_Whitelist, "`Test...whitelist` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_KillLog, "`Test...kill log` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_GangChat, "`Test...gang log` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_FactionLog, "`Test...faction log` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_AdminLog, "`Test...admin log` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_CashLog, "`Test...cash log` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_Report, "`Test...dc report` <@"Dcc_RJRYT">");
    SendMessageToDiscord(Dcc_CheatLog, "`Test...cheat log` <@"Dcc_RJRYT">");
    return DCC_SendChannelMessage(channel, "> ***CHECK IT NOW***");
} 