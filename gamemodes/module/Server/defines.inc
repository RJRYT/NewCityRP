// --- Server Information --- //
#define SERVER_BOT       "NCRP Manager"
#define VERSION          "V7.01.03"
#define REVISION         "NCRP V7"
#define SERVER_NAME      "NEW CITY ROLEPLAY"
#define SERVER_SHORT_A   "NC"
#define SERVER_SHORT_B   "RP"
#define SERVER_UPDATE    "V7"
#define SERVER_DIALOG    "{EC7063}"SERVER_NAME" "WHITE""VERSION""
#define SERVER_URL       "ncrp.gitbook.io"
#define SERVER_MUSIC_URL "api.endcloudhost.com:5123"
#define SERVER_FETCH_URL ""SERVER_MUSIC_URL"/api/music" 
#define SERVER_ANTICHEAT "ANTICHEAT"

#define 		SENDDATA_THREAD 				2

// --- Function Shortcuts --- //
#define SCM 	SendClientMessage
#define SCMA 	SendClientMessageToAll
#define SM 		SendMessage // SendClientMessage with string formats
#define SMA 	SendMessageToAll // SendClientMessageToAll with string formats
#define SAM 	SendAdminMessage // with string formats
#define SAMS 	SendAdminSeven // with string formats
#define SPD     ShowPlayerDialog
// Model Selection
#define MODEL_SELECTION_CLOTHING    1
#define MODEL_SELECTION_FURNITURE 2
#define MODEL_SELECTION_LANDOBJECTS 3
#define MODEL_SELECTION_CLOTHES     4
#define MODEL_SELECTION_VEHICLES    5
#define MODEL_SELECTION_BB     		5
#define MAX_DROP_ITEMS 100
#define MAX_GSSTATION  30

#define AC_TABLE_SETTINGS "anticheat_settings" // Name of the table in the database with anti-cheat settings
#define AC_TABLE_FIELD_CODE "ac_code" // Name of the field with the anti-cheat code in the table
#define AC_TABLE_FIELD_TRIGGER "ac_code_trigger_type" // Name of the field with the value of the anti-cheat code trigger in the table
#define AC_MAX_CODES 53 // The number of anti-cheat codes (currently there are 53)
#define AC_MAX_CODE_LENGTH (3 + 1) // Maximum Characters in the anti-cheat "code" (001/002/003, etc.)
#define AC_MAX_CODE_NAME_LENGTH (33 + 1) // Maximum Characters in the full name of the cheat, for which any code is responsible

#define AC_MAX_TRIGGER_TYPES 3 // The number of anti-cheat trigger (punishment) types. As you add types of triggers (punishments), increase this value.
#define AC_MAX_TRIGGER_TYPE_NAME_LENGTH (8 + 1) // Maximum Characters in the name of the anti-cheat trigger (punishment) type

#define AC_GLOBAL_TRIGGER_TYPE_PLAYER 0
#define AC_GLOBAL_TRIGGER_TYPE_IP 1

// Types of triggers are declared by macros to make it easier to navigate in OnCheatDetected.
#define AC_CODE_TRIGGER_TYPE_DISABLED 0 // AC_CODE_TRIGGER_TYPE_DISABLED - Punishment type: Disabled
#define AC_CODE_TRIGGER_TYPE_WARNING 1 // AC_CODE_TRIGGER_TYPE_WARNING - Punishment type: Warning
#define AC_CODE_TRIGGER_TYPE_KICK 2 // AC_CODE_TRIGGER_TYPE_KICK - Punishment type: Kick

#define AC_TRIGGER_ANTIFLOOD_TIME 20 // Time for anti-flood triggers (in seconds)
#define AC_MAX_CODES_ON_PAGE 15 // Maximum number of items on the anti-cheat settings page
#define AC_DIALOG_NEXT_PAGE_TEXT ">>> Next page" // Text of the button that will display the next page of the list
#define AC_DIALOG_PREVIOUS_PAGE_TEXT "<<< Previous page" // Text of the button that will display the previous page of the list

#define MAX_IPS_ALLOWED 4

