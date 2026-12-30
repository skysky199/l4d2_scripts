#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
//#include <sdktools>
//#include <sdkhooks>
#include <left4dhooks>

public Plugin myinfo = 
{
	name = "fast_actions",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Fast Actions in Safe and Finale Area (https://steamcommunity.com/sharedfiles/filedetails/?id=3323821505) plugin ver.",
	version = "1.1",
	url = "https://github.com/skysky199/l4d2_scripts/tree/sourcemod/fast_actions"
}

#define settings_Duration 0.1

ConVar g_hCvar_first_aid_kit_use_duration;
ConVar g_hCvar_defibrillator_use_duration;
ConVar g_hCvar_upgrade_pack_use_duration;
ConVar g_hCvar_gas_can_use_duration;
ConVar g_hCvar_cola_bottles_use_duration;
ConVar g_hCvar_survivor_revive_duration;

bool g_bSaveReviveDuration;
float g_flSurvivorReviveDuration;

public void OnPluginStart()
{
	HookEvent("revive_begin", Event_Revive_Begin);
	
	g_hCvar_first_aid_kit_use_duration = FindConVar("first_aid_kit_use_duration");
	g_hCvar_defibrillator_use_duration = FindConVar("defibrillator_use_duration");
	g_hCvar_upgrade_pack_use_duration = FindConVar("upgrade_pack_use_duration");
	g_hCvar_gas_can_use_duration = FindConVar("gas_can_use_duration");
	g_hCvar_cola_bottles_use_duration = FindConVar("cola_bottles_use_duration");
	g_hCvar_survivor_revive_duration = FindConVar("survivor_revive_duration");
	
	g_bSaveReviveDuration = true;
	g_flSurvivorReviveDuration = GetConVarFloat(g_hCvar_survivor_revive_duration);
	g_hCvar_survivor_revive_duration.AddChangeHook(OnConVarChanged_survivor_revive_duration);
}

void OnConVarChanged_survivor_revive_duration(ConVar convar, const char[] oldValue, const char[] newValue)
{
	if(g_bSaveReviveDuration)
		g_flSurvivorReviveDuration = StringToFloat(newValue);
}

void ResetReviveDuration()
{
	SetConVarFloat(g_hCvar_survivor_revive_duration, g_flSurvivorReviveDuration);
	g_bSaveReviveDuration = true;
}

bool IsAnyoneLowHP()
{
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR && IsPlayerAlive(i) && (GetClientHealth(i) < 80 || L4D_IsPlayerIncapacitated(i)))
		{
			return true;
		}
	}
	return false;
}

bool IsAnyAliveSI()
{
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_INFECTED && IsPlayerAlive(i))
		{
			return true;
		}
	}
	return false;
}

bool MeetReq(int client)
{
	if(L4D_IsFinaleActive())
		return false;
	if(L4D_IsInFirstCheckpoint(client))
		return true;
	if(L4D_AreAllSurvivorsInFinaleArea() && !IsAnyAliveSI())
		return true;
	
	return false;
}

void Event_Revive_Begin(Event event, const char[] name, bool dontBroadcast)
{
	int revivee = GetClientOfUserId(event.GetInt("subject"));
	if(revivee <= 0)
		return;
	
	if(MeetReq(revivee))
	{
		g_bSaveReviveDuration = false;
		SetConVarFloat(g_hCvar_survivor_revive_duration, settings_Duration);
		RequestFrame(ResetReviveDuration);
	}
}

