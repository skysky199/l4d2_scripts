/*
 * SourceMod Admin Commands Plugin
 * Provides Teleport functionality
*/

bool PerformTeleport(int client, int target, float position[3])
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" Teleported \"%L\"", client, target);
	
	TeleportEntity(target, position, NULL_VECTOR, NULL_VECTOR);
	
	return true;
}

void DisplayTeleportMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Teleport, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Teleport player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice tp all survivors to self");
	menu.AddItem(CHOICE2, "Choice tp all survivors to start");
	menu.AddItem(CHOICE3, "Choice tp all survivors to end");
	menu.AddItem(CHOICE4, "Choice tp all survivors to finale");
	menu.AddItem(CHOICE5, "Choice tp all survivors to rescue vehicle");
	menu.AddItem(CHOICE6, "Choice tp select player");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayTeleportMenu_0(int client)
{
	Menu menu = new Menu(MenuHandler_Teleport_0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Teleport player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	AddTargetsToMenu(menu, client, true, false);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayTeleportMenu_1(int client)
{
	if(!g_iTargetWho[client] || !IsClientInGame(g_iTargetWho[client]))
	{
		PrintToChat(client, "[SM] %t", "Player no longer available");
		DisplayTeleportMenu_0(client);
		return;
	}
	
	char name[MAX_NAME_LENGTH];
	GetClientName(g_iTargetWho[client], name, sizeof(name));
	
	Menu menu = new Menu(MenuHandler_Teleport_1, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Teleport player to", client, name);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice tp player to here");
	menu.AddItem(CHOICE2, "Choice tp player to start");
	menu.AddItem(CHOICE3, "Choice tp player to end");
	menu.AddItem(CHOICE4, "Choice tp player to finale");
	menu.AddItem(CHOICE5, "Choice tp player to rescue vehicle");
	
	AddTargetsToMenu(menu, client, true, false);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Teleport(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Teleport player", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayTeleportMenu(param);
	}
}

public int MenuHandler_Teleport(Menu menu, MenuAction action, int param1, int param2)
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
			Teleport(param1, 2, "@s", 0, "@me");
		else if (StrEqual(info, CHOICE2))
			Teleport(param1, 2, "@s", 0, "start");
		else if (StrEqual(info, CHOICE3))
			Teleport(param1, 2, "@s", 0, "end");
		else if (StrEqual(info, CHOICE4))
			Teleport(param1, 2, "@s", 0, "finale");
		else if (StrEqual(info, CHOICE5))
			Teleport(param1, 2, "@s", 0, "rescue");
		else if (StrEqual(info, CHOICE6))
		{
			DisplayTeleportMenu_0(param1);
			return 0;
		}
		
		DisplayTeleportMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp all survivors to self", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp all survivors to start", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp all survivors to end", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp all survivors to finale", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp all survivors to rescue vehicle", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp select player", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_Teleport_0(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayTeleportMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		int userid, target;
		
		menu.GetItem(param2, info, sizeof(info));
		
		userid = StringToInt(info);
			
		if ((target = GetClientOfUserId(userid)) == 0)
			PrintToChat(param1, "[SM] %t", "Player no longer available");
		else if (!CanUserTarget(param1, target))
			PrintToChat(param1, "[SM] %t", "Unable to target");
		else
		{
			g_iTargetWho[param1] = target;
			DisplayTeleportMenu_1(param1);
			return 0;
		}
		
		DisplayTeleportMenu_0(param1);
	}

	return 0;
}

public int MenuHandler_Teleport_1(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplayTeleportMenu_0(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		if (!IsClientInGame(g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Player no longer available");
			DisplayTeleportMenu_0(param1);
			return 0;
		}
		else if (!CanUserTarget(param1, g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Unable to target");
			DisplayTeleportMenu_0(param1);
			return 0;
		}
		else
		{
			char info[32];
			menu.GetItem(param2, info, sizeof(info));
			
			if (StrEqual(info, CHOICE1))
				Teleport(param1, 2, "", g_iTargetWho[param1], "look");
			else if (StrEqual(info, CHOICE2))
				Teleport(param1, 2, "", g_iTargetWho[param1], "start");
			else if (StrEqual(info, CHOICE3))
				Teleport(param1, 2, "", g_iTargetWho[param1], "end");
			else if (StrEqual(info, CHOICE4))
				Teleport(param1, 2, "", g_iTargetWho[param1], "finale");
			else if (StrEqual(info, CHOICE5))
				Teleport(param1, 2, "", g_iTargetWho[param1], "rescue");
			else
			{
				int userid, target;
				
				menu.GetItem(param2, info, sizeof(info));
				
				userid = StringToInt(info);
				
				if ((target = GetClientOfUserId(userid)) == 0)
					PrintToChat(param1, "[SM] %t", "Player no longer available");
				else if (!CanUserTarget(param1, target))
					PrintToChat(param1, "[SM] %t", "Unable to target");
				else
					Teleport(param1, 2, "", g_iTargetWho[param1], "", target);
			}
		}
		
		DisplayTeleportMenu_1(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp player to here", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp player to start", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp player to end", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp player to finale", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5)) 
		{
			Format(display, sizeof(display), "%T", "Choice tp player to rescue vehicle", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Teleport(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayTeleportMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_tp <#userid|name|position> [#userid|name|position]");
		}
		
		return Plugin_Handled;
	}
	else if(args == 1)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		Teleport(client, args, arg);
	}
	else if(args == 2)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		Teleport(client, args, arg, 0, arg2);
	}
	else if(args == 3)
	{
		float pos[3];
		float amount;
		int success;
		char buffer[2][16];
		
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		if(!client)
		{
			char arg2[MAX_TARGET_LENGTH];
			GetCmdArg(2, arg2, sizeof(arg2));
			
			Teleport(client, 2, arg, 0, arg2);
			return Plugin_Handled;
		}
		
		GetClientAbsOrigin(client, pos);
		
		if(arg[0] == '~')
		{
			if(strlen(arg) != 1)
			{
				ExplodeString(arg, "~", buffer, 2, 16);
				
				success = StringToFloatEx(buffer[1], amount);
				
				if(!success)
				{
					char arg2[MAX_TARGET_LENGTH];
					GetCmdArg(2, arg2, sizeof(arg2));
					
					Teleport(client, 2, arg, 0, arg2);
					return Plugin_Handled;
				}
				else
					pos[0] += amount;
			}
		}
		else
		{
			success = StringToFloatEx(arg, amount);
			
			if(!success)
			{
				char arg2[MAX_TARGET_LENGTH];
				GetCmdArg(2, arg2, sizeof(arg2));
				
				Teleport(client, 2, arg, 0, arg2);
				return Plugin_Handled;
			}
			else
				pos[0] = amount;
		}
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		if(arg2[0] == '~')
		{
			if(strlen(arg2) != 1)
			{
				ExplodeString(arg2, "~", buffer, 2, 16);
				
				success = StringToFloatEx(buffer[1], amount);
				
				if(!success)
				{
					Teleport(client, 2, arg, 0, arg2);
					return Plugin_Handled;
				}
				else
					pos[1] += amount;
			}
		}
		else
		{
			success = StringToFloatEx(arg2, amount);
			
			if(!success)
			{
				Teleport(client, 2, arg, 0, arg2);
				return Plugin_Handled;
			}
			else
				pos[1] = amount;
		}
		
		char arg3[MAX_TARGET_LENGTH];
		GetCmdArg(3, arg3, sizeof(arg3));
		
		if(arg3[0] == '~')
		{
			if(strlen(arg3) != 1)
			{
				ExplodeString(arg3, "~", buffer, 2, 16);
				
				success = StringToFloatEx(buffer[1], amount);
				
				if(!success)
				{
					Teleport(client, 2, arg, 0, arg2);
					return Plugin_Handled;
				}
				else
					pos[2] += amount;
			}
		}
		else
		{
			success = StringToFloatEx(arg3, amount);
			
			if(!success)
			{
				Teleport(client, 2, arg, 0, arg2);
				return Plugin_Handled;
			}
			else
				pos[2] = amount;
		}
		
		TeleportPos(client, "@me", pos);
	}
	else
	{
		bool rel[3] = {false, false, false};
		float pos[3];
		float amount;
		int success;
		char buffer[2][16];
		
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		if(arg2[0] == '~')
		{
			if(strlen(arg2) != 1)
			{
				ExplodeString(arg2, "~", buffer, 2, 16);
				
				success = StringToFloatEx(buffer[1], amount);
				
				if(!success)
				{
					Teleport(client, 2, arg, 0, arg2);
					return Plugin_Handled;
				}
				else
				{
					pos[0] = amount;
					rel[0] = true;
				}
			}
			else
			{
				pos[0] = 0.0;
				rel[0] = true;
			}
		}
		else
		{
			success = StringToFloatEx(arg2, amount);
			
			if(!success)
			{
				Teleport(client, 2, arg, 0, arg2);
				return Plugin_Handled;
			}
			else
				pos[0] = amount;
		}
		
		char arg3[MAX_TARGET_LENGTH];
		GetCmdArg(3, arg3, sizeof(arg3));
		
		if(arg3[0] == '~')
		{
			if(strlen(arg3) != 1)
			{
				ExplodeString(arg3, "~", buffer, 2, 16);
				
				success = StringToFloatEx(buffer[1], amount);
				
				if(!success)
				{
					Teleport(client, 2, arg, 0, arg2);
					return Plugin_Handled;
				}
				else
				{
					pos[1] = amount;
					rel[1] = true;
				}
			}
			else
			{
				pos[1] = 0.0;
				rel[1] = true;
			}
		}
		else
		{
			success = StringToFloatEx(arg3, amount);
			
			if(!success)
			{
				Teleport(client, 2, arg, 0, arg2);
				return Plugin_Handled;
			}
			else
				pos[1] = amount;
		}
			
		char arg4[MAX_TARGET_LENGTH];
		GetCmdArg(4, arg4, sizeof(arg4));
		
		if(arg4[0] == '~')
		{
			if(strlen(arg4) != 1)
			{
				ExplodeString(arg4, "~", buffer, 2, 16);
				
				success = StringToFloatEx(buffer[1], amount);
				
				if(!success)
				{
					Teleport(client, 2, arg, 0, arg2);
					return Plugin_Handled;
				}
				else
				{
					pos[2] = amount;
					rel[2] = true;
				}
			}
			else
			{
				pos[2] = 0.0;
				rel[2] = true;
			}
		}
		else
		{
			success = StringToFloatEx(arg4, amount);
			
			if(!success)
			{
				Teleport(client, 2, arg, 0, arg2);
				return Plugin_Handled;
			}
			else
				pos[2] = amount;
		}
		
		TeleportPos(client, arg, pos, rel);
	}
	
	return Plugin_Handled;
}

public Action Command_Warp(int client, int args)
{
	if (args < 1)
	{
		if (!client)
			return Plugin_Handled;
		
		Teleport(client, 2, "@s", 0, "@me");
	}
	else if (args == 1)
	{
		if (!client)
			return Plugin_Handled;
			
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		Teleport(client, 2, arg, 0, "@me");
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		Teleport(client, 2, arg, 0, arg2);
	}
	
	return Plugin_Handled;
}

void Teleport(int client, int args, char[] arg, int target = 0, char[] arg2 = "", int target2 = 0)
{
	if (args == 1)
	{
		if(!client)
		{
			ReplyToCommand(client, "[SM] Usage: sm_tp <#userid|name|position> [#userid|name|position]");
			return;
		}
		
		char name[MAX_NAME_LENGTH];
		GetClientName(client, name, sizeof(name));
		
		if(strcmp(arg, "look", false) == 0)
		{
			float pos[3];
			GetLookingPosition(client, pos);

			PerformTeleport(client, client, pos);
			
			ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", name, "Teleport pos here");
			return;
		}
		else if (strcmp(arg, "start", false) == 0)
		{
			float pos[3];
			if (!GetStartPosition(pos))
			{
				PrintToChat(client, "[SM] %t", "Unable to find start pos");
				return;
			}
			
			PerformTeleport(client, client, pos);
			L4D_WarpToValidPositionIfStuck(client);
			
			ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", name, "Teleport pos start");
			
			return;
		}
		else if (strcmp(arg, "end", false) == 0)
		{
			float pos[3];
			if (!GetEndPosition(pos))
			{
				PrintToChat(client, "[SM] %t", "Unable to find end pos");
				return;
			}
			
			PerformTeleport(client, client, pos);
			L4D_WarpToValidPositionIfStuck(client);
			
			ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", name, "Teleport pos end");
			
			return;
		}
		else if (strcmp(arg, "finale", false) == 0)
		{
			float pos[3];
			if (!GetFinalePosition(pos))
			{
				PrintToChat(client, "[SM] %t", "Unable to find finale pos");
				return;
			}
			
			PerformTeleport(client, client, pos);
			L4D_WarpToValidPositionIfStuck(client);
			
			ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", name, "Teleport pos finale");
			
			return;
		}
		else if (strcmp(arg, "rescue", false) == 0)
		{
			float pos[3];
			if (!GetRescueVehiclePosition(pos))
			{
				PrintToChat(client, "[SM] %t", "Unable to find rescue vehicle pos");
				return;
			}
			
			PerformTeleport(client, client, pos);
			L4D_WarpToValidPositionIfStuck(client);
			
			ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", name, "Teleport pos rescue vehicle");
			
			return;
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
						0,
						target_name,
						sizeof(target_name),
						tn_is_ml)) <= 0)
				{
					ReplyToTargetError(client, target_count);
					return;
				}
			}
			
			float pos[3];
			GetClientAbsOrigin(client, pos);

			for (int i = 0; i < target_count; i++)
			{
				GetClientAbsOrigin(target_list[i], pos);
				PerformTeleport(client, client, pos);
			}
			
			if (tn_is_ml)
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", name, target_name);
			}
			else
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", name, "_s", target_name);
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
					0,
					target_name,
					sizeof(target_name),
					tn_is_ml)) <= 0)
			{
				ReplyToTargetError(client, target_count);
				return;
			}
		}
		if(strcmp(arg2, "look", false) == 0)
		{
			float pos[3];
			GetLookingPosition(client, pos);

			for (int i = 0; i < target_count; i++)
			{
				PerformTeleport(client, target_list[i], pos);
			}
			
			if (tn_is_ml)
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", target_name, "Teleport pos here");
			}
			else
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, "Teleport pos here");
			}
			
			return;
		}
		else if (strcmp(arg2, "start", false) == 0)
		{
			float pos[3];
			if (!GetStartPosition(pos))
			{
				if(client)
					PrintToChat(client, "[SM] %t", "Unable to find start pos");
				else
					PrintToServer("[SM] %t", "Unable to find start pos");
				return;
			}
			
			for (int i = 0; i < target_count; i++)
			{
				PerformTeleport(client, target_list[i], pos);
				L4D_WarpToValidPositionIfStuck(target_list[i]);
			}
			
			if (tn_is_ml)
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", target_name, "Teleport pos start");
			}
			else
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, "Teleport pos start");
			}
			
			return;
		}
		else if (strcmp(arg2, "end", false) == 0)
		{
			float pos[3];
			if (!GetEndPosition(pos))
			{
				if(client)
					PrintToChat(client, "[SM] %t", "Unable to find end pos");
				else
					PrintToServer("[SM] %t", "Unable to find end pos");
				return;
			}
			
			for (int i = 0; i < target_count; i++)
			{
				PerformTeleport(client, target_list[i], pos);
				L4D_WarpToValidPositionIfStuck(target_list[i]);
			}
			
			if (tn_is_ml)
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", target_name, "Teleport pos end");
			}
			else
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, "Teleport pos end");
			}
			
			return;
		}
		else if (strcmp(arg2, "finale", false) == 0)
		{
			float pos[3];
			if (!GetFinalePosition(pos))
			{
				if(client)
					PrintToChat(client, "[SM] %t", "Unable to find finale pos");
				else
					PrintToServer("[SM] %t", "Unable to find finale pos");
				return;
			}
			
			for (int i = 0; i < target_count; i++)
			{
				PerformTeleport(client, target_list[i], pos);
				L4D_WarpToValidPositionIfStuck(target_list[i]);
			}
			
			if (tn_is_ml)
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", target_name, "Teleport pos finale");
			}
			else
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, "Teleport pos finale");
			}
			
			return;
		}
		else if (strcmp(arg2, "rescue", false) == 0)
		{
			float pos[3];
			if (!GetRescueVehiclePosition(pos))
			{
				if(client)
					PrintToChat(client, "[SM] %t", "Unable to find rescue vehicle pos");
				else
					PrintToServer("[SM] %t", "Unable to find rescue vehicle pos");
				return;
			}
			
			for (int i = 0; i < target_count; i++)
			{
				PerformTeleport(client, target_list[i], pos);
				L4D_WarpToValidPositionIfStuck(target_list[i]);
			}
			
			if (tn_is_ml)
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", target_name, "Teleport pos rescue vehicle");
			}
			else
			{
				ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, "Teleport pos rescue vehicle");
			}
			
			return;
		}
		else
		{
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
			
			float pos[3];
			
			for (int i = 0; i < target_count2; i++)
			{
				GetClientAbsOrigin(target_list2[i], pos);
				
				for (int j = 0; j < target_count; j++)
				{
					PerformTeleport(client, target_list[j], pos);
				}
			}
			
			if (tn_is_ml)
			{
				if(tn_is_ml2)
				{
					ShowActivity2(client, "[SM] ", "%t", "Teleported player", target_name, target_name2);
				}
				else
				{
					ShowActivity2(client, "[SM] ", "%t", "Teleported player", target_name, "_s" , target_name2);
				}
			}
			else
			{
				if(tn_is_ml2)
				{
					ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, target_name2);
				}
				else
				{
					ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, "_s", target_name2);
				}
			}
		}
	}
}

