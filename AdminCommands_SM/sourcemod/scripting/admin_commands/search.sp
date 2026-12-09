/*
 * SourceMod Admin Commands Plugin
 * Provides Search functionality
*/

void PerformSearch(int client, char[] classname)
{
	LogAction(client, -1, "\"%L\" searched \"%s\"", client, classname);
	
	PrintToConsole(client, "\nSearch result for %s:", classname);
	
	char name[64];
	char name2[64];
	char name3[64];
	float pos[3];
	int ent = -1;
	int owner;
	char owner_name[64];
	
	while ((ent = FindEntityByClassname(ent, classname)) != INVALID_ENT_REFERENCE)
	{
		GetEntityClassname(ent, name, 64);
		GetEntPropString(ent, Prop_Data, "m_iName", name2, 64);
		name3 = NULL_STRING;
		GetEntPropVector(ent, Prop_Data, "m_vecOrigin", pos);
		
		if(name[0] == 'w')
		{
			if (strcmp(name, "weapon_melee") == 0)
				GetEntPropString(ent, Prop_Data, "m_strMapSetScriptName", name3, 64);
			else if(strcmp(name, "weapon_melee_spawn") == 0)
				GetEntPropString(ent, Prop_Data, "m_iszMeleeWeapon", name3, 64);
			else if(strcmp(name, "weapon_spawn") == 0)
				GetEntPropString(ent, Prop_Data, "m_iszWeaponToSpawn", name3, 64);
		}
		else if(name[0] == 'u')
		{
			if (strcmp(name, "upgrade_spawn") == 0)
			{
				if(GetEntProp(ent, Prop_Data, "m_bLaserSight"))
					name3 = "upgrade_laser_sight";
				else if (GetEntProp(ent, Prop_Data, "m_bUpgradePackIncendiary"))
					name3 = "upgrade_ammo_incendiary";
				else if (GetEntProp(ent, Prop_Data, "m_bUpgradePackExplosive"))
					name3 = "upgrade_ammo_explosive";
			}
		}
		
		if(0 < ent <= MaxClients)
		{
			if(strlen(name2) > 0)
				PrintToConsole(client, "Entity [%d] %s: %s (%N) (userid: %d) is at (%f %f %f) (%.2f%%).", ent, name, name2, ent, GetClientUserId(ent), pos[0], pos[1], pos[2], GetFlowPercentForPosition(pos));
			else
				PrintToConsole(client, "Entity [%d] %s (%N) (userid: %d) is at (%f %f %f) (%.2f%%).", ent, name, ent, GetClientUserId(ent), pos[0], pos[1], pos[2], GetFlowPercentForPosition(pos));
		}
		else
		{
			if(HasEntProp(ent, Prop_Send, "m_hOwnerEntity"))
				owner = GetEntPropEnt(ent, Prop_Send, "m_hOwnerEntity");
			else
				owner = -1;
			
			if(strlen(name2) > 0)
			{
				if(0 < owner <= MaxClients)
				{
					GetEntityClassname(owner, owner_name, 64);
					if(strlen(name3) > 0)
						PrintToConsole(client, "Entity [%d] %s: %s (%s) is owned by [%d] %s (%N) (userid: %d).", ent, name, name2, name3, owner, owner_name, owner, GetClientUserId(owner));
					else
						PrintToConsole(client, "Entity [%d] %s: %s is owned by [%d] %s (%N) (userid: %d).", ent, name, name2, owner, owner_name, owner, GetClientUserId(owner));
				}
				else if (owner > 0)
				{
					GetEntityClassname(owner, owner_name, 64);
					
					if(strlen(name3) > 0)
						PrintToConsole(client, "Entity [%d] %s: %s (%s) is owned by [%d] %s.", ent, name, name2, name3, owner, owner_name);
					else
						PrintToConsole(client, "Entity [%d] %s: %s is owned by [%d] %s.", ent, name, name2, owner, owner_name);
				}
				else if(GetVectorLength(pos, true) > 0.0)
				{
					if(strlen(name3) > 0)
						PrintToConsole(client, "Entity [%d] %s: %s (%s) is at (%f %f %f) (%.2f%%).", ent, name, name2, name3, pos[0], pos[1], pos[2], GetFlowPercentForPosition(pos));
					else
						PrintToConsole(client, "Entity [%d] %s: %s is at (%f %f %f) (%.2f%%).", ent, name, name2, pos[0], pos[1], pos[2], GetFlowPercentForPosition(pos));
				}
				else
				{
					if(strlen(name3) > 0)
						PrintToConsole(client, "Entity [%d] %s: %s (%s) is found.", ent, name, name2, name3);
					else
						PrintToConsole(client, "Entity [%d] %s: %s is found.", ent, name, name2);
				}
			}
			else
			{
				if(0 < owner <= MaxClients)
				{
					GetEntityClassname(owner, owner_name, 64);
					if(strlen(name3) > 0)
						PrintToConsole(client, "Entity [%d] %s (%s) is owned by [%d] %s (%N) (userid: %d).", ent, name, name3, owner, owner_name, owner, GetClientUserId(owner));
					else
						PrintToConsole(client, "Entity [%d] %s is owned by [%d] %s (%N) (userid: %d).", ent, name, owner, owner_name, owner, GetClientUserId(owner));
				}
				else if (owner > 0)
				{
					GetEntityClassname(owner, owner_name, 64);
					
					if(strlen(name3) > 0)
						PrintToConsole(client, "Entity [%d] %s (%s) is owned by [%d] %s.", ent, name, name3, owner, owner_name);
					else
						PrintToConsole(client, "Entity [%d] %s is owned by [%d] %s.", ent, name, owner, owner_name);
				}
				else if(GetVectorLength(pos, true) > 0.0)
				{
					if(strlen(name3) > 0)
						PrintToConsole(client, "Entity [%d] %s (%s) is at (%f %f %f) (%.2f%%).", ent, name, name3, pos[0], pos[1], pos[2], GetFlowPercentForPosition(pos));
					else
						PrintToConsole(client, "Entity [%d] %s is at (%f %f %f) (%.2f%%).", ent, name, pos[0], pos[1], pos[2], GetFlowPercentForPosition(pos));
				}
				else
				{
					if(strlen(name3) > 0)
						PrintToConsole(client, "Entity [%d] %s (%s) is found.", ent, name, name3);
					else
						PrintToConsole(client, "Entity [%d] %s is found.", ent, name);
				}
			}
		}
	}
}

void DisplaySearchMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Search, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Search entity", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice search weapon");
	menu.AddItem(CHOICE2, "Choice search ammo and upgrade");
	menu.AddItem(CHOICE3, "Choice search all");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Search(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Search entity", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplaySearchMenu(param);
	}
}

public int MenuHandler_Search(Menu menu, MenuAction action, int param1, int param2)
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
		{
			Search(param1, "weapon_*");
		}
		else if (StrEqual(info, CHOICE2))
		{
			Search(param1, "weapon_ammo*");
			Search(param1, "upgrade_*");
		}
		else if (StrEqual(info, CHOICE3))
		{
			Search(param1, "*");
		}
		
		DisplaySearchMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice search weapon", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice search ammo and upgrade", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice search all", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Search(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplaySearchMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_search <classname>");
		}
		return Plugin_Handled;
	}
	else
	{
		char arg[128];
		GetCmdArg(1, arg, sizeof(arg));
		
		Search(client, arg);
	}
	
	return Plugin_Handled;
}

void Search(int client, char[] arg)
{
	if(strcmp(arg, "all", false) == 0)
	{
		PerformSearch(client, "*");
		if(client)
			PrintToChat(client, "[SM] %t", "See console for output");
	}
	else
	{
		PerformSearch(client, arg);
		if(client)
			PrintToChat(client, "[SM] %t", "See console for output");
	}
}