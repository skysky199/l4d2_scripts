#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
#include <dhooks>
#include <sourcescramble>

public Plugin myinfo = 
{
	name = "melee_swing_toungue_patch",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Allow you to swing melee weapon while being grabbed by smoker.",
	version = "1.1",
	url = "https://github.com/skysky199/l4d2_scripts/tree/sourcemod/melee_swing_toungue_patch"
}

#define GAMEDATA_FILE "melee_swing_toungue_patch"

DynamicDetour g_hDetourPrimaryAttack;
DynamicDetour g_hDetourSwingCollision;
DynamicDetour g_hDetourOnTongueShot;

ConVar g_hCvar_BlockCutTougue;
bool g_bBlockCutTougue;

public void OnPluginStart()
{
	if(GetEngineVersion() != Engine_Left4Dead2)
	{
		SetFailState("This plugin is only supported on Left 4 Dead 2.");
	}
	
	g_hCvar_BlockCutTougue = CreateConVar("melee_swing_toungue_patch_block_cut_tougue", "1", "1 = prevent you from cutting the tongue while being grabbed.", 0, true, 0.0, true, 1.0);
	g_bBlockCutTougue = g_hCvar_BlockCutTougue.BoolValue;
	
	GameData gd = new GameData(GAMEDATA_FILE);
	if(gd == null)
	{
		SetFailState("Failed to load gamedata/%s.txt", GAMEDATA_FILE);
	}
	
	MemoryPatch hPatch = MemoryPatch.CreateFromConf(gd, "skip_IsTongueVictim");
	g_hDetourPrimaryAttack = DynamicDetour.FromConf(gd, "CTerrorMeleeWeapon::PrimaryAttack");
	g_hDetourSwingCollision = DynamicDetour.FromConf(gd, "CTerrorMeleeWeapon::TestMeleeSwingCollision");
	g_hDetourOnTongueShot = DynamicDetour.FromConf(gd, "CTongue::OnTongueShot");
	delete gd;
	
	if(hPatch == null)
	{
		SetFailState("Failed to create MemoryPatch: skip_IsTongueVictim");
	}
	
	if(!hPatch.Enable())
	{
		SetFailState("Failed to enable MemoryPatch: skip_IsTongueVictim");
	}
	
	if(g_bBlockCutTougue)
	{
		if(g_hDetourPrimaryAttack == null)
		{
			SetFailState("Failed to load detour CTerrorMeleeWeapon::PrimaryAttack");
		}
		
		if(!g_hDetourPrimaryAttack.Enable(Hook_Pre, Detour_PrimaryAttack_Pre))
		{
			SetFailState("Failed to enable detour CTerrorMeleeWeapon::PrimaryAttack");
		}
		
		if(g_hDetourSwingCollision == null)
		{
			SetFailState("Failed to load detour CTerrorMeleeWeapon::TestMeleeSwingCollision");
		}
		
		if(!g_hDetourSwingCollision.Enable(Hook_Pre, Detour_TestMeleeSwingCollision_Pre) || !g_hDetourSwingCollision.Enable(Hook_Post, Detour_TestMeleeSwingCollision_Post))
		{
			SetFailState("Failed to enable detour CTerrorMeleeWeapon::TestMeleeSwingCollision");
		}
		
		if(g_hDetourOnTongueShot == null)
		{
			SetFailState("Failed to load detour CTongue::OnTongueShot");
		}
		
		if(!g_hDetourOnTongueShot.Enable(Hook_Pre, Detour_OnTongueShot_Pre))
		{
			SetFailState("Failed to enable detour CTongue::OnTongueShot");
		}
	}
	
	g_hCvar_BlockCutTougue.AddChangeHook(ConVarChanged_BlockCutTougue);
}

