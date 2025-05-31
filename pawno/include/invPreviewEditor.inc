
/***
 *     /$$                      /$$$$$$$                                /$$                         /$$$$$$$$       /$$ /$$   /$$                         /$$                    
 *    |__/                     | $$__  $$                              |__/                        | $$_____/      | $$|__/  | $$                        |__/                    
 *     /$$ /$$$$$$$  /$$    /$$| $$  \ $$ /$$$$$$   /$$$$$$  /$$    /$$ /$$  /$$$$$$  /$$  /$$  /$$| $$        /$$$$$$$ /$$ /$$$$$$    /$$$$$$   /$$$$$$  /$$ /$$$$$$$   /$$$$$$$
 *    | $$| $$__  $$|  $$  /$$/| $$$$$$$//$$__  $$ /$$__  $$|  $$  /$$/| $$ /$$__  $$| $$ | $$ | $$| $$$$$    /$$__  $$| $$|_  $$_/   /$$__  $$ /$$__  $$| $$| $$__  $$ /$$_____/
 *    | $$| $$  \ $$ \  $$/$$/ | $$____/| $$  \__/| $$$$$$$$ \  $$/$$/ | $$| $$$$$$$$| $$ | $$ | $$| $$__/   | $$  | $$| $$  | $$    | $$  \ $$| $$  \__/| $$| $$  \ $$| $$      
 *    | $$| $$  | $$  \  $$$/  | $$     | $$      | $$_____/  \  $$$/  | $$| $$_____/| $$ | $$ | $$| $$      | $$  | $$| $$  | $$ /$$| $$  | $$| $$      | $$| $$  | $$| $$      
 *    | $$| $$  | $$   \  $/   | $$     | $$      |  $$$$$$$   \  $/   | $$|  $$$$$$$|  $$$$$/$$$$/| $$$$$$$$|  $$$$$$$| $$  |  $$$$/|  $$$$$$/| $$ /$$  | $$| $$  | $$|  $$$$$$$
 *    |__/|__/  |__/    \_/    |__/     |__/       \_______/    \_/    |__/ \_______/ \_____/\___/ |________/ \_______/|__/   \___/   \______/ |__/|__/  |__/|__/  |__/ \_______/
 *                                                                                                                                                                               
 *    invPreviewEditor.inc                                                                                                                                                                            
 *    Created for New City Roleplay - 29/05/2025 @ 01:10 PM                                                                                                                                                                           
 *                                                                                                                                                                               
 *    Usage                                                                                                                                                                           
 *    ShowInvItemEditor(playerid, modelid, 0.0, 0.0, 0.0, 1.0);                                                                                                                                                                           
 *                                                                                                                                                                               
 *    Callback                                                                                                                                                                           
 *    public OnInvItemEditorSave(playerid, modelid, Float:x, Float:y, Float:z, Float:zoom)
 *    {
 *        printf("Player %d saved model %d with rotations X: %.2f, Y: %.2f, Z: %.2f, Zoom: %.2f",
 *            playerid, modelid, x, y, z, zoom);
 *        return 1;
 *    }                                                                                                                                                                        
 */

///////////////////////////////////////////////////////////////////////////////////////////////////

/***
 *     /$$$$$$$             /$$$$$$  /$$                              
 *    | $$__  $$           /$$__  $$|__/                              
 *    | $$  \ $$  /$$$$$$ | $$  \__/ /$$ /$$$$$$$   /$$$$$$   /$$$$$$$
 *    | $$  | $$ /$$__  $$| $$$$    | $$| $$__  $$ /$$__  $$ /$$_____/
 *    | $$  | $$| $$$$$$$$| $$_/    | $$| $$  \ $$| $$$$$$$$|  $$$$$$ 
 *    | $$  | $$| $$_____/| $$      | $$| $$  | $$| $$_____/ \____  $$
 *    | $$$$$$$/|  $$$$$$$| $$      | $$| $$  | $$|  $$$$$$$ /$$$$$$$/
 *    |_______/  \_______/|__/      |__/|__/  |__/ \_______/|_______/ 
 *                                                                                                                                   
 */
#if defined __NCRP_Inv_Preview_Editor
	#endinput
#endif
#define __NCRP_Inv_Preview_Editor

