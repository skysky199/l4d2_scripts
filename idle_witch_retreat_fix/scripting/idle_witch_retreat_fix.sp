#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
//#include <sdktools>
#include <sdkhooks>
#include <left4dhooks>
#include <actions>
#include <l4d_change_witch_victim>

public Plugin myinfo = 
{
	name = "idle_witch_retreat_fix",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Idle Witch Retreat Fix (https://steamcommunity.com/sharedfiles/filedetails/?id=3330881953) plugin ver.",
	version = "1.0",
	url = "https://github.com/skysky199/l4d2_scripts/tree/sourcemod/idle_witch_retreat_fix"
}

#define MAXENTITIES 2048

int g_iWitchAttackTargetRef[MAXENTITIES+1];

public void OnPluginStart()
{
	HookEvent("witch_spawn", Event_Witch_Spawn);
	HookEvent("witch_harasser_set", Event_Witch_Harasser_Set);
	HookEvent("player_incapacitated", Event_Player_Incapacitated);
	HookEvent("player_death", Event_Player_Death);
	HookEvent("bot_player_replace", Event_Bot_Player_Replace);
}

public void OnMapStart()
{
	for(int i = 0; i < MAXENTITIES; i++)
	{
		g_iWitchAttackTargetRef[i] = INVALID_ENT_REFERENCE;
	}
}

void Event_Witch_Spawn(Event event, const char[] name, bool dontBroadcast)
{
	int witch = event.GetInt("witchid");
	if(witch <= MaxClients)
		return;
	
	g_iWitchAttackTargetRef[witch] = INVALID_ENT_REFERENCE;
	
	SDKHook(witch, SDKHook_OnTakeDamageAlivePost, OnTakeDamageAlivePost);
}

void Event_Witch_Harasser_Set(Event event, const char[] name, bool dontBroadcast)
{
	int witch = event.GetInt("witchid");
	if(witch <= MaxClients)
		return;
	
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(0 < client <= MaxClients && IsClientInGame(client) && GetClientTeam(client) == 2)
		g_iWitchAttackTargetRef[witch] = EntIndexToEntRef(client);
}

void Event_Player_Incapacitated(Event event, const char[] name, bool dontBroadcast)
{
	int witch = event.GetInt("attackerentid");
	if(witch <= MaxClients || !IsValidEntity(witch))
		return;
	
	char classname[16];
	GetEntityClassname(witch, classname, sizeof(classname));
	if(strcmp(classname, "witch") != 0)
		return;
	
	int client = GetClientOfUserId(event.GetInt("userid"));
	if(0 < client <= MaxClients && IsClientInGame(client) && GetClientTeam(client) == 2)
		g_iWitchAttackTargetRef[witch] = EntIndexToEntRef(client);
}

void Event_Player_Death(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("userid"));
	
	if(0 < client <= MaxClients && IsClientInGame(client) && GetClientTeam(client) == 2)
	{
		int client_ref = EntIndexToEntRef(client);
		for(int i = 0; i <= MAXENTITIES; i++)
		{
			if(g_iWitchAttackTargetRef[i] == client_ref)
			{
				g_iWitchAttackTargetRef[i] = INVALID_ENT_REFERENCE;
			}
		}
	}
}

void Event_Bot_Player_Replace(Event event, const char[] name, bool dontBroadcast)
{
	int client = GetClientOfUserId(event.GetInt("player"));
	if(0 < client <= MaxClients && IsClientInGame(client) && GetClientTeam(client) == 2 && L4D_IsPlayerIncapacitated(client))
	{
		int client_ref = EntIndexToEntRef(client);
		int health;
		for(int i = 0; i <= MAXENTITIES; i++)
		{
			if(g_iWitchAttackTargetRef[i] == client_ref)
			{
				health = GetClientHealth(client);
				if(health > 50)
					SetEntityHealth(client, health - 50);
				else if (health > 1)
					SetEntityHealth(client, 1);
			}
		}
	}
}

void OnTakeDamageAlivePost(int victim, int attacker, int inflictor, float damage, int damagetype, int weapon, const float damageForce[3], const float damagePosition[3])
{
	if(damage > 0.0 && GetEntPropFloat(victim, Prop_Send, "m_rage") < 1.0)
	{
		if(0 < attacker < MaxClients && IsClientInGame(attacker) && !IsFakeClient(attacker) && GetClientTeam(attacker) != 2)
		{
			int bot = L4D_GetBotOfIdlePlayer(attacker);
			if(bot > 0 && GetClientTeam(bot) == 2 && IsPlayerAlive(bot))
			{
				ChangeWitchTarget(victim, bot);
				g_iWitchAttackTargetRef[victim] = EntIndexToEntRef(attacker);
			}
		}
	}
}

public void L4D2_Infected_HitByVomitJar_Post(int victim, int attacker)
{
	if(victim <= MaxClients)
		return;
	
	char classname[16];
	GetEntityClassname(victim, classname, sizeof(classname));
	if(strcmp(classname, "witch") != 0)
		return;
	
	if(0 < attacker <= MaxClients && IsClientInGame(attacker) && GetClientTeam(attacker) != 2)
	{
		int bot = L4D_GetBotOfIdlePlayer(attacker);
		if(bot > 0 && GetClientTeam(bot) == 2 && IsPlayerAlive(bot))
		{
			ChangeWitchTarget(victim, bot);
			g_iWitchAttackTargetRef[victim] = EntIndexToEntRef(attacker);
		}
	}
}

public void OnActionCreated(BehaviorAction action, int actor, const char[] name)
{
	if(name[0] == 'W' && strcmp(name, "WitchRetreat") == 0)
	{
		action.Update = OnWitchRetreated;
	}
}

Action OnWitchRetreated(BehaviorAction action, int actor, float interval, ActionResult result)
{
    action.Update = INVALID_FUNCTION;
	
	int target_ref = g_iWitchAttackTargetRef[actor];
	if(target_ref == INVALID_ENT_REFERENCE)
		return Plugin_Continue;
	
	int target = EntRefToEntIndex(target_ref);
	if(target == INVALID_ENT_REFERENCE)
		return Plugin_Continue;
	
	if(IsClientInGame(target))
	{
		if(GetClientTeam(target) != 2)
		{
			int bot = L4D_GetBotOfIdlePlayer(target);
			if(bot > 0 && GetClientTeam(bot) == 2 && IsPlayerAlive(bot))
			{
				ChangeWitchTarget(actor, bot);
			}
		}
		else
		{
			if(IsPlayerAlive(target))
			{
				ChangeWitchTarget(actor, target);
			}
		}
	}
	
    return Plugin_Continue;
} 