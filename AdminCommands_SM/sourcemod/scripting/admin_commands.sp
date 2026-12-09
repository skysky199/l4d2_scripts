#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
#include <sdktools>
#include <sdkhooks>
#include <left4dhooks>
#include <adminmenu>

#define PLUGIN_VERSION "2.3"

public Plugin myinfo =
{
	name = "Admin commands",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "Admin commands - sourcemod version",
	version = PLUGIN_VERSION,
	url = "https://steamcommunity.com/sharedfiles/filedetails/?id=3489716522"
};

#define CHOICE1  "#choice1"
#define CHOICE2  "#choice2"
#define CHOICE3  "#choice3"
#define CHOICE4  "#choice4"
#define CHOICE5  "#choice5"
#define CHOICE6  "#choice6"
#define CHOICE7  "#choice7"
#define CHOICE8  "#choice8"
#define CHOICE9  "#choice9"
#define CHOICE10 "#choice10"
#define CHOICE11 "#choice11"
#define CHOICE12 "#choice12"
#define CHOICE13 "#choice13"
#define CHOICE14 "#choice14"
#define CHOICE15 "#choice15"
#define CHOICE16 "#choice16"
#define CHOICE17 "#choice17"
#define CHOICE18 "#choice18"
#define CHOICE19 "#choice19"
#define CHOICE20 "#choice20"
#define CHOICE21 "#choice21"
#define CHOICE22 "#choice22"
#define CHOICE23 "#choice23"
#define CHOICE24 "#choice24"
#define CHOICE25 "#choice25"
#define CHOICE26 "#choice26"
#define CHOICE27 "#choice27"
#define CHOICE28 "#choice28"
#define CHOICE29 "#choice29"
#define CHOICE30 "#choice30"
#define CHOICE31 "#choice31"
#define CHOICE32 "#choice32"
#define CHOICE33 "#choice33"
#define CHOICE34 "#choice34"
#define CHOICE35 "#choice35"
#define CHOICE36 "#choice36"
#define CHOICE37 "#choice37"
#define CHOICE38 "#choice38"
#define CHOICE39 "#choice39"
#define CHOICE40 "#choice40"
#define CHOICE41 "#choice41"
#define CHOICE42 "#choice42"
#define CHOICE43 "#choice43"
#define CHOICE44 "#choice44"
#define CHOICE45 "#choice45"
#define CHOICE46 "#choice46"
#define CHOICE47 "#choice47"
#define CHOICE48 "#choice48"

enum 
{
	TARGET_CLIENT = 0,
	TARGET_SELF,
	TARGET_SURVIVORS,
	TARGET_SURVIVORBOTS,
	TARGET_MAX
}

int g_iTargetSelect[MAXPLAYERS+1] = {TARGET_CLIENT};
char g_sTargetFilter[][] =
{
	"",
	"@me",
	"@s",
	"@sb",
};
int g_iTargetWho[MAXPLAYERS+1] = {0};

TopMenu hTopMenu;

ConVar g_cvar_allow_scripted_user_func;
bool g_allow_scripted_user_func = false;

#include "admin_commands/god.sp"
#include "admin_commands/noclip.sp"
#include "admin_commands/kill.sp"
#include "admin_commands/incap.sp"
#include "admin_commands/give.sp"
#include "admin_commands/zspawn.sp"
#include "admin_commands/drop.sp"
#include "admin_commands/teleport.sp"
#include "admin_commands/finale.sp"
#include "admin_commands/revive.sp"
#include "admin_commands/defib.sp"
#include "admin_commands/respawn.sp"
#include "admin_commands/health.sp"
#include "admin_commands/entity.sp"
#include "admin_commands/others.sp"
#include "admin_commands/disablecmd.sp"
#include "admin_commands/director.sp"
#include "admin_commands/switchplayer.sp"
#include "admin_commands/switchteam.sp"
#include "admin_commands/remove.sp"
#include "admin_commands/search.sp"
#include "admin_commands/timescale.sp"
#include "admin_commands/upgrade.sp"