#if !defined _samp_included
	#tryinclude <a_samp>
	#if !defined _samp_included
		#error could not locate a_samp.inc file, please check your server includes
	#endif
#endif
/***
 *     /$$$$$$$$                                            
 *    | $$_____/                                            
 *    | $$       /$$$$$$$  /$$   /$$ /$$$$$$/$$$$   /$$$$$$$
 *    | $$$$$   | $$__  $$| $$  | $$| $$_  $$_  $$ /$$_____/
 *    | $$__/   | $$  \ $$| $$  | $$| $$ \ $$ \ $$|  $$$$$$ 
 *    | $$      | $$  | $$| $$  | $$| $$ | $$ | $$ \____  $$
 *    | $$$$$$$$| $$  | $$|  $$$$$$/| $$ | $$ | $$ /$$$$$$$/
 *    |________/|__/  |__/ \______/ |__/ |__/ |__/|_______/ 
 *                                                                                                                   
 */
// Player data enum for editor state
enum g_ePlayerEditorData {
    g_eEditorModel,
    Float:g_eEditorX,
    Float:g_eEditorY,
    Float:g_eEditorZ,
    Float:g_eEditorZoom,
    g_eEditorSelected,
    g_eEditorIgnore,
    g_eEditorTime,
    g_eEditorShown
};

/***
 *     /$$    /$$                    /$$           /$$       /$$                    
 *    | $$   | $$                   |__/          | $$      | $$                    
 *    | $$   | $$ /$$$$$$   /$$$$$$  /$$  /$$$$$$ | $$$$$$$ | $$  /$$$$$$   /$$$$$$$
 *    |  $$ / $$/|____  $$ /$$__  $$| $$ |____  $$| $$__  $$| $$ /$$__  $$ /$$_____/
 *     \  $$ $$/  /$$$$$$$| $$  \__/| $$  /$$$$$$$| $$  \ $$| $$| $$$$$$$$|  $$$$$$ 
 *      \  $$$/  /$$__  $$| $$      | $$ /$$__  $$| $$  | $$| $$| $$_____/ \____  $$
 *       \  $/  |  $$$$$$$| $$      | $$|  $$$$$$$| $$$$$$$/| $$|  $$$$$$$ /$$$$$$$/
 *        \_/    \_______/|__/      |__/ \_______/|_______/ |__/ \_______/|_______/ 
 *                                                                                                                                                                  
 */
static stock g_ePlayerEditor[MAX_PLAYERS][g_ePlayerEditorData];
new PlayerText: g_InvItemRotEditTD[MAX_PLAYERS][13];

/***
 *     /$$$$$$$$                              /$$     /$$                              
 *    | $$_____/                             | $$    |__/                              
 *    | $$    /$$   /$$ /$$$$$$$   /$$$$$$$ /$$$$$$   /$$  /$$$$$$  /$$$$$$$   /$$$$$$$
 *    | $$$$$| $$  | $$| $$__  $$ /$$_____/|_  $$_/  | $$ /$$__  $$| $$__  $$ /$$_____/
 *    | $$__/| $$  | $$| $$  \ $$| $$        | $$    | $$| $$  \ $$| $$  \ $$|  $$$$$$ 
 *    | $$   | $$  | $$| $$  | $$| $$        | $$ /$$| $$| $$  | $$| $$  | $$ \____  $$
 *    | $$   |  $$$$$$/| $$  | $$|  $$$$$$$  |  $$$$/| $$|  $$$$$$/| $$  | $$ /$$$$$$$/
 *    |__/    \______/ |__/  |__/ \_______/   \___/  |__/ \______/ |__/  |__/|_______/ 
 *                                                                                                                                                                     
 */
