#if MODE_CITY == 0
	#define MYSQL_HOSTNAME  "localhost"
	#define MYSQL_DATABASE  "rjryt"
	#define MYSQL_USERNAME  "root"
	#define MYSQL_PASSWORD  ""
#elseif MODE_CITY == 1
	#define MYSQL_HOSTNAME  "in4.snhcloud.com"
    #define MYSQL_DATABASE  "s1038_NCRP"
    #define MYSQL_USERNAME  "u1038_QY1enwu7B7"
    #define MYSQL_PASSWORD  "4ovpS+0n44A8C287sXrs4!Vq"
#else
	#error The Macro MODE_CITY is only allowed to be 1 or 0. (Go to defines.inc and update it)
#endif