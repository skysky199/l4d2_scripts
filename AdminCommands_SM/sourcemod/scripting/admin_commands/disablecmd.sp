/*
 * SourceMod Admin Commands Plugin
 * Provides Disable Commands functionality
*/

bool IsDisable[MAXPLAYERS+1] = {false};

public Action CommandListener_DisableCmd(int client, const char[] cmd, int args)
{
	if(IsDisable[client])
		return Plugin_Handled;
	return Plugin_Continue;
}

void PerformDisableCmd(int client, int target)
{
	if(!target)
		return;
		
	LogAction(client, target, "\"%L\" toggled disabling \"%L\" from using commands", client, target);
	
	IsDisable[target] = !IsDisable[target];
}

void PerformResetDisableCmd(int client)
{
	LogAction(client, -1, "\"%L\" reset disable command settings", client);
	
	for(int i = 1; i <= MaxClients; i++)
		IsDisable[i] = false;
}

void DisplayDisableCmdMenu(int client)
{
	Menu menu = new Menu(MenuHandler_DisableCmd, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Disable Command", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice reset disable command");
	AddTargetsToMenu(menu, client, true, false);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_DisableCmd(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Disable Command", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayDisableCmdMenu(param);
	}
}

public int MenuHandler_DisableCmd(Menu menu, MenuAction action, int param1, int param2)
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
		
		if(StrEqual(info, CHOICE1))
		{
			PerformResetDisableCmd(param1);
			ShowActivity2(param1, "[SM] ", "%t", "Reset disable command");
		}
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
			else
				DisableCmd(param1, "", target);
		}
		
		DisplayDisableCmdMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice reset disable command", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_DisableCmd(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayDisableCmdMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_disablecmd <#userid|name>");
		}
		return Plugin_Handled;
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		DisableCmd(client, arg);
	}
	
	return Plugin_Handled;
}

public Action Command_ResetDisableCmd(int client, int args)
{
	PerformResetDisableCmd(client);
	ShowActivity2(client, "[SM] ", "%t", "Reset disable command");

	return Plugin_Handled;
}

void DisableCmd(int client, char[] arg, int target = 0)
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
	
	for (int i = 0; i < target_count; i++)
	{
		PerformDisableCmd(client, target_list[i]);
	}
	
	if (tn_is_ml)
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled disable command", target_name);
	}
	else
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled disable command", "_s", target_name);
	}
}