// Show the editor and create textdraws
stock ShowInvItemEditor(playerid, modelid, Float:x = 0.0, Float:y = 0.0, Float:z = 0.0, Float:zoom = 1.0)
{
    if (!IsPlayerConnected(playerid))
	    return 0;

    if (g_ePlayerEditor[playerid][g_eEditorShown])
	{
	    HideInvItemEditor(playerid);
	}

    // Store initial values
    g_ePlayerEditor[playerid][g_eEditorModel] = modelid;
    g_ePlayerEditor[playerid][g_eEditorX] = x;
    g_ePlayerEditor[playerid][g_eEditorY] = y;
    g_ePlayerEditor[playerid][g_eEditorZ] = z;
    g_ePlayerEditor[playerid][g_eEditorZoom] = zoom;
    g_ePlayerEditor[playerid][g_eEditorSelected] = 0; // Default to X
    g_ePlayerEditor[playerid][g_eEditorTime] = GetTickCount();
    g_ePlayerEditor[playerid][g_eEditorShown] = true;

    // Create all textdraws
    g_InvItemRotEditTD[playerid][0] = CreatePlayerTextDraw(playerid, 222.000, 131.000, "_");
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][0], 193.000, 255.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][0], 1);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][0], 1887473844);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][0], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][0], -1);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][0], 5);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][0], 0);
    PlayerTextDrawSetPreviewModel(playerid, g_InvItemRotEditTD[playerid][0], 18000);
    PlayerTextDrawSetPreviewRot(playerid, g_InvItemRotEditTD[playerid][0], 0.000, 0.000, 0.000, 1.000);
    PlayerTextDrawSetPreviewVehCol(playerid, g_InvItemRotEditTD[playerid][0], 0, 0);

    g_InvItemRotEditTD[playerid][1] = CreatePlayerTextDraw(playerid, 318.000, 135.000, "INV ITEM EDITOR");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][1], 0.526, 2.199);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][1], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][1], -16776961);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][1], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][1], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][1], 2);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][1], 1);

    g_InvItemRotEditTD[playerid][2] = CreatePlayerTextDraw(playerid, 214.000, 150.000, "-");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][2], 16.917, 1.098);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][2], 85.000, 7.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][2], 1);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][2], -1);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][2], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][2], 2);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][2], 1);

    g_InvItemRotEditTD[playerid][3] = CreatePlayerTextDraw(playerid, 267.000, 163.000, "_");
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][3], 103.000, 129.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][3], 1);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][3], -1);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][3], 1768516020);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][3], 5);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][3], 0);
    PlayerTextDrawSetPreviewModel(playerid, g_InvItemRotEditTD[playerid][3], modelid);
    PlayerTextDrawSetPreviewRot(playerid, g_InvItemRotEditTD[playerid][3], x, y, z, zoom);
    PlayerTextDrawSetPreviewVehCol(playerid, g_InvItemRotEditTD[playerid][3], 0, 0);

    g_InvItemRotEditTD[playerid][4] = CreatePlayerTextDraw(playerid, 368.000, 274.000, "amount");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][4], 0.419, 1.899);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][4], 3);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][4], -1);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][4], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][4], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][4], 1);

    g_InvItemRotEditTD[playerid][5] = CreatePlayerTextDraw(playerid, 279.000, 308.000, "+");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][5], 0.646, 2.697);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][5], 15.000, 20.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][5], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][5], -1);
    PlayerTextDrawUseBox(playerid, g_InvItemRotEditTD[playerid][5], 1);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][5], 1768515940);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][5], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][5], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][5], 1);
    PlayerTextDrawSetSelectable(playerid, g_InvItemRotEditTD[playerid][5], 1);

    g_InvItemRotEditTD[playerid][6] = CreatePlayerTextDraw(playerid, 358.000, 308.000, "-");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][6], 0.639, 2.690);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][6], 15.000, 20.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][6], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][6], -1);
    PlayerTextDrawUseBox(playerid, g_InvItemRotEditTD[playerid][6], 1);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][6], 1768515940);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][6], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][6], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][6], 1);
    PlayerTextDrawSetSelectable(playerid, g_InvItemRotEditTD[playerid][6], 1);

    g_InvItemRotEditTD[playerid][7] = CreatePlayerTextDraw(playerid, 318.500, 308.000, "8.345");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][7], 0.287, 2.697);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][7], 15.000, 31.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][7], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][7], -1);
    PlayerTextDrawUseBox(playerid, g_InvItemRotEditTD[playerid][7], 1);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][7], 1768515940);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][7], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][7], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][7], 1);

    g_InvItemRotEditTD[playerid][8] = CreatePlayerTextDraw(playerid, 392.000, 184.500, "X");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][8], 0.639, 2.690);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][8], 15.000, 20.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][8], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][8], -1);
    PlayerTextDrawUseBox(playerid, g_InvItemRotEditTD[playerid][8], 1);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][8], -13889642);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][8], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][8], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][8], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][8], 1);
    PlayerTextDrawSetSelectable(playerid, g_InvItemRotEditTD[playerid][8], 1);

    g_InvItemRotEditTD[playerid][9] = CreatePlayerTextDraw(playerid, 392.000, 246.000, "Y");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][9], 0.639, 2.690);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][9], 15.000, 20.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][9], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][9], -1);
    PlayerTextDrawUseBox(playerid, g_InvItemRotEditTD[playerid][9], 1);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][9], 1768515940);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][9], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][9], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][9], 1);
    PlayerTextDrawSetSelectable(playerid, g_InvItemRotEditTD[playerid][9], 1);

    g_InvItemRotEditTD[playerid][10] = CreatePlayerTextDraw(playerid, 245.000, 184.500, "Z");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][10], 0.639, 2.690);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][10], 15.000, 20.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][10], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][10], -1);
    PlayerTextDrawUseBox(playerid, g_InvItemRotEditTD[playerid][10], 1);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][10], 1768515940);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][10], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][10], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][10], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][10], 1);
    PlayerTextDrawSetSelectable(playerid, g_InvItemRotEditTD[playerid][10], 1);

    g_InvItemRotEditTD[playerid][11] = CreatePlayerTextDraw(playerid, 245.000, 246.000, "S");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][11], 0.639, 2.690);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][11], 15.000, 20.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][11], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][11], -1);
    PlayerTextDrawUseBox(playerid, g_InvItemRotEditTD[playerid][11], 1);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][11], 1768515940);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][11], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][11], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][11], 1);
    PlayerTextDrawSetSelectable(playerid, g_InvItemRotEditTD[playerid][11], 1);

    g_InvItemRotEditTD[playerid][12] = CreatePlayerTextDraw(playerid, 318.500, 349.000, "SAVE");
    PlayerTextDrawLetterSize(playerid, g_InvItemRotEditTD[playerid][12], 0.639, 2.690);
    PlayerTextDrawTextSize(playerid, g_InvItemRotEditTD[playerid][12], 20.000, 99.000);
    PlayerTextDrawAlignment(playerid, g_InvItemRotEditTD[playerid][12], 2);
    PlayerTextDrawColor(playerid, g_InvItemRotEditTD[playerid][12], -1);
    PlayerTextDrawUseBox(playerid, g_InvItemRotEditTD[playerid][12], 1);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][12], 1768515940);
    PlayerTextDrawSetShadow(playerid, g_InvItemRotEditTD[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, g_InvItemRotEditTD[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, g_InvItemRotEditTD[playerid][12], 150);
    PlayerTextDrawFont(playerid, g_InvItemRotEditTD[playerid][12], 1);
    PlayerTextDrawSetProportional(playerid, g_InvItemRotEditTD[playerid][12], 1);
    PlayerTextDrawSetSelectable(playerid, g_InvItemRotEditTD[playerid][12], 1);

    // Set initial value display (X rotation)
    new str[16];
    format(str, sizeof(str), "%.2f", x);
    PlayerTextDrawSetString(playerid, g_InvItemRotEditTD[playerid][7], str);

    // Highlight X button as default
    UpdateEditorHighlight(playerid);

    // Show all textdraws
    for(new i = 0; i < 13; i++)
    {
        PlayerTextDrawShow(playerid, g_InvItemRotEditTD[playerid][i]);
    }

    // Enable textdraw selection
    SelectTextDraw(playerid, -1);
    return 1;
}

// Hide the editor and destroy textdraws
stock HideInvItemEditor(playerid)
{
    if (!IsPlayerConnected(playerid) || !g_ePlayerEditor[playerid][g_eEditorShown])
	    return 0;

    // Hide and destroy all textdraws
    for(new i = 0; i < 13; i++)
    {
        if (g_InvItemRotEditTD[playerid][i] != PlayerText:INVALID_TEXT_DRAW) {
            PlayerTextDrawDestroy(playerid, g_InvItemRotEditTD[playerid][i]);
            g_InvItemRotEditTD[playerid][i] = PlayerText:INVALID_TEXT_DRAW;
        }
    }
    g_ePlayerEditor[playerid][g_eEditorModel] = -1;
    g_ePlayerEditor[playerid][g_eEditorX] = 0.0;
    g_ePlayerEditor[playerid][g_eEditorY] = 0.0;
    g_ePlayerEditor[playerid][g_eEditorZ] = 0.0;
    g_ePlayerEditor[playerid][g_eEditorZoom] = 1.0;
    g_ePlayerEditor[playerid][g_eEditorSelected] = 0; 
    g_ePlayerEditor[playerid][g_eEditorIgnore] = true; 
    g_ePlayerEditor[playerid][g_eEditorShown] = false;
    CancelSelectTextDraw(playerid);
    return 1;
}

// Update button highlights
stock UpdateEditorHighlight(playerid)
{
    new selected = g_ePlayerEditor[playerid][g_eEditorSelected];
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][8], (selected == 0) ? -13889642 : 1768515940);
    PlayerTextDrawHide(playerid, g_InvItemRotEditTD[playerid][8]);
    PlayerTextDrawShow(playerid, g_InvItemRotEditTD[playerid][8]);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][9], (selected == 1) ? -13889642 : 1768515940);
    PlayerTextDrawHide(playerid, g_InvItemRotEditTD[playerid][9]);
    PlayerTextDrawShow(playerid, g_InvItemRotEditTD[playerid][9]);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][10], (selected == 2) ? -13889642 : 1768515940);
    PlayerTextDrawHide(playerid, g_InvItemRotEditTD[playerid][10]);
    PlayerTextDrawShow(playerid, g_InvItemRotEditTD[playerid][10]);
    PlayerTextDrawBoxColor(playerid, g_InvItemRotEditTD[playerid][11], (selected == 3) ? -13889642 : 1768515940);
    PlayerTextDrawHide(playerid, g_InvItemRotEditTD[playerid][11]);
    PlayerTextDrawShow(playerid, g_InvItemRotEditTD[playerid][11]);
}

