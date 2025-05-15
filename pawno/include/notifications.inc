#define MAX_NOTIFICATIONS_ON_SCREEN  (10)
#define MAX_NOTIFICATION_MESSAGE    (320)
#define MAX_NOTIFICATION_TITLE      (64)
#define MAX_TIME_ON_SCREEN          (10)

enum NotificationInfo
{ 
    NT_Icon[32], 
    NT_Title[MAX_NOTIFICATION_TITLE], 
    NT_Message[MAX_NOTIFICATION_MESSAGE], 
    NT_Lines 
}
static notificationInfo[MAX_PLAYERS][MAX_NOTIFICATIONS_ON_SCREEN][NotificationInfo], 
    PlayerText:notificationTxd[MAX_PLAYERS][MAX_NOTIFICATIONS_ON_SCREEN * 6], 
    notificationIndex[MAX_PLAYERS];

// Macro for defining notification-related forwarded functions
#define notify::%0(%1) forward %0(%1); public %0(%1)

// Character width table for text size calculation
static const TxdCharacters[] = 
{
    0,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,12,
    12,12,12,12,12,12,12,13,13,28,28,28,28,8,17,17,30,28,28,12,9,21,28,14,28,28,
    28,28,28,28,28,28,13,13,30,30,30,30,10,25,23,21,24,22,20,24,24,17,20,22,20,
    30,27,27,26,26,24,23,24,31,23,31,24,23,21,28,33,33,14,28,10,11,12,9,11,10,
    10,12,12,7,7,13,5,18,12,10,12,11,10,12,8,13,13,18,17,13,12,30,30,37,35,37,
    25,25,25,25,33,21,24,24,24,24,17,17,17,17,27,27,27,27,31,31,31,31,11,11,11,
    11,11,20,9,10,10,10,10,7,7,7,7,10,10,10,10,13,13,13,13,27,12,30
};

// Calculates the number of lines needed for a message based on its width
stock GetNT_MessageNT_Lines(const string:message[], width=500) 
{
    new size = 0, lines = 1, i = -1, lastSpace = 0;

    while(message[++i]) 
    {
        size += TxdCharacters[message[i]];

        switch(message[i]) 
        {
            case ' ': 
                lastSpace = i;
            default: 
                if(size >= width) 
                    ++lines, 
                    size -= width, 
                    size += i - lastSpace;
        }
    }
    return lines;
}