bool g_bResetConvar = false;
float g_flRestoreValue;
public Action L4D2_BackpackItem_StartAction(int client, int entity, any type)
{
	if(MeetReq(client))
	{
		switch(type)
		{
			case L4D2WeaponId_FirstAidKit:
			{
				g_bResetConvar = true;
				g_flRestoreValue = GetConVarFloat(g_hCvar_first_aid_kit_use_duration);
				SetConVarFloat(g_hCvar_first_aid_kit_use_duration, settings_Duration);
			}
			case L4D2WeaponId_Defibrillator:
			{
				g_bResetConvar = true;
				g_flRestoreValue = GetConVarFloat(g_hCvar_defibrillator_use_duration);
				SetConVarFloat(g_hCvar_defibrillator_use_duration, settings_Duration);
			}
			case L4D2WeaponId_IncendiaryAmmo, L4D2WeaponId_FragAmmo:
			{
				g_bResetConvar = true;
				g_flRestoreValue = GetConVarFloat(g_hCvar_upgrade_pack_use_duration);
				SetConVarFloat(g_hCvar_upgrade_pack_use_duration, settings_Duration);
			}
			case L4D2WeaponId_Gascan: 
			{
				g_bResetConvar = true;
				g_flRestoreValue = GetConVarFloat(g_hCvar_gas_can_use_duration);
				SetConVarFloat(g_hCvar_gas_can_use_duration, settings_Duration);
			}
			case L4D2WeaponId_ColaBottles:
			{
				g_bResetConvar = true;
				g_flRestoreValue = GetConVarFloat(g_hCvar_cola_bottles_use_duration);
				SetConVarFloat(g_hCvar_cola_bottles_use_duration, settings_Duration);
			}
		}
	}
	
	return Plugin_Continue;
}

public void L4D2_BackpackItem_StartAction_Post(int client, int entity, any type)
{
	if(g_bResetConvar)
	{
		switch(type)
		{
			case L4D2WeaponId_FirstAidKit:
			{
				SetConVarFloat(g_hCvar_first_aid_kit_use_duration, g_flRestoreValue);
			}
			case L4D2WeaponId_Defibrillator:
			{
				SetConVarFloat(g_hCvar_defibrillator_use_duration, g_flRestoreValue);
			}
			case L4D2WeaponId_IncendiaryAmmo, L4D2WeaponId_FragAmmo:
			{
				SetConVarFloat(g_hCvar_upgrade_pack_use_duration, g_flRestoreValue);
			}
			case L4D2WeaponId_Gascan: 
			{
				SetConVarFloat(g_hCvar_gas_can_use_duration, g_flRestoreValue);
			}
			case L4D2WeaponId_ColaBottles:
			{
				SetConVarFloat(g_hCvar_cola_bottles_use_duration, g_flRestoreValue);
			}
		}
		
		g_bResetConvar = false;
	}
	
	if(type == L4D2WeaponId_FirstAidKit)
	{
		if(L4D_HasAnySurvivorLeftSafeArea())
			return;
		
		int target = GetEntPropEnt(client, Prop_Send, "m_useActionTarget");
		if(target <= 0)
			return;
		
		if(GetClientHealth(target) >= 80 && IsAnyoneLowHP())
		{
			L4D_StopReviveAction(client);
		}
	}
}

public void L4D2_BackpackItem_StartAction_PostHandled(int client, int entity, any type)
{
	if(g_bResetConvar)
	{
		switch(type)
		{
			case L4D2WeaponId_FirstAidKit:
			{
				SetConVarFloat(g_hCvar_first_aid_kit_use_duration, g_flRestoreValue);
			}
			case L4D2WeaponId_Defibrillator:
			{
				SetConVarFloat(g_hCvar_defibrillator_use_duration, g_flRestoreValue);
			}
			case L4D2WeaponId_IncendiaryAmmo, L4D2WeaponId_FragAmmo:
			{
				SetConVarFloat(g_hCvar_upgrade_pack_use_duration, g_flRestoreValue);
			}
			case L4D2WeaponId_Gascan: 
			{
				SetConVarFloat(g_hCvar_gas_can_use_duration, g_flRestoreValue);
			}
			case L4D2WeaponId_ColaBottles:
			{
				SetConVarFloat(g_hCvar_cola_bottles_use_duration, g_flRestoreValue);
			}
		}
		
		g_bResetConvar = false;
	}
}