// Update value display
stock UpdateEditorValueDisplay(playerid)
{
    new str[16], Float:value;
    switch (g_ePlayerEditor[playerid][g_eEditorSelected]) {
        case 0: value = g_ePlayerEditor[playerid][g_eEditorX];
        case 1: value = g_ePlayerEditor[playerid][g_eEditorY];
        case 2: value = g_ePlayerEditor[playerid][g_eEditorZ];
        case 3: value = g_ePlayerEditor[playerid][g_eEditorZoom];
    }
    format(str, sizeof(str), "%.2f", value);
    PlayerTextDrawSetString(playerid, g_InvItemRotEditTD[playerid][7], str);
}

// Adjust values and update preview
stock IncrementEditorValue(playerid)
{
    switch (g_ePlayerEditor[playerid][g_eEditorSelected]) {
        case 0: g_ePlayerEditor[playerid][g_eEditorX] = floatadd(g_ePlayerEditor[playerid][g_eEditorX], 1.0);
        case 1: g_ePlayerEditor[playerid][g_eEditorY] = floatadd(g_ePlayerEditor[playerid][g_eEditorY], 1.0);
        case 2: g_ePlayerEditor[playerid][g_eEditorZ] = floatadd(g_ePlayerEditor[playerid][g_eEditorZ], 1.0);
        case 3: g_ePlayerEditor[playerid][g_eEditorZoom] = floatadd(g_ePlayerEditor[playerid][g_eEditorZoom], 0.10);
    }
    PlayerTextDrawSetPreviewRot(playerid, g_InvItemRotEditTD[playerid][3],
        g_ePlayerEditor[playerid][g_eEditorX],
        g_ePlayerEditor[playerid][g_eEditorY],
        g_ePlayerEditor[playerid][g_eEditorZ],
        g_ePlayerEditor[playerid][g_eEditorZoom]);
    PlayerTextDrawHide(playerid, g_InvItemRotEditTD[playerid][3]);
    PlayerTextDrawShow(playerid, g_InvItemRotEditTD[playerid][3]);
    UpdateEditorValueDisplay(playerid);
}
stock DecrementEditorValue(playerid)
{
    switch (g_ePlayerEditor[playerid][g_eEditorSelected]) {
        case 0: g_ePlayerEditor[playerid][g_eEditorX] = floatsub(g_ePlayerEditor[playerid][g_eEditorX], 1.0);
        case 1: g_ePlayerEditor[playerid][g_eEditorY] = floatsub(g_ePlayerEditor[playerid][g_eEditorY], 1.0);
        case 2: g_ePlayerEditor[playerid][g_eEditorZ] = floatsub(g_ePlayerEditor[playerid][g_eEditorZ], 1.0);
        case 3: g_ePlayerEditor[playerid][g_eEditorZoom] = floatsub(g_ePlayerEditor[playerid][g_eEditorZoom], 0.10);
    }
    PlayerTextDrawSetPreviewRot(playerid, g_InvItemRotEditTD[playerid][3],
        g_ePlayerEditor[playerid][g_eEditorX],
        g_ePlayerEditor[playerid][g_eEditorY],
        g_ePlayerEditor[playerid][g_eEditorZ],
        g_ePlayerEditor[playerid][g_eEditorZoom]);
    PlayerTextDrawHide(playerid, g_InvItemRotEditTD[playerid][3]);
    PlayerTextDrawShow(playerid, g_InvItemRotEditTD[playerid][3]);
    UpdateEditorValueDisplay(playerid);
}