void TeleportPos(int client, char[] arg, float pos[3], bool relative[3] = {false, false, false})
{
	char target_name[MAX_TARGET_LENGTH];
	int target_list[MAXPLAYERS], target_count;
	bool tn_is_ml;
		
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
	
	float origin[3];
	float pos1[3];
	
	if(relative[0] || relative[1] || relative[2])
	{
		for (int i = 0; i < target_count; i++)
		{
			GetClientAbsOrigin(target_list[i], origin);
			if(relative[0])
				pos1[0] = origin[0] + pos[0];
			else
				pos1[0] = pos[0];
			if(relative[1])
				pos1[1] = origin[1] + pos[1];
			else
				pos1[1] = pos[1];
			if(relative[2])
				pos1[2] = origin[2] + pos[2];
			else
				pos1[2] = pos[2];
			
			PerformTeleport(client, target_list[i], pos1);
			
			GetClientName(target_list[i], target_name, MAX_NAME_LENGTH);
			ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, "Teleport pos vector", pos1[0], pos1[1], pos1[2]);
		}
	}
	else
	{
		for (int i = 0; i < target_count; i++)
		{
			PerformTeleport(client, target_list[i], pos);
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Teleported player", target_name, "Teleport pos vector", pos[0], pos[1], pos[2]);
		}
		else
		{
			ShowActivity2(client, "[SM] ", "%t", "Teleported player", "_s", target_name, "Teleport pos vector", pos[0], pos[1], pos[2]);
		}
	}
}