public void OnPluginStart()
{
	CreateConVar("admin_commands_version", PLUGIN_VERSION, "Admin Commands plugin version.", FCVAR_NOTIFY|FCVAR_DONTRECORD);
	
	LoadTranslations("common.phrases");
	LoadTranslations("funcommands.phrases");
	LoadTranslations("playercommands.phrases");
	LoadTranslations("admin_commands.phrases");
	
	AddCommandListener(CommandListener_scripted_user_func, "scripted_user_func");
	g_cvar_allow_scripted_user_func = CreateConVar("admin_commands_allow_scripted_user_func", "0", "", FCVAR_HIDDEN|FCVAR_UNLOGGED);
	g_cvar_allow_scripted_user_func.AddChangeHook(ConVarChange_Allow_scripted_user_func);
	
	RegAdminCmd("sm_admin_commands", Command_AdminCommands, ADMFLAG_GENERIC, "sm_admin_commands");
	
	RegAdminCmd("sm_god", Command_God, ADMFLAG_GENERIC, "sm_god <#userid|name>");
	RegAdminCmd("sm_ungod", Command_UnGod, ADMFLAG_GENERIC, "sm_ungod");
	
	//RegAdminCmd("sm_noclip", Command_Noclip, ADMFLAG_GENERIC, "sm_noclip");
	RegAdminCmd("sm_noclip2", Command_Noclip, ADMFLAG_GENERIC, "sm_noclip2");
	RegAdminCmd("sm_unnoclip", Command_UnNoclip, ADMFLAG_GENERIC, "sm_unnoclip");
	
	RegAdminCmd("sm_kill", Command_Kill, ADMFLAG_GENERIC, "sm_kill");
	RegAdminCmd("sm_killent", Command_KillEntity, ADMFLAG_GENERIC, "sm_killent");
	RegAdminCmd("sm_killentity", Command_KillEntity, ADMFLAG_GENERIC, "sm_killent");
	
	RegAdminCmd("sm_incap", Command_Incap, ADMFLAG_GENERIC, "sm_incap");
	
	RegAdminCmd("sm_give", Command_Give, ADMFLAG_GENERIC, "sm_give");
	
	RegAdminCmd("sm_zspawn", Command_ZSpawn_ShowMenu, ADMFLAG_GENERIC, "sm_zspawn, menu only");
	RegAdminCmd("sm_z_spawn", Command_ZSpawn, ADMFLAG_GENERIC, "sm_z_spawn");
	RegAdminCmd("sm_zombie", Command_Zombie, ADMFLAG_GENERIC, "sm_zombie");
	
	//RegAdminCmd("sm_drop", Command_Drop, ADMFLAG_GENERIC, "sm_drop");
	RegAdminCmd("sm_drop_wep", Command_Drop, ADMFLAG_GENERIC, "sm_drop_wep");
	RegAdminCmd("sm_drop_weapon", Command_Drop, ADMFLAG_GENERIC, "sm_drop_wep");
	
	RegAdminCmd("sm_tp", Command_Teleport, ADMFLAG_GENERIC, "sm_tp");
	RegAdminCmd("sm_warp", Command_Warp, ADMFLAG_GENERIC, "sm_warp");
	
	RegAdminCmd("sm_finale", Command_Finale, ADMFLAG_GENERIC, "sm_finale");
	RegAdminCmd("sm_endgame", Command_EndGame, ADMFLAG_GENERIC, "sm_endgame");
	RegAdminCmd("sm_restart", Command_EndRound, ADMFLAG_GENERIC, "sm_restart");
	RegAdminCmd("sm_endround", Command_EndRound, ADMFLAG_GENERIC, "sm_endround");
	
	RegAdminCmd("sm_revive", Command_Revive, ADMFLAG_GENERIC, "sm_revive");
	
	RegAdminCmd("sm_defib", Command_Defib, ADMFLAG_GENERIC, "sm_defib");
	
	RegAdminCmd("sm_respawn", Command_Respawn, ADMFLAG_GENERIC, "sm_respawn");
	
	RegAdminCmd("sm_health", Command_Health, ADMFLAG_GENERIC, "sm_sethealth");
	RegAdminCmd("sm_setrawhealth", Command_SetRawHealth, ADMFLAG_GENERIC, "sm_setrawhealth");
	RegAdminCmd("sm_settemphealth", Command_SetTempHealth, ADMFLAG_GENERIC, "sm_settemphealth");
	RegAdminCmd("sm_setmaxhealth", Command_SetMaxHealth, ADMFLAG_GENERIC, "sm_setmaxhealth");
	
	RegAdminCmd("sm_entity", Command_Entity, ADMFLAG_GENERIC, "sm_entity");
	RegAdminCmd("sm_spawn_ammo", Command_SpawnAmmo, ADMFLAG_GENERIC, "sm_spawn_ammo");
	RegAdminCmd("sm_minigun", Command_Minigun, ADMFLAG_GENERIC, "sm_minigun");
	RegAdminCmd("sm_weapon", Command_Weapon, ADMFLAG_GENERIC, "sm_weapon");
	RegAdminCmd("sm_melee", Command_Melee, ADMFLAG_GENERIC, "sm_melee");
	RegAdminCmd("sm_gascan", Command_Gascan, ADMFLAG_GENERIC, "sm_gascan");
	RegAdminCmd("sm_propanetank", Command_PropaneTank, ADMFLAG_GENERIC, "sm_propanetank");
	RegAdminCmd("sm_oxygentank", Command_OxygenTank, ADMFLAG_GENERIC, "sm_oxygentank");
	RegAdminCmd("sm_fireworkcrate", Command_FireworkCrate, ADMFLAG_GENERIC, "sm_fireworkcrate");
	RegAdminCmd("sm_gnome", Command_Gnome, ADMFLAG_GENERIC, "sm_gnome");
	RegAdminCmd("sm_cola_bottles", Command_ColaBottles, ADMFLAG_GENERIC, "sm_cola_bottles");
	RegAdminCmd("sm_barrel", Command_Barrel, ADMFLAG_GENERIC, "sm_barrel");
	RegAdminCmd("sm_resource", Command_Resource, ADMFLAG_GENERIC, "sm_resource");
	RegAdminCmd("sm_alarmcar", Command_AlarmCar, ADMFLAG_GENERIC, "sm_alarmcar");

	RegAdminCmd("sm_others", Command_Others, ADMFLAG_GENERIC, "sm_others");
	RegAdminCmd("sm_script", Command_Script, ADMFLAG_GENERIC, "sm_script");
	RegAdminCmd("sm_console", Command_Console, ADMFLAG_GENERIC, "sm_console");
	RegAdminCmd("sm_drop_fire", Command_DropFire, ADMFLAG_GENERIC, "sm_drop_fire");
	RegAdminCmd("sm_drop_spit", Command_DropSpit, ADMFLAG_GENERIC, "sm_drop_spit");
	RegAdminCmd("sm_drop_vomit", Command_DropVomitJar, ADMFLAG_GENERIC, "sm_drop_vomit");
	RegAdminCmd("sm_vomit", Command_Vomit, ADMFLAG_GENERIC, "sm_vomit");
	RegAdminCmd("sm_ignite", Command_Ignite, ADMFLAG_GENERIC, "sm_ignite");
	RegAdminCmd("sm_extinguish", Command_Extinguish, ADMFLAG_GENERIC, "sm_extinguish");
	RegAdminCmd("sm_mapname", Command_MapName, ADMFLAG_GENERIC, "sm_mapname");
	RegAdminCmd("sm_uninfinite_ammo", Command_UnInfiniteAmmo, ADMFLAG_GENERIC, "sm_uninfinite_ammo");
	RegAdminCmd("sm_infinite_ammo", Command_InfiniteAmmo, ADMFLAG_GENERIC, "sm_infinite_ammo");
	RegAdminCmd("sm_infinite_upgrade", Command_InfiniteUpgrade, ADMFLAG_GENERIC, "sm_infinite_upgrade");
	RegAdminCmd("sm_unlimited_ammo", Command_UnlimitedAmmo, ADMFLAG_GENERIC, "sm_unlimited_ammo");
	RegAdminCmd("sm_ent_fire", Command_EntFire, ADMFLAG_GENERIC, "sm_ent_fire");
	
	RegAdminCmd("sm_disablecmd", Command_DisableCmd, ADMFLAG_GENERIC, "sm_disablecmd");
	RegAdminCmd("sm_resetdisablecmd", Command_ResetDisableCmd, ADMFLAG_GENERIC, "sm_resetdisablecmd");
	AddCommandListener(CommandListener_DisableCmd, "vocalize");
	AddCommandListener(CommandListener_DisableCmd, "go_away_from_keyboard");
	AddCommandListener(CommandListener_DisableCmd, "callvote");
	
	RegAdminCmd("sm_director", Command_Director, ADMFLAG_GENERIC, "sm_director");
	
	RegAdminCmd("sm_switchplayer", Command_SwitchPlayer, ADMFLAG_GENERIC, "sm_switchplayer");
	
	RegAdminCmd("sm_switchteam", Command_SwitchTeam, ADMFLAG_GENERIC, "sm_switchteam");
	
	RegAdminCmd("sm_remove", Command_Remove, ADMFLAG_GENERIC, "sm_remove");
	
	RegAdminCmd("sm_search", Command_Search, ADMFLAG_GENERIC, "sm_search");
	
	RegAdminCmd("sm_timescale", Command_Timescale, ADMFLAG_GENERIC, "sm_timescale");
	
	RegAdminCmd("sm_upgrade", Command_Upgrade_ShowMenu, ADMFLAG_GENERIC, "sm_upgrade, menu only");
	RegAdminCmd("sm_upgrade_add", Command_UpgradeAdd, ADMFLAG_GENERIC, "sm_upgrade_add");
	RegAdminCmd("sm_upgrade_remove", Command_UpgradeRemove, ADMFLAG_GENERIC, "sm_upgrade_remove");
	
	/* Account for late loading */
	TopMenu topmenu;
	if (LibraryExists("adminmenu") && ((topmenu = GetAdminTopMenu()) != null))
	{
		OnAdminMenuReady(topmenu);
	}
	
	g_allow_scripted_user_func = !!GetConVarInt(g_cvar_allow_scripted_user_func);
}

