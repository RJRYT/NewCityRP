
	// HP & armor
	PI[playerid][pText][3] = CreatePlayerTextDraw(playerid, 577.000000, 43.500000, "100");
	PlayerTextDrawAlignment(playerid, PI[playerid][pText][3], 2);
	PlayerTextDrawBackgroundColor(playerid, PI[playerid][pText][3], 255);
	PlayerTextDrawFont(playerid, PI[playerid][pText][3], 2);
	PlayerTextDrawLetterSize(playerid, PI[playerid][pText][3], 0.220000, 1.100000);
	PlayerTextDrawColor(playerid, PI[playerid][pText][3], -1);
	PlayerTextDrawSetOutline(playerid, PI[playerid][pText][3], 1);
	PlayerTextDrawSetProportional(playerid, PI[playerid][pText][3], 1);

	PI[playerid][pText][4] = CreatePlayerTextDraw(playerid, 577.000000, 65.500000, "100");
	PlayerTextDrawAlignment(playerid, PI[playerid][pText][4], 2);
	PlayerTextDrawBackgroundColor(playerid, PI[playerid][pText][4], 255);
	PlayerTextDrawFont(playerid, PI[playerid][pText][4], 2);
	PlayerTextDrawLetterSize(playerid, PI[playerid][pText][4], 0.220000, 1.100000);
	PlayerTextDrawColor(playerid, PI[playerid][pText][4], -1);
	PlayerTextDrawSetOutline(playerid, PI[playerid][pText][4], 1);
	PlayerTextDrawSetProportional(playerid, PI[playerid][pText][4], 1);

	// Ammo notification
	PI[playerid][pText][5] = CreatePlayerTextDraw(playerid, 521.000000, 63.000000, "30");
	PlayerTextDrawAlignment(playerid, PI[playerid][pText][5], 2);
	PlayerTextDrawBackgroundColor(playerid, PI[playerid][pText][5], 255);
	PlayerTextDrawFont(playerid, PI[playerid][pText][5], 1);
	PlayerTextDrawLetterSize(playerid, PI[playerid][pText][5], 0.270000, 1.300000);
	PlayerTextDrawColor(playerid, PI[playerid][pText][5], -1446714113);
	PlayerTextDrawSetOutline(playerid, PI[playerid][pText][5], 1);
	PlayerTextDrawSetProportional(playerid, PI[playerid][pText][5], 1);
	
	Textdraw3 = TextDrawCreate(631.000000, 405.000000, "_");
	TextDrawFont(Textdraw3, 2);
	TextDrawLetterSize(Textdraw3, 0.187500, 0.950000);
	TextDrawTextSize(Textdraw3, 400.000000, -211.000000);
	TextDrawSetOutline(Textdraw3, 1);
	TextDrawSetShadow(Textdraw3, 0);
	TextDrawAlignment(Textdraw3, 3);
	TextDrawColor(Textdraw3, -1);
	TextDrawBackgroundColor(Textdraw3, 255);
	TextDrawBoxColor(Textdraw3, 50);
	TextDrawUseBox(Textdraw3, 0);
	TextDrawSetProportional(Textdraw3, 1);
	TextDrawSetSelectable(Textdraw3, 0);

	//custom damage td
	DamageTD[playerid][0] = CreatePlayerTextDraw(playerid, 411.000000, 409.000000, "+ 5 HP");
	PlayerTextDrawFont(playerid, DamageTD[playerid][0], 1);
	PlayerTextDrawLetterSize(playerid, DamageTD[playerid][0], 0.295833, 1.300000);
	PlayerTextDrawTextSize(playerid, DamageTD[playerid][0], 504.000000, 20.000000);
	PlayerTextDrawSetOutline(playerid, DamageTD[playerid][0], 0);
	PlayerTextDrawSetShadow(playerid, DamageTD[playerid][0], 0);
	PlayerTextDrawAlignment(playerid, DamageTD[playerid][0], 1);
	PlayerTextDrawColor(playerid, DamageTD[playerid][0], 16711935);
	PlayerTextDrawBackgroundColor(playerid, DamageTD[playerid][0], 255);
	PlayerTextDrawBoxColor(playerid, DamageTD[playerid][0], 50);
	PlayerTextDrawUseBox(playerid, DamageTD[playerid][0], 0);
	PlayerTextDrawSetProportional(playerid, DamageTD[playerid][0], 1);
	PlayerTextDrawSetSelectable(playerid, DamageTD[playerid][0], 0);

	DamageTD[playerid][1] = CreatePlayerTextDraw(playerid, 429.000000, 418.000000, "- 50 HP");
	PlayerTextDrawFont(playerid, DamageTD[playerid][1], 1);
	PlayerTextDrawLetterSize(playerid, DamageTD[playerid][1], 0.295833, 1.300000);
	PlayerTextDrawTextSize(playerid, DamageTD[playerid][1], 504.000000, 20.000000);
	PlayerTextDrawSetOutline(playerid, DamageTD[playerid][1], 0);
	PlayerTextDrawSetShadow(playerid, DamageTD[playerid][1], 0);
	PlayerTextDrawAlignment(playerid, DamageTD[playerid][1], 1);
	PlayerTextDrawColor(playerid, DamageTD[playerid][1], -16776961);
	PlayerTextDrawBackgroundColor(playerid, DamageTD[playerid][1], 255);
	PlayerTextDrawBoxColor(playerid, DamageTD[playerid][1], 50);
	PlayerTextDrawUseBox(playerid, DamageTD[playerid][1], 0);
	PlayerTextDrawSetProportional(playerid, DamageTD[playerid][1], 1);
	PlayerTextDrawSetSelectable(playerid, DamageTD[playerid][1], 0);

	//Drug Use Effect
	DrugUseEffect[playerid] = CreatePlayerTextDraw(playerid, 295.000000, -46.000000, "_");
	PlayerTextDrawFont(playerid, DrugUseEffect[playerid], 1);
	PlayerTextDrawLetterSize(playerid, DrugUseEffect[playerid], 0.658333, 66.899993);
	PlayerTextDrawTextSize(playerid, DrugUseEffect[playerid], 302.000000, 1005.500000);
	PlayerTextDrawSetOutline(playerid, DrugUseEffect[playerid], 1);
	PlayerTextDrawSetShadow(playerid, DrugUseEffect[playerid], 0);
	PlayerTextDrawAlignment(playerid, DrugUseEffect[playerid], 2);
	PlayerTextDrawColor(playerid, DrugUseEffect[playerid], -1);
	PlayerTextDrawBackgroundColor(playerid, DrugUseEffect[playerid], 255);
	PlayerTextDrawBoxColor(playerid, DrugUseEffect[playerid], 210);
	PlayerTextDrawUseBox(playerid, DrugUseEffect[playerid], 1);
	PlayerTextDrawSetProportional(playerid, DrugUseEffect[playerid], 1);
	PlayerTextDrawSetSelectable(playerid, DrugUseEffect[playerid], 0);