bool GetStartPosition(float position[3])
{
	ArrayList aList = new ArrayList();
	L4D_GetAllNavAreas(aList);
	int size = aList.Length;
	float pos[3];
	int c = 0;
	
	for (int i = 0; i < size; i++)
	{
		if (L4D_GetNavArea_SpawnAttributes(aList.Get(i)) & NAV_SPAWN_CHECKPOINT)
		{
			if ((L4D2Direct_GetTerrorNavAreaFlow(aList.Get(i)) / L4D2Direct_GetMapMaxFlowDistance()) <= 0.1)
			{
				L4D_GetNavAreaCenter(aList.Get(i), position);
				
				pos[0] += position[0];
				pos[1] += position[1];
				pos[2] += position[2];
				c++;
			}
		}
	}
	if (c)
	{
		position[0] = pos[0] / float(c);
		position[1] = pos[1] / float(c);
		position[2] = pos[2] / float(c);
	}
	else
	{
		return false;
	}
		
	if (L4D_GetNearestNavArea(position))
	{
		L4D_FindRandomSpot(L4D_GetNearestNavArea(position), position);
		L4D_GetNavAreaCenter(L4D_GetNearestNavArea(position), position);
	}
	
	return true;
}

bool GetEndPosition(float position[3])
{
	ArrayList aList = new ArrayList();
	L4D_GetAllNavAreas(aList);
	int size = aList.Length;
	float pos[3];
	int c = 0;
	
	for (int i = 0; i < size; i++)
	{
		if (L4D_GetNavArea_SpawnAttributes(aList.Get(i)) & NAV_SPAWN_CHECKPOINT)
		{
			if ((L4D2Direct_GetTerrorNavAreaFlow(aList.Get(i)) / L4D2Direct_GetMapMaxFlowDistance()) >= 0.9)
			{
				L4D_GetNavAreaCenter(aList.Get(i), position);
				
				pos[0] += position[0];
				pos[1] += position[1];
				pos[2] += position[2];
				c++;
			}
		}
	}
	if (c)
	{
		position[0] = pos[0] / float(c);
		position[1] = pos[1] / float(c);
		position[2] = pos[2] / float(c);
	}
	else
	{
		return false;
	}
	
	if (L4D_GetNearestNavArea(position))
	{
		L4D_FindRandomSpot(L4D_GetNearestNavArea(position), position);
		L4D_GetNavAreaCenter(L4D_GetNearestNavArea(position), position);
	}
	
	return true;
}

