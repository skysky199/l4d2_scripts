/*
 * SourceMod Admin Commands Plugin
 * Provides Incapacitate functionality
*/

void PerformIncap(int client, int target)
{
	if(!target)
		return;
		
	LogAction(client, target, "\"%L\" incapacitated \"%L\"", client, target);
	
	if(!L4D_IsPlayerIncapacitated(target))
	{
		L4D_SetPlayerIncapped(target, true);
		SetEntityHealth(target, GetConVarInt(FindConVar("survivor_incap_health")));
		L4D_SetTempHealth(target, 0.0);
	}
}

void DisplayIncapMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Incap, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Incapacitate player", client);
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
			if(L4D_IsPlayerIncapacitated(i) || L4D_IsPlayerHangingFromLedge(i))
				continue;
				
			id = GetClientUserId(i);
			FormatEx(name, sizeof(name), "%N (%d)", i, id);
			FormatEx(userid, sizeof(userid), "%d", id);
			
			menu.AddItem(userid, name);
		}
	}
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Incap(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Incapacitate player", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayIncapMenu(param);
	}
}

public int MenuHandler_Incap(Menu menu, MenuAction action, int param1, int param2)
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
			Incap(param1, "@me");
		else if (StrEqual(info, CHOICE2))
			Incap(param1, "@s");
		else if (StrEqual(info, CHOICE3))
			Incap(param1, "@sb");
		else
		{
			int userid, target;
				
			userid = StringToInt(info);
				
			if ((target = GetClientOfUserId(userid)) == 0)
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (!CanUserTarget(param1, target))
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else if (!IsPlayerAlive(target))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else if (L4D_IsPlayerIncapacitated(target) || L4D_IsPlayerHangingFromLedge(target))
			{
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			}
			else
			{
				Incap(param1, "", target);
			}
		}
		DisplayIncapMenu(param1);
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

public Action Command_Incap(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayIncapMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_incap <#userid|name>");
		}
		return Plugin_Handled;
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		Incap(client, arg);
	}
	
	return Plugin_Handled;
}

void Incap(int client, char[] arg, int target = 0)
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
	
	int count = target_count;
	
	for (int i = 0; i < target_count; i++)
	{
		if (GetClientTeam(target_list[i]) == L4D_TEAM_SURVIVOR)
		{
			if(L4D_IsPlayerIncapacitated(target_list[i]) || L4D_IsPlayerHangingFromLedge(target_list[i]))
				count--;
			else
				PerformIncap(client, target_list[i]);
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
			ShowActivity2(client, "[SM] ", "%t", "Incapped player", target_name);
		}
		else
		{
			ShowActivity2(client, "[SM] ", "%t", "Incapped player", "_s", target_name);
		}
	}
}