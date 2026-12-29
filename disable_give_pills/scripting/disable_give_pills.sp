#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
#include <sourcescramble>

public Plugin myinfo = 
{
	name = "disable_give_pills",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Disable the native pill/adrenaline shove-giving mechanic.",
	version = "1.0",
	url = "https://github.com/skysky199/l4d2_scripts/tree/sourcemod/disable_give_pills"
}

#define GAMEDATA_FILE "disable_give_pills"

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
	
	MemoryPatch hPatch = MemoryPatch.CreateFromConf(gd, "skip_GiveTarget");
	delete gd;
	
	if(hPatch == null)
	{
		SetFailState("Failed to create MemoryPatch: skip_GiveTarget");
	}
	
	if(!hPatch.Enable())
	{
		SetFailState("Failed to enable MemoryPatch: skip_GiveTarget");
	}
}