void ConVarChanged_BlockCutTougue(ConVar convar, const char[] oldValue, const char[] newValue)
{
    g_bBlockCutTougue = convar.BoolValue;
	
	if(g_bBlockCutTougue)
	{
		if(g_hDetourPrimaryAttack == null)
		{
			SetFailState("Failed to load detour CTerrorMeleeWeapon::PrimaryAttack");
		}
		
		if(!g_hDetourPrimaryAttack.Enable(Hook_Pre, Detour_PrimaryAttack_Pre))
		{
			SetFailState("Failed to enable detour CTerrorMeleeWeapon::PrimaryAttack");
		}
		
		if(g_hDetourSwingCollision == null)
		{
			SetFailState("Failed to load detour CTerrorMeleeWeapon::TestMeleeSwingCollision");
		}
		
		if(!g_hDetourSwingCollision.Enable(Hook_Pre, Detour_TestMeleeSwingCollision_Pre) || !g_hDetourSwingCollision.Enable(Hook_Post, Detour_TestMeleeSwingCollision_Post))
		{
			SetFailState("Failed to enable detour CTerrorMeleeWeapon::TestMeleeSwingCollision");
		}
		
		if(g_hDetourOnTongueShot == null)
		{
			SetFailState("Failed to load detour CTongue::OnTongueShot");
		}
		
		if(!g_hDetourOnTongueShot.Enable(Hook_Pre, Detour_OnTongueShot_Pre))
		{
			SetFailState("Failed to enable detour CTongue::OnTongueShot");
		}
	}
	else
	{
		if(g_hDetourPrimaryAttack == null)
		{
			SetFailState("Failed to load detour CTerrorMeleeWeapon::PrimaryAttack");
		}
		
		if(!g_hDetourPrimaryAttack.Disable(Hook_Pre, Detour_PrimaryAttack_Pre))
		{
			SetFailState("Failed to disable detour CTerrorMeleeWeapon::PrimaryAttack");
		}
		
		if(g_hDetourSwingCollision == null)
		{
			SetFailState("Failed to load detour CTerrorMeleeWeapon::TestMeleeSwingCollision");
		}
		
		if(!g_hDetourSwingCollision.Disable(Hook_Pre, Detour_TestMeleeSwingCollision_Pre) || !g_hDetourSwingCollision.Disable(Hook_Post, Detour_TestMeleeSwingCollision_Post))
		{
			SetFailState("Failed to disable detour CTerrorMeleeWeapon::TestMeleeSwingCollision");
		}
		
		if(g_hDetourOnTongueShot == null)
		{
			SetFailState("Failed to load detour CTongue::OnTongueShot");
		}
		
		if(!g_hDetourOnTongueShot.Disable(Hook_Pre, Detour_OnTongueShot_Pre))
		{
			SetFailState("Failed to disable detour CTongue::OnTongueShot");
		}
	}
}

float g_flPrimaryAttackStartTime[MAXPLAYERS+1];
int g_iTongueAttacker;

//pThis = weapon_melee
MRESReturn Detour_PrimaryAttack_Pre(int pThis, DHookReturn hReturn, DHookParam hParams)
{
	if(pThis <= MaxClients || !IsValidEntity(pThis))
	{
		return MRES_Ignored;
	}

	int owner = GetEntPropEnt(pThis, Prop_Send, "m_hOwnerEntity");
	if(0 < owner <= MaxClients && IsClientInGame(owner))
	{
		g_flPrimaryAttackStartTime[owner] = GetGameTime();
	}

	return MRES_Ignored;
}

//pThis = weapon_melee
MRESReturn Detour_TestMeleeSwingCollision_Pre(int pThis, DHookReturn hReturn, DHookParam hParams)
{
	if(pThis <= MaxClients || !IsValidEntity(pThis))
	{
		return MRES_Ignored;
	}

	int owner = GetEntPropEnt(pThis, Prop_Send, "m_hOwnerEntity");
	if(0 < owner <= MaxClients && IsClientInGame(owner))
	{
		g_iTongueAttacker = GetEntPropEnt(owner, Prop_Send, "m_tongueOwner");
	}

	return MRES_Ignored;
}

MRESReturn Detour_TestMeleeSwingCollision_Post(int pThis, DHookReturn hReturn, DHookParam hParams)
{
	g_iTongueAttacker = 0;
	
	return MRES_Ignored;
}

//pThis = ability_tongue
MRESReturn Detour_OnTongueShot_Pre(int pThis, DHookReturn hReturn, DHookParam hParams)
{
	if(g_iTongueAttacker <= 0 || pThis <= MaxClients || !IsValidEntity(pThis))
	{
		return MRES_Ignored;
	}
	
	int owner = GetEntPropEnt(pThis, Prop_Send, "m_hOwnerEntity");
	if(0 < owner <= MaxClients && IsClientInGame(owner))
	{
		int victim = GetEntPropEnt(owner, Prop_Send, "m_tongueVictim");
		if(g_iTongueAttacker == owner)
		{
			float GrabStartTime = GetEntPropFloat(victim, Prop_Send, "m_tongueVictimTimer", 0);
			if(g_flPrimaryAttackStartTime[victim] > GrabStartTime)
				return MRES_Supercede;
		}
	}
	
	return MRES_Ignored;
}