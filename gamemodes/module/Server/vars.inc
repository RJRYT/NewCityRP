
new pvehicleid[MAX_PLAYERS];
new pmodelid[MAX_PLAYERS];
new rope1;
new Robbing = 0;
new PlayerPressedJump[MAX_PLAYERS];

// Rapid Fire Hacking
new PlayerShots[MAX_PLAYERS];

// safezone 
new SafezoneInfo[MAX_SAFEZONES][szInfo];
new PlayerText:GZTD[MAX_PLAYERS][5];

// --- ChatBot Variables --- //
new CB_PEnabledChatBot[MAX_PLAYERS] = 0;
new CB_PChatBotActive[MAX_PLAYERS] = 0;
new CB_PChatBotUserMsg[MAX_PLAYERS][500];
new CB_PTDTime[MAX_PLAYERS] = 0;
new api[20] = "api.brainshop.ai";
new bid = 164602;
new Bkey[20] = "usweDVoDWHhoWSDB";
new PlayerText:ChatBotTD[MAX_PLAYERS][4];

//Turf Influence
new PlayerText:TurfInfluence[MAX_PLAYERS][5];
new WarTeam1, WarTeam2, WarTurf, WarTimeStart, WarReadyToStart, TurfStarted;
new PointStarted;

//_____[BANK RENY]______
new elevDoor[2];//Elevator Doors
new vaultDoor[2];//Vault Door Objs
new bool:vaultState;
new shutterHole;
new c4bomb;
new explod;

//stage 

new  stagesmoke[18];
new AnnText[4];
new StageScreen[24];
new SoundArea;

//Custom damage feed 
new bool:gl_DamageTaken[MAX_PLAYERS] = {false,...};
new bool:gl_DamageGiven[MAX_PLAYERS] = {false,...};
new gl_DmgTakenTime[MAX_PLAYERS];
new gl_DmgGivenTime[MAX_PLAYERS];
new Float:gl_DmgTakenCount[MAX_PLAYERS];
new Float:gl_DmgGivenCount[MAX_PLAYERS];
new PlayerText:DamageTD[MAX_PLAYERS][2];

new methsmoke[MAX_VEHICLES];
new aimWarnings[MAX_PLAYERS];

new LastPos[MAX_PLAYERS][LP];

new tsstring[2048], psstring[2048];
new PayCheckCode[MAX_PLAYERS];
new Sliding[MAX_PLAYERS];

new SV_LSTREAM:lstream[MAX_PLAYERS] = { SV_NULL, ... };
new SV_GSTREAM:callstream[MAX_PLAYERS] = { SV_NULL, ... };

new SV_GSTREAM:StreamFreq[MAX_RADIOS] = SV_NULL;
new IDStream[MAX_PLAYERS];

new VotesFirstguy[MAX_PLAYERS];
new VotesSecondguy[MAX_PLAYERS];
new bool:pCBugging[MAX_PLAYERS];
new ptmCBugFreezeOver[MAX_PLAYERS];
new ptsLastFiredWeapon[MAX_PLAYERS];

new VendorData[MAX_VENDOR][vendorData];
new InvItemRot[MAX_INV_CUSTOM_ROTATIONS][InvItemRotEnum];

new ReconnectIP[MAX_PLAYERS][32];
new bool: Reconnecting[MAX_PLAYERS];

new gScriptObject[MAX_OBJECTS char];

new TeleportToPoint[MAX_PLAYERS];


new PreviousSkin[MAX_PLAYERS];
new
	meatstartjob[MAX_PLAYERS],
	onmeat[MAX_PLAYERS],
	prinesmeat[MAX_PLAYERS],
	countmeat[MAX_PLAYERS],
	meatjob[MAX_PLAYERS],
	prinesmeatEx[MAX_PLAYERS],
	countmeatEx[MAX_PLAYERS],
	ExtraMeatall[MAX_PLAYERS],
	meatskin[MAX_PLAYERS];
new skladmeatall;
//===================================

//blackactor
new BlackMarketActor;

// Speedo meter by RJRYT
new PlayerText:Speeddraw[MAX_PLAYERS][10];

// notification system
new PlayerText:Notification[MAX_PLAYERS][29];

