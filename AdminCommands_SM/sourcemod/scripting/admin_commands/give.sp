/*
 * SourceMod Admin Commands Plugin
 * Provides Give functionality
*/

bool PerformGiveItem(int client, int target, char[] item, bool rename = false)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" gave \"%L\" %s", client, target, item);
	
	int weapon = GivePlayerItem(target, item);
	
	if(weapon == -1)
	{
		if(client)
			PrintToChat(client, "[SM] %t", "Invalid weapon name", item);
		else
			PrintToServer("[SM] %t", "Invalid weapon name", item);
		return false;
	}
	
	if(rename)
	{
		GetEntityClassname(weapon, item, 64);
		
		if(strcmp(item, "weapon_melee") == 0)
		{
			GetEntPropString(weapon, Prop_Data, "m_strMapSetScriptName", item, 64);
			
			if(strlen(item) <= 1)
				strcopy(item, 64, "weapon_melee");
		}
	}
	
	return true;
}

void PerformGiveAmmo(int client, int target)
{
	if(!target)
		return;
		
	LogAction(client, target, "\"%L\" gave \"%L\" ammo", client, target);
	
	GivePlayerItem(target, "ammo");
}

void PerformGiveHealth(int client, int target)
{
	if(!target)
		return;
		
	LogAction(client, target, "\"%L\" gave \"%L\" health", client, target);
	
	GivePlayerItem(target, "health");
}

void DisplayGiveMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Give, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Give player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice self");
	menu.AddItem(CHOICE2, "Choice survivors");
	menu.AddItem(CHOICE3, "Choice survivor bots");
	
	int id;
	char name[64], userid[12];
	
	for (int i = 1; i <= MaxClients; i++)
	{
		if (IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR && IsPlayerAlive(i))
		{
			id = GetClientUserId(i);
			FormatEx(name, sizeof(name), "%N (%d)", i, id);
			FormatEx(userid, sizeof(userid), "%d", id);
			
			menu.AddItem(userid, name);
		}
	}
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayGiveMenu_0(int client)
{
	Menu menu = new Menu(MenuHandler_Give_0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Give player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice give primary");
	menu.AddItem(CHOICE2, "Choice give secondary");
	menu.AddItem(CHOICE3, "Choice give grenade");
	menu.AddItem(CHOICE4, "Choice give backpack item");
	menu.AddItem(CHOICE5, "Choice give temp health item");
	menu.AddItem(CHOICE6, "Choice give carried item");
	menu.AddItem(CHOICE7, "Choice give health");
	menu.AddItem(CHOICE8, "Choice give ammo");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayGiveMenu_1(int client)
{
	Menu menu = new Menu(MenuHandler_Give_1, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Give player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_smg");
	menu.AddItem(CHOICE2, "weapon_smg_silenced");
	menu.AddItem(CHOICE3, "weapon_smg_mp5");
	menu.AddItem(CHOICE4, "weapon_shotgun_chrome");
	menu.AddItem(CHOICE5, "weapon_pumpshotgun");
	menu.AddItem(CHOICE6, "weapon_shotgun_spas");
	menu.AddItem(CHOICE7, "weapon_autoshotgun");
	menu.AddItem(CHOICE8, "weapon_rifle");
	menu.AddItem(CHOICE9, "weapon_rifle_ak47");
	menu.AddItem(CHOICE10, "weapon_rifle_desert");
	menu.AddItem(CHOICE11, "weapon_rifle_sg552");
	menu.AddItem(CHOICE12, "weapon_hunting_rifle");
	menu.AddItem(CHOICE13, "weapon_sniper_military");
	menu.AddItem(CHOICE14, "weapon_sniper_scout");
	menu.AddItem(CHOICE15, "weapon_sniper_awp");
	menu.AddItem(CHOICE16, "weapon_grenade_launcher");
	menu.AddItem(CHOICE17, "weapon_rifle_m60");
	
	menu.Display(client, MENU_TIME_FOREVER);
}


void DisplayGiveMenu_2(int client)
{
	Menu menu = new Menu(MenuHandler_Give_2, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Give player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_pistol");
	menu.AddItem(CHOICE2, "weapon_pistol_magnum");
	menu.AddItem(CHOICE3, "weapon_chainsaw");
	menu.AddItem(CHOICE4, "baseball_bat");
	menu.AddItem(CHOICE5, "cricket_bat");
	menu.AddItem(CHOICE6, "crowbar");
	menu.AddItem(CHOICE7, "electric_guitar");
	menu.AddItem(CHOICE8, "fireaxe");
	menu.AddItem(CHOICE9, "frying_pan");
	menu.AddItem(CHOICE10, "golfclub");
	menu.AddItem(CHOICE11, "katana");
	menu.AddItem(CHOICE12, "knife");
	menu.AddItem(CHOICE13, "machete");
	menu.AddItem(CHOICE14, "pitchfork");
	menu.AddItem(CHOICE15, "shovel");
	menu.AddItem(CHOICE16, "tonfa");
	menu.AddItem(CHOICE17, "riotshield");
	menu.AddItem(CHOICE18, "didgeridoo");
	menu.AddItem(CHOICE19, "weapon_morgenstern");
	menu.AddItem(CHOICE20, "weapon_shadowhand");
	menu.AddItem(CHOICE21, "weapon_sof");
	menu.AddItem(CHOICE22, "weapon_chalice");
	menu.AddItem(CHOICE23, "custom_adidasskor");
	menu.AddItem(CHOICE24, "custom_pickaxe");
	menu.AddItem(CHOICE25, "custom_goodiebag");
	menu.AddItem(CHOICE26, "custom_banger");
	menu.AddItem(CHOICE27, "custom_flaregun");
	menu.AddItem(CHOICE28, "guitarra");
	menu.AddItem(CHOICE29, "basto");
	menu.AddItem(CHOICE30, "skateboard");
	menu.AddItem(CHOICE31, "tramontina");
	menu.AddItem(CHOICE32, "llave_de_paso");
	menu.AddItem(CHOICE33, "bajo");
	menu.AddItem(CHOICE34, "bordeadora");
	menu.AddItem(CHOICE35, "copa_hunter");
	menu.AddItem(CHOICE36, "platillo");
	menu.AddItem(CHOICE37, "sable_sanma");
	menu.AddItem(CHOICE38, "bow");
	menu.AddItem(CHOICE39, "flamethrower");
	menu.AddItem(CHOICE40, "m72law");
	menu.AddItem(CHOICE41, "sentry");
	menu.AddItem(CHOICE42, "syringe_gun");
	menu.AddItem(CHOICE43, "khopesh");
	menu.AddItem(CHOICE44, "spear");
	menu.AddItem(CHOICE45, "keycard");
	menu.AddItem(CHOICE46, "kopis");
	menu.AddItem(CHOICE47, "torch");
	menu.AddItem(CHOICE48, "snow_shovel");
	
	menu.Display(client, MENU_TIME_FOREVER);
}
void DisplayGiveMenu_3(int client)
{
	Menu menu = new Menu(MenuHandler_Give_3, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Give player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_molotov");
	menu.AddItem(CHOICE2, "weapon_pipe_bomb");
	menu.AddItem(CHOICE3, "weapon_vomitjar");
	
	menu.Display(client, MENU_TIME_FOREVER);
}
void DisplayGiveMenu_4(int client)
{
	Menu menu = new Menu(MenuHandler_Give_4, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Give player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_first_aid_kit");
	menu.AddItem(CHOICE2, "weapon_defibrillator");
	menu.AddItem(CHOICE3, "weapon_upgradepack_explosive");
	menu.AddItem(CHOICE4, "weapon_upgradepack_incendiary");
	
	menu.Display(client, MENU_TIME_FOREVER);
}
void DisplayGiveMenu_5(int client)
{
	Menu menu = new Menu(MenuHandler_Give_5, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Give player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_pain_pills");
	menu.AddItem(CHOICE2, "weapon_adrenaline");
	
	menu.Display(client, MENU_TIME_FOREVER);
}
void DisplayGiveMenu_6(int client)
{
	Menu menu = new Menu(MenuHandler_Give_6, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Give player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "weapon_gascan");
	menu.AddItem(CHOICE2, "weapon_fireworkcrate");
	menu.AddItem(CHOICE3, "weapon_propanetank");
	menu.AddItem(CHOICE4, "weapon_oxygentank");
	menu.AddItem(CHOICE5, "weapon_gnome");
	menu.AddItem(CHOICE6, "weapon_cola_bottles");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Give(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Give player", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayGiveMenu(param);
	}
}

public int MenuHandler_Give(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			hTopMenu.Display(param1, TopMenuPosition_LastCategory);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			g_iTargetSelect[param1] = TARGET_SELF;
		else if (StrEqual(info, CHOICE2))
			g_iTargetSelect[param1] = TARGET_SURVIVORS;
		else if (StrEqual(info, CHOICE3))
			g_iTargetSelect[param1] = TARGET_SURVIVORBOTS;
		else
		{
			int userid, target;
			
			userid = StringToInt(info);
				
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
				DisplayGiveMenu(param1);
				return 0;
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
				DisplayGiveMenu(param1);
				return 0;
			}
			
			g_iTargetWho[param1] = target;
			g_iTargetSelect[param1] = TARGET_CLIENT;
		}
		
		DisplayGiveMenu_0(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice self", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice survivors", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice survivor bots", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Give_0(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayGiveMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
		{
			DisplayGiveMenu_1(param1);
			delete menu;
		}
		else if (StrEqual(info, CHOICE2))
		{
			DisplayGiveMenu_2(param1);
			delete menu;
		}
		else if (StrEqual(info, CHOICE3))
		{
			DisplayGiveMenu_3(param1);
			delete menu;
		}
		else if (StrEqual(info, CHOICE4))
		{
			DisplayGiveMenu_4(param1);
			delete menu;
		}
		else if (StrEqual(info, CHOICE5))
		{
			DisplayGiveMenu_5(param1);
			delete menu;
		}
		else if (StrEqual(info, CHOICE6))
		{
			DisplayGiveMenu_6(param1);
			delete menu;
		}
		else if (StrEqual(info, CHOICE7))
		{
			int target = 0;
		
			if(g_iTargetSelect[param1] == TARGET_CLIENT)
			{
				target = g_iTargetWho[param1];
				if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
				{
					PrintToChat(param1, "[SM] %t", "Player no longer available");
					DisplayGiveMenu(param1);
					delete menu;
					return 0;
				}
			}
			
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "health");
			DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
		}
		else if (StrEqual(info, CHOICE8))
		{
			int target = 0;
		
			if(g_iTargetSelect[param1] == TARGET_CLIENT)
			{
				target = g_iTargetWho[param1];
				if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
				{
					PrintToChat(param1, "[SM] %t", "Player no longer available");
					DisplayGiveMenu(param1);
					delete menu;
					return 0;
				}
			}
			
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "ammo");
			DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
		}
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice give primary", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice give secondary", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice give grenade", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice give backpack item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice give temp health item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice give carried item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "Choice give health", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "Choice give ammo", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Give_1(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayGiveMenu_0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		char name[MAX_NAME_LENGTH];
		GetClientName(param1, name, sizeof(name));
		
		int target = 0;
		
		if(g_iTargetSelect[param1] == TARGET_CLIENT)
		{
			target = g_iTargetWho[param1];
			if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
				DisplayGiveMenu(param1);
				delete menu;
				return 0;
			}
		}
		
		if (StrEqual(info, CHOICE1))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_smg");
		else if (StrEqual(info, CHOICE2))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_smg_silenced");
		else if (StrEqual(info, CHOICE3))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_smg_mp5");
		else if (StrEqual(info, CHOICE4))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_shotgun_chrome");
		else if (StrEqual(info, CHOICE5))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_pumpshotgun");
		else if (StrEqual(info, CHOICE6))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_shotgun_spas");
		else if (StrEqual(info, CHOICE7))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_autoshotgun");
		else if (StrEqual(info, CHOICE8))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_rifle");
		else if (StrEqual(info, CHOICE9))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_rifle_ak47");
		else if (StrEqual(info, CHOICE10))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_rifle_desert");
		else if (StrEqual(info, CHOICE11))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_rifle_sg552");
		else if (StrEqual(info, CHOICE12))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_hunting_rifle");
		else if (StrEqual(info, CHOICE13))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_sniper_military");
		else if (StrEqual(info, CHOICE14))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_sniper_scout");
		else if (StrEqual(info, CHOICE15))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_sniper_awp");
		else if (StrEqual(info, CHOICE16))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_grenade_launcher");
		else if (StrEqual(info, CHOICE17))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_rifle_m60");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_smg", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_smg_silenced", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_smg_mp5", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "weapon_shotgun_chrome", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "weapon_pumpshotgun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "weapon_shotgun_spas", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "weapon_autoshotgun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle_ak47", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle_desert", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE11))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle_sg552", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE12))
		{
			Format(display, sizeof(display), "%T", "weapon_hunting_rifle", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE13))
		{
			Format(display, sizeof(display), "%T", "weapon_sniper_military", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE14))
		{
			Format(display, sizeof(display), "%T", "weapon_sniper_scout", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE15))
		{
			Format(display, sizeof(display), "%T", "weapon_sniper_awp", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE16))
		{
			Format(display, sizeof(display), "%T", "weapon_grenade_launcher", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE17))
		{
			Format(display, sizeof(display), "%T", "weapon_rifle_m60", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Give_2(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayGiveMenu_0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		char name[MAX_NAME_LENGTH];
		GetClientName(param1, name, sizeof(name));
		
		int target = 0;
		
		if(g_iTargetSelect[param1] == TARGET_CLIENT)
		{
			target = g_iTargetWho[param1];
			if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
				DisplayGiveMenu(param1);
				delete menu;
				return 0;
			}
		}
		
		char weapon[32] = "";
		
		if (StrEqual(info, CHOICE1))
			strcopy(weapon, 32, "weapon_pistol");
		else if (StrEqual(info, CHOICE2))
			strcopy(weapon, 32, "weapon_pistol_magnum");
		else if (StrEqual(info, CHOICE3))
			strcopy(weapon, 32, "weapon_chainsaw");
		else if (StrEqual(info, CHOICE4))
			strcopy(weapon, 32, "baseball_bat");
		else if (StrEqual(info, CHOICE5))
			strcopy(weapon, 32, "cricket_bat");
		else if (StrEqual(info, CHOICE6))
			strcopy(weapon, 32, "crowbar");
		else if (StrEqual(info, CHOICE7))
			strcopy(weapon, 32, "electric_guitar");
		else if (StrEqual(info, CHOICE8))
			strcopy(weapon, 32, "fireaxe");
		else if (StrEqual(info, CHOICE9))
			strcopy(weapon, 32, "frying_pan");
		else if (StrEqual(info, CHOICE10))
			strcopy(weapon, 32, "golfclub");
		else if (StrEqual(info, CHOICE11))
			strcopy(weapon, 32, "katana");
		else if (StrEqual(info, CHOICE12))
			strcopy(weapon, 32, "knife");
		else if (StrEqual(info, CHOICE13))
			strcopy(weapon, 32, "machete");
		else if (StrEqual(info, CHOICE14))
			strcopy(weapon, 32, "pitchfork");
		else if (StrEqual(info, CHOICE15))
			strcopy(weapon, 32, "shovel");
		else if (StrEqual(info, CHOICE16))
			strcopy(weapon, 32, "tonfa");
		else if (StrEqual(info, CHOICE17))
			strcopy(weapon, 32, "riotshield");
		else if (StrEqual(info, CHOICE18))
			strcopy(weapon, 32, "didgeridoo");
		else if (StrEqual(info, CHOICE19))
			strcopy(weapon, 32, "weapon_morgenstern");
		else if (StrEqual(info, CHOICE20))
			strcopy(weapon, 32, "weapon_shadowhand");
		else if (StrEqual(info, CHOICE21))
			strcopy(weapon, 32, "weapon_sof");
		else if (StrEqual(info, CHOICE22))
			strcopy(weapon, 32, "weapon_chalice");
		else if (StrEqual(info, CHOICE23))
			strcopy(weapon, 32, "custom_adidasskor");
		else if (StrEqual(info, CHOICE24))
			strcopy(weapon, 32, "custom_pickaxe");
		else if (StrEqual(info, CHOICE25))
			strcopy(weapon, 32, "custom_goodiebag");
		else if (StrEqual(info, CHOICE26))
			strcopy(weapon, 32, "custom_banger");
		else if (StrEqual(info, CHOICE27))
			strcopy(weapon, 32, "custom_flaregun");
		else if (StrEqual(info, CHOICE28))
			strcopy(weapon, 32, "guitarra");
		else if (StrEqual(info, CHOICE29))
			strcopy(weapon, 32, "basto");
		else if (StrEqual(info, CHOICE30))
			strcopy(weapon, 32, "skateboard");
		else if (StrEqual(info, CHOICE31))
			strcopy(weapon, 32, "tramontina");
		else if (StrEqual(info, CHOICE32))
			strcopy(weapon, 32, "llave_de_paso");
		else if (StrEqual(info, CHOICE33))
			strcopy(weapon, 32, "bajo");
		else if (StrEqual(info, CHOICE34))
			strcopy(weapon, 32, "bordeadora");
		else if (StrEqual(info, CHOICE35))
			strcopy(weapon, 32, "copa_hunter");
		else if (StrEqual(info, CHOICE36))
			strcopy(weapon, 32, "platillo");
		else if (StrEqual(info, CHOICE37))
			strcopy(weapon, 32, "sable_sanma");
		else if (StrEqual(info, CHOICE38))
			strcopy(weapon, 32, "bow");
		else if (StrEqual(info, CHOICE39))
			strcopy(weapon, 32, "flamethrower");
		else if (StrEqual(info, CHOICE40))
			strcopy(weapon, 32, "m72law");
		else if (StrEqual(info, CHOICE41))
			strcopy(weapon, 32, "sentry");
		else if (StrEqual(info, CHOICE42))
			strcopy(weapon, 32, "syringe_gun");
		else if (StrEqual(info, CHOICE43))
			strcopy(weapon, 32, "khopesh");
		else if (StrEqual(info, CHOICE44))
			strcopy(weapon, 32, "spear");
		else if (StrEqual(info, CHOICE45))
			strcopy(weapon, 32, "keycard");
		else if (StrEqual(info, CHOICE46))
			strcopy(weapon, 32, "kopis");
		else if (StrEqual(info, CHOICE47))
			strcopy(weapon, 32, "torch");
		else if (StrEqual(info, CHOICE48))
			strcopy(weapon, 32, "snow_shovel");
		
		if(strlen(weapon) > 0)
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, weapon);
		
		/*
		//This sometimes doesn’t run, and the cause is unknown.
		if (StrEqual(info, CHOICE1))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_pistol");
		else if (StrEqual(info, CHOICE2))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_pistol_magnum");
		else if (StrEqual(info, CHOICE3))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_chainsaw");
		else if (StrEqual(info, CHOICE4))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "baseball_bat");
		else if (StrEqual(info, CHOICE5))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "cricket_bat");
		else if (StrEqual(info, CHOICE6))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "crowbar");
		else if (StrEqual(info, CHOICE7))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "electric_guitar");
		else if (StrEqual(info, CHOICE8))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "fireaxe");
		else if (StrEqual(info, CHOICE9))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "frying_pan");
		else if (StrEqual(info, CHOICE10))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "golfclub");
		else if (StrEqual(info, CHOICE11))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "katana");
		else if (StrEqual(info, CHOICE12))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "knife");
		else if (StrEqual(info, CHOICE13))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "machete");
		else if (StrEqual(info, CHOICE14))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "pitchfork");
		else if (StrEqual(info, CHOICE15))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "shovel");
		else if (StrEqual(info, CHOICE16))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "tonfa");
		else if (StrEqual(info, CHOICE17))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "riotshield");
		else if (StrEqual(info, CHOICE18))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "didgeridoo");
		else if (StrEqual(info, CHOICE19))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_morgenstern");
		else if (StrEqual(info, CHOICE20))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_shadowhand");
		else if (StrEqual(info, CHOICE21))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_sof");
		else if (StrEqual(info, CHOICE22))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_chalice");
		else if (StrEqual(info, CHOICE23))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "custom_adidasskor");
		else if (StrEqual(info, CHOICE24))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "custom_pickaxe");
		else if (StrEqual(info, CHOICE25))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "custom_goodiebag");
		else if (StrEqual(info, CHOICE26))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "custom_banger");
		else if (StrEqual(info, CHOICE27))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "custom_flaregun");
		else if (StrEqual(info, CHOICE28))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "guitarra");
		else if (StrEqual(info, CHOICE29))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "basto");
		else if (StrEqual(info, CHOICE30))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "skateboard");
		else if (StrEqual(info, CHOICE31))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "tramontina");
		else if (StrEqual(info, CHOICE32))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "llave_de_paso");
		else if (StrEqual(info, CHOICE33))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "bajo");
		else if (StrEqual(info, CHOICE34))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "bordeadora");
		else if (StrEqual(info, CHOICE35))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "copa_hunter");
		else if (StrEqual(info, CHOICE36))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "platillo");
		else if (StrEqual(info, CHOICE37))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "sable_sanma");
		else if (StrEqual(info, CHOICE38))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "bow");
		else if (StrEqual(info, CHOICE39))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "flamethrower");
		else if (StrEqual(info, CHOICE40))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "m72law");
		else if (StrEqual(info, CHOICE41))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "sentry");
		else if (StrEqual(info, CHOICE42))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "syringe_gun");
		else if (StrEqual(info, CHOICE43))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "khopesh");
		else if (StrEqual(info, CHOICE44))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "spear");
		else if (StrEqual(info, CHOICE45))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "keycard");
		else if (StrEqual(info, CHOICE46))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "kopis");
		else if (StrEqual(info, CHOICE47))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "torch");
		else if (StrEqual(info, CHOICE48))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "snow_shovel");
		*/
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_pistol", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_pistol_magnum", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_chainsaw", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "baseball_bat", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "cricket_bat", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "crowbar", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "electric_guitar", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "fireaxe", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "frying_pan", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "golfclub", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE11))
		{
			Format(display, sizeof(display), "%T", "katana", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE12))
		{
			Format(display, sizeof(display), "%T", "knife", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE13))
		{
			Format(display, sizeof(display), "%T", "machete", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE14))
		{
			Format(display, sizeof(display), "%T", "pitchfork", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE15))
		{
			Format(display, sizeof(display), "%T", "shovel", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE16))
		{
			Format(display, sizeof(display), "%T", "tonfa", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE17))
		{
			Format(display, sizeof(display), "%T", "riotshield", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE18))
		{
			Format(display, sizeof(display), "%T", "didgeridoo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE19))
		{
			Format(display, sizeof(display), "%T", "weapon_morgenstern", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE20))
		{
			Format(display, sizeof(display), "%T", "weapon_shadowhand", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE21))
		{
			Format(display, sizeof(display), "%T", "weapon_sof", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE22))
		{
			Format(display, sizeof(display), "%T", "weapon_chalice", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE23))
		{
			Format(display, sizeof(display), "%T", "custom_adidasskor", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE24))
		{
			Format(display, sizeof(display), "%T", "custom_pickaxe", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE25))
		{
			Format(display, sizeof(display), "%T", "custom_goodiebag", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE26))
		{
			Format(display, sizeof(display), "%T", "custom_banger", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE27))
		{
			Format(display, sizeof(display), "%T", "custom_flaregun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE28))
		{
			Format(display, sizeof(display), "%T", "guitarra", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE29))
		{
			Format(display, sizeof(display), "%T", "basto", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE30))
		{
			Format(display, sizeof(display), "%T", "skateboard", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE31))
		{
			Format(display, sizeof(display), "%T", "tramontina", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE32))
		{
			Format(display, sizeof(display), "%T", "llave_de_paso", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE33))
		{
			Format(display, sizeof(display), "%T", "bajo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE34))
		{
			Format(display, sizeof(display), "%T", "bordeadora", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE35))
		{
			Format(display, sizeof(display), "%T", "copa_hunter", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE36))
		{
			Format(display, sizeof(display), "%T", "platillo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE37))
		{
			Format(display, sizeof(display), "%T", "sable_sanma", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE38))
		{
			Format(display, sizeof(display), "%T", "bow", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE39))
		{
			Format(display, sizeof(display), "%T", "flamethrower", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE40))
		{
			Format(display, sizeof(display), "%T", "m72law", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE41))
		{
			Format(display, sizeof(display), "%T", "sentry", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE42))
		{
			Format(display, sizeof(display), "%T", "syringe_gun", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE43))
		{
			Format(display, sizeof(display), "%T", "khopesh", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE44))
		{
			Format(display, sizeof(display), "%T", "spear", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE45))
		{
			Format(display, sizeof(display), "%T", "keycard", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE46))
		{
			Format(display, sizeof(display), "%T", "kopis", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE47))
		{
			Format(display, sizeof(display), "%T", "torch", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE48))
		{
			Format(display, sizeof(display), "%T", "snow_shovel", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Give_3(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayGiveMenu_0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		char name[MAX_NAME_LENGTH];
		GetClientName(param1, name, sizeof(name));
		
		int target = 0;
		
		if(g_iTargetSelect[param1] == TARGET_CLIENT)
		{
			target = g_iTargetWho[param1];
			if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
				DisplayGiveMenu(param1);
				delete menu;
				return 0;
			}
		}
		
		if (StrEqual(info, CHOICE1))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_molotov");
		else if (StrEqual(info, CHOICE2))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_pipe_bomb");
		else if (StrEqual(info, CHOICE3))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_vomitjar");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_molotov", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_pipe_bomb", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_vomitjar", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Give_4(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayGiveMenu_0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		char name[MAX_NAME_LENGTH];
		GetClientName(param1, name, sizeof(name));
		
		int target = 0;
		
		if(g_iTargetSelect[param1] == TARGET_CLIENT)
		{
			target = g_iTargetWho[param1];
			if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
				DisplayGiveMenu(param1);
				delete menu;
				return 0;
			}
		}
		
		if (StrEqual(info, CHOICE1))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_first_aid_kit");
		else if (StrEqual(info, CHOICE2))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_defibrillator");
		else if (StrEqual(info, CHOICE3))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_upgradepack_explosive");
		else if (StrEqual(info, CHOICE4))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_upgradepack_incendiary");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_first_aid_kit", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_defibrillator", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_upgradepack_explosive", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "weapon_upgradepack_incendiary", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Give_5(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayGiveMenu_0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		char name[MAX_NAME_LENGTH];
		GetClientName(param1, name, sizeof(name));
		
		int target = 0;
		
		if(g_iTargetSelect[param1] == TARGET_CLIENT)
		{
			target = g_iTargetWho[param1];
			if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
				DisplayGiveMenu(param1);
				delete menu;
				return 0;
			}
		}
		
		if (StrEqual(info, CHOICE1))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_pain_pills");
		else if (StrEqual(info, CHOICE2))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_adrenaline");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_pain_pills", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_adrenaline", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Give_6(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayGiveMenu_0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		char name[MAX_NAME_LENGTH];
		GetClientName(param1, name, sizeof(name));
		
		int target = 0;
		
		if(g_iTargetSelect[param1] == TARGET_CLIENT)
		{
			target = g_iTargetWho[param1];
			if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
				DisplayGiveMenu(param1);
				delete menu;
				return 0;
			}
		}
		
		if (StrEqual(info, CHOICE1))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_gascan");
		else if (StrEqual(info, CHOICE2))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_fireworkcrate");
		else if (StrEqual(info, CHOICE3))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_propanetank");
		else if (StrEqual(info, CHOICE4))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_oxygentank");
		else if (StrEqual(info, CHOICE5))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_gnome");
		else if (StrEqual(info, CHOICE6))
			Give(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "weapon_cola_bottles");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "weapon_gascan", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "weapon_fireworkcrate", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "weapon_propanetank", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "weapon_oxygentank", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "weapon_gnome", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "weapon_cola_bottles", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Give(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayGiveMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_give <#userid|name|item> [item name]");
		}
		return Plugin_Handled;
	}
	else if(args == 1)	
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < MAX_TARGET_LENGTH; i++)
			arg[i] = CharToLower(arg[i]);
			
		Give(client, args, arg, 0);
	}
	else 
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		for (int i = 0; i < MAX_TARGET_LENGTH; i++)
			arg2[i] = CharToLower(arg2[i]);
		
		Give(client, args, arg, 0, arg2);
	}
	
	return Plugin_Handled;
}

void Give(int client, int args, char[] arg, int target, char[] arg2 = "")
{
	if (args == 1)
	{
		if(!client)
		{
			ReplyToCommand(client, "[SM] Usage: sm_give <#userid|name|item> [item name]");
			return;
		}
		
		if(!IsPlayerAlive(client))
		{
			PrintToChat(client, "[SM] %t", "Target must be alive");
			return;
		}
		
		if(strcmp(arg, "health") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			PerformGiveHealth(client, client);
			ShowActivity2(client, "[SM] ", "%t", "Gave health", "_s", name);
		}
		else if (strcmp(arg, "ammo") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			ShowActivity2(client, "[SM] ", "%t", "Gave ammo", "_s", name);
			PerformGiveAmmo(client, client);
		}
		else if(PerformGiveItem(client, client, arg, true))
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			if(TranslationPhraseExists(arg))
				ShowActivity2(client, "[SM] ", "%t", "Gave item", "_s", name, arg);
			else
				ShowActivity2(client, "[SM] ", "%t", "Gave item", "_s", name, "_s", arg);
		}
	}
	else
	{
		char target_name[MAX_TARGET_LENGTH];
		int target_list[MAXPLAYERS], target_count;
		bool tn_is_ml;
		
		if(target)
		{
			GetClientName(target, target_name, sizeof(target_name));
			target_list[0] = target;
			target_count = 1;
			tn_is_ml = false;
		}
		else
		{
			if ((target_count = ProcessTargetString(
					arg,
					client,
					target_list,
					MAXPLAYERS,
					COMMAND_FILTER_ALIVE,
					target_name,
					sizeof(target_name),
					tn_is_ml)) <= 0)
			{
				ReplyToTargetError(client, target_count);
				return;
			}
		}
		
		if(strcmp(arg2, "health") == 0)
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					PerformGiveHealth(client, target_list[i]);
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
			else
			{
				if (tn_is_ml)
				{
					ShowActivity2(client, "[SM] ", "%t", "Gave health", target_name);
				}
				else
				{
					if(GetClientTeam(target_list[0]) == L4D_TEAM_SURVIVOR)
						ShowActivity2(client, "[SM] ", "%t", "Gave health", "_s", target_name);
				}
			}
		}
		else if (strcmp(arg2, "ammo") == 0)
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					PerformGiveAmmo(client, target_list[i]);
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
			else
			{
				if (tn_is_ml)
				{
					ShowActivity2(client, "[SM] ", "%t", "Gave ammo", target_name);
				}
				else
				{
					if(GetClientTeam(target_list[0]) == L4D_TEAM_SURVIVOR)
						ShowActivity2(client, "[SM] ", "%t", "Gave ammo", "_s", target_name);
				}
			}
		}
		else 
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					if(!PerformGiveItem(client, target_list[i], arg2, true))
						return;
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
			else
			{
				if (tn_is_ml)
				{
					ShowActivity2(client, "[SM] ", "%t", "Gave item", target_name, arg2);
				}
				else
				{
					ShowActivity2(client, "[SM] ", "%t", "Gave item", "_s", target_name, arg2);
				}
			}
		}
	}
}