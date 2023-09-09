#include <a_samp>

#define void%0(%1) forward %0(%1); public %0(%1)
#define Server "V6.01.0"

public OnFilterScriptInit()
{
	return SetTimer("ChangeServer0", 1000, false);
}
void ChangeServer0()
{
	SendRconCommand("hostname NCRP[NEW CITY RP] | "Server" | RELOADED");
	SetTimer("ChangeServer1", 5000, false);
}
void ChangeServer1()
{
	SendRconCommand("hostname NCRP[NEW CITY RP] | "Server" | UPDATED");
	SetTimer("ChangeServer2", 5000, false);
}

void ChangeServer2()
{
	SendRconCommand("hostname NCRP[NEW CITY RP] | "Server" | NEW ERA");
	SetTimer("ChangeServer3", 5000, false);
}

void ChangeServer3()
{
	SendRconCommand("hostname NCRP[NEW CITY RP] | "Server" | STAY SAFE");
	SetTimer("ChangeServer0", 5000, false);
}
