#if MODE_CITY == 0
	#define MYSQL_HOSTNAME  "localhost"
	#define MYSQL_DATABASE  "rjryt"
	#define MYSQL_USERNAME  "root"
	#define MYSQL_PASSWORD  ""
#elseif MODE_CITY == 1
	#define MYSQL_HOSTNAME  "sql.stacksdev.xyz"
    #define MYSQL_DATABASE  "s15_ncrp"
    #define MYSQL_USERNAME  "u15_Lv5f2GU1xy"
    #define MYSQL_PASSWORD  "1g5RJh5oXZyPzsjdV.v^9u4d"
#else
	#error The Macro MODE_CITY is only allowed to be 1 or 0. (Go to defines.inc and update it)
#endif