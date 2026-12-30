#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
#include <sdktools>
#include <sdkhooks>
#include <sourcescramble>

public Plugin myinfo = 
{
	name = "tank_trigger_alarm_car",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Tank Trigger Alarm Car (https://steamcommunity.com/sharedfiles/filedetails/?id=3472107166) plugin ver.",
	version = "1.0",
	url = "https://github.com/skysky199/l4d2_scripts/tree/sourcemod/tank_trigger_alarm_car"
}

#define GAMEDATA_FILE "tank_trigger_alarm_car"

public void OnPluginStart()
{
	if(GetEngineVersion() != Engine_Left4Dead2)
	{
		SetFailState("This plugin is only supported on Left 4 Dead 2.");
	}
	
	GameData gd = new GameData(GAMEDATA_FILE);
	if(gd == null)
	{
		SetFailState("Failed to load gamedata/%s.txt", GAMEDATA_FILE);
	}
	
	MemoryPatch hPatch = MemoryPatch.CreateFromConf(gd, "skip_AlarmBrokenByTank");
	
	if(hPatch == null)
	{
		delete gd;
		SetFailState("Failed to create MemoryPatch: skip_AlarmBrokenByTank");
	}
	
	if(!hPatch.Enable())
	{
		delete hPatch;
		hPatch = MemoryPatch.CreateFromConf(gd, "skip_AlarmBrokenByTank_1");
		delete gd;
		if(hPatch == null)
		{
			SetFailState("Failed to enable MemoryPatch: skip_AlarmBrokenByTank");
		}
		
		if(!hPatch.Enable())
		{
			SetFailState("Failed to enable MemoryPatch: skip_AlarmBrokenByTank");
		}
	}
	else
	{
		delete gd;
	}
}

public void OnEntityCreated(int entity, const char[] classname)
{
	if(classname[0] == 'p' && strcmp(classname, "prop_car_alarm") == 0)
	{
		SDKHook(entity, SDKHook_OnTakeDamagePost, OnCarTakeDamagePost);
	}
}

void OnCarTakeDamagePost(int victim, int attacker, int inflictor, float damage, int damagetype)
{
	if(GetEntProp(victim, Prop_Data, "m_bDisabled") > 0)
		return;
	
	if (0 < attacker <= MaxClients && IsClientInGame(attacker) && GetClientTeam(attacker) == 3 && GetEntProp(attacker, Prop_Send, "m_zombieClass") == 8)
	{
		AcceptEntityInput(victim, "SurvivorStandingOnCar", victim, victim);
		SDKUnhook(victim, SDKHook_OnTakeDamagePost, OnCarTakeDamagePost);
	}
}
