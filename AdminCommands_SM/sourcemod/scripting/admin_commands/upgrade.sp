/*
 * SourceMod Admin Commands Plugin
 * Provides Upgrade functionality
*/

int UpgradeType[MAXPLAYERS+1] = {0};

void PerformUpgradeAdd(int client, int target, int weapon, char[] upgrade_name, int upgrade)
{
	LogAction(client, -1, "\"%L\" gave %s to \"%L\"", client, upgrade_name, target);
	
	if(upgrade == 1)
	{
		int ammotype = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
		int ammo = GetEntProp(target, Prop_Send, "m_iAmmo", _, ammotype);
		int upgrade_ammo = GetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded");
		int clip1 = GetEntProp(weapon, Prop_Send, "m_iClip1");
		int maxclip1 = GetMaxClip1(weapon);
		ammo += clip1 - upgrade_ammo;
		
		SetEntProp(weapon, Prop_Send, "m_iClip1", maxclip1);
		SetEntProp(weapon, Prop_Send, "m_upgradeBitVec", (GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & (~2)) | 1);
		SetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded", maxclip1);
		SetEntProp(target, Prop_Send, "m_iAmmo", ammo, _, ammotype);
		
		PrecacheSound("player/orch_hit_csharp_short.wav");
		
		EmitSoundToClient(target, "player/orch_hit_csharp_short.wav");
	}
	else if(upgrade == 2)
	{
		int ammotype = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
		int ammo = GetEntProp(target, Prop_Send, "m_iAmmo", _, ammotype);
		int upgrade_ammo = GetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded");
		int clip1 = GetEntProp(weapon, Prop_Send, "m_iClip1");
		int maxclip1 = GetMaxClip1(weapon);
		ammo += clip1 - upgrade_ammo;
		SetEntProp(weapon, Prop_Send, "m_iClip1", maxclip1);
		SetEntProp(weapon, Prop_Send, "m_upgradeBitVec", (GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & (~1)) | 2);
		SetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded", maxclip1);
		SetEntProp(target, Prop_Send, "m_iAmmo", ammo, _, ammotype);

		PrecacheSound("player/orch_hit_csharp_short.wav");
		
		EmitSoundToClient(target, "player/orch_hit_csharp_short.wav");
	}
	else if(upgrade == 3)
	{
		SetEntProp(weapon, Prop_Send, "m_upgradeBitVec", GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") | 4);
		
		PrecacheSound("player/laser_on.wav");
		PrecacheSound("player/orch_hit_csharp_short.wav");
		
		EmitSoundToClient(target, "player/laser_on.wav");
		EmitSoundToClient(target, "player/orch_hit_csharp_short.wav");
	}
}

void PerformUpgradeRemove(int client, int target, int weapon, char[] upgrade_name, int upgrade)
{
	LogAction(client, -1, "\"%L\" removed %s from \"%L\"", client, upgrade_name, target);
	
	if(upgrade == 1)
	{
		int ammotype = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
		int ammo = GetEntProp(client, Prop_Send, "m_iAmmo", _, ammotype);
		int upgrade_ammo = GetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded");
		ammo -= upgrade_ammo;
		if (ammo < 0)
			ammo = 0;
		
		SetEntProp(weapon, Prop_Send, "m_upgradeBitVec", GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & (~1));
		SetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded", 0);
		SetEntProp(client, Prop_Send, "m_iAmmo", ammo, _, ammotype);
	}
	else if(upgrade == 2)
	{
		int ammotype = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
		int ammo = GetEntProp(client, Prop_Send, "m_iAmmo", _, ammotype);
		int upgrade_ammo = GetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded");
		ammo -= upgrade_ammo;
		if (ammo < 0)
			ammo = 0;
		
		SetEntProp(weapon, Prop_Send, "m_upgradeBitVec", GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & (~2));
		SetEntProp(weapon, Prop_Send, "m_nUpgradedPrimaryAmmoLoaded", 0);
		SetEntProp(client, Prop_Send, "m_iAmmo", ammo, _, ammotype);
	}
	else if(upgrade == 3)
	{
		SetEntProp(weapon, Prop_Send, "m_upgradeBitVec", GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & (~4));
	}
}

void DisplayUpgradeMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Upgrade, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Weapon upgrades", client);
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

void DisplayUpgradeMenu_0(int client)
{
	Menu menu = new Menu(MenuHandler_Upgrade_0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Weapon upgrades", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice give incendiary ammo");
	menu.AddItem(CHOICE2, "Choice give explosive ammo");
	menu.AddItem(CHOICE3, "Choice give laser sight");
	menu.AddItem(CHOICE4, "Choice remove incendiary ammo");
	menu.AddItem(CHOICE5, "Choice remove explosive ammo");
	menu.AddItem(CHOICE6, "Choice remove laser sight");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayUpgradeMenu_1(int client)
{
	Menu menu = new Menu(MenuHandler_Upgrade_1, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Weapon upgrades", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice primary slot");
	menu.AddItem(CHOICE2, "Choice secondary slot");
	menu.AddItem(CHOICE3, "Choice grenade slot");
	menu.AddItem(CHOICE4, "Choice backpack item slot");
	menu.AddItem(CHOICE5, "Choice temp health item slot");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Upgrade(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Weapon upgrades", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayUpgradeMenu(param);
	}
}

public int MenuHandler_Upgrade(Menu menu, MenuAction action, int param1, int param2)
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
				DisplayUpgradeMenu(param1);
				return 0;
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
				DisplayUpgradeMenu(param1);
				return 0;
			}
			
			g_iTargetWho[param1] = target;
			g_iTargetSelect[param1] = TARGET_CLIENT;
		}
		
		DisplayUpgradeMenu_0(param1);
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

