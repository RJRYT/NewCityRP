// invSelection.inc - Rewritten version of eSelection.inc
// Created for New City Roleplay - 25/05/2025 @ 12:38 AM.

#if !defined MAX_INV_MENU_ITEMS
	#define MAX_INV_MENU_ITEMS (300)
#endif

#if !defined MAX_INV_CUSTOM_ROTATIONS
	#define MAX_INV_CUSTOM_ROTATIONS (100)
#endif

#define INV_RESPONSE_CANCEL (0)
#define INV_RESPONSE_SELECT (1)

#define INV_ITEMS_PER_PAGE (20)
#define INV_ITEMS_PER_ROW (5)

#define INV_MENU_TYPE_MAIN (0)
#define INV_MENU_TYPE_SUB (1)

#define INV_CLICK_COOLDOWN (500) // 500ms cooldown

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
	g_eInvTime
};
enum g_eInvItemRotEnum {
	g_eItemModel,
	Float:g_eItemRotX,
	Float:g_eItemRotY,
	Float:g_eItemRotZ,
	Float:g_eItemZoom
};

static stock
	g_ePlayerInvData[MAX_PLAYERS][g_ePlayerInvEnum],
	g_eInvCustomRotation[MAX_INV_CUSTOM_ROTATIONS][g_eInvItemRotEnum]
;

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
	g_ePlayerInvData[playerid][g_eInvButtonsTD][0] = CreatePlayerTextDraw(playerid, 311.000, 180.000, "AMOUNT");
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

	g_ePlayerInvData[playerid][g_eInvButtonsTD][1] = CreatePlayerTextDraw(playerid, 311.000, 204.000, "GIVE");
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

	g_ePlayerInvData[playerid][g_eInvButtonsTD][3] = CreatePlayerTextDraw(playerid, 311.000, 252.000, "INFO");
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

	g_ePlayerInvData[playerid][g_eInvButtonsTD][4] = CreatePlayerTextDraw(playerid, 311.000, 276.000, "CLOSE");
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

public OnPlayerClickTextDraw(playerid, Text:clickedid)
{
	if (g_ePlayerInvData[playerid][g_eInvIgnore] || (GetTickCount() - g_ePlayerInvData[playerid][g_eInvTime]) < 200)
	{
	    g_ePlayerInvData[playerid][g_eInvIgnore] = false;
	    return CallLocalFunction("Inv_OnPlayerClickTextDraw", "dd", playerid, _:clickedid);
	}
	else if ((clickedid == Text:INVALID_TEXT_DRAW && g_ePlayerInvData[playerid][g_eInvShown]))
	{
	    CallLocalFunction("OnInvSelectionResponse", "dddddd", playerid, g_ePlayerInvData[playerid][g_eInvExtra], 0, 0, INV_RESPONSE_CANCEL, INV_MENU_TYPE_MAIN);
	    HideInvSelectionMenu(playerid);
	}
	return CallLocalFunction("Inv_OnPlayerClickTextDraw", "dd", playerid, _:clickedid);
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

public OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid)
{
	if ((GetTickCount() - g_ePlayerInvData[playerid][g_eInvTime]) < INV_CLICK_COOLDOWN) return 1; // Ignore spam click
	else if (!g_ePlayerInvData[playerid][g_eInvShown] || (GetTickCount() - g_ePlayerInvData[playerid][g_eInvTime]) < INV_CLICK_COOLDOWN)
	{
		return CallLocalFunction("Inv_OnPlayerClickPlayerTextDraw", "ii", playerid, _:playertextid);
	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][0])
	{

	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][1])
	{

	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][2])
	{

	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][3])
	{

	}
	else if (playertextid == g_ePlayerInvData[playerid][g_eInvButtonsTD][4])
	{
        CallLocalFunction("OnInvSelectionResponse", "dddddd", playerid, g_ePlayerInvData[playerid][g_eInvExtra], 0, 0, INV_RESPONSE_CANCEL, INV_MENU_TYPE_MAIN);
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
			g_ePlayerInvData[playerid][g_eInvSelected] = index;
			PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i], -1603704416); 
			PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
			PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInvItemsTD][i]);
			
			//new extraid = g_ePlayerInvData[playerid][g_eInvExtra];
			//new modelid = g_ePlayerInvData[playerid][g_eInvModels][index];
			//HideInvSelectionMenu(playerid);
			//CallLocalFunction("OnInvSelectionResponse", "dddddd", playerid, extraid, index, modelid, INV_RESPONSE_SELECT, INV_MENU_TYPE_MAIN);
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

			g_ePlayerInvData[playerid][g_eInv2ndSelected] = index;
			PlayerTextDrawBackgroundColor(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i], -1603704416); 
			PlayerTextDrawHide(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);
			PlayerTextDrawShow(playerid, g_ePlayerInvData[playerid][g_eInv2ndItemsTD][i]);

			//new extraid = g_ePlayerInvData[playerid][g_eInvExtra];
			//new modelid = g_ePlayerInvData[playerid][g_eInvModels][index];
			//HideInvSelectionMenu(playerid);
			//CallLocalFunction("OnInvSelectionResponse", "dddddd", playerid, extraid, index, modelid, INV_RESPONSE_SELECT, INV_MENU_TYPE_SUB);
			break;
		}
	}
	g_ePlayerInvData[playerid][g_eInvTime] = GetTickCount(); // Update timestamp
	return CallLocalFunction("Inv_OnPlayerClickPlayerTextDraw", "dd", playerid, _:playertextid);
}

#if defined _ALS_OnPlayerClickTextDraw
	#undef OnPlayerClickTextDraw
#else
	#define _ALS_OnPlayerClickTextDraw
#endif

#if defined _ALS_OnPlayerClickPlayerTD
	#undef OnPlayerClickPlayerTextDraw
#else
	#define _ALS_OnPlayerClickPlayerTD
#endif

#define OnPlayerClickTextDraw Inv_OnPlayerClickTextDraw
#define OnPlayerClickPlayerTextDraw Inv_OnPlayerClickPlayerTextDraw

forward Inv_OnPlayerClickTextDraw(playerid, Text:clickedid);
forward Inv_OnPlayerClickPlayerTextDraw(playerid, PlayerText:playertextid);

forward OnInvSelectionResponse(playerid, extraid, index, modelid, response, type);