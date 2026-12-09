/*
 * SourceMod Admin Commands Plugin
 * Provides Noclip functionality
*/

void PerformNoclip(int client, int target)
{
	if(!target)
		return;
		
	LogAction(client, target, "\"%L\" toggled noclip on \"%L\"", client, target);
	
	if(GetEntityMoveType(target) == MOVETYPE_NOCLIP)
		SetEntityMoveType(target, MOVETYPE_WALK)
	else
		SetEntityMoveType(target, MOVETYPE_NOCLIP)
}

void PerformUnNoclip(int client)
{
	LogAction(client, -1, "\"%L\" reset noclip mode", client);
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && IsPlayerAlive(i) && GetEntityMoveType(i) == MOVETYPE_NOCLIP)
			SetEntityMoveType(i, MOVETYPE_WALK);
	}
}

void DisplayNoclipMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Noclip, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "NoClip player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice reset noclip mode");
	AddTargetsToMenu(menu, client, true, true);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Noclip(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "NoClip player", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayNoclipMenu(param);
	}
}

public int MenuHandler_Noclip(Menu menu, MenuAction action, int param1, int param2)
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
		int userid, target;
		
		menu.GetItem(param2, info, sizeof(info));
		
		if(StrEqual(info, CHOICE1))
		{
			PerformUnNoclip(param1);
			ShowActivity2(param1, "[SM] ", "%t", "Reset noclip mode");
		}
		else
		{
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
				PrintToChat(param1, "[SM] %t", "Player has since died");
			}
			else
			{
				char name[MAX_NAME_LENGTH];
				GetClientName(target, name, sizeof(name));
				PerformNoclip(param1, target);
				ShowActivity2(param1, "[SM] ", "%t", "Toggled noclip on target", "_s", name);
			}
		}
		DisplayNoclipMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice reset noclip mode", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Noclip(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayNoclipMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_noclip <#userid|name>");
		}
		return Plugin_Handled;
	}

	char arg[MAX_TARGET_LENGTH];
	GetCmdArg(1, arg, sizeof(arg));

	char target_name[MAX_TARGET_LENGTH];
	int target_list[MAXPLAYERS], target_count;
	bool tn_is_ml;
	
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
		return Plugin_Handled;
	}

	for (int i = 0; i < target_count; i++)
	{
		PerformNoclip(client, target_list[i]);
	}
	
	if (tn_is_ml)
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled noclip on target", target_name);
	}
	else
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled noclip on target", "_s", target_name);
	}

	return Plugin_Handled;
}

public Action Command_UnNoclip(int client, int args)
{
	PerformUnNoclip(client);
	ShowActivity2(client, "[SM] ", "%t", "Reset noclip mode");

	return Plugin_Handled;
}