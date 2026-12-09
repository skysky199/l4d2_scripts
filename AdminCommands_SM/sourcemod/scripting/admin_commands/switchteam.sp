/*
 * SourceMod Admin Commands Plugin
 * Provides Switch Team functionality
*/

bool PerformSwitchTeam(int client, int target, int team_num)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" switched the team of \"%L\"", client, target);
	
	int team = GetClientTeam(target);
	
	if(team_num == L4D_TEAM_UNASSIGNED || team_num == L4D_TEAM_INFECTED)
	{
		if(team == team_num)
			return false;
		
		if(L4D_IsPlayerIdle(target))
			L4D_TakeOverBot(target);
		
		ChangeClientTeam(target, team_num);
	}
	else if (team_num == L4D_TEAM_SPECTATOR)
	{
		if(team == team_num && !L4D_IsPlayerIdle(target))
			return false;
		
		if(L4D_IsPlayerIdle(target))
			L4D_TakeOverBot(target);
		
		ChangeClientTeam(target, L4D_TEAM_SPECTATOR);
	}
	else if (team_num == L4D_TEAM_SURVIVOR)
	{
		if(team == L4D_TEAM_SURVIVOR)
			return false;
		
		if(L4D_IsPlayerIdle(target))
		{
			L4D_TakeOverBot(target);
		}
		else
		{
			int bot = GetRandomValidSurvivorBot(1);
			if (!bot)
				bot = GetRandomValidSurvivorBot();
			
			if (bot)
			{
				ChangeClientTeam(target, L4D_TEAM_UNASSIGNED);
				L4D_SetHumanSpec(bot, target);
				L4D_TakeOverBot(target);
			}
			else
				return false;
		}
	}
	else if(team_num == L4D_TEAM_INFECTED)
	{
		if(team == team_num)
			return false;
		
		if(L4D_IsPlayerIdle(target))
			L4D_TakeOverBot(target);
		
		ChangeClientTeam(target, L4D_TEAM_UNASSIGNED);
		ChangeClientTeam(target, team_num);
	}
	else if(team_num == L4D_TEAM_FOUR)
	{
		if(team == team_num)
			return false;
		
		if(!IsModelPrecached("models/survivors/survivor_namvet.mdl"))
			PrecacheModel("models/survivors/survivor_namvet.mdl");
		if(!IsModelPrecached("models/survivors/survivor_teenangst.mdl"))
			PrecacheModel("models/survivors/survivor_teenangst.mdl");
		if(!IsModelPrecached("models/survivors/survivor_biker.mdl"))
			PrecacheModel("models/survivors/survivor_biker.mdl");
		if(!IsModelPrecached("models/survivors/survivor_manager.mdl"))
			PrecacheModel("models/survivors/survivor_manager.mdl");
		
		if(L4D_IsPlayerIdle(target))
			L4D_TakeOverBot(target);
		
		ChangeClientTeam(target, L4D_TEAM_UNASSIGNED);
		ChangeClientTeam(target, team_num);
	}
	else
	{
		if(team == L4D_TEAM_SPECTATOR && L4D_IsPlayerIdle(target))
			return false;
		
		if(team == L4D_TEAM_SURVIVOR)
		{
			L4D_GoAwayFromKeyboard(target);
		}
		else
		{
			int bot = GetRandomValidSurvivorBot(1);
			if (!bot)
				bot = GetRandomValidSurvivorBot();
			
			if (bot)
			{
				ChangeClientTeam(target, L4D_TEAM_UNASSIGNED);
				L4D_SetHumanSpec(bot, target);
				L4D_TakeOverBot(target);
			}
			else
				return false;
			
			L4D_GoAwayFromKeyboard(target);
		}
	}
	
	return true;
}

void DisplaySwitchTeamMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SwitchTeam, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Switch team", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	int id;
	char name[64], userid[12];
	
	for (int i = 1; i <= MaxClients; i++)
	{
		if (IsClientInGame(i) && !IsFakeClient(i))
		{
			id = GetClientUserId(i);
			FormatEx(name, sizeof(name), "%N (%d)", i, id);
			FormatEx(userid, sizeof(userid), "%d", id);
			
			menu.AddItem(userid, name);
		}
	}
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySwitchTeamMenu_0(int client)
{
	if (!IsClientInGame(g_iTargetWho[client]))
	{
		PrintToChat(client, "[SM] %t", "Player no longer available");
		DisplaySwitchTeamMenu(client);
		return;
	}
	else if (IsFakeClient(g_iTargetWho[client]))
	{
		PrintToChat(client, "[SM] %t", "Unable to target");
		DisplaySwitchTeamMenu(client);
		return;
	}
	
	Menu menu = new Menu(MenuHandler_SwitchTeam_0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Switch team to", client, g_iTargetWho[client]);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Unassigned team");
	menu.AddItem(CHOICE2, "Idle");
	menu.AddItem(CHOICE3, "Spectator team");
	menu.AddItem(CHOICE4, "Survivor team");
	menu.AddItem(CHOICE5, "Infected team");
	menu.AddItem(CHOICE6, "L4D1 team");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_SwitchTeam(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Switch team", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplaySwitchTeamMenu(param);
	}
}