// showidtd
new PlayerText:IDTD[MAX_PLAYERS][16];

//NCRP v7 HUD
new Text: g_NCRP_HUD[8];
new PlayerText: p_NCRP_HUD[MAX_PLAYERS][5];
new Text: g_NavHUD[2];
new PlayerText: p_NavHUD[MAX_PLAYERS];
new PlayerText: p_GpsHUD[MAX_PLAYERS];
new PlayerText: p_IDHUD[MAX_PLAYERS];

//bank//////////////
new PlayerText:BankReceiptTD[MAX_PLAYERS][8];
new PlayerText:BankTD[MAX_PLAYERS][38];
new PlayerText:BankTD1[MAX_PLAYERS][8];
new NCRPSHOP;
// Actor Job Represent
new ActorJob[12];
//new StaffActor[15];
// Blood Effects
new PlayerText: Blood[MAX_PLAYERS][9];
new Timer[MAX_PLAYERS];
new bool:pBlood[MAX_PLAYERS] = {false,...};

//New Smoking system
new Smokes[MAX_PLAYERS];
new Smoke[MAX_PLAYERS];
new SmokeTime[MAX_PLAYERS];

// Tutorial
new InsideTut[MAX_PLAYERS];

// Login/Register Textdraws by RJRYT
new PlayerText:IntroTD[MAX_PLAYERS][7];
new introTimer[MAX_PLAYERS];
new introShown[MAX_PLAYERS] = {0,...};
new Float:introNameX[MAX_PLAYERS] = {190.0,...};
new Float:introVersionX[MAX_PLAYERS] = {360.0,...};

//PostRegister Textdraw
new PlayerText: PostRegister[MAX_PLAYERS][28];
new PR_SelectedSkin[MAX_PLAYERS] = {1, ...};

//Choose Spawn Location
new PlayerText: ChooseSwnLoc[MAX_PLAYERS][29];
new spwn_SelectedLoc[MAX_PLAYERS] = {0, ...};

new PlayerText:PullDraw[MAX_PLAYERS][12];

//Drug use effect
new PlayerText:DrugUseEffect[MAX_PLAYERS];

// Callsigns
new Text3D:vehicleCallsign[MAX_VEHICLES] = {Text3D:INVALID_3DTEXT_ID, ...};

// VIP Callsigns
new Text3D:DonatorCallSign[MAX_VEHICLES] = {Text3D:INVALID_3DTEXT_ID, ...};

// Car windows
new CarWindows[MAX_VEHICLES] = 0;

// Quiz System
new quizQuestion[72];
new quizAnswer[32];
new CreateQuiz = -1;

new pollQuestion[72];
new pollAnswers[2][32];
new pollAnswerCount[2];

//carrob
new PlayerTimers[MAX_PLAYERS];
new LowNotify[MAX_PLAYERS];
new LowNotifyCount[MAX_PLAYERS]; 

// Seatbelt
new ExBJck[MAX_PLAYERS];

// ELM Lights
new Flasher[MAX_VEHICLES] = 0;
new FlasherState[MAX_VEHICLES];
new FlashTimer;

// Mask System
new Maskara[MAX_PLAYERS];
new MaskaraID[MAX_PLAYERS] = 0;

// Blindfold
new pBlind[MAX_PLAYERS] = 1; //
new Text:Blind;

//TD shown status
new armorStatus[MAX_PLAYERS];
new healthStatus[MAX_PLAYERS];
new timeStatus[MAX_PLAYERS];
new animStatus[MAX_PLAYERS];
new wepclipStatus[MAX_PLAYERS];

new PlayerText:InstaMessage[MAX_PLAYERS][7];