public void OnAdminMenuReady(Handle aTopMenu)
{
	TopMenu topmenu = TopMenu.FromHandle(aTopMenu);

	/* Block us from being called twice */
	if (topmenu == hTopMenu)
	{
		return;
	}
	
	/* Save the Handle */
	hTopMenu = topmenu;
	
	/* Find the "Player Commands" category */
	TopMenuObject admin_commands = hTopMenu.AddCategory("Admin Commands", Category_Handler);

	if (admin_commands != INVALID_TOPMENUOBJECT)
	{
		hTopMenu.AddItem("sm_god", AdminMenu_God, admin_commands, "sm_god", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_noclip2", AdminMenu_Noclip, admin_commands, "sm_noclip2", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_kill", AdminMenu_Kill, admin_commands, "sm_kill", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_killent", AdminMenu_KillEntity, admin_commands, "sm_killent", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_incap", AdminMenu_Incap, admin_commands, "sm_incap", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_give", AdminMenu_Give, admin_commands, "sm_give", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_zspawn", AdminMenu_SpawnZombie, admin_commands, "sm_zspawn", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_drop_wep", AdminMenu_Drop, admin_commands, "sm_drop_wep", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_teleport", AdminMenu_Teleport, admin_commands, "sm_teleport", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_finale", AdminMenu_Finale, admin_commands, "sm_finale", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_revive", AdminMenu_Revive, admin_commands, "sm_revive", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_defib", AdminMenu_Defib, admin_commands, "sm_defib", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_respawn", AdminMenu_Respawn, admin_commands, "sm_respawn", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_health", AdminMenu_Health, admin_commands, "sm_health", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_entity", AdminMenu_Entity, admin_commands, "sm_entity", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_others", AdminMenu_Others, admin_commands, "sm_others", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_disablecmd", AdminMenu_DisableCmd, admin_commands, "sm_disablecmd", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_director", AdminMenu_Director, admin_commands, "sm_director", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_switchplayer", AdminMenu_SwitchPlayer, admin_commands, "sm_switchplayer", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_switchteam", AdminMenu_SwitchTeam, admin_commands, "sm_switchteam", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_remove", AdminMenu_Remove, admin_commands, "sm_remove", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_search", AdminMenu_Search, admin_commands, "sm_search", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_timescale", AdminMenu_Timescale, admin_commands, "sm_timescale", ADMFLAG_GENERIC);
		hTopMenu.AddItem("sm_upgrade", AdminMenu_Upgrade, admin_commands, "sm_upgrade", ADMFLAG_GENERIC);
	}
}