public int MenuHandler_Upgrade_0(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayUpgradeMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
		{
			DisplayUpgradeMenu_1(param1);
			UpgradeType[param1] = 1;
		}
		else if (StrEqual(info, CHOICE2))
		{
			DisplayUpgradeMenu_1(param1);
			UpgradeType[param1] = 2;
		}
		else if (StrEqual(info, CHOICE3))
		{
			DisplayUpgradeMenu_1(param1);
			UpgradeType[param1] = 3;
		}
		else if (StrEqual(info, CHOICE4))
		{
			DisplayUpgradeMenu_1(param1);
			UpgradeType[param1] = 4;
		}
		else if (StrEqual(info, CHOICE5))
		{
			DisplayUpgradeMenu_1(param1);
			UpgradeType[param1] = 5;
		}
		else if (StrEqual(info, CHOICE6))
		{
			DisplayUpgradeMenu_1(param1);
			UpgradeType[param1] = 6;
		}
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice give incendiary ammo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice give explosive ammo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice give laser sight", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice remove incendiary ammo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice remove explosive ammo", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice remove laser sight", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Upgrade_1(Menu menu, MenuAction action, int param1, int param2)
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
			DisplayUpgradeMenu_0(param1);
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
				DisplayUpgradeMenu(param1);
				delete menu;
				return 0;
			}
		}
		
		char slot[8] = "";
		if (StrEqual(info, CHOICE1))
			strcopy(slot, sizeof(slot), "0");
		else if (StrEqual(info, CHOICE2))
			strcopy(slot, sizeof(slot), "1");
		else if (StrEqual(info, CHOICE3))
			strcopy(slot, sizeof(slot), "2");
		else if (StrEqual(info, CHOICE4))
			strcopy(slot, sizeof(slot), "3");
		else if (StrEqual(info, CHOICE5))
			strcopy(slot, sizeof(slot), "4");
		
		if (UpgradeType[param1] == 1)
			UpgradeAdd(param1, 3, g_sTargetFilter[g_iTargetSelect[param1]], target, "incendiary_ammo", slot);
		else if (UpgradeType[param1] == 2)
			UpgradeAdd(param1, 3, g_sTargetFilter[g_iTargetSelect[param1]], target, "explosive_ammo", slot);
		else if (UpgradeType[param1] == 3)
			UpgradeAdd(param1, 3, g_sTargetFilter[g_iTargetSelect[param1]], target, "laser_sight", slot);
		else if (UpgradeType[param1] == 4)
			UpgradeRemove(param1, 3, g_sTargetFilter[g_iTargetSelect[param1]], target, "incendiary_ammo", slot);
		else if (UpgradeType[param1] == 5)
			UpgradeRemove(param1, 3, g_sTargetFilter[g_iTargetSelect[param1]], target, "explosive_ammo", slot);
		else if (UpgradeType[param1] == 6)
			UpgradeRemove(param1, 3, g_sTargetFilter[g_iTargetSelect[param1]], target, "laser_sight", slot);
		else
		{
			DisplayUpgradeMenu_0(param1);
			delete menu;
			return 0;
		}
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice primary slot", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice secondary slot", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice grenade slot", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice backpack item slot", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice temp health item slot", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Upgrade_ShowMenu(int client, int args)
{
	if(client == 0)
	{
		PrintToServer("[SM] This command can only be used in-game.");
		return Plugin_Handled;
	}
	
	DisplayUpgradeMenu(client);
	
	return Plugin_Handled;
}

