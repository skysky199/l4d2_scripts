/*
 * SourceMod Admin Commands Plugin
 * Provides Switch Player functionality
*/

bool PerformSwitchPlayer(int client, int target, int target1)
{
	if(!target)
		return false;
	if(target == target1)
		return true;
		
	LogAction(client, target, "\"%L\" switched \"%L\"", client, target);
	
	int temp[MAXPLAYERS+1];
	int fromplayer = 0;
	int toplayer = 0;
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i))
			temp[i] = true;
		else
			temp[i] = false;
	}
	
	if(IsFakeClient(target))
	{
		fromplayer = target;
	}
	else
	{
		ChangeClientTeam(target, L4D_TEAM_UNASSIGNED);
		
		for(int i = 1; i <= MaxClients; i++)
		{
			if(IsClientInGame(i) && !temp[i])
			{
				fromplayer = i;
				temp[i] = true;
				break;
			}
		}
	}
	
	if(IsFakeClient(target1))
	{
		toplayer = target1;
	}
	else
	{
		ChangeClientTeam(target1, L4D_TEAM_UNASSIGNED);
		
		for(int i = 1; i <= MaxClients; i++)
		{
			if(IsClientInGame(i) && !temp[i])
			{
				toplayer = i;
				temp[i] = true;
				break;
			}
		}
	}
	
	if(!toplayer || !fromplayer)
		return false;
	
	if(target != fromplayer)//target is a bot, no need to take over
	{
		L4D_SetHumanSpec(toplayer, target);
		L4D_TakeOverBot(target);
	}
	if(target1 != toplayer)
	{
		L4D_SetHumanSpec(fromplayer, target1);
		L4D_TakeOverBot(target1);
	}
			
	return true;
}

void DisplaySwitchPlayerMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SwitchPlayer, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Switch player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	int id;
	char name[64], userid[12];
	
	for (int i = 1; i <= MaxClients; i++)
	{
		if (IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR)
		{
			int j = L4D_GetIdlePlayerOfBot(i);
			if(j > 0)
			{
				id = GetClientUserId(j);
				FormatEx(name, sizeof(name), "%N (%d)", j, id);
				FormatEx(userid, sizeof(userid), "%d", id);
				
				menu.AddItem(userid, name);
			}
			else
			{
				id = GetClientUserId(i);
				FormatEx(name, sizeof(name), "%N (%d)", i, id);
				FormatEx(userid, sizeof(userid), "%d", id);
				
				menu.AddItem(userid, name);
			}
		}
	}
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySwitchPlayerMenu_0(int client)
{
	if (!IsClientInGame(g_iTargetWho[client]))
	{
		PrintToChat(client, "[SM] %t", "Player no longer available");
		DisplaySwitchPlayerMenu(client);
		return;
	}
	else if (GetClientTeam(g_iTargetWho[client]) != L4D_TEAM_SURVIVOR)
	{
		int j = L4D_GetBotOfIdlePlayer(g_iTargetWho[client]);
		if(j <= 0)
		{
			PrintToChat(client, "[SM] %t", "Unable to target");
			DisplaySwitchPlayerMenu(client);
			return;
		}
	}
	
	Menu menu = new Menu(MenuHandler_SwitchPlayer_0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Switch player and", client, g_iTargetWho[client]);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	int id;
	char name[64], userid[12];
	
	if(IsFakeClient(g_iTargetWho[client]))
	{
		for (int i = 1; i <= MaxClients; i++)
		{
			if(i == g_iTargetWho[client])
				continue;
			if (IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR)
			{
				if(IsFakeClient(i))
				{
					int j = L4D_GetIdlePlayerOfBot(i);
					if(j == g_iTargetWho[client])
						continue;
					if(j > 0)
					{
						id = GetClientUserId(j);
						FormatEx(name, sizeof(name), "%N (%d)", j, id);
						FormatEx(userid, sizeof(userid), "%d", id);
						
						menu.AddItem(userid, name);
					}
				}
				else
				{
					id = GetClientUserId(i);
					FormatEx(name, sizeof(name), "%N (%d)", i, id);
					FormatEx(userid, sizeof(userid), "%d", id);
					
					menu.AddItem(userid, name);
				}
			}
		}
	}
	else
	{
		for (int i = 1; i <= MaxClients; i++)
		{
			if(i == g_iTargetWho[client])
				continue;
			if (IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR)
			{
				int j = L4D_GetIdlePlayerOfBot(i);
				if(j == g_iTargetWho[client])
					continue;
				if(j > 0)
				{
					id = GetClientUserId(j);
					FormatEx(name, sizeof(name), "%N (%d)", j, id);
					FormatEx(userid, sizeof(userid), "%d", id);
					
					menu.AddItem(userid, name);
				}
				else
				{
					id = GetClientUserId(i);
					FormatEx(name, sizeof(name), "%N (%d)", i, id);
					FormatEx(userid, sizeof(userid), "%d", id);
					
					menu.AddItem(userid, name);
				}
			}
		}
	}
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_SwitchPlayer(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Switch player", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplaySwitchPlayerMenu(param);
	}
}

public int MenuHandler_SwitchPlayer(Menu menu, MenuAction action, int param1, int param2)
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
			DisplaySwitchPlayerMenu(param1);
		}
		else if (!CanUserTarget(param1, target))
		{
			PrintToChat(param1, "[SM] %t", "Unable to target");
			DisplaySwitchPlayerMenu(param1);
		}
		else if (GetClientTeam(target) != L4D_TEAM_SURVIVOR)
		{
			int j = L4D_GetBotOfIdlePlayer(target);
			if(j <= 0)
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
				DisplaySwitchPlayerMenu(param1);
			}
			else
			{
				g_iTargetWho[param1] = target;
				DisplaySwitchPlayerMenu_0(param1);
			}
		}
		else
		{
			g_iTargetWho[param1] = target;
			DisplaySwitchPlayerMenu_0(param1);
		}
	}
	
	return 0;
}

