#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
#include <sourcescramble>

public Plugin myinfo = 
{
	name = "melee_shove_toungue_patch",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Allow you to shove while being grabbed by smoker when holding a melee weapon.",
	version = "1.0",
	url = "https://github.com/skysky199/l4d2_scripts/tree/sourcemod/melee_shove_toungue_patch"
}

#define GAMEDATA_FILE "melee_shove_toungue_patch"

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
	
	MemoryPatch hPatch = MemoryPatch.CreateFromConf(gd, "skip_IsTongueVictim");
	delete gd;
	
	if(hPatch == null)
	{
		SetFailState("Failed to create MemoryPatch: skip_IsTongueVictim");
	}
	
	if(!hPatch.Enable())
	{
		SetFailState("Failed to enable MemoryPatch: skip_IsTongueVictim");
	}
}