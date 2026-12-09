#pragma semicolon 1
#pragma newdecls required
#include <sourcemod>
#include <sdktools>

#define CMD_SI "sm_si"

public Plugin myinfo = 
{
	name = "SI Spawner Menu",
	author = "skysky199 (STEAM_1:0:56199937)",
	description = "SI Spawner sourcemod add-on",
	version = "7.2",
	url = "https://steamcommunity.com/sharedfiles/filedetails/?id=3346370842"
}

ConVar g_cvar_vscript_ret;
char g_vscript_ret[64];

KeyValues kv_menu_items = null;
KeyValues kv_menus[MAXPLAYERS+1];

Menu MenuUsing[MAXPLAYERS+1];
bool IsSettingName[MAXPLAYERS+1];


bool IsValid = false;
bool SIPool = false;

public void OnPluginStart()
{	
	LoadTranslations("si spawner.phrases");
	LoadTranslations("core.phrases");
	
	g_cvar_vscript_ret = CreateConVar("si_spawner_vscript_ret", "-99", "", FCVAR_HIDDEN|FCVAR_UNLOGGED);
	g_cvar_vscript_ret.AddChangeHook(ConVarChange_VScript_Ret);
	
	HookEvent("round_start_post_nav", Event_Round_Start);

	RegConsoleCmd(CMD_SI, SI_menu, "Show SI Spawner settings menu");
	
	//late load
	if(IsValidEntity(0))
	{
		Init();
	}
}

public void OnAllPluginsLoaded()
{
	SIPool = LibraryExists("si_pool_plus");
}

public void OnLibraryRemoved(const char[] name)
{
	SIPool = LibraryExists("si_pool_plus");
}

public void OnLibraryAdded(const char[] name)
{
	SIPool = LibraryExists("si_pool_plus");
}

void ConVarChange_VScript_Ret(Handle convar, const char[] oldValue, const char[] newValue)
{
	strcopy(g_vscript_ret, sizeof(g_vscript_ret), newValue);
}

stock int GetVScriptOutput(char[] code)
{
	char c[256];
	FormatEx(c, 256, "Convars.SetValue(\"si_spawner_vscript_ret\", %s)", code);
	SetVariantString(c);
	AcceptEntityInput(0, "RunScriptCode");
	
	int ret = StringToInt(g_vscript_ret);
	SetConVarInt(g_cvar_vscript_ret, -99);
	return ret;
}

stock void GetVScriptOutputString(char[] code, char[] ret)
{
	char c[256];
	FormatEx(c, 256, "Convars.SetValue(\"si_spawner_vscript_ret\", %s)", code);
	SetVariantString(c);
	AcceptEntityInput(0, "RunScriptCode");
	
	strcopy(ret, sizeof(g_vscript_ret), g_vscript_ret);
	SetConVarInt(g_cvar_vscript_ret, -99);
}

stock void ExecVScriptCode(char[] code)
{
	SetVariantString(code);
	AcceptEntityInput(0, "RunScriptCode");
}

stock bool IsAdmin(int client)
{
	if(!client)
		return false;
	
	if (GetAdminFlag(GetUserAdmin(client), Admin_Root))
		return true;
	
	char code[128];
	FormatEx(code, sizeof(code), "::HelperLib.IsIDInList(PlayerInstanceFromIndex(%d), ::SISpawner.AdminList)", client);
	
	if(GetVScriptOutput(code))
		return true;
	
	return false;
}

stock bool FindKeyRecursive(KeyValues kv, char[] key)
{
	char name[128];
	
	if(kv.GotoFirstSubKey(false))
	{
		do
		{
			kv.GetSectionName(name, sizeof(name));
			if(strcmp(name, key) == 0)
			{
				return true;
			}
		
		} while(kv.GotoNextKey(false));
		
		kv.GoBack();
	}
	
	if(kv.GotoFirstSubKey(false))
	{
		do
		{
			if(kv.GotoFirstSubKey(false))
			{
				if(FindKeyRecursive(kv, key))
				{
					kv.GoBack();
					return true;
				}

				kv.GoBack();
			}

		} while(kv.GotoNextKey(false));

		kv.GoBack();
	}

	return false;
}