/***
 *      /$$$$$$            /$$ /$$ /$$                           /$$                
 *     /$$__  $$          | $$| $$| $$                          | $$                
 *    | $$  \__/  /$$$$$$ | $$| $$| $$$$$$$   /$$$$$$   /$$$$$$$| $$   /$$  /$$$$$$$
 *    | $$       |____  $$| $$| $$| $$__  $$ |____  $$ /$$_____/| $$  /$$/ /$$_____/
 *    | $$        /$$$$$$$| $$| $$| $$  \ $$  /$$$$$$$| $$      | $$$$$$/ |  $$$$$$ 
 *    | $$    $$ /$$__  $$| $$| $$| $$  | $$ /$$__  $$| $$      | $$_  $$  \____  $$
 *    |  $$$$$$/|  $$$$$$$| $$| $$| $$$$$$$/|  $$$$$$$|  $$$$$$$| $$ \  $$ /$$$$$$$/
 *     \______/  \_______/|__/|__/|_______/  \_______/ \_______/|__/  \__/|_______/ 
 *                                                                                                                                                                  
 */
// Handle textdraw clicks
public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
	if (g_ePlayerEditor[playerid][g_eEditorIgnore] || (GetTickCount() - g_ePlayerEditor[playerid][g_eEditorTime]) < 200)
	{
	    g_ePlayerEditor[playerid][g_eEditorIgnore] = false;
	    return CallLocalFunction("IPE_OnPlayerClickTextDraw", "dd", playerid, _:clickedid);
	}
	else if ((clickedid == Text:INVALID_TEXT_DRAW && g_ePlayerEditor[playerid][g_eEditorShown]))
	{
	    HideInvItemEditor(playerid);
	}
	return CallLocalFunction("IPE_OnPlayerClickTextDraw", "dd", playerid, _:clickedid);
}