public Action Command_UpgradeAdd(int client, int args)
{
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_upgrade_add <#userid|name|upgrade> [upgrade|slot] [slot]");
		return Plugin_Handled;
	}
	else if(args == 1)	
	{
		char arg[32];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 32; i++)
			arg[i] = CharToLower(arg[i]);
			
		UpgradeAdd(client, args, arg);
	}
	else if(args == 2)
	{
		char arg[32];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 32; i++)
			arg[i] = CharToLower(arg[i]);
		
		char arg2[32];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		for (int i = 0; i < 32; i++)
			arg2[i] = CharToLower(arg2[i]);
		
		UpgradeAdd(client, args, arg, 0, arg2);
	}
	else
	{
		char arg[32];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 32; i++)
			arg[i] = CharToLower(arg[i]);
		
		char arg2[32];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		for (int i = 0; i < 32; i++)
			arg2[i] = CharToLower(arg2[i]);
		
		char arg3[8];
		GetCmdArg(3, arg3, sizeof(arg3));
		
		for (int i = 0; i < 8; i++)
			arg3[i] = CharToLower(arg3[i]);
		
		UpgradeAdd(client, args, arg, 0, arg2, arg3);
	}
	
	return Plugin_Handled;
}

public Action Command_UpgradeRemove(int client, int args)
{
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_upgrade_remove <#userid|name|upgrade> [upgrade|slot] [slot]");
		return Plugin_Handled;
	}
	else if(args == 1)	
	{
		char arg[32];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 32; i++)
			arg[i] = CharToLower(arg[i]);
			
		UpgradeRemove(client, args, arg);
	}
	else if(args == 2)
	{
		char arg[32];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 32; i++)
			arg[i] = CharToLower(arg[i]);
		
		char arg2[32];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		for (int i = 0; i < 32; i++)
			arg2[i] = CharToLower(arg2[i]);
		
		UpgradeRemove(client, args, arg, 0, arg2);
	}
	else
	{
		char arg[32];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < 32; i++)
			arg[i] = CharToLower(arg[i]);
		
		char arg2[32];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		for (int i = 0; i < 32; i++)
			arg2[i] = CharToLower(arg2[i]);
		
		char arg3[8];
		GetCmdArg(3, arg3, sizeof(arg3));
		
		for (int i = 0; i < 8; i++)
			arg3[i] = CharToLower(arg3[i]);
		
		UpgradeRemove(client, args, arg, 0, arg2, arg3);
	}
	
	return Plugin_Handled;
}