void Init()
{
	IsValid = !!GetVScriptOutput("\"SISpawner\" in getroottable()");
	if(!IsValid)
		return;
	
	ExecVScriptCode("::EventLib.OnChatTriggers.Player.SISpawner_CMD <- function (Player, PlayerID, args, length, text){}; delete ::EventLib.OnChatTriggers.Player.SISpawner_CMD");
	ExecVScriptCode("::EventLib.OnConsoleCommand.Player.SISpawner_CMD <- function (Player, PlayerID, args, length, text){}; delete ::EventLib.OnConsoleCommand.Player.SISpawner_CMD");
	if(SIPool)
		ExecVScriptCode("::SISpawner.SIPool <- 1");
	else
		ExecVScriptCode("::SISpawner.SIPool <- 0");
	
	if(kv_menu_items == null)
	{
		kv_menu_items = new KeyValues("Top");
		if(!kv_menu_items.ImportFromFile("addons/sourcemod/data/si_spawner_menu.cfg"))
		{
			delete kv_menu_items;
			kv_menu_items = null;
			IsValid = false;
		}
		else
		{
			if(kv_menu_items.JumpToKey("quick"))
			{
				int len = GetVScriptOutput("::SISpawner.QuickNames.len()");
				char code[128];
				char name[64];
				for(int i = 0; i < len; i++)
				{
					FormatEx(code, sizeof(code), "::SISpawner.QuickNames[%d]", i);
					GetVScriptOutputString(code, name);
					kv_menu_items.SetString(name, "");
				}
			}
			
			kv_menu_items.Rewind();
		}
	}
}

void Event_Round_Start(Event event, const char[] name, bool dontBroadcast)
{
	Init();
}

Action SI_menu(int client, int args)
{
	if(!IsValid)
	{
		if(kv_menu_items == null)
		{
			if(!client)
				PrintToServer("Menu unavailable: \"addons/sourcemod/data/si_spawner_menu.cfg\" is missing or incorrectly configured!");
			else
				PrintToChat(client, "Menu unavailable: \"addons/sourcemod/data/si_spawner_menu.cfg\" is missing or incorrectly configured!");
		}
		else
		{
			if(!client)
				PrintToServer("SI Spawner is not loaded!");
			else
				PrintToChat(client, "SI Spawner is not loaded!");
		}
		
		return Plugin_Handled;
	}
	
	if(!client)
	{
		int enable = GetVScriptOutput("::SISpawner.Settings.Enable");
		
		PrintToServer("SI Spawner: %s", enable ? "Enable" : "Disable");
		
		if(enable)
		{
			int flow = GetVScriptOutput("::SISpawner.DO.RelaxMaxFlowTravel");
			int total = GetVScriptOutput("::SISpawner.Current.director_TotalSI");
			int interval = GetVScriptOutput("::SISpawner.DO.cm_SpecialRespawnInterval");
			
			int max = -1;
			
			max = GetVScriptOutput("::SISpawner.DO.BoomerLimit + ::SISpawner.DO.ChargerLimit + ::SISpawner.DO.HunterLimit + ::SISpawner.DO.JockeyLimit + ::SISpawner.DO.SmokerLimit + ::SISpawner.DO.SpitterLimit");
			if(max != 0)
				max = GetVScriptOutput("::SISpawner.DO.cm_MaxSpecials");
			
			if(flow >= 0)
			{
				if(total >= 0)
				{
					PrintToServer("\tDirector: %d(%d) SI %d secs %d HU", max, total, interval, flow);
				}
				else
				{
					PrintToServer("\tDirector: %d SI %d secs %d HU", max, interval, flow);
				}
			}
			else
			{
				if(total >= 0)
				{
					PrintToServer("\tDirector: %d(%d) SI %d secs", max, total, interval);
				}
				else
				{
					PrintToServer("\tDirector: %d SI %d secs", max, interval);
				}
			}
			
			PrintToServer("\tTimer: %d(%d) SI %d secs", GetVScriptOutput("::SISpawner.Current.timer_MaxSI"), GetVScriptOutput("::SISpawner.Current.timer_TotalSI"), GetVScriptOutput("::SISpawner.Current.timer_Interval"));
			PrintToServer("\tDistance: %d(%d) SI %d HU", GetVScriptOutput("::SISpawner.Current.distance_MaxSI"), GetVScriptOutput("::SISpawner.Current.distance_TotalSI"), GetVScriptOutput("::SISpawner.Current.distance_Distance"));
		}
		
		return Plugin_Handled;
	}
	
	if(IsAdmin(client))
	{
		if (args == 1)
		{
			char code[128];
			
			char arg1[64];
			GetCmdArg(1, arg1, sizeof(arg1));
			
			if(strcmp(arg1, "list", false) == 0)
			{
				FormatEx(code, 128, "::SISpawner.Command.List(PlayerInstanceFromIndex(%d))", client);
			}
			else
			{
				FormatEx(code, 128, "::SISpawner.QuickNames.find(\"%s\".tolower()) != null", arg1);
				if(GetVScriptOutput(code))
					FormatEx(code, 128, "::SISpawner.Command.Quick(PlayerInstanceFromIndex(%d), \"%s\".tolower())", client, arg1);
				else
					FormatEx(code, 128, "::SISpawner.Command.LookUp(PlayerInstanceFromIndex(%d), \"%s\")", client, arg1);
			}
			
			ExecVScriptCode(code);
			
			return Plugin_Handled;
		}
		else if (args > 1)
		{
			char code[128];
			
			char arg1[64];
			GetCmdArg(1, arg1, sizeof(arg1));
			char arg2[64];
			GetCmdArg(2, arg2, sizeof(arg2));
			
			FormatEx(code, 128, "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"%s\", \"%s\")", client, arg1, arg2);
			ExecVScriptCode(code);
			
			return Plugin_Handled;
		}
	}
	
	if(IsValidHandle(kv_menus[client]))
	{
		kv_menus[client].Rewind();
	}
	else
	{
		kv_menus[client] = new KeyValues("Top");
		kv_menus[client].Import(kv_menu_items);
	}
	
	IsSettingName[client] = false;
	
	ShowMenu(client);
	
	return Plugin_Handled;
}