void Category_Handler(TopMenu topmenu, TopMenuAction action, TopMenuObject topobj_id, int param, char[] buffer, int maxlength)
{
	if(action == TopMenuAction_DisplayTitle)
	{
		FormatEx(buffer, maxlength, "%T", "Admin Commands", param);
	}
	else if(action == TopMenuAction_DisplayOption)
	{
		FormatEx(buffer, maxlength, "%T", "Admin Commands", param);
	}
}

public Action Command_AdminCommands(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
	}
	else
	{
		TopMenu topmenu = GetAdminTopMenu();
		if(topmenu == INVALID_HANDLE)
			return Plugin_Handled;
		
		TopMenuObject category = FindTopMenuCategory(topmenu, "Admin Commands");
		if(category == INVALID_TOPMENUOBJECT)
			return Plugin_Handled;
		
		topmenu.DisplayCategory(category, client);
	}
	
	return Plugin_Handled;
}

void ConVarChange_Allow_scripted_user_func(Handle convar, const char[] oldValue, const char[] newValue)
{
	g_allow_scripted_user_func = !!StringToInt(newValue);
}

public Action CommandListener_scripted_user_func(int client, const char[] cmd, int args)
{
	if (!g_allow_scripted_user_func || client < 1 || args < 1)
		return Plugin_Continue;
	
	char arg[256];
	GetCmdArg(1, arg, sizeof(arg));
	
	char buffer[5][128];
	int count = ExplodeString(arg, ",", buffer, 5, 128);
	
	if(count > 1)
	{
		FakeClientCommandEx(client, "sm_%s %s %s %s %s", buffer[0], buffer[1], buffer[2], buffer[3], buffer[4]);
	}
	else
	{
		ExplodeString(arg, " ", buffer, 5, 128);
		FakeClientCommandEx(client, "sm_%s %s %s %s %s", buffer[0], buffer[1], buffer[2], buffer[3], buffer[4]);
	}
	return Plugin_Continue;
}