public int MenuHandler_SwitchPlayer_0(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplaySwitchPlayerMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		if (!IsClientInGame(g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Player no longer available");
			DisplaySwitchPlayerMenu(param1);
			return 0;
		}
		else if (!CanUserTarget(param1, g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Unable to target");
			DisplaySwitchPlayerMenu(param1);
			return 0;
		}
		else if (GetClientTeam(g_iTargetWho[param1]) != L4D_TEAM_SURVIVOR)
		{
			int j = L4D_GetBotOfIdlePlayer(g_iTargetWho[param1]);
			if(j <= 0)
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
				DisplaySwitchPlayerMenu(param1);
				return 0;
			}
		}
		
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
		else if (GetClientTeam(target) != L4D_TEAM_SURVIVOR)
		{
			int j = L4D_GetBotOfIdlePlayer(target);
			if(j <= 0)
			{
				PrintToChat(param1, "[SM] %t", "Unable to target");
			}
			else
			{
				SwitchPlayer(param1, "", g_iTargetWho[param1], "", target);
			}
		}
		else
		{
			SwitchPlayer(param1, "", g_iTargetWho[param1], "", target);
		}
		
		if(IsFakeClient(g_iTargetWho[param1]))
			DisplaySwitchPlayerMenu(param1);
		else
			DisplaySwitchPlayerMenu_0(param1);
	}
	
	return 0;
}

public Action Command_SwitchPlayer(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplaySwitchPlayerMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_switchplayer <#userid|name> [#userid|name]");
		}
		return Plugin_Handled;
	}
	else if(args == 1)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		SwitchPlayer(client, "", client, arg);
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		SwitchPlayer(client, arg, 0, arg2);
	}
	
	return Plugin_Handled;
}

void SwitchPlayer(int client, char[] arg, int target, char[] arg2, int target2 = 0)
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
				0,
				target_name,
				sizeof(target_name),
				tn_is_ml)) <= 0)
		{
			ReplyToTargetError(client, target_count);
			return;
		}
	}
	
	char target_name2[MAX_TARGET_LENGTH];
	int target_list2[MAXPLAYERS], target_count2;
	bool tn_is_ml2;
	if(target2)
	{
		GetClientName(target2, target_name2, sizeof(target_name2));
		target_list2[0] = target2;
		target_count2 = 1;
		tn_is_ml2 = false;
	}
	else 
	{
		if ((target_count2 = ProcessTargetString(
				arg2,
				client,
				target_list2,
				MAXPLAYERS,
				0,
				target_name2,
				sizeof(target_name2),
				tn_is_ml2)) <= 0)
		{
			ReplyToTargetError(client, target_count2);
			return;
		}
	}
	
	bool idle[MAXPLAYERS+1] = {false};
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && !IsFakeClient(i))
		{
			int bot = L4D_GetBotOfIdlePlayer(i);
			if(bot > 0)
			{
				idle[i] = true;
				ChangeClientTeam(i, L4D_TEAM_UNASSIGNED);
				L4D_SetHumanSpec(bot, i);
				L4D_TakeOverBot(i);
			}
		}
	}
	
	int count = target_count;
	int count2 = target_count2;
	
	for (int i = 0; i < target_count; i++)
	{
		if (GetClientTeam(target_list[i]) != L4D_TEAM_SURVIVOR)
		{
			count--;
			continue;
		}
		for (int j = 0; j < target_count2; j++)
		{
			if (GetClientTeam(target_list2[j]) != L4D_TEAM_SURVIVOR)
			{
				count2--;
				continue;
			}
			
			if (!PerformSwitchPlayer(client, target_list[i], target_list2[j]))
			{
				int k = 1;
				if(!IsFakeClient(target_list[i]))
				{
					ChangeClientTeam(target_list[i], L4D_TEAM_UNASSIGNED);
					for(; k <= MaxClients; k++)
					{
						if(IsClientInGame(k) && GetClientTeam(k) == L4D_TEAM_SURVIVOR && IsFakeClient(k))
						{
							L4D_SetHumanSpec(k, target_list[i]);
							L4D_TakeOverBot(target_list[i]);
							break;
						}
					}
				}
				if(!IsFakeClient(target_list2[j]))
				{
					ChangeClientTeam(target_list2[j], L4D_TEAM_UNASSIGNED);
					for(; k <= MaxClients; k++)
					{
						if(IsClientInGame(k) && GetClientTeam(k) == L4D_TEAM_SURVIVOR && IsFakeClient(k))
						{
							L4D_SetHumanSpec(k, target_list2[j]);
							L4D_TakeOverBot(target_list2[j]);
							break;
						}
					}
				}
			}
		}
	}
	
	if(count == 0 || count2 == 0)
		ReplyToTargetError(client, COMMAND_TARGET_NONE);
	else
	{
		if (tn_is_ml)
		{
			if(tn_is_ml2)
				ShowActivity2(client, "[SM] ", "%t", "Switched player", target_name, target_name2);
			else
				ShowActivity2(client, "[SM] ", "%t", "Switched player", target_name, "_s", target_name2);
		}
		else
		{
			if(tn_is_ml2)
				ShowActivity2(client, "[SM] ", "%t", "Switched player", "_s", target_name, target_name2);
			else
				ShowActivity2(client, "[SM] ", "%t", "Switched player", "_s", target_name, "_s", target_name2);
		}
	}
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && idle[i])
			L4D_GoAwayFromKeyboard(i);
	}
}