
stock Login_CreateTD(playerid)
{
	//new login page
    LoginScreen[playerid][0] = CreatePlayerTextDraw(playerid, 320.000, 77.000, "_");
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][0], 3.845, 32.949);
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][0], 271.000, 183.500);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][0], 2);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][0], -1);
    PlayerTextDrawUseBox(playerid, LoginScreen[playerid][0], 1);
    PlayerTextDrawBoxColor(playerid, LoginScreen[playerid][0], 170);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][0], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][0], 1);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][0], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][0], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][0], 1);

    LoginScreen[playerid][1] = CreatePlayerTextDraw(playerid, 320.000, 366.000, "_");
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][1], 3.845, 0.799);
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][1], 271.000, 183.500);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][1], 2);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][1], -1);
    PlayerTextDrawUseBox(playerid, LoginScreen[playerid][1], 1);
    PlayerTextDrawBoxColor(playerid, LoginScreen[playerid][1], 135);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][1], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][1], 1);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][1], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][1], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][1], 1);

    LoginScreen[playerid][2] = CreatePlayerTextDraw(playerid, 290.000, 81.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][2], 63.000, 72.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][2], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][2], 1768516095);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][2], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][2], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][2], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][2], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][2], 1);

    LoginScreen[playerid][3] = CreatePlayerTextDraw(playerid, 292.000, 83.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][3], 59.000, 68.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][3], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][3], 1416197119);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][3], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][3], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][3], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][3], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][3], 1);

    LoginScreen[playerid][4] = CreatePlayerTextDraw(playerid, 322.000, 167.000, VERSION);
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][4], 0.216, 1.098);
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][4], -13.000, -22.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][4], 2);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][4], 1768516095);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][4], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][4], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][4], 150);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][4], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][4], 1);

    LoginScreen[playerid][5] = CreatePlayerTextDraw(playerid, 321.000, 154.000, SERVER_NAME);
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][5], 0.300, 1.500);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][5], 2);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][5], -1);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][5], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][5], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][5], 150);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][5], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][5], 1);

    LoginScreen[playerid][6] = CreatePlayerTextDraw(playerid, 313.000, 100.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][6], 17.000, 18.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][6], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][6], 2005441023);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][6], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][6], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][6], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][6], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][6], 1);

    LoginScreen[playerid][7] = CreatePlayerTextDraw(playerid, 245.000, 290.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][7], 156.000, 19.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][7], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][7], 12582911);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][7], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][7], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][7], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][7], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][7], 1);

    LoginScreen[playerid][8] = CreatePlayerTextDraw(playerid, 323.000, 238.000, "_");
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][8], 0.610, 1.490);
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][8], 317.500, 154.500);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][8], 2);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][8], -1);
    PlayerTextDrawUseBox(playerid, LoginScreen[playerid][8], 1);
    PlayerTextDrawBoxColor(playerid, LoginScreen[playerid][8], 135);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][8], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][8], 1);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][8], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][8], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][8], 1);

    LoginScreen[playerid][9] = CreatePlayerTextDraw(playerid, 306.000, 111.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][9], 32.000, 30.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][9], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][9], 2005441023);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][9], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][9], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][9], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][9], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][9], 1);

    LoginScreen[playerid][10] = CreatePlayerTextDraw(playerid, 323.000, 206.000, "_");
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][10], 0.610, 1.490);
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][10], 317.500, 154.500);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][10], 2);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][10], -1);
    PlayerTextDrawUseBox(playerid, LoginScreen[playerid][10], 1);
    PlayerTextDrawBoxColor(playerid, LoginScreen[playerid][10], 135);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][10], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][10], 1);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][10], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][10], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][10], 1);

    LoginScreen[playerid][11] = CreatePlayerTextDraw(playerid, 310.000, 126.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][11], 24.000, 7.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][11], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][11], 1432974335);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][11], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][11], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][11], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][11], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][11], 1);

    LoginScreen[playerid][12] = CreatePlayerTextDraw(playerid, 248.000, 205.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][12], 5.000, 7.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][12], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][12], 2005441023);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][12], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][12], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][12], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][12], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][12], 1);

    LoginScreen[playerid][13] = CreatePlayerTextDraw(playerid, 313.000, 133.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][13], 17.000, 4.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][13], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][13], 1432974335);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][13], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][13], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][13], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][13], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][13], 1);

    LoginScreen[playerid][14] = CreatePlayerTextDraw(playerid, 245.000, 210.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][14], 11.000, 11.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][14], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][14], 2005441023);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][14], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][14], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][14], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][14], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][14], 1);

    LoginScreen[playerid][15] = CreatePlayerTextDraw(playerid, 246.000, 216.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][15], 9.000, 5.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][15], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][15], 255);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][15], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][15], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][15], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][15], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][15], 1);

    LoginScreen[playerid][16] = CreatePlayerTextDraw(playerid, 257.000, 207.000, "Cruz_Annan");
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][16], 0.166, 0.998);
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][16], 393.000, 24.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][16], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][16], -2139062017);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][16], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][16], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][16], 150);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][16], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][16], 1);

    LoginScreen[playerid][17] = CreatePlayerTextDraw(playerid, 249.000, 238.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][17], 5.000, 10.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][17], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][17], 2005441023);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][17], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][17], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][17], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][17], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][17], 1);

    LoginScreen[playerid][18] = CreatePlayerTextDraw(playerid, 250.000, 239.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][18], 3.000, 8.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][18], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][18], 255);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][18], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][18], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][18], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][18], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][18], 1);

    LoginScreen[playerid][19] = CreatePlayerTextDraw(playerid, 249.000, 244.000, "LD_SPAC:white");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][19], 5.500, 6.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][19], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][19], 1887473919);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][19], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][19], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][19], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][19], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][19], 1);

    LoginScreen[playerid][20] = CreatePlayerTextDraw(playerid, 251.000, 244.000, "LD_BEAT:chit");
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][20], 1.000, 6.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][20], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][20], 255);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][20], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][20], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][20], 255);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][20], 4);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][20], 1);

    LoginScreen[playerid][21] = CreatePlayerTextDraw(playerid, 258.000, 241.000, "PASSWORD");
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][21], 0.166, 0.796);
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][21], 395.000, 10.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][21], 1);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][21], -2139062017);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][21], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][21], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][21], 150);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][21], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][21], 1);
    PlayerTextDrawSetSelectable(playerid, LoginScreen[playerid][21], 1);

    LoginScreen[playerid][22] = CreatePlayerTextDraw(playerid, 323.000, 291.000, "LOGIN");
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][22], 0.259, 1.699);
    PlayerTextDrawTextSize(playerid, LoginScreen[playerid][22], 10.000, 152.000);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][22], 2);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][22], -167773441);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][22], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][22], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][22], 150);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][22], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][22], 1);
    PlayerTextDrawSetSelectable(playerid, LoginScreen[playerid][22], 1);

    LoginScreen[playerid][23] = CreatePlayerTextDraw(playerid, 321.000, 367.000, "POWERED BY CODROID");
    PlayerTextDrawLetterSize(playerid, LoginScreen[playerid][23], 0.170, 0.499);
    PlayerTextDrawAlignment(playerid, LoginScreen[playerid][23], 2);
    PlayerTextDrawColor(playerid, LoginScreen[playerid][23], -1);
    PlayerTextDrawSetShadow(playerid, LoginScreen[playerid][23], 0);
    PlayerTextDrawSetOutline(playerid, LoginScreen[playerid][23], 0);
    PlayerTextDrawBackgroundColor(playerid, LoginScreen[playerid][23], 150);
    PlayerTextDrawFont(playerid, LoginScreen[playerid][23], 1);
    PlayerTextDrawSetProportional(playerid, LoginScreen[playerid][23], 1);
}