void UpgradeAdd(int client, int args, char[] arg, int target = 0, char[] arg2 = "", char[] arg3 = "")
{
	if (args == 1)
	{
		if(!client)
		{
			ReplyToCommand(client, "[SM] Usage: sm_upgrade_add <#userid|name|upgrade> [upgrade|slot] [slot]");
			return;
		}
		
		if(!IsPlayerAlive(client))
		{
			PrintToChat(client, "[SM] %t", "Target must be alive");
			return;
		}
		
		if(strcmp(arg, "incendiary_ammo") == 0 || strcmp(arg, "1") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, 0);
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeAdd(client, client, weapon, "incendiary_ammo", 1);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "incendiary_ammo");
			else
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "incendiary_ammo");
		}
		else if(strcmp(arg, "explosive_ammo") == 0 || strcmp(arg, "2") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, 0);
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeAdd(client, client, weapon, "explosive_ammo", 2);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "explosive_ammo");
			else
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "explosive_ammo");
		}
		else if(strcmp(arg, "laser_sight") == 0 || strcmp(arg, "3") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, 0);
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeAdd(client, client, weapon, "laser_sight", 3);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "laser_sight");
			else
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "laser_sight");
		}
	}
	else if(args == 2)
	{
		if(strcmp(arg, "incendiary_ammo") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, StringToInt(arg2));
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeAdd(client, client, weapon, "incendiary_ammo", 1);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "incendiary_ammo");
			else
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "incendiary_ammo");
		}
		else if(strcmp(arg, "explosive_ammo") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, StringToInt(arg2));
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeAdd(client, client, weapon, "explosive_ammo", 2);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "explosive_ammo");
			else
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "explosive_ammo");
		}
		else if(strcmp(arg, "laser_sight") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, StringToInt(arg2));
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeAdd(client, client, weapon, "laser_sight", 3);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "laser_sight");
			else
				ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "laser_sight");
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
			
			if(strcmp(arg2, "incendiary_ammo") == 0 || strcmp(arg2, "1") == 0)
			{
				int count = target_count;
				
				for (int i = 0; i < target_count; i++)
				{
					if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
					{
						int weapon = GetPlayerWeaponSlot(target_list[i], 0);
						if(weapon == -1)
							count--;
						else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
						{
							PerformUpgradeAdd(client, target_list[i], weapon, "incendiary_ammo", 1);
							
							char name[MAX_NAME_LENGTH];
							GetClientName(target_list[i], name, sizeof(name));
							
							char weaponname[64];
							GetEntityClassname(weapon, weaponname, 64);
							
							if(TranslationPhraseExists(weaponname))
								ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "incendiary_ammo");
							else
								ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "incendiary_ammo");
						}
						else
							count--;
					}
					else
						count--;
				}
				
				if(count == 0)
					ReplyToTargetError(client, COMMAND_TARGET_NONE);
			}
			else if(strcmp(arg2, "explosive_ammo") == 0 || strcmp(arg2, "2") == 0)
			{
				int count = target_count;
				
				for (int i = 0; i < target_count; i++)
				{
					if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
					{
						int weapon = GetPlayerWeaponSlot(target_list[i], 0);
						if(weapon == -1)
							count--;
						else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
						{
							PerformUpgradeAdd(client, target_list[i], weapon, "explosive_ammo", 2);
							
							char name[MAX_NAME_LENGTH];
							GetClientName(target_list[i], name, sizeof(name));
							
							char weaponname[64];
							GetEntityClassname(weapon, weaponname, 64);
							
							if(TranslationPhraseExists(weaponname))
								ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "explosive_ammo");
							else
								ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "explosive_ammo");
						}
						else
							count--;
					}
					else
						count--;
				}
				
				if(count == 0)
					ReplyToTargetError(client, COMMAND_TARGET_NONE);
			}
			else if(strcmp(arg2, "laser_sight") == 0 || strcmp(arg2, "3") == 0)
			{
				int count = target_count;
				
				for (int i = 0; i < target_count; i++)
				{
					if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
					{
						int weapon = GetPlayerWeaponSlot(target_list[i], 0);
						if(weapon == -1)
							count--;
						else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
						{
							PerformUpgradeAdd(client, target_list[i], weapon, "laser_sight", 3);
							
							char name[MAX_NAME_LENGTH];
							GetClientName(target_list[i], name, sizeof(name));
							
							char weaponname[64];
							GetEntityClassname(weapon, weaponname, 64);
							
							if(TranslationPhraseExists(weaponname))
								ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "laser_sight");
							else
								ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "laser_sight");
						}
						else
							count--;
					}
					else
						count--;
				}
				
				if(count == 0)
					ReplyToTargetError(client, COMMAND_TARGET_NONE);
			}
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
		
		if(strcmp(arg2, "incendiary_ammo") == 0 || strcmp(arg2, "1") == 0)
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					int weapon = GetPlayerWeaponSlot(target_list[i], StringToInt(arg3));
					if(weapon == -1)
						count--;
					else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
					{
						PerformUpgradeAdd(client, target_list[i], weapon, "incendiary_ammo", 1);
						
						char name[MAX_NAME_LENGTH];
						GetClientName(target_list[i], name, sizeof(name));
						
						char weaponname[64];
						GetEntityClassname(weapon, weaponname, 64);
						
						if(TranslationPhraseExists(weaponname))
							ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "incendiary_ammo");
						else
							ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "incendiary_ammo");
					}
					else
						count--;
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
		}
		else if(strcmp(arg2, "explosive_ammo") == 0 || strcmp(arg2, "2") == 0)
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					int weapon = GetPlayerWeaponSlot(target_list[i], StringToInt(arg3));
					if(weapon == -1)
						count--;
					else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
					{
						PerformUpgradeAdd(client, target_list[i], weapon, "explosive_ammo", 2);
						
						char name[MAX_NAME_LENGTH];
						GetClientName(target_list[i], name, sizeof(name));
						
						char weaponname[64];
						GetEntityClassname(weapon, weaponname, 64);
						
						if(TranslationPhraseExists(weaponname))
							ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "explosive_ammo");
						else
							ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "explosive_ammo");
					}
					else
						count--;
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
		}
		else if(strcmp(arg2, "laser_sight") == 0 || strcmp(arg2, "3") == 0)
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					int weapon = GetPlayerWeaponSlot(target_list[i], StringToInt(arg3));
					if(weapon == -1)
						count--;
					else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
					{
						PerformUpgradeAdd(client, target_list[i], weapon, "laser_sight", 3);
						
						char name[MAX_NAME_LENGTH];
						GetClientName(target_list[i], name, sizeof(name));
						
						char weaponname[64];
						GetEntityClassname(weapon, weaponname, 64);
						
						if(TranslationPhraseExists(weaponname))
							ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, weaponname, "laser_sight");
						else
							ShowActivity2(client, "[SM] ", "%t", "Gave upgrade", "_s", name, "_s", weaponname, "laser_sight");
					}
					else
						count--;
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
		}
	}
}

