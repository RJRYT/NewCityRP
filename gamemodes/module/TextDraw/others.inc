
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

	//NCRP V7 HUD Progressbars
	p_NCRP_HUD[playerid][0] = CreatePlayerTextDraw(playerid, 615.000, 431.000, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, p_NCRP_HUD[playerid][0], 12.000, 2.000);
	PlayerTextDrawAlignment(playerid, p_NCRP_HUD[playerid][0], 1);
	PlayerTextDrawColor(playerid, p_NCRP_HUD[playerid][0], -1306385665);
	PlayerTextDrawSetShadow(playerid, p_NCRP_HUD[playerid][0], 0);
	PlayerTextDrawSetOutline(playerid, p_NCRP_HUD[playerid][0], 0);
	PlayerTextDrawBackgroundColor(playerid, p_NCRP_HUD[playerid][0], 255);
	PlayerTextDrawFont(playerid, p_NCRP_HUD[playerid][0], 4);
	PlayerTextDrawSetProportional(playerid, p_NCRP_HUD[playerid][0], 1);

	p_NCRP_HUD[playerid][1] = CreatePlayerTextDraw(playerid, 615.000, 399.000, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, p_NCRP_HUD[playerid][1], 12.000, 2.000);
	PlayerTextDrawAlignment(playerid, p_NCRP_HUD[playerid][1], 1);
	PlayerTextDrawColor(playerid, p_NCRP_HUD[playerid][1], -1);
	PlayerTextDrawSetShadow(playerid, p_NCRP_HUD[playerid][1], 0);
	PlayerTextDrawSetOutline(playerid, p_NCRP_HUD[playerid][1], 0);
	PlayerTextDrawBackgroundColor(playerid, p_NCRP_HUD[playerid][1], 255);
	PlayerTextDrawFont(playerid, p_NCRP_HUD[playerid][1], 4);
	PlayerTextDrawSetProportional(playerid, p_NCRP_HUD[playerid][1], 1);

	p_NCRP_HUD[playerid][2] = CreatePlayerTextDraw(playerid, 615.000, 367.000, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, p_NCRP_HUD[playerid][2], 12.000, 2.000);
	PlayerTextDrawAlignment(playerid, p_NCRP_HUD[playerid][2], 1);
	PlayerTextDrawColor(playerid, p_NCRP_HUD[playerid][2], -12254977);
	PlayerTextDrawSetShadow(playerid, p_NCRP_HUD[playerid][2], 0);
	PlayerTextDrawSetOutline(playerid, p_NCRP_HUD[playerid][2], 0);
	PlayerTextDrawBackgroundColor(playerid, p_NCRP_HUD[playerid][2], 255);
	PlayerTextDrawFont(playerid, p_NCRP_HUD[playerid][2], 4);
	PlayerTextDrawSetProportional(playerid, p_NCRP_HUD[playerid][2], 1);

	p_NCRP_HUD[playerid][3] = CreatePlayerTextDraw(playerid, 615.000, 335.000, "LD_BUM:blkdot");
	PlayerTextDrawTextSize(playerid, p_NCRP_HUD[playerid][3], 12.000, 2.000);
	PlayerTextDrawAlignment(playerid, p_NCRP_HUD[playerid][3], 1);
	PlayerTextDrawColor(playerid, p_NCRP_HUD[playerid][3], -1);
	PlayerTextDrawSetShadow(playerid, p_NCRP_HUD[playerid][3], 0);
	PlayerTextDrawSetOutline(playerid, p_NCRP_HUD[playerid][3], 0);
	PlayerTextDrawBackgroundColor(playerid, p_NCRP_HUD[playerid][3], 255);
	PlayerTextDrawFont(playerid, p_NCRP_HUD[playerid][3], 4);
	PlayerTextDrawSetProportional(playerid, p_NCRP_HUD[playerid][3], 1);

	//JobHUD player
	p_NCRP_HUD[playerid][4] = CreatePlayerTextDraw(playerid, 635.000, 111.000, "NCRP Citizen");
	PlayerTextDrawLetterSize(playerid, p_NCRP_HUD[playerid][4], 0.219, 1.199);
	PlayerTextDrawAlignment(playerid, p_NCRP_HUD[playerid][4], 3);
	PlayerTextDrawColor(playerid, p_NCRP_HUD[playerid][4], -1);
	PlayerTextDrawUseBox(playerid, p_NCRP_HUD[playerid][4], 1);
	PlayerTextDrawBoxColor(playerid, p_NCRP_HUD[playerid][4], 0);
	PlayerTextDrawSetShadow(playerid, p_NCRP_HUD[playerid][4], 0);
	PlayerTextDrawSetOutline(playerid, p_NCRP_HUD[playerid][4], 1);
	PlayerTextDrawBackgroundColor(playerid, p_NCRP_HUD[playerid][4], 150);
	PlayerTextDrawFont(playerid, p_NCRP_HUD[playerid][4], 2);
	PlayerTextDrawSetProportional(playerid, p_NCRP_HUD[playerid][4], 1);

	//NavHUD Player Textdraw
	p_NavHUD[playerid] = CreatePlayerTextDraw(playerid, 79.000, 202.000, "Distance Left: 1589.46M");
	PlayerTextDrawLetterSize(playerid, p_NavHUD[playerid], 0.180, 1.099);
	PlayerTextDrawTextSize(playerid, p_NavHUD[playerid], 12.000, 105.000);
	PlayerTextDrawAlignment(playerid, p_NavHUD[playerid], 2);
	PlayerTextDrawColor(playerid, p_NavHUD[playerid], -1);
	PlayerTextDrawSetShadow(playerid, p_NavHUD[playerid], 1);
	PlayerTextDrawSetOutline(playerid, p_NavHUD[playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, p_NavHUD[playerid], 150);
	PlayerTextDrawFont(playerid, p_NavHUD[playerid], 1);
	PlayerTextDrawSetProportional(playerid, p_NavHUD[playerid], 1);

	//GpsHUD player textdraw
	p_GpsHUD[playerid] = CreatePlayerTextDraw(playerid, 636.000, 436.000, "Location");
	PlayerTextDrawLetterSize(playerid, p_GpsHUD[playerid], 0.200, 0.899);
	PlayerTextDrawAlignment(playerid, p_GpsHUD[playerid], 3);
	PlayerTextDrawColor(playerid, p_GpsHUD[playerid], -1);
	PlayerTextDrawSetShadow(playerid, p_GpsHUD[playerid], 0);
	PlayerTextDrawSetOutline(playerid, p_GpsHUD[playerid], 0);
	PlayerTextDrawBackgroundColor(playerid, p_GpsHUD[playerid], 150);
	PlayerTextDrawFont(playerid, p_GpsHUD[playerid], 2);
	PlayerTextDrawSetProportional(playerid, p_GpsHUD[playerid], 1);

	//Citizen ID textdraw
	p_IDHUD[playerid] = CreatePlayerTextDraw(playerid, 635.000, 99.000, "Citizen ID: ~g~88");
	PlayerTextDrawLetterSize(playerid, p_IDHUD[playerid], 0.219, 1.199);
	PlayerTextDrawAlignment(playerid, p_IDHUD[playerid], 3);
	PlayerTextDrawColor(playerid, p_IDHUD[playerid], -1);
	PlayerTextDrawUseBox(playerid, p_IDHUD[playerid], 1);
	PlayerTextDrawBoxColor(playerid, p_IDHUD[playerid], 0);
	PlayerTextDrawSetShadow(playerid, p_IDHUD[playerid], 0);
	PlayerTextDrawSetOutline(playerid, p_IDHUD[playerid], 1);
	PlayerTextDrawBackgroundColor(playerid, p_IDHUD[playerid], 150);
	PlayerTextDrawFont(playerid, p_IDHUD[playerid], 2);
	PlayerTextDrawSetProportional(playerid, p_IDHUD[playerid], 1);