//NCRP V6 Phone By RJRYT
//Phone Lock Screen, Home page, Apps Icon, Base
new PlayerText:NCRPV6PhoneLockScreenTD[MAX_PLAYERS][44]; 
new PlayerText:NCRPV6PhoneHomeScreenTD[MAX_PLAYERS][117];
new PlayerText:NCRPV6PhoneBaseTD[MAX_PLAYERS][34]; 
//All apps Loading screen, App crash td
new PlayerText:PhoneLoadingScreenBase[MAX_PLAYERS][36];
new PlayerText:PhoneLoadingScreenStore[MAX_PLAYERS][40];
new PlayerText:PhoneLoadingScreenSettings[MAX_PLAYERS][41];
new PlayerText:PhoneLoadingScreenTheme[MAX_PLAYERS][44];
new PlayerText:AppCrashedTD[MAX_PLAYERS][39];
//App Screen
new PlayerText:PhoneStoreTD[MAX_PLAYERS][59];
new PlayerText:AppInstallationScreenTD[MAX_PLAYERS][38];
new PlayerBar:AppInstallBar[MAX_PLAYERS];
new PlayerText:PhoneThemeTD[MAX_PLAYERS][66];
new PlayerText:PhoneSettingsTDPage1[MAX_PLAYERS][64];
new PlayerText:PhoneSettingsTDPage2[MAX_PLAYERS][52];
new PlayerText:PhoneSettingsTDPage3[MAX_PLAYERS][58];
new PlayerText:PhoneCallKeyPadScreenTD[MAX_PLAYERS][63];
new PlayerText:PhoneCallEmergencyScreenTD[MAX_PLAYERS][52];
new PlayerText:PhoneOnCallScreenTD[MAX_PLAYERS][51];
new PlayerText:PhoneInComingCallScreenTD[MAX_PLAYERS][50];
new PlayerText:PhoneOutGoingCallScreenTD[MAX_PLAYERS][44];
new PlayerText:ContactScreenInfoTD[MAX_PLAYERS][44];
new PlayerText:ContactScreenBaseTD[MAX_PLAYERS][61];
new PlayerText:ContactScreenAddTD[MAX_PLAYERS][44];
new PlayerText:PhoneMessageScreenTD[MAX_PLAYERS][44];
new PlayerText:PhoneMessagesInfoTD[MAX_PLAYERS][42];
new PlayerText:PhoneMessagesListTD[MAX_PLAYERS][67];
new PlayerText:PhoneValletScreenTD[MAX_PLAYERS][65];
new PlayerText:PhoneInstagramNewPostScreenTD[MAX_PLAYERS][40];
new PlayerText:PhoneInstagramPostListScreenTD[MAX_PLAYERS][58];
new PlayerText:PhoneInstagramPostInfoScreenTD[MAX_PLAYERS][43];
new PlayerText:PhoneDiscordScreenMainTD[MAX_PLAYERS][43];
new PlayerText:PhoneOlxScreenNewPostTD[MAX_PLAYERS][47];
new PlayerText:PhoneOlxScreenPostListTD[MAX_PLAYERS][83];
new PlayerText:PhoneOlxScreenPostInfoTD[MAX_PLAYERS][51];
new PlayerText:PhoneTrueCallerScreenTD[MAX_PLAYERS][47];
new PlayerText:PhoneGPSScreenTD[MAX_PLAYERS][51];
new PlayerText:PhoneGPayChangePinTD[MAX_PLAYERS][44];
new PlayerText:PhoneGPayLoginTD[MAX_PLAYERS][40];
new PlayerText:PhoneGPayMainTD[MAX_PLAYERS][47];
new PlayerText:PhoneGPayRegisterTD[MAX_PLAYERS][48];
new PlayerText:PhoneRadioScreenTD[MAX_PLAYERS][61];
new PlayerText:PhoneWalletMainScreenTD[MAX_PLAYERS][63];
new PlayerText:PhoneWalletRegisterScreenTD[MAX_PLAYERS][44];
new PlayerText:PhoneSimManagerScreenTD[MAX_PLAYERS][47];

new Contact_Names[MAX_PLAYERS][100][24];
new Contact_Count[MAX_PLAYERS];
new NCRPV6PhoneActive[MAX_PLAYERS];

new PlayerText:BRobbery_TimerTD[MAX_PLAYERS][1];

// NEW ATM
new PlayerText:ATMTextdraw[MAX_PLAYERS][35];

new bool:HidingOrNot[MAX_PLAYERS] = {false, ...};
new PlayerText:LoginScreen[MAX_PLAYERS][24];
new PlayerTempPassword[MAX_PLAYERS][24];
new bool:IsOnRegister[MAX_PLAYERS] = {false, ...};

