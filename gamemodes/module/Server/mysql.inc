#if MODE_CITY == 0
	#define MYSQL_HOSTNAME  "localhost"
	#define MYSQL_DATABASE  "rjryt"
	#define MYSQL_USERNAME  "root"
	#define MYSQL_PASSWORD  ""
#elseif MODE_CITY == 1
	#define MYSQL_HOSTNAME  "172.232.124.96"
    #define MYSQL_DATABASE  "s8632_ncrp"
    #define MYSQL_USERNAME  "u8632_juiiODMKeC"
    #define MYSQL_PASSWORD  "mAjZ2@gFaY.oi5=QEdSZ9rno"
#else
	#error The Macro MODE_CITY is only allowed to be 1 or 0. (Go to defines.inc and update it)
#endif