// Creates a notification for a player with a title, message, and optional icon
stock ShowNotification(const playerid, const string:title[], const string:message[], const string:icon[] = "hud:radar_triads") 
{
    // Shift existing notifications up to make room for the new one
    for(new x = -1; ++x < notificationIndex[playerid];) 
    {
        for(new i = -1; ++i < 6;) PlayerTextDrawDestroy(playerid, notificationTxd[playerid][(x * 6) + i]);
        notificationInfo[playerid][notificationIndex[playerid] - x] = notificationInfo[playerid][(notificationIndex[playerid] - x) - 1];
    }

    // Store new notification data
    strmid(notificationInfo[playerid][0][NT_Title], title, 0, MAX_NOTIFICATION_TITLE);
    strmid(notificationInfo[playerid][0][NT_Message], message, 0, MAX_NOTIFICATION_MESSAGE);
    strmid(notificationInfo[playerid][0][NT_Icon], icon, 0, 32); // Adjusted to match NT_Icon array size
    notificationInfo[playerid][0][NT_Lines] = GetNT_MessageNT_Lines(message);

    ++notificationIndex[playerid];

    // Create text draws for all notifications
    new Float:static_y = 0.0;
    for(new x = -1; ++x < notificationIndex[playerid];) 
    {
        CreateNotification(playerid, x, x * 6, static_y);
        static_y += (notificationInfo[playerid][x][NT_Lines] * 7.5) + 25.0;
    }
    PlayerPlaySound(playerid, 1052, 0.0, 0.0, 0.0);
    SetTimerEx(#DestroyNotification, MAX_TIME_ON_SCREEN * 1000, false, #i, playerid);
    return 1;
}

// Destroys the oldest notification for a player
notify::DestroyNotification(playerid) 
{
    if(!notificationIndex[playerid]) return 1;
    --notificationIndex[playerid];
    for(new i = -1; ++i < 6;) PlayerTextDrawDestroy(playerid, notificationTxd[playerid][(notificationIndex[playerid] * 6) + i]);
    StopAudioStreamForPlayer(playerid);
    return 1;
}

// Creates the text draws for a single notification
stock CreateNotification(const playerid, index, i, const Float:static_y) 
{
    new lines = notificationInfo[playerid][index][NT_Lines], Float:y = (lines * 7.5) + static_y;

    // Background box
    notificationTxd[playerid][i] = CreatePlayerTextDraw(playerid, 29.42, 292.73 - y, "box");
    PlayerTextDrawLetterSize(playerid, notificationTxd[playerid][i], 0.0, 2.0 + (lines * 0.9));
    PlayerTextDrawTextSize(playerid, notificationTxd[playerid][i], 132.0, 0.0);
    PlayerTextDrawAlignment(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawColor(playerid, notificationTxd[playerid][i], -1);
    PlayerTextDrawUseBox(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawBoxColor(playerid, notificationTxd[playerid][i], 113);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawSetOutline(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawBackgroundColor(playerid, notificationTxd[playerid][i], 255);
    PlayerTextDrawFont(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawSetProportional(playerid, notificationTxd[playerid][i], 1); 
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawShow(playerid, notificationTxd[playerid][i]);

    // Shadow effect
    notificationTxd[playerid][++i] = CreatePlayerTextDraw(playerid, 27.84, 298.5 - y, "particle:lamp_shad_64");
    PlayerTextDrawLetterSize(playerid, notificationTxd[playerid][i], 0.0, 0.0);
    PlayerTextDrawTextSize(playerid, notificationTxd[playerid][i], 109.0, 15.0 + (lines * 7.2));
    PlayerTextDrawAlignment(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawColor(playerid, notificationTxd[playerid][i], -16777184);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawSetOutline(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawBackgroundColor(playerid, notificationTxd[playerid][i], 255);
    PlayerTextDrawFont(playerid, notificationTxd[playerid][i], 4);
    PlayerTextDrawSetProportional(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawShow(playerid, notificationTxd[playerid][i]);

    // NT_Icon background box
    notificationTxd[playerid][++i] = CreatePlayerTextDraw(playerid, 29.34, 292.7 - y, "box");
    PlayerTextDrawLetterSize(playerid, notificationTxd[playerid][i], 0.0, 1.428);
    PlayerTextDrawTextSize(playerid, notificationTxd[playerid][i], 44.0, 0.0);
    PlayerTextDrawAlignment(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawColor(playerid, notificationTxd[playerid][i], -1);
    PlayerTextDrawUseBox(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawBoxColor(playerid, notificationTxd[playerid][i], 113);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawSetOutline(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawBackgroundColor(playerid, notificationTxd[playerid][i], 255);
    PlayerTextDrawFont(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawSetProportional(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawShow(playerid, notificationTxd[playerid][i]);

    // NT_Icon sprite
    notificationTxd[playerid][++i] = CreatePlayerTextDraw(playerid, 29.69, 292.83 - y, notificationInfo[playerid][index][NT_Icon]);
    PlayerTextDrawLetterSize(playerid, notificationTxd[playerid][i], 0.0, 0.0);
    PlayerTextDrawTextSize(playerid, notificationTxd[playerid][i], 13.0, 13.0);
    PlayerTextDrawAlignment(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawColor(playerid, notificationTxd[playerid][i], -1);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawSetOutline(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawBackgroundColor(playerid, notificationTxd[playerid][i], 255);
    PlayerTextDrawFont(playerid, notificationTxd[playerid][i], 4);
    PlayerTextDrawSetProportional(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawShow(playerid, notificationTxd[playerid][i]);

    // NT_Title text
    notificationTxd[playerid][++i] = CreatePlayerTextDraw(playerid, 47.47, 291.44 - y, notificationInfo[playerid][index][NT_Title]);
    PlayerTextDrawLetterSize(playerid, notificationTxd[playerid][i], 0.134, 0.861);
    PlayerTextDrawAlignment(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawColor(playerid, notificationTxd[playerid][i], -1);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawSetOutline(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawBackgroundColor(playerid, notificationTxd[playerid][i], 255);
    PlayerTextDrawFont(playerid, notificationTxd[playerid][i], 2);
    PlayerTextDrawSetProportional(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawShow(playerid, notificationTxd[playerid][i]);

    // NT_Message text
    notificationTxd[playerid][++i] = CreatePlayerTextDraw(playerid, 30.61, 308.96 - y, notificationInfo[playerid][index][NT_Message]);
    PlayerTextDrawLetterSize(playerid, notificationTxd[playerid][i], 0.145, 0.887);
    PlayerTextDrawTextSize(playerid, notificationTxd[playerid][i], 132.0, 0.0);
    PlayerTextDrawAlignment(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawColor(playerid, notificationTxd[playerid][i], -1);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawSetOutline(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawBackgroundColor(playerid, notificationTxd[playerid][i], 255);
    PlayerTextDrawFont(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawSetProportional(playerid, notificationTxd[playerid][i], 1);
    PlayerTextDrawSetShadow(playerid, notificationTxd[playerid][i], 0);
    PlayerTextDrawShow(playerid, notificationTxd[playerid][i]);
    return true;
}

// Resets notification index when a player connects
public OnPlayerConnect(playerid)
{
    notificationIndex[playerid] = 0;

    #if defined NT_OnPlayerConnect
        return NT_OnPlayerConnect(playerid);
    #else
        return 1;
    #endif
}
#if defined _ALS_OnPlayerConnect
    #undef OnPlayerConnect
#else
    #define _ALS_OnPlayerConnect
#endif

#define OnPlayerConnect NT_OnPlayerConnect
#if defined NT_OnPlayerConnect
    forward NT_OnPlayerConnect(playerid);
#endif