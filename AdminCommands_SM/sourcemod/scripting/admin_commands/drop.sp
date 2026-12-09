/*
 * SourceMod Admin Commands Plugin
 * Provides Drop functionality
*/

bool PerformDrop(int client, int target, char[] itemname, int slotnum = -1)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" dropped a weapon of \"%L\"", client, target);
	
	int weapon;
	
	if(0 <= slotnum <= 5)
		weapon = GetPlayerWeaponSlot(target, slotnum);
	else
		weapon = GetEntPropEnt(target, Prop_Send, "m_hActiveWeapon");
	
	if(weapon == -1)
		return false;
	
	if(GetEntPropEnt(weapon, Prop_Send, "m_hOwnerEntity") != target)
		return false;
		
	GetEntityClassname(weapon, itemname, 64);
	
	if(!CanPlayerDropWeapon(target, weapon))
		return false;
	
	if(strcmp(itemname, "weapon_melee") == 0)
	{
		GetEntPropString(weapon, Prop_Data, "m_strMapSetScriptName", itemname, 64);
		
		if(strlen(itemname) <= 1)
			strcopy(itemname, 64, "weapon_melee");
	}
	
	int ammotype = GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType");
	int ammo = GetEntProp(target, Prop_Send, "m_iAmmo", 4, ammotype);
	
	SDKHooks_DropWeapon(target, weapon);
	SetEntPropEnt(weapon, Prop_Data, "m_hOwnerEntity", -1);
	
	SetEntProp(target, Prop_Send, "m_iAmmo", 0, 4, ammotype);
	SetEntProp(weapon, Prop_Send, "m_iExtraPrimaryAmmo", ammo);
	
	if((slotnum == -1 || slotnum == 3) && strcmp(itemname, "weapon_defibrillator") == 0)
		SetEntProp(weapon, Prop_Send, "m_iWorldModelIndex", GetEntProp(weapon, Prop_Data, "m_nModelIndex"));
	
	return true;
}

void DisplayDropMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Drop, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Drop player", client);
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

void DisplayDropMenu_0(int client)
{
	Menu menu = new Menu(MenuHandler_Drop_0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Drop player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice drop active");
	menu.AddItem(CHOICE2, "Choice drop primary");
	menu.AddItem(CHOICE3, "Choice drop secondary");
	menu.AddItem(CHOICE4, "Choice drop grenade");
	menu.AddItem(CHOICE5, "Choice drop backpack item");
	menu.AddItem(CHOICE6, "Choice drop temp health item");
	menu.AddItem(CHOICE7, "Choice drop carried item");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Drop(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Drop player", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayDropMenu(param);
	}
}

public int MenuHandler_Drop(Menu menu, MenuAction action, int param1, int param2)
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
		
		DisplayDropMenu_0(param1);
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

public int MenuHandler_Drop_0(Menu menu, MenuAction action, int param1, int param2)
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
			DisplayDropMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		int target = 0;
		
		if(g_iTargetSelect[param1] == TARGET_CLIENT)
		{
			target = g_iTargetWho[param1];
			if (!(IsClientInGame(target) && GetClientTeam(target) == L4D_TEAM_SURVIVOR && IsPlayerAlive(target)))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
				DisplayDropMenu(param1);
				delete menu;
				return 0;
			}
		}
		
		if (StrEqual(info, CHOICE1))
			Drop(param1, 1, g_sTargetFilter[g_iTargetSelect[param1]], target);
		else if (StrEqual(info, CHOICE2))
			Drop(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "0");
		else if (StrEqual(info, CHOICE3))
			Drop(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "1");
		else if (StrEqual(info, CHOICE4))
			Drop(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "2");
		else if (StrEqual(info, CHOICE5))
			Drop(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "3");
		else if (StrEqual(info, CHOICE6))
			Drop(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "4");
		else if (StrEqual(info, CHOICE7))
			Drop(param1, 2, g_sTargetFilter[g_iTargetSelect[param1]], target, "5");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice drop active", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice drop primary", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice drop secondary", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice drop grenade", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice drop backpack item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice drop temp health item", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "Choice drop carried item", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Drop(int client, int args)
{
	if (args < 1)
	{
		if(GetClientTeam(client) == L4D_TEAM_SURVIVOR && IsPlayerAlive(client))
		{
			char itemname[64];
			
			if(PerformDrop(client, client, itemname))
			{
				char name[MAX_NAME_LENGTH];
				GetClientName(client, name, sizeof(name));
		
				if(TranslationPhraseExists(itemname))
					ShowActivity2(client, "[SM] ", "%t", "Dropped player", "_s", name, itemname);
				else
					ShowActivity2(client, "[SM] ", "%t", "Dropped player", "_s", name, "_s", itemname);
			}
		}
		else
			ReplyToCommand(client, "[SM] Usage: sm_drop <name|slot num> [slot num]");
		
		return Plugin_Handled;
	}
	else if (args == 1)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		Drop(client, args, arg, 0);
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		Drop(client, args, arg, 0, arg2);
	}
	
	return Plugin_Handled;
}