// Driving Textdraw
new PlayerText:DrivingPassed[MAX_PLAYERS][7];
new PlayerText:DrivingQuestion1[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion2[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion3[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion4[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion5[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion6[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion7[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion8[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion9[MAX_PLAYERS][8];
new PlayerText:DrivingQuestion10[MAX_PLAYERS][8];

new Usingphone[MAX_PLAYERS];
new UsingDriversTest[MAX_PLAYERS];

new SpeedData[MAX_SPEED_CAMERAS][speedData];
new GateData[MAX_GATES][gateData];
new ObjectData[MAX_MAPOBJECTS][objectData];

// Poll System
new PollVoted[MAX_PLAYERS];
new PollY;
new PollOn;
new PollN;

// PBounds
new pointboundaries[9];
new ShowingBounds[MAX_PLAYERS];

// Anti Cheat

new
    AC_CODE_TRIGGER_TYPE[AC_MAX_CODES],
    AC_CODE_TRIGGERED_COUNT[AC_MAX_CODES] = {0, ...};

new
    pAntiCheatLastCodeTriggerTime[MAX_PLAYERS][AC_MAX_CODES],
    pAntiCheatSettingsPage[MAX_PLAYERS char],
    pAntiCheatSettingsMenuListData[MAX_PLAYERS][AC_MAX_CODES_ON_PAGE],
    pAntiCheatSettingsEditCodeId[MAX_PLAYERS];

new PlayerBit:arrPlayerBits[MAX_PLAYERS];

// ---------------------------------------
new connectionID;
new queryBuffer[1024];

////////////VEHICLE PANEL/////////////////////////////////
new PlayerText:CentelockTD[MAX_PLAYERS][24];
////////////REFUEL PANEL/////////////////////////////////
new PlayerText:FuelTD[MAX_PLAYERS][32];
////////////RADIO PANEL/////////////////////////////////
new PlayerText:WalkieTD[MAX_PLAYERS][2];
////////////ANNOUNCE PANEL//////////////////////////////
new PlayerText: NCRPAnnounceTD[MAX_PLAYERS][5];

new Text:AnimationTD;
new Text:TimeTD;
new Text:NCRPNameTag;

// GTA V inspired
new Text:BannedTD[5];
new Text:Wasted[4];
new InstaInfo[instaEnum];
new PlayerText:HackingScreen[MAX_PLAYERS][24];

// Capture Limit
new MaxCapCount[2] = {  2 , 1 };

new enabledpurge = 0;
new enabledClearchat = 0;
new enabledGSafeZone = 0;
new allowOneWeapon = -1;
new enabledOOC;
new enabledNewbie = 1;
new enabledWarChat = 1;
new enabledVip = 1;
new enabledGlobal = 1;
new enabledInsta = 1;
new enabledAdmin = 1;
new enabledReports = 1;
new Harvesting[MAX_PLAYERS];
new HarvestValue[MAX_PLAYERS];
new IpCountAllowed[MAX_PLAYERS];
new zone_paintball[2], area_paintball[2];
new pbNext;
new testVehicles[10];

//Server Naming system
new g_AutoNameChange = 1;
new g_CustomName = 0;
new g_ServerCustomName[50];
new g_NameStatus = 0;

///carrob
new g_carrobery = 1;

new adminMOTD[128], helperMOTD[128];
new gHour = 0, gWorldTime, gWeather = 2;
new gCharity, gCharityHealth, gCharityArmor;
new gPlayerRecord, gRecordDate[24], gServerMOTD[128], gTax, gVault, gAnticheatBans, gBlackCode, gOnline = 0;
new RateMiner, RateGarbage, RateFishing, RateChop, RateTrucker, RatePizza, RateFarmer, RateConstruction, RateFuel;
new gConnections, gTotalRegistered, gTotalKills, gTotalDeaths, gTotalHours;
new gGoldRate, gDiamondRate;
new Vale_Id = -1, Doc_Id = -1, Doc_Veh = -1;
new g_Meats = 850, g_Crops = 850, g_Fish = 1000;
new Dcc_Announce[36], Dcc_Logs[36], Dcc_SqlError[36], Dcc_GChat[36], Dcc_CmdLog[36], Dcc_ModLog[36], Dcc_Whitelist[36], Dcc_KillLog[36], Dcc_GangChat[36], Dcc_FactionLog[36], Dcc_AdminLog[36], Dcc_CashLog[36], Dcc_Report[36], Dcc_CheatLog[36], Dcc_WhRole[36], Dcc_Guild[36], Dcc_TabChannel[36], Dcc_StaffRole[36], Dcc_wep_Logs[36], Dcc_Achat[36];
new gDoubleXP;
new gGMX;
new gLastSave;
new gLastFix;
new gServerInitCompleted = 0;
new gAnticheat = 1;
new gParachutes[2];
new gSeedsStock = 500, gCrackStock = 500, gEphedrineStock = 500;
new Text3D:gSeedsStockText, Text3D:gCrackText , Text3D:gEphedrineStockText;
new gPrisonCells[24];
new gFires, gFireObjects[MAX_FIRES] = {INVALID_OBJECT_ID, ...}, Float:gFireHealth[MAX_FIRES];

new EventInfo[eventEnum];
new RobberyInfo[robberyEnum];
new MarkedPositions[MAX_PLAYERS][3][mEnum];
new PI[MAX_PLAYERS+1][pEnum];
new PhoneInfo[MAX_PLAYERS+1][phoneEnum];
new SavedPos[MAX_PLAYERS][SPEnum];
new AtmInfo[MAX_ATMS][aEnum];
new srInfo[MAX_SELF_REPAIR][srEnum];
new ReportInfo[MAX_REPORTS][rEnum];
new HouseInfo[MAX_HOUSES][hEnum];
new GarageInfo[MAX_GARAGES][gEnum];
new BusinessInfo[MAX_BUSINESSES][bEnum];
new EntranceInfo[MAX_ENTRANCES][eEnum];
new ClothingInfo[MAX_PLAYERS][MAX_PLAYER_CLOTHING][cEnum];
new VehicleInfo[MAX_VEHICLES][vEnum];
new FactionInfo[MAX_FACTIONS][fEnum];
new LockerInfo[MAX_LOCKERS][lkEnum];
new FactionRanks[MAX_FACTIONS][MAX_FACTION_RANKS][32];
new FactionDivisions[MAX_FACTIONS][MAX_FACTION_DIVISIONS][32];
new DeployInfo[MAX_DEPLOYABLES][dEnum];
new LandInfo[MAX_LANDS][lEnum];
new GangInfo[MAX_GANGS][gaEnum];
new GangRanks[MAX_FACTIONS][7][32];
new PointInfo[MAX_POINTS][ptEnum];
new TurfInfo[MAX_TURFS][tEnum];

new InventoryData[MAX_PLAYERS][MAX_INVENTORY][inventoryData];
new DroppedItems[MAX_DROPPED_ITEMS][droppedItems];
new NearestItems[MAX_PLAYERS][MAX_LISTED_ITEMS];
new CarStorage[MAX_VEHICLES][MAX_CAR_STORAGE][carStorage];
new PLStorage[MAX_PLAYERS][MAX_PL_SLOT_ITEMS][plStorageEnum];

new adminVehicle[MAX_VEHICLES char];
new vehicleFuel[MAX_VEHICLES] = {100, ...};
new vehicleSiren[MAX_VEHICLES] = {INVALID_OBJECT_ID, ...};
new fuelContiner[MAX_VEHICLES] = {false, ...};
new vehicleStream[MAX_VEHICLES][128];
new vehicleColors[MAX_VEHICLES][2];
new bool:chattingWith[MAX_PLAYERS][MAX_PLAYERS char];

// ---------------------------------------

new PGInfo[MAX_PGARAGE][pgEnum];

new gNpc[MAX_PLAYERS][E_Npc];

new GGInfo[MAX_GANGGARAGE][GgEnum];

new FGInfo[MAX_FACTIONGARAGE][FgEnum];

new JGInfo[MAX_JOBGARAGE][JgEnum];

new GSInfo[MAX_GSSTATION][GsEnum];

new PLInfo[MAX_PUBLICLOCKERS][PlEnum];