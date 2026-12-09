#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
#include <sdktools>
#include <sdkhooks>

public Plugin myinfo = 
{
	name = "Suicide when Map Transition",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Sourcemod add-on",
	version = "1.0",
	url = "https://steamcommunity.com/sharedfiles/filedetails/?id=3337180175"
}

ConVar Cvar_KillPlayer;

public void OnPluginStart()
{	
	Cvar_KillPlayer = CreateConVar("swmt_kill", "0", "input player index to kill", FCVAR_SPONLY, true, 0.0, true, 64.0);
	Cvar_KillPlayer.AddChangeHook(ConVarChange_KillPlayer);
}

void ConVarChange_KillPlayer(Handle convar, const char[] oldValue, const char[] newValue)
{
	int client = StringToInt(newValue);
	
	if(0 < client <= MaxClients && IsClientInGame(client))
	{
		ForcePlayerSuicide(client);
	}
}