void UpgradeRemove(int client, int args, char[] arg, int target = 0, char[] arg2 = "", char[] arg3 = "")
{
	if (args == 1)
	{
		if(!client)
		{
			ReplyToCommand(client, "[SM] Usage: sm_upgrade_remove <#userid|name|upgrade> [upgrade|slot] [slot]");
			return;
		}
		
		if(!IsPlayerAlive(client))
		{
			PrintToChat(client, "[SM] %t", "Target must be alive");
			return;
		}
		
		if(strcmp(arg, "incendiary_ammo") == 0 || strcmp(arg, "1") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, 0);
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			if(!(GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 1))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeRemove(client, client, weapon, "incendiary_ammo", 1);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "incendiary_ammo");
			else
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "incendiary_ammo");
		}
		else if(strcmp(arg, "explosive_ammo") == 0 || strcmp(arg, "2") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, 0);
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			if(!(GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 2))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeRemove(client, client, weapon, "explosive_ammo", 2);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "explosive_ammo");
			else
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "explosive_ammo");
		}
		else if(strcmp(arg, "laser_sight") == 0 || strcmp(arg, "3") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, 0);
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			if(!(GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 4))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeRemove(client, client, weapon, "laser_sight", 3);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "laser_sight");
			else
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "laser_sight");
		}
	}
	else if(args == 2)
	{
		if(strcmp(arg, "incendiary_ammo") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, StringToInt(arg2));
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			if(!(GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 1))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeRemove(client, client, weapon, "incendiary_ammo", 1);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "incendiary_ammo");
			else
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "incendiary_ammo");
		}
		else if(strcmp(arg, "explosive_ammo") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, StringToInt(arg2));
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			if(!(GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 2))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeRemove(client, client, weapon, "explosive_ammo", 2);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "explosive_ammo");
			else
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "explosive_ammo");
		}
		else if(strcmp(arg, "laser_sight") == 0)
		{
			char name[MAX_NAME_LENGTH];
			GetClientName(client, name, sizeof(name));
			
			int weapon = GetPlayerWeaponSlot(client, StringToInt(arg2));
			if(weapon == -1)
				return;
			if(!HasEntProp(weapon, Prop_Send, "m_upgradeBitVec"))
				return;
			if(!(GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 4))
				return;
			
			char weaponname[64];
			GetEntityClassname(weapon, weaponname, 64);
			
			PerformUpgradeRemove(client, client, weapon, "laser_sight", 3);
			
			if(TranslationPhraseExists(weaponname))
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "laser_sight");
			else
				ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "laser_sight");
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
			
			if(strcmp(arg2, "incendiary_ammo") == 0 || strcmp(arg2, "1") == 0)
			{
				int count = target_count;
				
				for (int i = 0; i < target_count; i++)
				{
					if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
					{
						int weapon = GetPlayerWeaponSlot(target_list[i], 0);
						if(weapon == -1)
							count--;
						else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec") && GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 1)
						{
							PerformUpgradeRemove(client, target_list[i], weapon, "incendiary_ammo", 1);
							
							char name[MAX_NAME_LENGTH];
							GetClientName(target_list[i], name, sizeof(name));
							
							char weaponname[64];
							GetEntityClassname(weapon, weaponname, 64);
							
							if(TranslationPhraseExists(weaponname))
								ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "incendiary_ammo");
							else
								ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "incendiary_ammo");
						}
						else
							count--;
					}
					else
						count--;
				}
				
				if(count == 0)
					ReplyToTargetError(client, COMMAND_TARGET_NONE);
			}
			else if(strcmp(arg2, "explosive_ammo") == 0 || strcmp(arg2, "2") == 0)
			{
				int count = target_count;
				
				for (int i = 0; i < target_count; i++)
				{
					if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
					{
						int weapon = GetPlayerWeaponSlot(target_list[i], 0);
						if(weapon == -1)
							count--;
						else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec") && GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 2)
						{
							PerformUpgradeRemove(client, target_list[i], weapon, "explosive_ammo", 2);
							
							char name[MAX_NAME_LENGTH];
							GetClientName(target_list[i], name, sizeof(name));
							
							char weaponname[64];
							GetEntityClassname(weapon, weaponname, 64);
							
							if(TranslationPhraseExists(weaponname))
								ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "explosive_ammo");
							else
								ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "explosive_ammo");
						}
						else
							count--;
					}
					else
						count--;
				}
				
				if(count == 0)
					ReplyToTargetError(client, COMMAND_TARGET_NONE);
			}
			else if(strcmp(arg2, "laser_sight") == 0 || strcmp(arg2, "3") == 0)
			{
				int count = target_count;
				
				for (int i = 0; i < target_count; i++)
				{
					if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
					{
						int weapon = GetPlayerWeaponSlot(target_list[i], 0);
						if(weapon == -1)
							count--;
						else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec") && GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 4)
						{
							PerformUpgradeRemove(client, target_list[i], weapon, "laser_sight", 3);
							
							char name[MAX_NAME_LENGTH];
							GetClientName(target_list[i], name, sizeof(name));
							
							char weaponname[64];
							GetEntityClassname(weapon, weaponname, 64);
							
							if(TranslationPhraseExists(weaponname))
								ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "laser_sight");
							else
								ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "laser_sight");
						}
						else
							count--;
					}
					else
						count--;
				}
				
				if(count == 0)
					ReplyToTargetError(client, COMMAND_TARGET_NONE);
			}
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
		
		if(strcmp(arg2, "incendiary_ammo") == 0 || strcmp(arg2, "1") == 0)
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					int weapon = GetPlayerWeaponSlot(target_list[i], StringToInt(arg3));
					if(weapon == -1)
						count--;
					else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec") && GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 1)
					{
						PerformUpgradeRemove(client, target_list[i], weapon, "incendiary_ammo", 1);
						
						char name[MAX_NAME_LENGTH];
						GetClientName(target_list[i], name, sizeof(name));
						
						char weaponname[64];
						GetEntityClassname(weapon, weaponname, 64);
						
						if(TranslationPhraseExists(weaponname))
							ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "incendiary_ammo");
						else
							ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "incendiary_ammo");
					}
					else
						count--;
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
		}
		else if(strcmp(arg2, "explosive_ammo") == 0 || strcmp(arg2, "2") == 0)
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					int weapon = GetPlayerWeaponSlot(target_list[i], StringToInt(arg3));
					if(weapon == -1)
						count--;
					else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec") && GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 2)
					{
						PerformUpgradeRemove(client, target_list[i], weapon, "explosive_ammo", 2);
						
						char name[MAX_NAME_LENGTH];
						GetClientName(target_list[i], name, sizeof(name));
						
						char weaponname[64];
						GetEntityClassname(weapon, weaponname, 64);
						
						if(TranslationPhraseExists(weaponname))
							ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "explosive_ammo");
						else
							ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "explosive_ammo");
					}
					else
						count--;
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
		}
		else if(strcmp(arg2, "laser_sight") == 0 || strcmp(arg2, "3") == 0)
		{
			int count = target_count;
			
			for (int i = 0; i < target_count; i++)
			{
				if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
				{
					int weapon = GetPlayerWeaponSlot(target_list[i], StringToInt(arg3));
					if(weapon == -1)
						count--;
					else if(HasEntProp(weapon, Prop_Send, "m_upgradeBitVec") && GetEntProp(weapon, Prop_Send, "m_upgradeBitVec") & 4)
					{
						PerformUpgradeRemove(client, target_list[i], weapon, "laser_sight", 3);
						
						char name[MAX_NAME_LENGTH];
						GetClientName(target_list[i], name, sizeof(name));
						
						char weaponname[64];
						GetEntityClassname(weapon, weaponname, 64);
						
						if(TranslationPhraseExists(weaponname))
							ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, weaponname, "laser_sight");
						else
							ShowActivity2(client, "[SM] ", "%t", "Removed upgrade", "_s", name, "_s", weaponname, "laser_sight");
					}
					else
						count--;
				}
				else
					count--;
			}
			
			if(count == 0)
				ReplyToTargetError(client, COMMAND_TARGET_NONE);
		}
	}
}