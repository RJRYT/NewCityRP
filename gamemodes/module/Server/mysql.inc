#if MODE_CITY == 0
	#define MYSQL_HOSTNAME  "localhost"
	#define MYSQL_DATABASE  "rjryt"
	#define MYSQL_USERNAME  "root"
	#define MYSQL_PASSWORD  ""
#elseif MODE_CITY == 1
	#define MYSQL_HOSTNAME  "php.eternalhosting.online"
    #define MYSQL_DATABASE  "s85_ncrp"
    #define MYSQL_USERNAME  "u85_OutqA1SuJW"
    #define MYSQL_PASSWORD  "iv!l7cXOQ.Ge+z7w84VW2+I2"
#else
	#error The Macro MODE_CITY is only allowed to be 1 or 0. (Go to defines.inc and update it)
#endif