void Drop(int client, int args, char[] arg, int target = 0, char[] arg2 = "")
{
	if(args == 1)
	{
		if(!client)
		{
			ReplyToCommand(client, "[SM] Usage: sm_drop <name|slot num> [slot num]");
			return;
		}
		
		int slotnum;
		int success = StringToIntEx(arg, slotnum);
		
		char itemname[64];
		
		if(!target && success)
		{
			if(0 <= slotnum <= 5)
			{
				if(GetClientTeam(client) == L4D_TEAM_SURVIVOR && IsPlayerAlive(client))
				{
					if(PerformDrop(client, client, itemname, slotnum))
					{
						char name[MAX_NAME_LENGTH];
						GetClientName(client, name, sizeof(name));
				
						if(TranslationPhraseExists(itemname))
							ShowActivity2(client, "[SM] ", "%t", "Dropped player", "_s", name, itemname);
						else
							ShowActivity2(client, "[SM] ", "%t", "Dropped player", "_s", name, "_s", itemname);
					}
				}
			}
			return;
		}
		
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
		
		int count = target_count;
		
		for (int i = 0; i < target_count; i++)
		{
			if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
			{
				if (PerformDrop(client, target_list[i], itemname))
				{
					char name[MAX_NAME_LENGTH];
					GetClientName(target_list[i], name, sizeof(name));
					
					if(TranslationPhraseExists(itemname))
						ShowActivity2(client, "[SM] ", "%t", "Dropped player", "_s", name, itemname);
					else
						ShowActivity2(client, "[SM] ", "%t", "Dropped player", "_s", name, "_s", itemname);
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
	else
	{
		int slotnum;
		int success = StringToIntEx(arg2, slotnum);
		
		if(!success)
			return;
		if(slotnum < 0 || slotnum > 5)
			return;
		
		char target_name[MAX_TARGET_LENGTH];
		int target_list[MAXPLAYERS], target_count;
		bool tn_is_ml;
		char itemname[64];
		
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
		
		int count = target_count;
		
		for (int i = 0; i < target_count; i++)
		{
			if(GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
			{
				if (PerformDrop(client, target_list[i], itemname, slotnum))
				{
					char name[MAX_NAME_LENGTH];
					GetClientName(target_list[i], name, sizeof(name));
					
					if(TranslationPhraseExists(itemname))
						ShowActivity2(client, "[SM] ", "%t", "Dropped player", "_s", name, itemname);
					else
						ShowActivity2(client, "[SM] ", "%t", "Dropped player", "_s", name, "_s", itemname);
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

bool CanPlayerDropWeapon(int client, int weapon)
{
	if(L4D_IsPlayerIncapacitated(client) || L4D_IsPlayerHangingFromLedge(client))
	{
		if (weapon == GetPlayerWeaponSlot(client, 1))
			return false;
	}
	
	if(weapon == GetPlayerWeaponSlot(client, 2))
	{
		if (GetEntProp(client, Prop_Send, "m_iAmmo", 4, GetEntProp(weapon, Prop_Send, "m_iPrimaryAmmoType")) == 0)
			return false;
	}
	
	return true;
}