// Handle player textdraw clicks
public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
    if ((GetTickCount() - g_ePlayerEditor[playerid][g_eEditorTime]) < 100) return 1; // Ignore spam click
	if (!g_ePlayerEditor[playerid][g_eEditorShown] || (GetTickCount() - g_ePlayerEditor[playerid][g_eEditorTime]) < 200)
	{
		return CallLocalFunction("IPE_OnPlayerClickPlayerTextDraw", "ii", playerid, _:playertextid);
	}
    else if (playertextid == g_InvItemRotEditTD[playerid][8]) {
        g_ePlayerEditor[playerid][g_eEditorSelected] = 0;
        UpdateEditorHighlight(playerid);
        UpdateEditorValueDisplay(playerid);
    }
    else if (playertextid == g_InvItemRotEditTD[playerid][9]) {
        g_ePlayerEditor[playerid][g_eEditorSelected] = 1;
        UpdateEditorHighlight(playerid);
        UpdateEditorValueDisplay(playerid);
    }
    else if (playertextid == g_InvItemRotEditTD[playerid][10]) {
        g_ePlayerEditor[playerid][g_eEditorSelected] = 2;
        UpdateEditorHighlight(playerid);
        UpdateEditorValueDisplay(playerid);
    }
    else if (playertextid == g_InvItemRotEditTD[playerid][11]) {
        g_ePlayerEditor[playerid][g_eEditorSelected] = 3;
        UpdateEditorHighlight(playerid);
        UpdateEditorValueDisplay(playerid);
    }
    else if (playertextid == g_InvItemRotEditTD[playerid][5]) {
        IncrementEditorValue(playerid);
    }
    else if (playertextid == g_InvItemRotEditTD[playerid][6]) {
        DecrementEditorValue(playerid);
    }
    else if (playertextid == g_InvItemRotEditTD[playerid][12]) {
        CallLocalFunction("OnInvItemEditorSave", "ddffff", playerid,
            g_ePlayerEditor[playerid][g_eEditorModel],
            g_ePlayerEditor[playerid][g_eEditorX],
            g_ePlayerEditor[playerid][g_eEditorY],
            g_ePlayerEditor[playerid][g_eEditorZ],
            g_ePlayerEditor[playerid][g_eEditorZoom]);
        HideInvItemEditor(playerid);
    }
    return CallLocalFunction("IPE_OnPlayerClickPlayerTextDraw", "dd", playerid, _:playertextid);
}