void ShowMenu(int client, char[] key = "Top")
{
	bool is_top = strcmp(key, "Top") == 0 || key[0] == '\0';
	if(is_top)
	{
		kv_menus[client].Rewind();
	}
	else if(!FindKeyRecursive(kv_menus[client], key))
	{
		delete kv_menus[client];
		kv_menus[client] = null;
		return;
	}
	
	Menu menu = new Menu(MenuHandler, MENU_ACTIONS_ALL);
	MenuUsing[client] = view_as<Menu>(menu);
	
	char title[128];
	
	kv_menus[client].GetSectionName(title, sizeof(title));
	
	if(is_top)
	{
		if(TranslationPhraseExists(key))
		{
			FormatEx(title, sizeof(title), "%T", key, client);
		}
		else
		{
			strcopy(title, sizeof(title), key);
		}
		
		int enable = GetVScriptOutput("::SISpawner.Settings.Enable");
		if(!enable)
		{
			Format(title, sizeof(title), "%s\n%T", title, "SI_Disable", client);
		}
		else
		{
			int flow = GetVScriptOutput("::SISpawner.DO.RelaxMaxFlowTravel");
			int total = GetVScriptOutput("::SISpawner.Current.director_TotalSI");
			int interval = GetVScriptOutput("::SISpawner.DO.cm_SpecialRespawnInterval");
			
			int max = -1;
			max = GetVScriptOutput("::SISpawner.DO.BoomerLimit + ::SISpawner.DO.ChargerLimit + ::SISpawner.DO.HunterLimit + ::SISpawner.DO.JockeyLimit + ::SISpawner.DO.SmokerLimit + ::SISpawner.DO.SpitterLimit");
			if(max != 0)
				max = GetVScriptOutput("::SISpawner.DO.cm_MaxSpecials");
			
			if(flow >= 0)
			{
				if(total >= 0)
				{
					Format(title, sizeof(title), "%s\n%T", title, "SI_Director_3", client, max, total, interval, flow);
				}
				else
				{
					Format(title, sizeof(title), "%s\n%T", title, "SI_Director_1", client, max, interval, flow);
				}
			}
			else
			{
				if(total >= 0)
				{
					Format(title, sizeof(title), "%s\n%T", title, "SI_Director_2", client, max, total, interval);
				}
				else
				{
					Format(title, sizeof(title), "%s\n%T", title, "SI_Director", client, max, interval);
				}
			}
			
			Format(title, sizeof(title), "%s\n%T", title, "SI_Timer", client, GetVScriptOutput("::SISpawner.Current.timer_MaxSI"), GetVScriptOutput("::SISpawner.Current.timer_TotalSI"), GetVScriptOutput("::SISpawner.Current.timer_Interval"));
			Format(title, sizeof(title), "%s\n%T", title, "SI_Distance", client, GetVScriptOutput("::SISpawner.Current.distance_MaxSI"), GetVScriptOutput("::SISpawner.Current.distance_TotalSI"), GetVScriptOutput("::SISpawner.Current.distance_Distance"));
		}
	}
	else
	{
		if(TranslationPhraseExists(key))
		{
			FormatEx(title, sizeof(title), "%T", key, client);
		}
		else
		{
			strcopy(title, sizeof(title), key);
		}
		
		menu.ExitBackButton = true;
	}
	
	menu.SetTitle("%s", title);
	
	kv_menus[client].GotoFirstSubKey(false);
	
	do
	{
		kv_menus[client].GetSectionName(title, sizeof(title));
		menu.AddItem(title, title);
	} while (kv_menus[client].GotoNextKey(false));
	
	kv_menus[client].GoBack();
	
	menu.Display(client, 30);
}