public int MenuHandler_SwitchTeam(Menu menu, MenuAction action, int param1, int param2)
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
		else if (IsFakeClient(target))
		{
			PrintToChat(param1, "[SM] %t", "Unable to target");
		}
		else
		{
			g_iTargetWho[param1] = target;
			DisplaySwitchTeamMenu_0(param1);
			return 0;
		}
	}
	
	return 0;
}

public int MenuHandler_SwitchTeam_0(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplaySwitchTeamMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		if (!IsClientInGame(g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Player no longer available");
			DisplaySwitchTeamMenu(param1);
			return 0;
		}
		else if (!CanUserTarget(param1, g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Unable to target");
			DisplaySwitchTeamMenu(param1);
			return 0;
		}
		else if (IsFakeClient(g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Unable to target");
			DisplaySwitchTeamMenu(param1);
			return 0;
		}
		
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if(StrEqual(info, CHOICE1))
			SwitchTeam(param1, "", g_iTargetWho[param1], L4D_TEAM_UNASSIGNED);
		else if(StrEqual(info, CHOICE2))
			SwitchTeam(param1, "", g_iTargetWho[param1], -1);
		else if(StrEqual(info, CHOICE3))
			SwitchTeam(param1, "", g_iTargetWho[param1], L4D_TEAM_SPECTATOR);
		else if(StrEqual(info, CHOICE4))
			SwitchTeam(param1, "", g_iTargetWho[param1], L4D_TEAM_SURVIVOR);
		else if(StrEqual(info, CHOICE5))
			SwitchTeam(param1, "", g_iTargetWho[param1], L4D_TEAM_INFECTED);
		else if(StrEqual(info, CHOICE6))
			SwitchTeam(param1, "", g_iTargetWho[param1], L4D_TEAM_FOUR);
		
		DisplaySwitchTeamMenu_0(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Unassigned team", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Idle", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Spectator team", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Survivor team", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Infected team", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "L4D1 team", param1);
			return RedrawMenuItem(display);
		}
	}
	
	return 0;
}

public Action Command_SwitchTeam(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplaySwitchTeamMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_switchteam <#userid|name> [team num]");
		}
		return Plugin_Handled;
	}
	else if(args == 1)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		int num;
		int success = StringToIntEx(arg, num);
		
		if(success)
			SwitchTeam(client, "", client, num);
		else
			ReplyToCommand(client, "[SM] Usage: sm_switchteam <#userid|name> [team num]");
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		int num;
		int success = StringToIntEx(arg2, num);
		if(success)
			SwitchTeam(client, arg, 0, num);
		else
		{
			if(client)
				PrintToChat(client, "[SM] %t", "Invalid Amount");
			else
				PrintToServer("[SM] %t", "Invalid Amount");
		}
	}
	
	return Plugin_Handled;
}

void SwitchTeam(int client, char[] arg, int target, int team_num)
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
				COMMAND_FILTER_NO_BOTS,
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
		if(!PerformSwitchTeam(client, target_list[i], team_num))
			count--;
	}
	
	if(!count)
		ReplyToTargetError(client, COMMAND_TARGET_NONE);
	else
	{
		char team_name[32];
		
		switch(team_num)
		{
			case L4D_TEAM_UNASSIGNED:
				team_name = "Unassigned team";
			case L4D_TEAM_SPECTATOR:
				team_name = "Spectator team";
			case L4D_TEAM_SURVIVOR:
				team_name = "Survivor team";
			case L4D_TEAM_INFECTED:
				team_name = "Infected team";
			case L4D_TEAM_FOUR:
				team_name = "L4D1 team";
			default:
				team_name = "Idle";
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Switched team", target_name, team_name);
		}
		else
		{
			ShowActivity2(client, "[SM] ", "%t", "Switched team", "_s", target_name, team_name);
		}
	}
}