#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>

public Plugin myinfo =
{
	name = "[L4D2] CS Kill Hud - disable offical player death message",
	author = "Miuwiki, Harry",
	description = "Disable offical player death message",
	version = "1.0",
	url = "https://github.com/fbef0102/L4D1_2-Plugins/blob/master/l4d2_cs_kill_hud"
}

public void OnPluginStart()
{
	HookEvent("player_death",Event_PlayerDeathInfo_Pre, EventHookMode_Pre);
}

void Event_PlayerDeathInfo_Pre(Event event, const char[] name, bool dontBroadcast)
{
	event.BroadcastDisabled = true; // by prehook, set this to prevent the red font of kill info.
}