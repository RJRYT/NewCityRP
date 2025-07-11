/***
 *     /$$                       /$$$$$$            /$$                       /$$     /$$                         /$$                    
 *    |__/                      /$$__  $$          | $$                      | $$    |__/                        |__/                    
 *     /$$ /$$$$$$$  /$$    /$$| $$  \__/  /$$$$$$ | $$  /$$$$$$   /$$$$$$$ /$$$$$$   /$$  /$$$$$$  /$$$$$$$      /$$ /$$$$$$$   /$$$$$$$
 *    | $$| $$__  $$|  $$  /$$/|  $$$$$$  /$$__  $$| $$ /$$__  $$ /$$_____/|_  $$_/  | $$ /$$__  $$| $$__  $$    | $$| $$__  $$ /$$_____/
 *    | $$| $$  \ $$ \  $$/$$/  \____  $$| $$$$$$$$| $$| $$$$$$$$| $$        | $$    | $$| $$  \ $$| $$  \ $$    | $$| $$  \ $$| $$      
 *    | $$| $$  | $$  \  $$$/   /$$  \ $$| $$_____/| $$| $$_____/| $$        | $$ /$$| $$| $$  | $$| $$  | $$    | $$| $$  | $$| $$      
 *    | $$| $$  | $$   \  $/   |  $$$$$$/|  $$$$$$$| $$|  $$$$$$$|  $$$$$$$  |  $$$$/| $$|  $$$$$$/| $$  | $$ /$$| $$| $$  | $$|  $$$$$$$
 *    |__/|__/  |__/    \_/     \______/  \_______/|__/ \_______/ \_______/   \___/  |__/ \______/ |__/  |__/|__/|__/|__/  |__/ \_______/
 *                                                                                                                                       
 *    invSelection.inc - Rewritten version of eSelection.inc                                                                                                                                   
 *    Created for New City Roleplay - 25/05/2025 @ 12:38 AM.                                                                                                                                   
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
#if !defined MAX_INV_MENU_ITEMS
	#define MAX_INV_MENU_ITEMS (300)
#endif

#if !defined MAX_INV_CUSTOM_ROTATIONS
	#define MAX_INV_CUSTOM_ROTATIONS (100)
#endif

#define INV_ITEMS_PER_PAGE (20)
#define INV_ITEMS_PER_ROW (5)

#define INV_CLICK_COOLDOWN (500) // 500ms cooldown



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
enum g_ePlayerInvEnum {
	PlayerText:g_eInvBaseTD[5],
	PlayerText:g_eInvWeightTD[3],
	PlayerText:g_eInvItemsTD[INV_ITEMS_PER_PAGE],
	PlayerText:g_eInvAmountsTD[INV_ITEMS_PER_PAGE],
	PlayerText:g_eInvPaginationTD[3],
	PlayerText:g_eInvButtonsTD[5],
	PlayerText:g_eInv2ndBaseTD[3],
	PlayerText:g_eInv2ndWeightTD[3],
	PlayerText:g_eInv2ndItemsTD[INV_ITEMS_PER_PAGE],
	PlayerText:g_eInv2ndAmountsTD[INV_ITEMS_PER_PAGE],
	PlayerText:g_eInv2ndPaginationTD[3],
	PlayerText:g_eInvBlinkTD,
	Float:g_eItemRot[4],
	g_eInvModels[MAX_INV_MENU_ITEMS],
	g_eInvAmount[MAX_INV_MENU_ITEMS],
	g_eInv2ndModels[MAX_INV_MENU_ITEMS],
	g_eInv2ndAmount[MAX_INV_MENU_ITEMS],
	g_eInvTotalItems,
	g_eInv2ndTotalItems,
	g_eInvPage,
	g_eInv2ndPage,
	g_eInvPages,
	g_eInv2ndPages,
	g_eInvShown,
	g_eInv2ndShown,
	g_eInvReadOnly,
	g_eInvExtra,
	g_eInv2ndExtra,
	g_eInvSelected,
	g_eInv2ndSelected,
	g_eInvIgnore,
	g_eInvTime,
	g_eInvQuantity
};
enum g_eInvItemRotEnum {
	g_eItemModel,
	Float:g_eItemRotX,
	Float:g_eItemRotY,
	Float:g_eItemRotZ,
	Float:g_eItemZoom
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
static stock
	g_ePlayerInvData[MAX_PLAYERS][g_ePlayerInvEnum],
	g_eInvCustomRotation[MAX_INV_CUSTOM_ROTATIONS][g_eInvItemRotEnum]
;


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

stock SetInvPreviewRotation(modelid, Float:x, Float:y, Float:z, Float:zoom = 1.0)
{
	for (new i = 0; i != MAX_INV_CUSTOM_ROTATIONS; i ++) if (!g_eInvCustomRotation[i][g_eItemModel]) {
		g_eInvCustomRotation[i][g_eItemModel] = modelid;
		g_eInvCustomRotation[i][g_eItemRotX] = x;
		g_eInvCustomRotation[i][g_eItemRotY] = y;
		g_eInvCustomRotation[i][g_eItemRotZ] = z;
		g_eInvCustomRotation[i][g_eItemZoom] = zoom;

		break;
	}
	return 0;
}

stock UpdateInvPreviewRotation(modelid, Float:x, Float:y, Float:z, Float:zoom = 1.0)
{
	for (new i = 0; i != MAX_INV_CUSTOM_ROTATIONS; i ++) if (g_eInvCustomRotation[i][g_eItemModel] && g_eInvCustomRotation[i][g_eItemModel] == modelid) {
		g_eInvCustomRotation[i][g_eItemModel] = modelid;
		g_eInvCustomRotation[i][g_eItemRotX] = x;
		g_eInvCustomRotation[i][g_eItemRotY] = y;
		g_eInvCustomRotation[i][g_eItemRotZ] = z;
		g_eInvCustomRotation[i][g_eItemZoom] = zoom;

		break;
	}
	return 0;
}

stock HideInvSelectionMenu(playerid)
{
	if (!IsPlayerConnected(playerid) || !g_ePlayerInvData[playerid][g_eInvShown])
	    return 0;

	for (new i = 0; i < 5; i ++) {
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][i]);
	}
	for (new i = 0; i < 3; i ++) {
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][i]);
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][i]);
	}
	for (new i = 0; i < 5; i ++) {
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][i]);
	}
	for (new i = 0; i < 3; i ++) if(g_ePlayerInvData[playerid][g_eInv2ndShown]) {
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][i]);
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][i]);
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][i]);
	}
	for (new i = 0; i != MAX_INV_MENU_ITEMS; i ++)
	{
	    if (i < INV_ITEMS_PER_PAGE)
	    {
	        if (g_ePlayerInvData[playerid][g_eInvItemsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	        {
	            PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
                g_ePlayerInvData[playerid][g_eInvItemsTD][i] = PlayerText:INVALID_TEXT_DRAW;
			}
	    	if (g_ePlayerInvData[playerid][g_eInvAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	    	{
                PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i]);
                g_ePlayerInvData[playerid][g_eInvAmountsTD][i] = PlayerText:INVALID_TEXT_DRAW;
			}
			if (g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	        {
	            PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
                g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] = PlayerText:INVALID_TEXT_DRAW;
			}
	    	if (g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	    	{
                PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i]);
                g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] = PlayerText:INVALID_TEXT_DRAW;
			}
		}
		g_ePlayerInvData[playerid][g_eInvModels][i] = -1;
		g_ePlayerInvData[playerid][g_eInvAmount][i] = -1;
		g_ePlayerInvData[playerid][g_eInv2ndModels][i] = -1;
		g_ePlayerInvData[playerid][g_eInv2ndAmount][i] = -1;
	}
	g_ePlayerInvData[playerid][g_eInvShown] = false;
	g_ePlayerInvData[playerid][g_eInv2ndShown] = false;
	g_ePlayerInvData[playerid][g_eInvReadOnly] = false;
	g_ePlayerInvData[playerid][g_eInvTotalItems] = 0;
	g_ePlayerInvData[playerid][g_eInvExtra] = 0;
	g_ePlayerInvData[playerid][g_eInvPage] = 1;
	g_ePlayerInvData[playerid][g_eInvPages] = 0;
	g_ePlayerInvData[playerid][g_eInv2ndExtra] = 0;
	g_ePlayerInvData[playerid][g_eInv2ndPage] = 1;
	g_ePlayerInvData[playerid][g_eInv2ndPages] = 0;
    g_ePlayerInvData[playerid][g_eInvIgnore] = true;
	g_ePlayerInvData[playerid][g_eInvSelected] = -1;
	g_ePlayerInvData[playerid][g_eInv2ndSelected] = -1;

	g_ePlayerInvData[playerid][g_eItemRot][0] = 0.0;
    g_ePlayerInvData[playerid][g_eItemRot][1] = 0.0;
    g_ePlayerInvData[playerid][g_eItemRot][2] = 0.0;
    g_ePlayerInvData[playerid][g_eItemRot][3] = 0.0;

	CancelSelectTextDraw(playerid);
	return 1;
}

stock HideInvSelectionSubMenu(playerid)
{
	if (!IsPlayerConnected(playerid) || !g_ePlayerInvData[playerid][g_eInv2ndShown])
	    return 0;

	for (new i = 0; i < 3; i ++) {
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][i]);
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][i]);
	    PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][i]);
	}
	for (new i = 0; i != MAX_INV_MENU_ITEMS; i ++)
	{
	    if (i < INV_ITEMS_PER_PAGE)
	    {
			if (g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	        {
	            PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
                g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] = PlayerText:INVALID_TEXT_DRAW;
			}
	    	if (g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	    	{
                PlayerTextDrawDestroy(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i]);
                g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] = PlayerText:INVALID_TEXT_DRAW;
			}
		}
		g_ePlayerInvData[playerid][g_eInv2ndModels][i] = -1;
		g_ePlayerInvData[playerid][g_eInv2ndAmount][i] = -1;
	}
	g_ePlayerInvData[playerid][g_eInv2ndShown] = false;
	g_ePlayerInvData[playerid][g_eInv2ndTotalItems] = 0;
	g_ePlayerInvData[playerid][g_eInv2ndExtra] = 0;
	g_ePlayerInvData[playerid][g_eInv2ndPage] = 1;
	g_ePlayerInvData[playerid][g_eInv2ndPages] = 0;
	g_ePlayerInvData[playerid][g_eInv2ndSelected] = -1;
	return 1;
}

stock HideInvTemporary(playerid)
{
	if (!IsPlayerConnected(playerid) || !g_ePlayerInvData[playerid][g_eInvShown])
	    return 0;

	for (new i = 0; i < 5; i ++) {
	    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][i]);
	}
	for (new i = 0; i < 3; i ++) {
	    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][i]);
	    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][i]);
	}
	for (new i = 0; i < 5; i ++) {
	    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][i]);
	}
	for (new i = 0; i < 3; i ++) if(g_ePlayerInvData[playerid][g_eInv2ndShown]) {
	    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][i]);
	    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][i]);
	    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][i]);
	}
	for (new i = 0; i != MAX_INV_MENU_ITEMS; i ++)
	{
	    if (i < INV_ITEMS_PER_PAGE)
	    {
	        if (g_ePlayerInvData[playerid][g_eInvItemsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	        {
	            PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
			}
	    	if (g_ePlayerInvData[playerid][g_eInvAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	    	{
                PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i]);
			}
			if (g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	        {
	            PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
			}
	    	if (g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	    	{
                PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i]);
			}
		}
	}
	return 1;
}

stock ShowTempHidedInv(playerid)
{
	if (!IsPlayerConnected(playerid) || !g_ePlayerInvData[playerid][g_eInvShown])
	    return 0;
	for (new i = 0; i < 5; i ++) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][i]);
	}
	for (new i = 0; i < 3; i ++) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][i]);
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][i]);
	}
	for (new i = 0; i < 5; i ++) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][i]);
	}
	for (new i = 0; i < 3; i ++) if(g_ePlayerInvData[playerid][g_eInv2ndShown]) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][i]);
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][i]);
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][i]);
	}
	for (new i = 0; i != MAX_INV_MENU_ITEMS; i ++)
	{
	    if (i < INV_ITEMS_PER_PAGE)
	    {
	        if (g_ePlayerInvData[playerid][g_eInvItemsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	        {
	            PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
			}
	    	if (g_ePlayerInvData[playerid][g_eInvAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	    	{
                PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i]);
			}
			if (g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	        {
	            PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
			}
	    	if (g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW)
	    	{
                PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i]);
			}
		}
	}
	Inv_SetPage(playerid, g_ePlayerInvData[playerid][g_eInvPage]);
	if(g_ePlayerInvData[playerid][g_eInv2ndShown]) InvSubMenu_SetPage(playerid, g_ePlayerInvData[playerid][g_eInv2ndPage]);
	SelectTextDraw(playerid, -1);
	return 1;
}

stock ShowInvSelectionMenu(playerid, header[], extraid, items[], size = sizeof(items), weight = 0, maxweight = 0, bool:amount = false, amounts[] = {-1}, bool:readonly = false, Float:fRotX = 0.0, Float:fRotY = 0.0, Float:fRotZ = 0.0, Float:fZoom = 1.0)
{
	if (!IsPlayerConnected(playerid))
	    return 0;

	if (size > MAX_INV_MENU_ITEMS)
	    return printf("** Warning: Please increase \"MAX_INV_MENU_ITEMS\" if you want to create more items.");

	if (g_ePlayerInvData[playerid][g_eInvShown])
	{
	    HideInvSelectionMenu(playerid);
	}
	for (new i = 0; i < INV_ITEMS_PER_PAGE; i ++) {
	    g_ePlayerInvData[playerid][g_eInvItemsTD][i] = PlayerText:INVALID_TEXT_DRAW;
		g_ePlayerInvData[playerid][g_eInvAmountsTD][i] = PlayerText:INVALID_TEXT_DRAW;
	}
	new
	    Float:x = 71.0,
	    Float:y = 149.0,
		page[8],
		weightstr[16],
		maxweightstr[16],
		str[16];

	format(page, 8, "1/%d", (size / INV_ITEMS_PER_PAGE) + 1);
	format(weightstr, 16, "%d", weight);
	format(maxweightstr, 16, "%d", maxweight);

	//Base TD
	g_ePlayerInvData[playerid][g_eInvBaseTD][0] = CreatePlayerTextDraw(playerid, 99.000, 131.000, "_");
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 185.000, 211.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 1887473814);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], -1);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 5);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 1);
	PlayerTextDrawSetPreviewModel(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 18000);
	PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][0], 0, 0);

	g_ePlayerInvData[playerid][g_eInvBaseTD][1] = CreatePlayerTextDraw(playerid, 106.000, 135.000, header);
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][1], 0.188, 0.999);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][1], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][1], -16776961);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][1], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][1], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][1], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][1], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][1], 1);

	g_ePlayerInvData[playerid][g_eInvBaseTD][2] = CreatePlayerTextDraw(playerid, 104.000, 140.000, "-");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][2], 3.697, 1.199);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][2], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][2], -1);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][2], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][2], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][2], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][2], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][2], 1);

	g_ePlayerInvData[playerid][g_eInvBaseTD][3] = CreatePlayerTextDraw(playerid, 179.000, 134.000, "NC");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][3], 0.259, 1.199);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][3], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][3], -16776961);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][3], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][3], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][3], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][3], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][3], 1);

	g_ePlayerInvData[playerid][g_eInvBaseTD][4] = CreatePlayerTextDraw(playerid, 193.000, 134.000, "RP");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][4], 0.259, 1.199);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][4], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][4], -1);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][4], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][4], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][4], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][4], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][4], 1);

	//Weight TD
	g_ePlayerInvData[playerid][g_eInvWeightTD][0] = CreatePlayerTextDraw(playerid, 258.000, 135.000, weightstr);
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][0], 0.119, 0.999);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][0], 3);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][0], -1);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][0], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][0], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][0], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][0], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][0], 1);

	g_ePlayerInvData[playerid][g_eInvWeightTD][1] = CreatePlayerTextDraw(playerid, 256.000, 131.000, "/");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][1], 0.379, 1.799);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][1], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][1], 1768516040);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][1], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][1], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][1], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][1], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][1], 1);

	g_ePlayerInvData[playerid][g_eInvWeightTD][2] = CreatePlayerTextDraw(playerid, 261.000, 135.000, maxweightstr);
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][2], 0.119, 0.999);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][2], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][2], -16776961);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][2], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][2], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][2], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][2], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][2], 1);

	//pagination TD
	g_ePlayerInvData[playerid][g_eInvPaginationTD][0] = CreatePlayerTextDraw(playerid, 167.000, 326.000, "<");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 0.328, 1.098);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 10.000, 8.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 1768515940);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 1);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][0], 1);

	g_ePlayerInvData[playerid][g_eInvPaginationTD][1] = CreatePlayerTextDraw(playerid, 192.000, 326.000, page);
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 0.250, 1.098);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], -10.000, 28.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 1768515940);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 1);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], 1);

	g_ePlayerInvData[playerid][g_eInvPaginationTD][2] = CreatePlayerTextDraw(playerid, 217.000, 326.000, ">");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 0.328, 1.098);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 10.000, 8.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 1768515940);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 1);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][2], 1);

	//buttons TD
	g_ePlayerInvData[playerid][g_eInvButtonsTD][0] = CreatePlayerTextDraw(playerid, 311.000, 166.000, "AMOUNT");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 0.170, 1.199);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 10.000, 28.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 1768515990);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 1);

	g_ePlayerInvData[playerid][g_eInvButtonsTD][1] = CreatePlayerTextDraw(playerid, 311.000, 197.000, "GIVE");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 0.170, 1.199);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 10.000, 28.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 1768515990);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 1);

	g_ePlayerInvData[playerid][g_eInvButtonsTD][2] = CreatePlayerTextDraw(playerid, 311.000, 228.000, "USE");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 0.170, 1.199);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 10.000, 28.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 1768515990);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 1);

	g_ePlayerInvData[playerid][g_eInvButtonsTD][3] = CreatePlayerTextDraw(playerid, 311.000, 258.000, "INFO");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 0.170, 1.199);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 10.000, 28.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 1768515990);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 1);

	g_ePlayerInvData[playerid][g_eInvButtonsTD][4] = CreatePlayerTextDraw(playerid, 311.000, 289.000, "CLOSE");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 0.170, 1.199);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 10.000, 28.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], -16777126);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][4], 1);

	for (new i = 0, idx = 0; i != MAX_INV_MENU_ITEMS; i ++)
	{
 		if (i >= size)
 		{
 	        g_ePlayerInvData[playerid][g_eInvModels][i] = -1;
 	    }
 	    else
		{
		    if (items[i] == -1)
			{
                g_ePlayerInvData[playerid][g_eInvModels][i] = -1;
                g_ePlayerInvData[playerid][g_eInvAmount][i] = -1;
      		}
	  		else
	  		{
	   			g_ePlayerInvData[playerid][g_eInvTotalItems]++;
				g_ePlayerInvData[playerid][g_eInvModels][i] = items[i];

				if (amount) {
	                g_ePlayerInvData[playerid][g_eInvAmount][i] = amounts[i];
				}
			}
			if (i < INV_ITEMS_PER_PAGE && items[i] != -1)
			{
				if (idx > 0 && (idx % INV_ITEMS_PER_ROW) == 0)
				{
	   				x = 106.0;
	  	    		y += 43.0;
	  			}
	    		else
				{
	 	    		x += 35.0;
	        	}
	        	idx++;

	        	if (i < INV_ITEMS_PER_PAGE && items[i] != -1)
				{
				    g_ePlayerInvData[playerid][g_eInvItemsTD][i] = CreatePlayerTextDraw(playerid, x, y, "_");

					PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 32.000, 40.000);
					PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 1);
					PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], -1);
					PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 0);
					PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 0);
					PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 1768515960);
					PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 5);
					PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 0);
					PlayerTextDrawSetPreviewModel(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], items[i]);
					PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], fRotX, fRotY, fRotZ, fZoom);
					PlayerTextDrawSetPreviewVehCol(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 0, 0);
					PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 1);

					if (amount)
					{
						if(amounts[i] != -1) format(str, 16, "%d", amounts[i]);
						else format(str, 16, "_");

						g_ePlayerInvData[playerid][g_eInvAmountsTD][i] = CreatePlayerTextDraw(playerid, x + 31.0, y + 32.0, str);
						PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i], 0.170, 0.799);
						PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i], 3);
						PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i], -1);
						PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i], 0);
						PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i], 0);
						PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i], 150);
						PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i], 1);
						PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i], 1);
					}
					else
					{
					    g_ePlayerInvData[playerid][g_eInvAmountsTD][i] = PlayerText:INVALID_TEXT_DRAW;
					}
					for (new j = 0; j != MAX_INV_CUSTOM_ROTATIONS; j ++)
					{
						if (g_eInvCustomRotation[j][g_eItemModel] == items[i])
						{
							PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], g_eInvCustomRotation[j][g_eItemRotX], g_eInvCustomRotation[j][g_eItemRotY], g_eInvCustomRotation[j][g_eItemRotZ], g_eInvCustomRotation[j][g_eItemZoom]);
							break;
						}
					}
				}
			}
		}
	}
	g_ePlayerInvData[playerid][g_eInvExtra] = extraid;
	g_ePlayerInvData[playerid][g_eInvReadOnly] = readonly;
	g_ePlayerInvData[playerid][g_eInvShown] = true;
	g_ePlayerInvData[playerid][g_eInvPage] = 1;
	g_ePlayerInvData[playerid][g_eInvPages] = (size / INV_ITEMS_PER_PAGE) + 1;
	g_ePlayerInvData[playerid][g_eInvTime] = GetTickCount();
	g_ePlayerInvData[playerid][g_eInvSelected] = -1;
	g_ePlayerInvData[playerid][g_eInvQuantity] = 1;

    g_ePlayerInvData[playerid][g_eItemRot][0] = fRotX;
    g_ePlayerInvData[playerid][g_eItemRot][1] = fRotY;
    g_ePlayerInvData[playerid][g_eItemRot][2] = fRotZ;
    g_ePlayerInvData[playerid][g_eItemRot][3] = fZoom;

	if(g_ePlayerInvData[playerid][g_eInvReadOnly])
	{
		PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], 0);
		PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1], 0);
		PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2], 0);
		PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3], 0);
	}
    for (new i = 0; i < 5; i ++) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvBaseTD][i]);
	}
	for (new i = 0; i < 3; i ++) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvWeightTD][i]);
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][i]);
	}
	for (new i = 0; i < 5; i ++) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][i]);
	}
	for (new i = 0; i < INV_ITEMS_PER_PAGE; i ++) if (g_ePlayerInvData[playerid][g_eInvModels][i] != -1) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);

	    if (g_ePlayerInvData[playerid][g_eInvAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW) {
	        PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i]);
		}
	}
	SelectTextDraw(playerid, -1);
	return 1;
}

stock ShowInvSelectionSubMenu(playerid, header[], extraid, items[], size = sizeof(items), weight = 0, maxweight = 0, bool:amount = false, amounts[] = {-1}, bool:readonly = false, Float:fRotX = 0.0, Float:fRotY = 0.0, Float:fRotZ = 0.0, Float:fZoom = 1.0)
{
	if (!IsPlayerConnected(playerid))
	    return 0;

	if (!g_ePlayerInvData[playerid][g_eInvShown])
		return 0;

	if (size > MAX_INV_MENU_ITEMS)
	    return printf("** Warning: Please increase \"MAX_INV_MENU_ITEMS\" if you want to create more items.");

	if (g_ePlayerInvData[playerid][g_eInv2ndShown])
	{
	    HideInvSelectionSubMenu(playerid);
	}
	for (new i = 0; i < INV_ITEMS_PER_PAGE; i ++) {
	    g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] = PlayerText:INVALID_TEXT_DRAW;
		g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] = PlayerText:INVALID_TEXT_DRAW;
	}
	new
	    Float:x = 310.0,
	    Float:y = 149.0,
		page[8],
		weightstr[16],
		maxweightstr[16],
		str[16];

	format(page, 8, "1/%d", (size / INV_ITEMS_PER_PAGE) + 1);
	format(weightstr, 16, "%d", weight);
	format(maxweightstr, 16, "%d", maxweight);

	//Base TD
	g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0] = CreatePlayerTextDraw(playerid, 338.000, 131.000, "_");
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 185.000, 211.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 1887473814);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], -1);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 5);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 1);
	PlayerTextDrawSetPreviewModel(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 18000);
	PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 0.000, 0.000, 0.000, 1.000);
	PlayerTextDrawSetPreviewVehCol(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][0], 0, 0);

	g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1] = CreatePlayerTextDraw(playerid, 345.000, 135.000, header);
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1], 0.188, 0.999);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1], -16776961);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][1], 1);

	g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2] = CreatePlayerTextDraw(playerid, 344.000, 140.000, "-");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2], 3.697, 1.199);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2], -1);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][2], 1);

	//Weight TD
	g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0] = CreatePlayerTextDraw(playerid, 498.000, 135.000, weightstr);
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0], 0.119, 0.999);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0], 3);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0], -1);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][0], 1);

	g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1] = CreatePlayerTextDraw(playerid, 496.000, 131.000, "/");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1], 0.379, 1.799);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1], 1768516040);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][1], 1);

	g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2] = CreatePlayerTextDraw(playerid, 501.000, 135.000, maxweightstr);
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2], 0.119, 0.999);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2], 1);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2], -16776961);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2], 2);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][2], 1);

	//pagination TD
	g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0] = CreatePlayerTextDraw(playerid, 406.000, 326.000, "<");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 0.328, 1.098);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 10.000, 8.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 1768515940);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 1);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0], 1);

	g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1] = CreatePlayerTextDraw(playerid, 431.000, 326.000, page);
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 0.250, 1.098);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], -10.000, 28.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 1768515940);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 1);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], 1);

	g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2] = CreatePlayerTextDraw(playerid, 456.000, 326.000, ">");
	PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 0.328, 1.098);
	PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 10.000, 8.000);
	PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 2);
	PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], -1);
	PlayerTextDrawUseBox(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 1);
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 1768515940);
	PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 0);
	PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 0);
	PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 150);
	PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 1);
	PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 1);
	PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2], 1);

	for (new i = 0, idx = 0; i != MAX_INV_MENU_ITEMS; i ++)
	{
 		if (i >= size)
 		{
 	        g_ePlayerInvData[playerid][g_eInv2ndModels][i] = -1;
 	    }
 	    else
		{
		    if (items[i] == -1)
			{
                g_ePlayerInvData[playerid][g_eInv2ndModels][i] = -1;
                g_ePlayerInvData[playerid][g_eInv2ndAmount][i] = -1;
      		}
	  		else
	  		{
	   			g_ePlayerInvData[playerid][g_eInv2ndTotalItems]++;
				g_ePlayerInvData[playerid][g_eInv2ndModels][i] = items[i];

				if (amount) {
	                g_ePlayerInvData[playerid][g_eInv2ndAmount][i] = amounts[i];
				}
			}
			if (i < INV_ITEMS_PER_PAGE && items[i] != -1)
			{
				if (idx > 0 && (idx % INV_ITEMS_PER_ROW) == 0)
				{
	   				x = 345.0;
	  	    		y += 43.0;
	  			}
	    		else
				{
	 	    		x += 35.0;
	        	}
	        	idx++;

	        	if (i < INV_ITEMS_PER_PAGE && items[i] != -1)
				{
				    g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] = CreatePlayerTextDraw(playerid, x, y, "_");

					PlayerTextDrawTextSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 32.000, 40.000);
					PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 1);
					PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], -1);
					PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 0);
					PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 0);
					PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 1768515960);
					PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 5);
					PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 1);
					PlayerTextDrawSetPreviewModel(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], items[i]);
					PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], fRotX, fRotY, fRotZ, fZoom);
					PlayerTextDrawSetPreviewVehCol(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 0, 0);
					PlayerTextDrawSetSelectable(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 1);

					if (amount)
					{
						if(amounts[i] != -1) format(str, 16, "%d", amounts[i]);
						else format(str, 16, "_");

						g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] = CreatePlayerTextDraw(playerid, x + 31.0, y + 32.0, str);
						PlayerTextDrawLetterSize(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i], 0.170, 0.799);
						PlayerTextDrawAlignment(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i], 3);
						PlayerTextDrawColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i], -1);
						PlayerTextDrawSetShadow(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i], 0);
						PlayerTextDrawSetOutline(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i], 0);
						PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i], 150);
						PlayerTextDrawFont(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i], 1);
						PlayerTextDrawSetProportional(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i], 1);
					}
					else
					{
					    g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] = PlayerText:INVALID_TEXT_DRAW;
					}
					for (new j = 0; j != MAX_INV_CUSTOM_ROTATIONS; j ++)
					{
						if (g_eInvCustomRotation[j][g_eItemModel] == items[i])
						{
							PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], g_eInvCustomRotation[j][g_eItemRotX], g_eInvCustomRotation[j][g_eItemRotY], g_eInvCustomRotation[j][g_eItemRotZ], g_eInvCustomRotation[j][g_eItemZoom]);
							break;
						}
					}
				}
			}
		}
	}
	g_ePlayerInvData[playerid][g_eInv2ndExtra] = extraid;
	g_ePlayerInvData[playerid][g_eInvReadOnly] = readonly;
	g_ePlayerInvData[playerid][g_eInv2ndShown] = true;
	g_ePlayerInvData[playerid][g_eInv2ndPage] = 1;
	g_ePlayerInvData[playerid][g_eInv2ndPages] = (size / INV_ITEMS_PER_PAGE) + 1;
	g_ePlayerInvData[playerid][g_eInvTime] = GetTickCount();
	g_ePlayerInvData[playerid][g_eInv2ndSelected] = -1;

    g_ePlayerInvData[playerid][g_eItemRot][0] = fRotX;
    g_ePlayerInvData[playerid][g_eItemRot][1] = fRotY;
    g_ePlayerInvData[playerid][g_eItemRot][2] = fRotZ;
    g_ePlayerInvData[playerid][g_eItemRot][3] = fZoom;

	for (new i = 0; i < 3; i ++) {
		PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndBaseTD][i]);
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndWeightTD][i]);
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][i]);
	}
	for (new i = 0; i < INV_ITEMS_PER_PAGE; i ++) if (g_ePlayerInvData[playerid][g_eInv2ndModels][i] != -1) {
	    PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);

	    if (g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i] != PlayerText:INVALID_TEXT_DRAW) {
	        PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i]);
		}
	}
	SelectTextDraw(playerid, -1);
	return 1;
}

stock Inv_SetPage(playerid, page)
{
	if (g_ePlayerInvData[playerid][g_eInvShown])
	{
	    if (page < 1 || page > g_ePlayerInvData[playerid][g_eInvPages])
		    return 0;

	    new
			start = (INV_ITEMS_PER_PAGE * (page - 1)),
			str[16];

		for (new i = 0; i < INV_ITEMS_PER_PAGE; i ++) {
			PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
		}
		for (new i = start; i != start + INV_ITEMS_PER_PAGE && i < MAX_INV_MENU_ITEMS; i ++)
		{
  			if (g_ePlayerInvData[playerid][g_eInvModels][i] == -1)
  			{
     			PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i - start]);

		        if (g_ePlayerInvData[playerid][g_eInvAmountsTD][i - start] != PlayerText:INVALID_TEXT_DRAW)
				{
    			    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i - start]);
				}
			}
			else
			{
				PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i - start], g_ePlayerInvData[playerid][g_eItemRot][0], g_ePlayerInvData[playerid][g_eItemRot][1], g_ePlayerInvData[playerid][g_eItemRot][2], g_ePlayerInvData[playerid][g_eItemRot][3]);

				for (new j = 0; j != MAX_INV_CUSTOM_ROTATIONS; j ++)
				{
					if (g_eInvCustomRotation[j][g_eItemModel] == g_ePlayerInvData[playerid][g_eInvModels][i])
					{
						PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i - start], g_eInvCustomRotation[j][g_eItemRotX], g_eInvCustomRotation[j][g_eItemRotY], g_eInvCustomRotation[j][g_eItemRotZ], g_eInvCustomRotation[j][g_eItemZoom]);
						break;
					}
				}
				if (g_ePlayerInvData[playerid][g_eInvSelected] != -1 && g_ePlayerInvData[playerid][g_eInvSelected] == i) PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i - start], -1603704416);
				else PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i - start], 1768515960);

				PlayerTextDrawSetPreviewModel(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i - start], g_ePlayerInvData[playerid][g_eInvModels][i]);
			
		        PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i - start]);
		        PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i - start]);

		        if (g_ePlayerInvData[playerid][g_eInvAmountsTD][i - start] != PlayerText:INVALID_TEXT_DRAW)
				{
					if(g_ePlayerInvData[playerid][g_eInvAmount][i] != -1) format(str, sizeof(str), "%d", g_ePlayerInvData[playerid][g_eInvAmount][i]);
					else format(str, sizeof(str), "_");
					PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i - start], str);

					PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i - start]);
			        PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvAmountsTD][i - start]);
				}
			}
		}
	    g_ePlayerInvData[playerid][g_eInvPage] = page;

	    format(str, 8, "%d/%d", page, g_ePlayerInvData[playerid][g_eInvPages]);
	    PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvPaginationTD][1], str);
		g_ePlayerInvData[playerid][g_eInvTime] = GetTickCount(); // Update timestamp
	}
	return 1;
}

stock InvSubMenu_SetPage(playerid, page)
{
	if (g_ePlayerInvData[playerid][g_eInv2ndShown])
	{
	    if (page < 1 || page > g_ePlayerInvData[playerid][g_eInv2ndPages])
		    return 0;

	    new
			start = (INV_ITEMS_PER_PAGE * (page - 1)),
			str[16];

		for (new i = 0; i < INV_ITEMS_PER_PAGE; i ++) {
			PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
		}
		for (new i = start; i != start + INV_ITEMS_PER_PAGE && i < MAX_INV_MENU_ITEMS; i ++)
		{
  			if (g_ePlayerInvData[playerid][g_eInv2ndModels][i] == -1)
  			{
     			PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i - start]);

		        if (g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i - start] != PlayerText:INVALID_TEXT_DRAW)
				{
    			    PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i - start]);
				}
			}
			else
			{
				PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i - start], g_ePlayerInvData[playerid][g_eItemRot][0], g_ePlayerInvData[playerid][g_eItemRot][1], g_ePlayerInvData[playerid][g_eItemRot][2], g_ePlayerInvData[playerid][g_eItemRot][3]);

				for (new j = 0; j != MAX_INV_CUSTOM_ROTATIONS; j ++)
				{
					if (g_eInvCustomRotation[j][g_eItemModel] == g_ePlayerInvData[playerid][g_eInv2ndModels][i])
					{
						PlayerTextDrawSetPreviewRot(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i - start], g_eInvCustomRotation[j][g_eItemRotX], g_eInvCustomRotation[j][g_eItemRotY], g_eInvCustomRotation[j][g_eItemRotZ], g_eInvCustomRotation[j][g_eItemZoom]);
						break;
					}
				}
				if (g_ePlayerInvData[playerid][g_eInv2ndSelected] != -1 && g_ePlayerInvData[playerid][g_eInv2ndSelected] == i) PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i - start], -1603704416);
				else PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i - start], 1768515960);
				PlayerTextDrawSetPreviewModel(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i - start], g_ePlayerInvData[playerid][g_eInv2ndModels][i]);
			
		        PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i - start]);
		        PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i - start]);

		        if (g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i - start] != PlayerText:INVALID_TEXT_DRAW)
				{
					if(g_ePlayerInvData[playerid][g_eInv2ndAmount][i] != -1) format(str, sizeof(str), "%d", g_ePlayerInvData[playerid][g_eInv2ndAmount][i]);
					else format(str, sizeof(str), "_");
					PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i - start], str);

					PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i - start]);
			        PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndAmountsTD][i - start]);
				}
			}
		}
	    g_ePlayerInvData[playerid][g_eInv2ndPage] = page;

	    format(str, 8, "%d/%d", page, g_ePlayerInvData[playerid][g_eInv2ndPages]);
	    PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][1], str);
		g_ePlayerInvData[playerid][g_eInvTime] = GetTickCount(); // Update timestamp
	}
	return 1;
}

stock BlinkTextdraw(playerid, PlayerText:blinkTD)
{
	PlayerTextDrawBoxColor(playerid, blinkTD, -1603704416); 
	PlayerTextDrawHide(playerid, blinkTD);
	PlayerTextDrawShow(playerid, blinkTD);
	g_ePlayerInvData[playerid][g_eInvBlinkTD] = blinkTD;
	SetTimerEx("BlinkTextdrawHide", 800, 0, "d", playerid);
}

stock InputItemQuantity(playerid, response, inputtext[])
{
	if(response)
	{
		new amount, str[16];
		new index = g_ePlayerInvData[playerid][g_eInvSelected];
		new index2 = g_ePlayerInvData[playerid][g_eInv2ndSelected];
		if(index != -1)
		{
			new itemamount = g_ePlayerInvData[playerid][g_eInvAmount][index];
			if(itemamount != -1)
			{
				if(sscanf(inputtext, "i", amount))
				{
					BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
				}
				else if(amount < 1)
				{
					g_ePlayerInvData[playerid][g_eInvQuantity] = 1;
					PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], "AMOUNT");
				}
				else if(amount <= itemamount)
				{
					format(str, 16, "%d", amount);
					g_ePlayerInvData[playerid][g_eInvQuantity] = amount;
					PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], str);
				}
				else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
			}
			else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
		}
		else if(index2 != -1)
		{
			new itemamount = g_ePlayerInvData[playerid][g_eInv2ndAmount][index2];
			if(itemamount != -1)
			{
				if(sscanf(inputtext, "i", amount))
				{
					BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
				}
				else if(amount < 1)
				{
					g_ePlayerInvData[playerid][g_eInvQuantity] = 1;
					PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], "AMOUNT");
				}
				else if(amount <= itemamount)
				{
					format(str, 16, "%d", amount);
					g_ePlayerInvData[playerid][g_eInvQuantity] = amount;
					PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], str);
				}
				else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
			}
			else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
		}
		else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
	}
	ShowTempHidedInv(playerid);
	return 1;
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

public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
	if (g_ePlayerInvData[playerid][g_eInvIgnore] || (GetTickCount() - g_ePlayerInvData[playerid][g_eInvTime]) < 200)
	{
	    g_ePlayerInvData[playerid][g_eInvIgnore] = false;
	    return CallLocalFunction("Inv_OnPlayerClickTextDraw", "dd", playerid, _:clickedid);
	}
	else if ((clickedid == Text:INVALID_TEXT_DRAW && g_ePlayerInvData[playerid][g_eInvShown]))
	{
	    HideInvSelectionMenu(playerid);
	}
	return CallLocalFunction("Inv_OnPlayerClickTextDraw", "dd", playerid, _:clickedid);
}

forward BlinkTextdrawHide(playerid);
public BlinkTextdrawHide(playerid)
{
	PlayerTextDrawBoxColor(playerid, g_ePlayerInvData[playerid][g_eInvBlinkTD], 1768515990); 
	PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvBlinkTD]);
	PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvBlinkTD]);
	g_ePlayerInvData[playerid][g_eInvBlinkTD] = PlayerText:INVALID_TEXT_DRAW;
}

public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
	if ((GetTickCount() - g_ePlayerInvData[playerid][g_eInvTime]) < INV_CLICK_COOLDOWN) return 1; // Ignore spam click
	else if (!g_ePlayerInvData[playerid][g_eInvShown] || (GetTickCount() - g_ePlayerInvData[playerid][g_eInvTime]) < INV_CLICK_COOLDOWN)
	{
		return CallLocalFunction("Inv_OnPlayerClickPlayerTextDraw", "ii", playerid, _:playertextid);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][0]) // amount 
	{
		ShowPlayerDialog(playerid, 1000, DIALOG_STYLE_INPUT, "Inventory", "Input Amount", "Proceed", "Close");
		HideInvTemporary(playerid);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][1]) // give
	{
		new index = g_ePlayerInvData[playerid][g_eInvSelected];
		if(index != -1)
		{
			new extraid = g_ePlayerInvData[playerid][g_eInvExtra];
			new modelid = g_ePlayerInvData[playerid][g_eInvModels][index];
			new itemamount = g_ePlayerInvData[playerid][g_eInvAmount][index];
			new amount = g_ePlayerInvData[playerid][g_eInvQuantity];
			if(amount > itemamount || itemamount == -1) BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1]);
			else
			{
				HideInvSelectionMenu(playerid);
				CallLocalFunction("OnInvSelectionResponseGive", "ddddd", playerid, extraid, index, modelid, amount);
			} 
		}
		else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][1]);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][2]) // use
	{
		new index = g_ePlayerInvData[playerid][g_eInvSelected];
		if(index != -1)
		{
			new extraid = g_ePlayerInvData[playerid][g_eInvExtra];
			new modelid = g_ePlayerInvData[playerid][g_eInvModels][index];
			new itemamount = g_ePlayerInvData[playerid][g_eInvAmount][index];
			new amount = g_ePlayerInvData[playerid][g_eInvQuantity];
			if(itemamount == -1 || amount != 1) BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2]);
			else
			{
				HideInvSelectionMenu(playerid);
				CallLocalFunction("OnInvSelectionResponseUse", "dddd", playerid, extraid, index, modelid);
			} 
		}
		else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][2]);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][3]) // info
	{
		new index = g_ePlayerInvData[playerid][g_eInvSelected];
		if(index != -1)
		{
			new extraid = g_ePlayerInvData[playerid][g_eInvExtra];
			new modelid = g_ePlayerInvData[playerid][g_eInvModels][index];
			new itemamount = g_ePlayerInvData[playerid][g_eInvAmount][index];
			new amount = g_ePlayerInvData[playerid][g_eInvQuantity];
			if(itemamount == -1 || amount != 1) BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3]);
			else
			{
				HideInvSelectionMenu(playerid);
				CallLocalFunction("OnInvSelectionResponseInfo", "dddd", playerid, extraid, index, modelid);
			} 
		}
		else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][3]);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][4]) // close
	{
        return HideInvSelectionMenu(playerid);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvPaginationTD][2])
	{
		if (g_ePlayerInvData[playerid][g_eInvPage] == g_ePlayerInvData[playerid][g_eInvPages]) return 0;
		else return Inv_SetPage(playerid, g_ePlayerInvData[playerid][g_eInvPage] + 1);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvPaginationTD][0])
	{
		if (g_ePlayerInvData[playerid][g_eInvPage] < 2) return 0;
		else return Inv_SetPage(playerid, g_ePlayerInvData[playerid][g_eInvPage] - 1);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][2])
	{
		if (g_ePlayerInvData[playerid][g_eInv2ndPage] == g_ePlayerInvData[playerid][g_eInv2ndPages]) return 0;
		else return InvSubMenu_SetPage(playerid, g_ePlayerInvData[playerid][g_eInv2ndPage] + 1);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInv2ndPaginationTD][0])
	{
		if (g_ePlayerInvData[playerid][g_eInv2ndPage] < 2)  return 0;
		else return InvSubMenu_SetPage(playerid, g_ePlayerInvData[playerid][g_eInv2ndPage] - 1);
	}
	else for (new i = 0; i < INV_ITEMS_PER_PAGE; i ++) if(!g_ePlayerInvData[playerid][g_eInvReadOnly])
	{
		if (g_ePlayerInvData[playerid][g_eInvItemsTD][i] == playertextid)
		{
			new index = (i + (g_ePlayerInvData[playerid][g_eInvPage] - 1) * INV_ITEMS_PER_PAGE);
			if(g_ePlayerInvData[playerid][g_eInvSelected] != -1)
			{
				new prevIndex = g_ePlayerInvData[playerid][g_eInvSelected];
				new prevPage = (prevIndex / INV_ITEMS_PER_PAGE) + 1;
				if (g_ePlayerInvData[playerid][g_eInvSelected] == index)
				{
					PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], 1768515960); 
					PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
					PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
					g_ePlayerInvData[playerid][g_eInvSelected] = -1;
					g_ePlayerInvData[playerid][g_eInvQuantity] = 1;
					PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], "AMOUNT");
					break;
				}
				if (prevPage == g_ePlayerInvData[playerid][g_eInvPage]) 
				{
					new box = prevIndex % INV_ITEMS_PER_PAGE;
					PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][box], 1768515960); 
					PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][box]);
					PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][box]);
				}
			}
			if(g_ePlayerInvData[playerid][g_eInv2ndSelected] != -1 && g_ePlayerInvData[playerid][g_eInv2ndAmount][g_ePlayerInvData[playerid][g_eInv2ndSelected]] != -1 && (g_ePlayerInvData[playerid][g_eInvAmount][index] == -1 || g_ePlayerInvData[playerid][g_eInv2ndModels][g_ePlayerInvData[playerid][g_eInv2ndSelected]] == g_ePlayerInvData[playerid][g_eInvModels][index]))
			{
				new itemAmount = g_ePlayerInvData[playerid][g_eInvQuantity];
				new itemIndex = g_ePlayerInvData[playerid][g_eInv2ndSelected];
				new extraid = g_ePlayerInvData[playerid][g_eInv2ndExtra];
				new newExtraid = g_ePlayerInvData[playerid][g_eInvExtra];
				new modelid = g_ePlayerInvData[playerid][g_eInv2ndModels][itemIndex];
				if(itemAmount <= g_ePlayerInvData[playerid][g_eInv2ndAmount][itemIndex])
				{
					HideInvSelectionMenu(playerid);
					CallLocalFunction("OnInvSelectionResponseMove", "dddddd", playerid, extraid, newExtraid, itemIndex, modelid, itemAmount);
					break;
				}
				else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
			}
			if (g_ePlayerInvData[playerid][g_eInv2ndSelected] != -1)
			{
				new prevIndex = g_ePlayerInvData[playerid][g_eInv2ndSelected];
				new prevPage = (prevIndex / INV_ITEMS_PER_PAGE) + 1;
				if (prevPage == g_ePlayerInvData[playerid][g_eInv2ndPage]) 
				{
					new box = prevIndex % INV_ITEMS_PER_PAGE;
					PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][box], 1768515960); 
					PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][box]);
					PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][box]);
					g_ePlayerInvData[playerid][g_eInv2ndSelected] = -1;
				}
			}
			g_ePlayerInvData[playerid][g_eInvQuantity] = 1;
			g_ePlayerInvData[playerid][g_eInvSelected] = index;
			PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], "AMOUNT");
			PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], -1603704416); 
			PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
			PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
			break;
		}
		else if (g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i] == playertextid)
		{
			new index = (i + (g_ePlayerInvData[playerid][g_eInv2ndPage] - 1) * INV_ITEMS_PER_PAGE);
			if (g_ePlayerInvData[playerid][g_eInv2ndSelected] != -1)
			{
				new prevIndex = g_ePlayerInvData[playerid][g_eInv2ndSelected];
				new prevPage = (prevIndex / INV_ITEMS_PER_PAGE) + 1;
				if (g_ePlayerInvData[playerid][g_eInv2ndSelected] == index)
				{
					PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], 1768515960); 
					PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
					PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
					g_ePlayerInvData[playerid][g_eInv2ndSelected] = -1;
					g_ePlayerInvData[playerid][g_eInvQuantity] = 1;
					PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], "AMOUNT");
					break;
				}
				if (prevPage == g_ePlayerInvData[playerid][g_eInv2ndPage]) 
				{
					new box = prevIndex % INV_ITEMS_PER_PAGE;
					PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][box], 1768515960); 
					PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][box]);
					PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][box]);
				}
			}
			if(g_ePlayerInvData[playerid][g_eInvSelected] != -1 && g_ePlayerInvData[playerid][g_eInvAmount][g_ePlayerInvData[playerid][g_eInvSelected]] != -1 && (g_ePlayerInvData[playerid][g_eInv2ndAmount][index] == -1 || g_ePlayerInvData[playerid][g_eInvModels][g_ePlayerInvData[playerid][g_eInvSelected]] == g_ePlayerInvData[playerid][g_eInv2ndModels][index]))
			{
				new itemAmount = g_ePlayerInvData[playerid][g_eInvQuantity];
				new itemIndex = g_ePlayerInvData[playerid][g_eInvSelected];
				new extraid = g_ePlayerInvData[playerid][g_eInvExtra];
				new newExtraid = g_ePlayerInvData[playerid][g_eInv2ndExtra];
				new modelid = g_ePlayerInvData[playerid][g_eInvModels][itemIndex];
				if(itemAmount <= g_ePlayerInvData[playerid][g_eInvAmount][itemIndex])
				{
					HideInvSelectionMenu(playerid);
					CallLocalFunction("OnInvSelectionResponseMove", "dddddd", playerid, extraid, newExtraid, itemIndex, modelid, itemAmount);
					break;
				}
				else BlinkTextdraw(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0]);
			}
			if(g_ePlayerInvData[playerid][g_eInvSelected] != -1)
			{
				new prevIndex = g_ePlayerInvData[playerid][g_eInvSelected];
				new prevPage = (prevIndex / INV_ITEMS_PER_PAGE) + 1;
				if (prevPage == g_ePlayerInvData[playerid][g_eInvPage]) 
				{
					new box = prevIndex % INV_ITEMS_PER_PAGE;
					PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][box], 1768515960); 
					PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][box]);
					PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][box]);
					g_ePlayerInvData[playerid][g_eInvSelected] = -1;
				}
			}
			g_ePlayerInvData[playerid][g_eInvQuantity] = 1;
			g_ePlayerInvData[playerid][g_eInv2ndSelected] = index;
			PlayerTextDrawSetString(playerid, g_ePlayerInvData[playerid][g_eInvButtonsTD][0], "AMOUNT");
			PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], -1603704416); 
			PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
			PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
			break;
		}
	}
	g_ePlayerInvData[playerid][g_eInvTime] = GetTickCount(); // Update timestamp
	return CallLocalFunction("Inv_OnPlayerClickPlayerTextDraw", "dd", playerid, _:playertextid);
}

public OnDialogResponse(playerid, dialogid, response, listitem, inputtext[])
{
	// Sanitize inputs.
	for (new i = 0, l = strlen(inputtext); i < l; i ++) if (inputtext[i] == '%') inputtext[i] = '#';
	if (dialogid == 1000) InputItemQuantity(playerid, response, inputtext);
	#if defined Inv_OnDialogResponse
		return Inv_OnDialogResponse(playerid, dialogid, response, listitem, inputtext);
	#else
		return 0;
	#endif
}

public OnPlayerDisconnect(playerid, reason)
{
	HideInvSelectionMenu(playerid);
	#if defined Inv_OnPlayerDisconnect
		return Inv_OnPlayerDisconnect(playerid, reason);
	#else
		return 1;
	#endif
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

#define OnPlayerClickTextDraw Inv_OnPlayerClickTextDraw

#if defined Inv_OnPlayerClickTextDraw
	forward Inv_OnPlayerClickTextDraw(playerid, Text:clickedid);
#endif
////////////////////////////////////////////////////
#if defined _ALS_OnPlayerClickPlayerTD
	#undef OnPlayerClickPlayerTextDraw
#else
	#define _ALS_OnPlayerClickPlayerTD
#endif

#define OnPlayerClickPlayerTextDraw Inv_OnPlayerClickPlayerTextDraw

#if defined Inv_OnPlayerClickPlayerTextDraw
	forward Inv_OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid);
#endif
////////////////////////////////////////////////////
#if defined _ALS_OnPlayerDisconnect
    #undef OnPlayerDisconnect
#else
    #define _ALS_OnPlayerDisconnect
#endif

#define OnPlayerDisconnect Inv_OnPlayerDisconnect

#if defined Inv_OnPlayerDisconnect
        forward Inv_OnPlayerDisconnect(playerid, reason);
#endif
////////////////////////////////////////////////////
#if defined _ALS_OnDialogResponse
	#undef OnDialogResponse
#else
	#define _ALS_OnDialogResponse
#endif

#define OnDialogResponse Inv_OnDialogResponse

#if defined Inv_OnDialogResponse
	forward Inv_OnDialogResponse(playerid, dialogid, response, listitem, inputtext[]);
#endif
////////////////////////////////////////////////////
#if defined OnInvSelectionResponseGive
	forward OnInvSelectionResponseGive(playerid, extraid, index, modelid, amount);
#endif
////////////////////////////////////////////////////
#if defined OnInvSelectionResponseUse
	forward OnInvSelectionResponseUse(playerid, extraid, index, modelid);
#endif
////////////////////////////////////////////////////
#if defined OnInvSelectionResponseInfo
	forward OnInvSelectionResponseInfo(playerid, extraid, index, modelid);
#endif
////////////////////////////////////////////////////
#if defined OnInvSelectionResponseMove
	forward OnInvSelectionResponseMove(playerid, extraid, newextraid, index, modelid, amount);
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
 *    © 2025 invSelection.inc | By RJRYT for New City Roleplay                                                                                                      
 *                                                                                                          
 */