// ---------------------------------------
#define MAX_LISTED_OBJECTS          100
#define MAX_LISTED_STATIONS         50
#define MAX_SPLIT_LENGTH            70
// ---------------------------------------
#define MAX_REPORTS         		50
#define MAX_HOUSES          		1500
#define MAX_CCTVS 					100
#define MAX_CCTVMENUS 				10  // This number should be MAX_CCTVS divided by 10
#define MAX_GARAGES         		1000
#define MAX_PGARAGE                 85
#define MAX_GANGGARAGE                 86
#define MAX_FACTIONGARAGE                 86
#define MAX_JOBGARAGE                 86
#define MAX_BUSINESSES      		200
#define MAX_ENTRANCES       		500
#define MAX_SPEED_CAMERAS           50
#define MAX_GATES					200
#define MAX_MAPOBJECTS				1000
#define MAX_PLAYER_CLOTHING     	10
#define MAX_ANTICHEAT_WARNINGS   	18
#define MAX_FACTIONS                20
#define MAX_FACTION_RANKS           20
#define MAX_FACTION_SKINS           15
#define MAX_FACTION_DIVISIONS       5
#define MAX_DEPLOYABLES             50
#define MAX_FIRES                   100
#define MAX_LANDS                   30
#define MAX_GANGS                   20
#define MAX_GANG_SKINS              10
#define MAX_ATMS                    50
#define MAX_SELF_REPAIR             20
#define MAX_POINTS                  15
#define MAX_TURFS                   150
#define MAX_BANK_ROBBERS            7
#define MAX_DJ_ROBBERS            3
#define MAX_CAR_STORAGE    12
#define MAX_FLEECA_ROBBERS          4
#define MAX_LOCKERS         		20
#define MAX_RADIOS 100
#define MAX_SAFEZONES		50
#define MAX_PUBLICLOCKERS		10
#define MAX_PL_SLOT_LIMIT		100000000
#define MAX_TRUNK_SLOT_LIMIT		100000000
#define MAX_PL_WEIGHT		10000
#define MAX_INVENTORY_WEIGHT		5000
#define MAX_TRUNK_WEIGHT		2000


// Realistic Dealership
#define INVALID_BUSINESS_ID 	-1
#define MAX_BUSINESS_DEALERSHIP_VEHICLES	10

#define RED_TEAM    0
#define BLUE_TEAM   1
// ---------------------------------------
#define strcpy(%0,%1)   strcat(((%0[0] = 0), %0), %1)
#define percent(%0,%1)  floatround((float((%0)) / 100) * (%1))
#define Random(%0,%1)   (random((%1) - (%0)) + (%0))
#define Bit_State(%0,%1) ((%0) & (%1))
#define Bit_On(%0,%1) ((%0) |= (%1))
#define Bit_Off(%0,%1) ((%0) &= ~(%1))
#define Bit_Toggle(%0,%1) ((%0) ^= (%1))
//ANDROID
#define IsPlayerAndroid(%0)                 GetPVarInt(%0, "NotAndroid") == 0

// ---------------------------------------
#undef SSCANF_Join
#undef SSCANF_Leave

#define RIGHT_YES       "{00B200}Yes"
#define RIGHT_NO        "{CC0000}No"
	
#define MAX_IP_SIZE 32

// BUNNY
#define Holding(%0) \
    ((newkeys & (%0)) == (%0))
#define Pressed(%0) \
(((newkeys & (%0)) == (%0)) && ((oldkeys & (%0)) != (%0)))

#define	MAX_ZONE_NAME 28
#define BODY_PART_TORSO         (3)
#define BODY_PART_GROIN         (4)
#define BODY_PART_RIGHT_ARM     (5)
#define BODY_PART_LEFT_ARM      (6)
#define BODY_PART_RIGHT_LEG     (7)
#define BODY_PART_LEFT_LEG      (8)
#define BODY_PART_HEAD          (9)

#define MAX_DAMAGES             (100)
#define MAX_DIALOG_LIST        20
#define MAX_VEH_OBJ        50

//foodcourt
#define DIALOG_CAFE_MENU 1001