/***
 *     /$$   /$$                     /$$                
 *    | $$  | $$                    | $$                
 *    | $$  | $$  /$$$$$$   /$$$$$$ | $$   /$$  /$$$$$$$
 *    | $$$$$$$$ /$$__  $$ /$$__  $$| $$  /$$/ /$$_____/
 *    | $$__  $$| $$  \ $$| $$  \ $$| $$$$$$/ |  $$$$$$ 
 *    | $$  | $$| $$  | $$| $$  | $$| $$_  $$  \____  $$
 *    | $$  | $$|  $$$$$$/|  $$$$$$/| $$ \  $$ /$$$$$$$/
 *    |__/  |__/ \______/  \______/ |__/  \__/|_______/ 
 *                                                                                                         
 */
#if defined _ALS_OnPlayerClickTextDraw
	#undef OnPlayerClickTextDraw
#else
	#define _ALS_OnPlayerClickTextDraw
#endif

#define OnPlayerClickTextDraw IPE_OnPlayerClickTextDraw

#if defined IPE_OnPlayerClickTextDraw
	forward IPE_OnPlayerClickTextDraw(playerid, Text:clickedid);
#endif
////////////////////////////////////////////////////
#if defined _ALS_OnPlayerClickPlayerTD
	#undef OnPlayerClickPlayerTextDraw
#else
	#define _ALS_OnPlayerClickPlayerTD
#endif

#define OnPlayerClickPlayerTextDraw IPE_OnPlayerClickPlayerTextDraw

#if defined IPE_OnPlayerClickPlayerTextDraw
	forward IPE_OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid);
#endif
////////////////////////////////////////////////////
// Forward the save callback
#if defined OnInvItemEditorSave
    forward OnInvItemEditorSave(playerid, modelid, Float:x, Float:y, Float:z, Float:zoom);
#endif

/***
 *     /$$$$$$$$                 /$$        /$$$$$$   /$$$$$$         /$$$$$$                  /$$          
 *    | $$_____/                | $$       /$$__  $$ /$$__  $$       /$$__  $$                | $$          
 *    | $$       /$$$$$$$   /$$$$$$$      | $$  \ $$| $$  \__/      | $$  \__/  /$$$$$$   /$$$$$$$  /$$$$$$ 
 *    | $$$$$   | $$__  $$ /$$__  $$      | $$  | $$| $$$$          | $$       /$$__  $$ /$$__  $$ /$$__  $$
 *    | $$__/   | $$  \ $$| $$  | $$      | $$  | $$| $$_/          | $$      | $$  \ $$| $$  | $$| $$$$$$$$
 *    | $$      | $$  | $$| $$  | $$      | $$  | $$| $$            | $$    $$| $$  | $$| $$  | $$| $$_____/
 *    | $$$$$$$$| $$  | $$|  $$$$$$$      |  $$$$$$/| $$            |  $$$$$$/|  $$$$$$/|  $$$$$$$|  $$$$$$$
 *    |________/|__/  |__/ \_______/       \______/ |__/             \______/  \______/  \_______/ \_______/
 *                                                                                                          
 *    © 2025 invPreviewEditor.inc | By RJRYT for New City Roleplay                                                                                                      
 *                                                                                                          
 */
