    //notification
stock NotifyPlayer_CreateTD(playerid, type)
{
	switch(type)
	{
		case 1: //bank
		{
			//bank notification
			Notification[playerid][0] = CreatePlayerTextDraw(playerid, 548.000000, 141.000000, "ld_beat:chit");
			PlayerTextDrawFont(playerid, Notification[playerid][0], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][0], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][0], -22.500000, 41.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][0], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][0], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][0], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][0], -16776961);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][0], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][0], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][0], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][0], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][0], 0);

			Notification[playerid][1] = CreatePlayerTextDraw(playerid, 532.000000, 166.000000, "ld_shtr:pa");
			PlayerTextDrawFont(playerid, Notification[playerid][1], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][1], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][1], 10.500000, 11.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][1], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][1], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][1], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][1], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][1], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][1], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][1], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][1], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][1], 0);

			Notification[playerid][2] = CreatePlayerTextDraw(playerid, 532.000000, 150.000000, "ld_bum:blkdot");
			PlayerTextDrawFont(playerid, Notification[playerid][2], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][2], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][2], 106.500000, 23.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][2], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][2], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][2], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][2], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][2], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][2], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][2], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][2], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][2], 0);

			Notification[playerid][3] = CreatePlayerTextDraw(playerid, 532.000000, 146.000000, "ld_shtr:pa");
			PlayerTextDrawFont(playerid, Notification[playerid][3], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][3], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][3], 10.500000, 11.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][3], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][3], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][3], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][3], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][3], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][3], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][3], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][3], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][3], 0);

			Notification[playerid][4] = CreatePlayerTextDraw(playerid, 537.000000, 146.000000, "ld_bum:blkdot");
			PlayerTextDrawFont(playerid, Notification[playerid][4], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][4], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][4], 106.500000, 31.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][4], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][4], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][4], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][4], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][4], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][4], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][4], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][4], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][4], 0);

			Notification[playerid][5] = CreatePlayerTextDraw(playerid, 529.000000, 148.000000, "ld_beat:chit");
			PlayerTextDrawFont(playerid, Notification[playerid][5], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][5], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][5], 23.500000, 24.500000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][5], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][5], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][5], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][5], -16776961);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][5], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][5], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][5], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][5], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][5], 0);

			Notification[playerid][6] = CreatePlayerTextDraw(playerid, 536.000000, 151.000000, "$");
			PlayerTextDrawFont(playerid, Notification[playerid][6], 3);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][6], 0.545832, 1.850000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][6], 547.500000, 17.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][6], 0);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][6], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][6], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][6], -1);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][6], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][6], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][6], 0);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][6], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][6], 0);

			Notification[playerid][7] = CreatePlayerTextDraw(playerid, 550.000000, 151.000000, "Robin Tyson Transfer 10000000 To ur A/C");
			PlayerTextDrawFont(playerid, Notification[playerid][7], 2);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][7], 0.129166, 0.949999);
			PlayerTextDrawTextSize(playerid, Notification[playerid][7], 639.500000, -14.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][7], 0);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][7], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][7], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][7], -1);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][7], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][7], -206);
			PlayerTextDrawUseBox(playerid, Notification[playerid][7], 0);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][7], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][7], 0);
		}
		case 2: //food
		{
			//food
			Notification[playerid][8] = CreatePlayerTextDraw(playerid, 548.000000, 107.000000, "ld_beat:chit");
			PlayerTextDrawFont(playerid, Notification[playerid][8], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][8], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][8], -22.500000, 41.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][8], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][8], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][8], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][8], -16776961);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][8], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][8], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][8], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][8], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][8], 0);

			Notification[playerid][9] = CreatePlayerTextDraw(playerid, 537.000000, 112.000000, "ld_bum:blkdot");
			PlayerTextDrawFont(playerid, Notification[playerid][9], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][9], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][9], 106.500000, 31.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][9], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][9], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][9], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][9], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][9], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][9], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][9], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][9], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][9], 0);

			Notification[playerid][10] = CreatePlayerTextDraw(playerid, 532.000000, 112.000000, "ld_shtr:pa");
			PlayerTextDrawFont(playerid, Notification[playerid][10], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][10], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][10], 10.500000, 11.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][10], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][10], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][10], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][10], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][10], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][10], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][10], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][10], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][10], 0);

			Notification[playerid][11] = CreatePlayerTextDraw(playerid, 532.000000, 117.000000, "ld_bum:blkdot");
			PlayerTextDrawFont(playerid, Notification[playerid][11], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][11], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][11], 106.500000, 23.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][11], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][11], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][11], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][11], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][11], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][11], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][11], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][11], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][11], 0);

			Notification[playerid][12] = CreatePlayerTextDraw(playerid, 532.000000, 132.000000, "ld_shtr:pa");
			PlayerTextDrawFont(playerid, Notification[playerid][12], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][12], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][12], 10.500000, 11.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][12], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][12], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][12], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][12], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][12], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][12], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][12], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][12], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][12], 0);

			Notification[playerid][13] = CreatePlayerTextDraw(playerid, 530.000000, 115.000000, "ld_beat:chit");
			PlayerTextDrawFont(playerid, Notification[playerid][13], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][13], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][13], 23.500000, 24.500000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][13], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][13], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][13], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][13], -16776961);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][13], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][13], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][13], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][13], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][13], 0);

			Notification[playerid][14] = CreatePlayerTextDraw(playerid, 538.000000, 117.000000, "!");
			PlayerTextDrawFont(playerid, Notification[playerid][14], 2);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][14], 0.574999, 1.850000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][14], 547.500000, 17.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][14], 0);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][14], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][14], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][14], -1);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][14], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][14], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][14], 0);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][14], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][14], 0);

			Notification[playerid][15] = CreatePlayerTextDraw(playerid, 553.000000, 116.000000, "You are Running Out of Food/Hunger");
			PlayerTextDrawFont(playerid, Notification[playerid][15], 2);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][15], 0.116666, 1.100000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][15], 642.500000, -15.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][15], 0);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][15], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][15], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][15], -1);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][15], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][15], -206);
			PlayerTextDrawUseBox(playerid, Notification[playerid][15], 0);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][15], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][15], 0);
		}
		case 3: //other
		{
			//other notification
			Notification[playerid][16] = CreatePlayerTextDraw(playerid, 548.000000, 174.000000, "ld_beat:chit");
			PlayerTextDrawFont(playerid, Notification[playerid][16], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][16], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][16], -22.500000, 42.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][16], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][16], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][16], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][16], -16776961);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][16], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][16], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][16], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][16], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][16], 0);

			Notification[playerid][17] = CreatePlayerTextDraw(playerid, 532.000000, 183.000000, "ld_bum:blkdot");
			PlayerTextDrawFont(playerid, Notification[playerid][17], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][17], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][17], 106.500000, 23.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][17], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][17], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][17], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][17], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][17], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][17], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][17], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][17], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][17], 0);

			Notification[playerid][18] = CreatePlayerTextDraw(playerid, 536.000000, 179.000000, "ld_bum:blkdot");
			PlayerTextDrawFont(playerid, Notification[playerid][18], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][18], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][18], 106.500000, 31.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][18], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][18], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][18], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][18], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][18], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][18], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][18], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][18], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][18], 0);

			Notification[playerid][19] = CreatePlayerTextDraw(playerid, 532.000000, 179.000000, "ld_shtr:pa");
			PlayerTextDrawFont(playerid, Notification[playerid][19], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][19], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][19], 10.500000, 11.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][19], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][19], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][19], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][19], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][19], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][19], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][19], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][19], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][19], 0);

			Notification[playerid][20] = CreatePlayerTextDraw(playerid, 532.000000, 199.000000, "ld_shtr:pa");
			PlayerTextDrawFont(playerid, Notification[playerid][20], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][20], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][20], 10.500000, 11.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][20], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][20], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][20], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][20], 255);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][20], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][20], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][20], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][20], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][20], 0);

			Notification[playerid][21] = CreatePlayerTextDraw(playerid, 530.000000, 182.000000, "ld_beat:chit");
			PlayerTextDrawFont(playerid, Notification[playerid][21], 4);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][21], 0.600000, 2.000000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][21], 23.500000, 24.500000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][21], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][21], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][21], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][21], -16776961);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][21], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][21], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][21], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][21], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][21], 0);

			Notification[playerid][22] = CreatePlayerTextDraw(playerid, 538.000000, 184.000000, "!");
			PlayerTextDrawFont(playerid, Notification[playerid][22], 2);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][22], 0.629166, 1.949999);
			PlayerTextDrawTextSize(playerid, Notification[playerid][22], 547.500000, 17.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][22], 0);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][22], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][22], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][22], -1);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][22], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][22], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][22], 0);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][22], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][22], 0);

			Notification[playerid][23] = CreatePlayerTextDraw(playerid, 551.000000, 185.000000, "ha hah ahahaha hahahaa haha");
			PlayerTextDrawFont(playerid, Notification[playerid][23], 2);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][23], 0.129166, 0.949999);
			PlayerTextDrawTextSize(playerid, Notification[playerid][23], 639.500000, -14.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][23], 0);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][23], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][23], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][23], -1);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][23], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][23], -206);
			PlayerTextDrawUseBox(playerid, Notification[playerid][23], 0);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][23], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][23], 0);
		}
		case 4:
		{
			Notification[playerid][24] = CreatePlayerTextDraw(playerid, 315.000000, 417.000000, "_");
			PlayerTextDrawFont(playerid, Notification[playerid][24], 2);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][24], 0.254166, 1.350000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][24], 400.000000, 764.000000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][24], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][24], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][24], 2);
			PlayerTextDrawColor(playerid, Notification[playerid][24], 16711935);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][24], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][24], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][24], 0);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][24], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][24], 0);
		}
		case 5:
		{
			Notification[playerid][25] = CreatePlayerTextDraw(playerid, 86.705902, 315.416839, "Countdown");
			PlayerTextDrawLetterSize(playerid, Notification[playerid][25], 0.363764, 1.407499);
			PlayerTextDrawAlignment(playerid, Notification[playerid][25], 2);
			PlayerTextDrawColor(playerid, Notification[playerid][25], SERVER_COLOR);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][25], 0);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][25], 0);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][25], 255);
			PlayerTextDrawFont(playerid, Notification[playerid][25], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][25], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][25], 0);

			Notification[playerid][26] = CreatePlayerTextDraw(playerid, 84.352912, 328.833312, "4");
			PlayerTextDrawLetterSize(playerid, Notification[playerid][26], 0.214588, 1.238333);
			PlayerTextDrawAlignment(playerid, Notification[playerid][26], 2);
			PlayerTextDrawColor(playerid, Notification[playerid][26], -1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][26], 0);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][26], 0);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][26], 255);
			PlayerTextDrawFont(playerid, Notification[playerid][26], 1);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][26], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][26], 0);
		}
		case 6:
		{
			Notification[playerid][27] = CreatePlayerTextDraw(playerid, 208.000000, 296.000000, "message.");
			PlayerTextDrawFont(playerid, Notification[playerid][27], 1);
			PlayerTextDrawLetterSize(playerid, Notification[playerid][27], 0.233333, 1.800000);
			PlayerTextDrawTextSize(playerid, Notification[playerid][27], 831.500000, -379.500000);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][27], 1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][27], 0);
			PlayerTextDrawAlignment(playerid, Notification[playerid][27], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][27], -1);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][27], 255);
			PlayerTextDrawBoxColor(playerid, Notification[playerid][27], 50);
			PlayerTextDrawUseBox(playerid, Notification[playerid][27], 0);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][27], 1);
			PlayerTextDrawSetSelectable(playerid, Notification[playerid][27], 0);
		}
		case 7:
		{
			Notification[playerid][28] = CreatePlayerTextDraw(playerid, 7.000, 435.000, "priorty activity : available");
			PlayerTextDrawLetterSize(playerid, Notification[playerid][28], 0.220, 1.199);
			PlayerTextDrawAlignment(playerid, Notification[playerid][28], 1);
			PlayerTextDrawColor(playerid, Notification[playerid][28], -1);
			PlayerTextDrawSetShadow(playerid, Notification[playerid][28], 0);
			PlayerTextDrawSetOutline(playerid, Notification[playerid][28], 1);
			PlayerTextDrawBackgroundColor(playerid, Notification[playerid][28], 150);
			PlayerTextDrawFont(playerid, Notification[playerid][28], 2);
			PlayerTextDrawSetProportional(playerid, Notification[playerid][28], 1);
		}
	}
}