// Tune System
#define COLOR_LIGHTBLUE 0x91C8FF//Server text messages
#define COLOR_GROUPTALK 0x87CEEBAA  // SKYBLUE
#define COLOR_MENU 0xFFFFFFAA		// WHITE (FFFFFF) menu's (/help)
#define COLOR_SYSTEM_PM 0x66CC00AA	// LIGHT GREEN
#define COLOR_SYSTEM_PW 0xFFFF33AA	// YELLOW

#define isNull(%1) \
                ((!(%1[0])) || (((%1[0]) == '\1') && (!(%1[1]))))

#define isStrValid(%1) (strlen(%1) > 1)

// Anti CBUG
#define PRESSED(%0) (((newkeys & (%0)) == (%0)) && ((oldkeys & (%0)) != (%0)))

#define KEY_VEHICLE_FORWARD 0b001000
#define KEY_VEHICLE_BACKWARD 0b100000
#define GetVehicleMaxSpeed(%0) 			GetModelMaxSpeed(GetVehicleModel(%0))


#define GIVETOY	190000

// Street Vendors
#define	MAX_VENDOR 100
#define AUTO_MESSAGE_TIME 10 // Minutes between automatic messages

#define MODEL_SELECTION_INVENTORY (1)
#define MODEL_SELECTION_CLOTHESSS (2)
#define MODEL_SELECTION_FRISK (3)
#define MODEL_SELECTION_PUBLICLOCKER (4)
#define MODEL_SELECTION_TRUNK (5)
#define MODEL_SELECTION_TRUNK_FRISK (6)
#define MODEL_SELECTION_DROPPEDITEM (7)
#define MODEL_SELECTION_BUY_MARKET (8)
#define MODEL_SELECTION_BUY_GUNSHOP (9)
#define MODEL_SELECTION_BUY_CLOTHING (10)
#define MODEL_SELECTION_BUY_GYM (11)
#define MODEL_SELECTION_BUY_RESTAURENT (12)
#define MODEL_SELECTION_BUY_BAR (13)
#define MODEL_SELECTION_BUY_DEALERSHIP (14)
#define MODEL_SELECTION_BUY_TOOLSHOP (15)
#define MODEL_SELECTION_BUY_MOBILESHOP (16)

#define MAX_SHOP_ITEMS 25

#define MAX_INVENTORY (50)
#define MAX_DROPPED_ITEMS (5000)
#define MAX_LISTED_ITEMS (10)
#define MAX_PL_SLOT_ITEMS (54)
#define MAX_INV_CUSTOM_ROTATIONS (100)


//==============>[ SERVER CONFIG ]<==============//

#define MODE_CITY               1       // 1 == Main  |  0 == Test             This is used to change script mode (Test/Main)

//Command Prefix
#define DCMD_PREFIX '!'
#include <discord-connector>
#include <discord-cmd>

#define Dcc_RJRYT "770988400047947796"
#define Dcc_BOSS "610513919601279005"
#define Dcc_DRAGON "732916886668312578"

/////////////////////////////////Phone Theme Defines////////////////////////////////////////////////////////
// Define variant and theme/combo counts
#define VARIANT_RED      0
#define VARIANT_BLACK    1
#define VARIANT_YELLOW   2
#define VARIANT_GREEN    3
#define VARIANT_BLUE     4
#define MAX_VARIANTS     5

#define THEME_COMBO_COUNT   5  // five distinct theme combinations per variant

// Define property indices
#define COLOR_PHONE                 0
#define COLOR_PHONE_BACKGROUND      1
#define COLOR_NOTIFICATION_TEXT     2
#define COLOR_NOTIFICATION_BG       3
#define COLOR_PHONE_TEXT            4
#define COLOR_SELECT_HIGHLIGHT      5
#define THEME_PROP_COUNT            6

#define PHONE_RED    0x840410FF  // ColorTable[3]
#define PHONE_BLACK  0x000000FF  // ColorTable[0]
#define PHONE_YELLOW 0xD78E10FF  // ColorTable[6]
#define PHONE_GREEN  0x2E5B20FF  // ColorTable[86]
#define PHONE_BLUE   0x0E316DFF  // ColorTable[79]