public int MenuHandler(Menu menu, MenuAction action, int param1, int param2)
{
	switch(action)
	{
		case MenuAction_Select:
		{
			if(!IsAdmin(param1))
			{
				PrintToChat(param1, "[SM] %T", "No Access", param1);
				
				if(IsValidHandle(kv_menus[param1]))
					delete kv_menus[param1];
				kv_menus[param1] = null;
				
				delete menu;
				return 0;
			}
			
			char info[128];
			menu.GetItem(param2, info, sizeof(info));
			
			if(strcmp(info, "toggle") == 0)
			{
				char code[256];
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"%s\", \"%s\")", param1, "Enable", GetVScriptOutput("::SISpawner.Settings.Enable") ? "0" : "1");
				ExecVScriptCode(code);
				
				ShowMenu(param1);
				delete menu;
				return 0;
			}
			else if(strcmp(info, "director_average_limit") == 0)
			{
				int value = GetVScriptOutput("::SISpawner.Settings.director_cm_MaxSpecials");
				int average = value >= 0 ? RoundToCeil(value / 5.9) : -1;
				
				char code[256];
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_BoomerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_ChargerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_HunterLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_JockeyLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_SmokerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_SpitterLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				
				DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), 20);
				return 0;
			}
			else if(strcmp(info, "timer_average_limit") == 0)
			{
				int value = GetVScriptOutput("::SISpawner.Settings.timer_MaxSI");
				int average = value > 0 ? RoundToCeil(value / 5.9) : 0;
				
				char code[256];
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_BoomerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_ChargerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_HunterLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_JockeyLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_SmokerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_SpitterLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				
				DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), 20);
				return 0;
			}
			else if(strcmp(info, "distance_average_limit") == 0)
			{
				int value = GetVScriptOutput("::SISpawner.Settings.distance_MaxSI");
				int average = value > 0 ? RoundToCeil(value / 5.9) : 0;
				
				char code[256];
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_BoomerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_ChargerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_HunterLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_JockeyLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_SmokerLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_SpitterLimit\", \"%d\")", param1, average);
				ExecVScriptCode(code);
				
				DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), 20);
				return 0;
			}
			else if(strcmp(info, "director_simultaneous_limit") == 0)
			{
				IsSettingName[param1] = true;
				ShowMenu(param1, info);
				delete menu;
				return 0;
			}
			else if(strcmp(info, "timer_simultaneous_limit") == 0)
			{
				IsSettingName[param1] = true;
				ShowMenu(param1, info);
				delete menu;
				return 0;
			}
			else if(strcmp(info, "distance_simultaneous_limit") == 0)
			{
				IsSettingName[param1] = true;
				ShowMenu(param1, info);
				delete menu;
				return 0;
			}
			
			char code[256];
			if(IsSettingName[param1])
			{
				char setting_name[128];
				kv_menus[param1].GetSectionName(setting_name, sizeof(setting_name));
				
				if(strcmp(setting_name, "director_simultaneous_limit") == 0)
				{
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_BoomerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_ChargerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_HunterLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_JockeyLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_SmokerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"director_SpitterLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
				}
				else if(strcmp(setting_name, "timer_simultaneous_limit") == 0)
				{
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_BoomerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_ChargerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_HunterLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_JockeyLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_SmokerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"timer_SpitterLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
				}
				else if(strcmp(setting_name, "distance_simultaneous_limit") == 0)
				{
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_BoomerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_ChargerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_HunterLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_JockeyLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_SmokerLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"distance_SpitterLimit\", \"%s\")", param1, info);
					ExecVScriptCode(code);
				}
				else
				{
					FormatEx(code, sizeof(code), "::SISpawner.Command.Modify(PlayerInstanceFromIndex(%d), \"%s\", \"%s\")", param1, setting_name, info);
					ExecVScriptCode(code);
				}
				
				DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), 30);
			}
			else
			{
				FormatEx(code, sizeof(code), "\"%s\" in ::SISpawner.Settings", info);
				if(GetVScriptOutput(code))
				{
					IsSettingName[param1] = true;
					ShowMenu(param1, info);
					delete menu;
				}
				else
				{
					FormatEx(code, sizeof(code), "::SISpawner.QuickNames.find(\"%s\".tolower()) != null", info);
					if(GetVScriptOutput(code))
					{
						FormatEx(code, 128, "::SISpawner.Command.Quick(PlayerInstanceFromIndex(%d), \"%s\")", param1, info);
						ExecVScriptCode(code);
						DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), 30);
					}
					else
					{
						IsSettingName[param1] = false;
						ShowMenu(param1, info);
						delete menu;
					}
				}
			}
		}
		case MenuAction_Cancel:
		{
			IsSettingName[param1] = false;
			
			if (param2 == MenuCancel_ExitBack)
			{
				char name[128];
				kv_menus[param1].GoBack();
				kv_menus[param1].GetSectionName(name, sizeof(name));
				kv_menus[param1].GoBack();
				ShowMenu(param1, name);
				delete menu;
			}
		}
		case MenuAction_DisplayItem:
		{
			char info[128];
			menu.GetItem(param2, info, sizeof(info));
			
			char code[256];
			
			if(TranslationPhraseExists(info))
			{
				char display[128];
				Format(display, sizeof(display), "%T", info, param1);
				
				FormatEx(code, sizeof(code), "\"%s\" in ::SISpawner.Settings", info);
				if(GetVScriptOutput(code))
				{
					FormatEx(code, sizeof(code), "::SISpawner.Settings.%s", info);
					Format(display, sizeof(display), "%s%T", display, "value_display", param1, GetVScriptOutput(code));
				}
				
				return RedrawMenuItem(display);
			}
			else
			{
				FormatEx(code, sizeof(code), "\"%s\" in ::SISpawner.Settings", info);
				if(GetVScriptOutput(code))
				{
					FormatEx(code, sizeof(code), "::SISpawner.Settings.%s", info);
					Format(info, sizeof(info), "%s%T", info, "value_display", param1, GetVScriptOutput(code));
					
					return RedrawMenuItem(info);
				}
			}
		}
		case MenuAction_End:
		{
			if(param1 != MenuEnd_Selected)
			{
				for(int i = 1; i <= MaxClients; i++)
				{
					if(MenuUsing[i] == menu)
					{
						MenuUsing[i] = null;
						
						if(IsValidHandle(kv_menus[i]))
							delete kv_menus[i];
						kv_menus[i] = null;
						
						break;
					}
				}
				
				if(IsValidHandle(menu))
					delete menu;
			}
		}
	}
	
	return 0;
}