stock void GetLookingPosition(int client, float end[3])
{
	float start[3], angle[3];
	GetClientEyePosition(client, start);
	GetClientEyeAngles(client, angle);
	TR_TraceRayFilter(start, angle, MASK_SOLID, RayType_Infinite, TraceEntityFilterPlayer);
	if (TR_DidHit(INVALID_HANDLE))
		TR_GetEndPosition(end, INVALID_HANDLE);
}

stock bool TraceEntityFilterPlayer(int entity, int contentsMask, any data)
{
	return entity > MaxClients;
}

stock int GetRandomValidSurvivorBot(int alive = 0)
{
	ArrayList aClients = new ArrayList();
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR && IsFakeClient(i) && L4D_GetIdlePlayerOfBot(i) <= 0 && (!alive || IsPlayerAlive(i)))
		{
			aClients.Push(i);
		}
	}
	
	int client = 0;

	if(aClients.Length > 0)
	{
		SetRandomSeed(GetGameTickCount());
		client = aClients.Get(GetRandomInt(0, aClients.Length - 1));
	}

	delete aClients;

	return client;
}

stock float GetFlowPercentForPosition(float vector[3])
{
	char code[256];
	char ret[8];
	
	FormatEx(code, sizeof(code), "ret <- GetFlowPercentForPosition(Vector(%f,%f,%f), false); <RETURN>ret</RETURN>", vector[0], vector[1], vector[2]);
	
	if(L4D2_GetVScriptOutput(code, ret, sizeof(ret)))
		return StringToFloat(ret);
	else
		return 0.0;
}

