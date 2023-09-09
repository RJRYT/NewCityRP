//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//

// 		    		  NCRP CHATBOT SYSTEM         		 //

// 		  Copyright (c) 2021, by CODROID DEVELOPERS      //

//               Owners & Developers: RJRYT		         //

//	  THIS SCRIPT WORKS ON MOBILE AS WELL AS COMPUTER.   //

//  			     All rights reserved.                //

//~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~//
#define FILTERSCRIPT
#include <a_samp>
#include <a_http>
#include <sscanf2>
#pragma disablerecursion

// --- Function Shortcuts --- //
#define SCM 	SendClientMessage
#define RJRYT_CB_CALL:%0(%1) \
	forward %0(%1);\
	public %0(%1)

// --- Color Shotcuts --- //
#define WHITE				"{FFFFFF}"
#define GREY				"{AFAFAF}"
#define RED					"{FF0000}"
#define GREEN				"{3dcc3f}"
#define YELLOW    			"{FFFF00}"
#define PINK			    "{FF66FF}"
#define BLUE 				"{9DCEFF}"
#define ROYAL_BLUE 			"{9999FF}"
#define LIGHTRED            "{FF000A}"
#define TEAL				"{00AAAA}"
#define CYAN				"{40FFFF}"

#define COLOR_GRAD2 		0xBFC0C2FF
#define COLOR_DARKGOLD 		0x808000AA
#define COLOR_NAVYBLUE	    0x089DCEFF
#define COLOR_GRAD1 		0xB4B5B7FF
#define COLOR_WHITE 		0xFFFFFFFF
#define COLOR_SYNTAX        0xAFAFAFFF

// --- Null Checker --- //
#define isNull(%1) \
                ((!(%1[0])) || (((%1[0]) == '\1') && (!(%1[1]))))

// --- Variables --- //
new CB_PEnabledChatBot[MAX_PLAYERS] = 0;
new api[20] = "api.brainshop.ai";
new bid = 164602;
new key[20] = "usweDVoDWHhoWSDB";

// --- Public Functions --- //
public OnFilterScriptInit()
{
	print("--------------------------------------");
	print(" SA-MP ChatBot System by RJRYT Started");
	print("--------------------------------------");
	return 1;
}

public OnPlayerSpawn(playerid)
{
	SCM(playerid, -1, "");
	SCM(playerid, -1, "");
	SCM(playerid, -1, "");
	SCM(playerid, COLOR_NAVYBLUE, "SA-MP ChatBot System By RJRYT is loaded.");
	SCM(playerid, COLOR_DARKGOLD, "========================================");
	SCM(playerid, COLOR_NAVYBLUE, "> "BLUE"Use "PINK"/chatbot"BLUE" To start chat bot");
	return 1;
}

public OnPlayerText(playerid, text[])
{
	if(isNull(text)) return 0;
	if(CB_PEnabledChatBot[playerid] == 1) //Checking is chat bot is enabled
	{
	    return PostBotMessage(playerid, text);
	}
	return 0;
}

stock RemoveSpace(arg[])
{
    new pos;
    if (strfind(arg, " ", true) != -1)
    {
        pos = strfind(arg, " ", true);
        strdel(arg, pos, pos+1);
        strins(arg, "+", pos, 240);
        RemoveSpace(arg);
    }
    else{
         return arg;
    }
    return arg;
}

RJRYT_CB_CALL:PostBotMessage(playerid, msg[])
{
    new ReturnStr[500];
    strcat(ReturnStr, msg, sizeof(ReturnStr));
    format(ReturnStr, sizeof(ReturnStr), "You: "GREEN"%s", ReturnStr);
    SCM(playerid, COLOR_WHITE, ReturnStr);
	new chatapi[500];
	RemoveSpace(msg);
	format(chatapi, sizeof(chatapi), "%s/get?bid=%d&key=%s&uid=%d&msg=%s",api, bid, key, playerid, msg);
	HTTP(playerid, HTTP_GET, chatapi, "", "ChatApiRespond");
	return 1;
}

RJRYT_CB_CALL:ChatApiRespond(index, response_code, data[])
{
    if( response_code == 200 )
    {
        new
            start_pos = strfind( data, "{\"cnt\":\"" ) + 8,
            end_pos = strfind( data, "\"}", .pos = start_pos ),
            result[ 500 ];

        strmid( result, data,start_pos,end_pos );
        format(result, sizeof(result), "Bot: "GREEN"%s", result);
        SCM(index, COLOR_WHITE, result);
    }
    else
    {
        SCM(index, -1, "Somthing bad is happened, Check after some times.");
    }
}

public OnPlayerCommandText(playerid, cmdtext[])
{
	if (strcmp("/chatbot", cmdtext, true, 10) == 0)
	{
		if(CB_PEnabledChatBot[playerid] == 1)
		{
		    SCM(playerid, COLOR_WHITE, ""BLUE"Chat Bot System is by"PINK" RJRYT "BLUE"is Stopped.");
            CB_PEnabledChatBot[playerid] = 0;
            return 1;
		} else {
		    SCM(playerid, COLOR_WHITE, ""BLUE"Chat Bot System is by"PINK" RJRYT "BLUE"is Loaded.");
		    SCM(playerid, COLOR_WHITE, "Type in chatbox to chat with bot.");
            CB_PEnabledChatBot[playerid] = 1;
            return 1;
		}
	}
	return 0;
}