bool GetFinalePosition(float position[3])
{
	int entity = -1;
	
	while ((entity = FindEntityByClassname(entity, "trigger_finale")) != -1)
	{
		GetEntPropVector(entity, Prop_Send, "m_vecOrigin", position);
		if (L4D_GetNearestNavArea(position))
		{
			if (L4D_GetNavArea_SpawnAttributes(L4D_GetNearestNavArea(position)) & NAV_SPAWN_FINALE)
			{
				break;
			}
		}	
	}
	if (entity == -1)
	{
		while ((entity = FindEntityByClassname(entity, "func_button")) != INVALID_ENT_REFERENCE)
		{
			GetEntPropVector(entity, Prop_Send, "m_vecOrigin", position);
			if (L4D_GetNearestNavArea(position))
			{
				if (L4D_GetNavArea_SpawnAttributes(L4D_GetNearestNavArea(position)) & NAV_SPAWN_FINALE)
				{
					break;
				}
			}
		}
	}
	if (entity == -1)
	{
		return false;
	}
	
	if (L4D_GetNearestNavArea(position))
	{
		L4D_FindRandomSpot(L4D_GetNearestNavArea(position), position);
		L4D_GetNavAreaCenter(L4D_GetNearestNavArea(position), position);
	}
	
	return true;
}

