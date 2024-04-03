#if MODE_CITY == 0
	#define MYSQL_HOSTNAME  "localhost"
	#define MYSQL_DATABASE  "rjryt"
	#define MYSQL_USERNAME  "root"
	#define MYSQL_PASSWORD  ""
#elseif MODE_CITY == 1
	#define MYSQL_HOSTNAME  "4.240.109.13"
    #define MYSQL_DATABASE  "s5_ncrp"
    #define MYSQL_USERNAME  "u5_hnrnyz6LG6"
    #define MYSQL_PASSWORD  "8QEre^frma2T9IpkWAxxpKX!"
#else
	#error The Macro MODE_CITY is only allowed to be 1 or 0. (Go to defines.inc and update it)
#endif