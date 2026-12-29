#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
#include <sdktools>
//#include <sdkhooks>

public Plugin myinfo = 
{
	name = "idle_reload_fix",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Idle Reload Fix (https://steamcommunity.com/sharedfiles/filedetails/?id=3325916770) plugin ver.",
	version = "1.0",
	url = "https://github.com/skysky199/l4d2_scripts/tree/sourcemod/idle_reload_fix"
}

public void OnPluginStart()
{
	HookEvent("player_team", Event_Player_Team);
}

void UnReload(int client_ref)
{
	int client = EntRefToEntIndex(client_ref);
	if(client == INVALID_ENT_REFERENCE)
		return;
	if(GetClientTeam(client) != 2)
		return;
	
	int weapon;
	for(int i = 0; i <= 4; i++)
	{
		weapon = GetPlayerWeaponSlot(client, i);
		if(weapon <= 0)
			continue;
		
		if(HasEntProp(weapon, Prop_Send, "m_reloadState"))
		{
			SetEntProp(weapon, Prop_Send, "m_reloadState", 0);
			SetEntProp(weapon, Prop_Send, "m_bInReload", 0);
			SetEntPropFloat(weapon, Prop_Send, "m_reloadQueuedStartTime", 0.0);
			
			weapon = GetEntPropEnt(client, Prop_Send, "m_hActiveWeapon");
			SetEntPropEnt(client, Prop_Send, "m_hActiveWeapon", -1);
			
			if(weapon)
			{
				char classname[64];
				GetEntityClassname(weapon, classname, sizeof(classname));
				FakeClientCommandEx(client, "use %s", classname);
			}
		}
		else if(HasEntProp(weapon, Prop_Send, "m_bInReload"))
		{
			SetEntProp(weapon, Prop_Send, "m_bInReload", 0);
		}
	}
}

void Event_Player_Team(Event event, const char[] name, bool dontBroadcast)
{
	bool disconnect = event.GetBool("disconnect");
	if(disconnect)
		return;
	
	int team = event.GetInt("team");
	if(team != 2)
		return;
	
	int client = GetClientOfUserId(event.GetInt("userid"));
    if(client <= 0)
        return;
	
	RequestFrame(UnReload, EntIndexToEntRef(client));
}