bool GetRescueVehiclePosition(float position[3])
{
	if(!L4D_IsMissionFinalMap(true))
		return false;
	
	ArrayList aList = new ArrayList();
	L4D_GetAllNavAreas(aList);
	int size = aList.Length;
	float pos[3];
	int c = 0;
	
	for (int i = 0; i < size; i++)
	{
		if (L4D_GetNavArea_SpawnAttributes(aList.Get(i)) & NAV_SPAWN_RESCUE_VEHICLE)
		{
			L4D_GetNavAreaCenter(aList.Get(i), position);
			
			pos[0] += position[0];
			pos[1] += position[1];
			pos[2] += position[2];
			c++;
		}
	}
	
	if (L4D_GetNearestNavArea(position))
	{
		L4D_FindRandomSpot(L4D_GetNearestNavArea(position), position);
		L4D_GetNavAreaCenter(L4D_GetNearestNavArea(position), position);
	}
	
	int entity = -1;
	
	if(!c)
	{
		while ((entity = FindEntityByClassname(entity, "trigger_escape")) != -1)
		{
			GetEntPropVector(entity, Prop_Send, "m_vecOrigin", position);
			if (L4D_GetNearestNavArea(position))
			{
				L4D_FindRandomSpot(L4D_GetNearestNavArea(position), position);
				L4D_GetNavAreaCenter(L4D_GetNearestNavArea(position), position);
				
				pos[0] += position[0];
				pos[1] += position[1];
				pos[2] += position[2];
				c++;
			}	
		}
	}
	
	if(!c)
	{
		entity = -1;
		while ((entity = FindEntityByClassname(entity, "func_button")) != INVALID_ENT_REFERENCE)
		{
			
			if (GetEntProp(entity, Prop_Data, "m_iEntireTeam") == 2 && L4D_GetNearestNavArea(position))
			{
				GetEntPropVector(entity, Prop_Send, "m_vecOrigin", position);
				
				L4D_FindRandomSpot(L4D_GetNearestNavArea(position), position);
				L4D_GetNavAreaCenter(L4D_GetNearestNavArea(position), position);
				
				pos[0] += position[0];
				pos[1] += position[1];
				pos[2] += position[2];
				c++;
			}	
		}
	}
	
	if (c)
	{
		position[0] = pos[0] / float(c);
		position[1] = pos[1] / float(c);
		position[2] = pos[2] / float(c);
	}
	else
	{
		return false;
	}
	
	return true;
}