stock int GetMaxClip1(int weapon)
{
	char code[256];
	char ret[8];
	
	FormatEx(code, sizeof(code), "ret <- EntIndexToHScript(%d).GetMaxClip1(); <RETURN>ret</RETURN>", weapon);
	
	if(L4D2_GetVScriptOutput(code, ret, sizeof(ret)))
		return StringToInt(ret);
	else
		return 0;
}

stock int GetMaxAmmo(int weapon)
{
	int AmmoType = GetEntProp(weapon, Prop_Data, "m_iPrimaryAmmoType");
	switch (AmmoType)
	{
		case 1:  return GetConVarInt(FindConVar("ammo_pistol_max"));
		case 2:  return GetConVarInt(FindConVar("ammo_pistol_max"));
		
		case 3:  return GetConVarInt(FindConVar("ammo_assaultrifle_max"));
		
		case 4:  return GetConVarInt(FindConVar("ammo_minigun_max"));
		
		case 5:  return GetConVarInt(FindConVar("ammo_smg_max"));
		
		case 6:  return GetConVarInt(FindConVar("ammo_m60_max"));
		
		case 7:  return GetConVarInt(FindConVar("ammo_shotgun_max"));
		
		case 8:  return GetConVarInt(FindConVar("ammo_autoshotgun_max"));
		
		case 9:  return GetConVarInt(FindConVar("ammo_huntingrifle_max"));
		
		case 10: return GetConVarInt(FindConVar("ammo_sniperrifle_max"));
		
		case 11: return GetConVarInt(FindConVar("ammo_ammo_pack_max"));
		
		case 12: return GetConVarInt(FindConVar("ammo_pipebomb_max"));
		
		case 13: return GetConVarInt(FindConVar("ammo_molotov_max"));
		
		case 14: return GetConVarInt(FindConVar("ammo_vomitjar_max"));
		
		case 15: return GetConVarInt(FindConVar("ammo_painpills_max"));
		
		case 16: return GetConVarInt(FindConVar("ammo_firstaid_max"));
		
		case 17: return GetConVarInt(FindConVar("ammo_grenadelauncher_max"));
		
		case 18: return GetConVarInt(FindConVar("ammo_adrenaline_max"));
	
		case 19: return GetConVarInt(FindConVar("ammo_chainsaw_max"));
		
		case 20: return 0;
    }

	return 0;
}

stock bool IsNumeric(const char[] str)
{
    int len = strlen(str);
    if (len == 0)
        return false;

    int pos = 0;
    bool HasDot = false;
    bool HasDigit = false;
	
    if (str[0] == '-')
    {
        if (len == 1)
            return false;

        pos = 1;
    }

    for (; pos < len; pos++)
    {
        if (str[pos] >= '0' && str[pos] <= '9')
        {
            HasDigit = true;
            continue;
        }

        if (str[pos] == '.')
        {
            if (HasDot)
                return false;

            HasDot = true;
            continue;
        }

        return false;
    }

    return HasDigit;
}