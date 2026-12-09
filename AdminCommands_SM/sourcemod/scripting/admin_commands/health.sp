/*
 * SourceMod Admin Commands Plugin
 * Provides Set Health functionality
*/

int HealthType[MAXPLAYERS+1] = {0};

enum 
{
	HEALTH_NONE = 0,
	HEALTH_RAW,
	HEALTH_TEMP,
	HEALTH_MAX,
}

bool PerformSetRawHealth(int client, int target, int amount)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" set raw health of \"%L\"", client, target);
	
	SetEntityHealth(target, amount);
	
	return true;
}

bool PerformSetTempHealth(int client, int target, float amount)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" set temp health of \"%L\"", client, target);
	
	if(amount > 200.0)
		L4D_SetPlayerTempHealthFloat(target, amount);
	else
	{
		SetEntPropFloat(target, Prop_Send, "m_healthBuffer", amount+0.5);
		SetEntPropFloat(target, Prop_Send, "m_healthBufferTime", GetGameTime());
	}
	
	return true;
}

bool PerformSetMaxHealth(int client, int target, int amount)
{
	if(!target)
		return false;
		
	LogAction(client, target, "\"%L\" set max health of \"%L\"", client, target);
	
	SetEntProp(target, Prop_Send, "m_iMaxHealth", amount);
	
	return true;
}

void DisplayHealthMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Health, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Set health", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	AddTargetsToMenu(menu, client, true, true);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayHealthMenu_0(int client)
{
	Menu menu = new Menu(MenuHandler_Health_0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Set health", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice raw health");
	menu.AddItem(CHOICE2, "Choice temp health");
	menu.AddItem(CHOICE3, "Choice max health");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Health(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Set health", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayHealthMenu(param);
	}
}

public int MenuHandler_Health(Menu menu, MenuAction action, int param1, int param2)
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
		else if (!IsPlayerAlive(target))
		{
			PrintToChat(param1, "[SM] %t", "Player no longer available");
		}
		else
		{
			HealthType[param1] = HEALTH_NONE;
			g_iTargetWho[param1] = target;
			DisplayHealthMenu_0(param1);
			return 0;
		}
		
		DisplayHealthMenu(param1);
	}

	return 0;
}

public int MenuHandler_Health_0(Menu menu, MenuAction action, int param1, int param2)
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
		if(!IsClientInGame(g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Player no longer available");
			DisplayHealthMenu(param1);
			return 0;
		}
		else if (!IsPlayerAlive(g_iTargetWho[param1]))
		{
			PrintToChat(param1, "[SM] %t", "Player no longer available");
			DisplayHealthMenu(param1);
			return 0;
		}
		
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
		{
			HealthType[param1] = HEALTH_RAW;
			PrintToChat(param1, "[SM] %t", "Set health hint", g_iTargetWho[param1], "raw health");
		}
		else if (StrEqual(info, CHOICE2))
		{
			if(GetClientTeam(g_iTargetWho[param1]) == L4D_TEAM_SURVIVOR)
			{
				HealthType[param1] = HEALTH_TEMP;
				PrintToChat(param1, "[SM] %t", "Set health hint", g_iTargetWho[param1], "temp health");
			}
		}
		else if (StrEqual(info, CHOICE3))
		{
			HealthType[param1] = HEALTH_MAX;
			PrintToChat(param1, "[SM] %t", "Set health hint", g_iTargetWho[param1], "max health");
		}
		
		DisplayHealthMenu_0(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice raw health", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice temp health", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice max health", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Health(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayHealthMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_setrawhealth <#userid|name> <amount>");
			ReplyToCommand(client, "[SM] Usage: sm_settemphealth <#userid|name> <amount>");
			ReplyToCommand(client, "[SM] Usage: sm_setmaxhealth <#userid|name> <amount>");
		}
		return Plugin_Handled;
	}
	else
	{
		if(!g_iTargetWho[client])
			PrintToChat(client, "[SM] %t", "Player no longer available");
		if(!IsClientInGame(g_iTargetWho[client]))
			PrintToChat(client, "[SM] %t", "Player no longer available");
		else if (!IsPlayerAlive(g_iTargetWho[client]))
			PrintToChat(client, "[SM] %t", "Player no longer available");
		else
		{
			char arg[MAX_TARGET_LENGTH];
			GetCmdArg(1, arg, sizeof(arg));
			
			if(HealthType[client] == HEALTH_RAW)
			{
				SetRawHealth(client, 2, "", g_iTargetWho[client], arg)
			}
			else if (HealthType[client] == HEALTH_TEMP)
			{
				SetTempHealth(client, 2, "", g_iTargetWho[client], arg)
			}
			else if (HealthType[client] == HEALTH_MAX)
			{
				SetMaxHealth(client, 2, "", g_iTargetWho[client], arg)
			}
			else
			{
				PrintToChat(client, "[SM] %t", "Invalid health type");
			}
		}
	}
	
	return Plugin_Handled;
}

public Action Command_SetRawHealth(int client, int args)
{
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_setrawhealth <#userid|name> <amount>");
		
		return Plugin_Handled;
	}
	else if (args == 1)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		SetRawHealth(client, args, arg, 0);
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		SetRawHealth(client, args, arg, 0, arg2);
	}
	
	return Plugin_Handled;
}

public Action Command_SetTempHealth(int client, int args)
{
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_settemphealth <#userid|name> <amount>");
		
		return Plugin_Handled;
	}
	else if (args == 1)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		SetTempHealth(client, args, arg, 0);
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		SetTempHealth(client, args, arg, 0, arg2);
	}
	
	return Plugin_Handled;
}

public Action Command_SetMaxHealth(int client, int args)
{
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_setmaxhealth <#userid|name> <amount>");
		
		return Plugin_Handled;
	}
	else if (args == 1)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		SetMaxHealth(client, args, arg, 0);
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		SetMaxHealth(client, args, arg, 0, arg2);
	}
	
	return Plugin_Handled;
}

void SetRawHealth(int client, int args, char[] arg, int target, char[] arg2 = "")
{
	if(args == 1)
	{
		if(!client)
		{
			ReplyToCommand(client, "[SM] Usage: sm_setrawhealth <#userid|name> <amount>");
			return;
		}
		
		int amount;
		int success = StringToIntEx(arg, amount);
		
		if(success)
		{
			PerformSetRawHealth(client, client, amount);
			char name[MAX_TARGET_LENGTH];
			GetClientName(client, name, sizeof(name));
			ShowActivity2(client, "[SM] ", "%t", "Set player raw health", "_s", name, amount);
		}
		else
			ReplyToCommand(client, "[SM] Usage: sm_setrawhealth <#userid|name> <amount>");
	}
	else
	{
		int amount;
		int success = StringToIntEx(arg2, amount);
		
		if(!success)
		{
			PrintToChat(client, "[SM] %t", "Invalid Amount");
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
		
		for (int i = 0; i < target_count; i++)
		{
			PerformSetRawHealth(client, target_list[i], amount);
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Set player raw health", target_name, amount);
		}
		else
		{
			ShowActivity2(client, "[SM] ", "%t", "Set player raw health", "_s", target_name, amount);
		}
	}
}

void SetTempHealth(int client, int args, char[] arg, int target, char[] arg2 = "")
{
	if(args == 1)
	{
		if(!client)
		{
			ReplyToCommand(client, "[SM] Usage: sm_settemphealth <#userid|name> <amount>");
			return;
		}
		
		float amount;
		int success = StringToFloatEx(arg, amount);
		
		if(success)
		{
			PerformSetTempHealth(client, client, amount);
			char name[MAX_TARGET_LENGTH];
			GetClientName(client, name, sizeof(name));
			ShowActivity2(client, "[SM] ", "%t", "Set player temp health", "_s", name, amount);
		}
		else
			ReplyToCommand(client, "[SM] Usage: sm_settemphealth <#userid|name> <amount>");
	}
	else
	{
		float amount;
		int success = StringToFloatEx(arg2, amount);
		
		if(!success)
		{
			PrintToChat(client, "[SM] %t", "Invalid Amount");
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
		
		for (int i = 0; i < target_count; i++)
		{
			PerformSetTempHealth(client, target_list[i], amount);
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Set player temp health", target_name, amount);
		}
		else
		{
			ShowActivity2(client, "[SM] ", "%t", "Set player temp health", "_s", target_name, amount);
		}
	}
}

void SetMaxHealth(int client, int args, char[] arg, int target, char[] arg2 = "")
{
	if(args == 1)
	{
		if(!client)
		{
			ReplyToCommand(client, "[SM] Usage: sm_setmaxhealth <#userid|name> <amount>");
			return;
		}
		
		int amount;
		int success = StringToIntEx(arg, amount);
		
		if(success)
		{
			PerformSetMaxHealth(client, client, amount);
			char name[MAX_TARGET_LENGTH];
			GetClientName(client, name, sizeof(name));
			ShowActivity2(client, "[SM] ", "%t", "Set player max health", "_s", name, amount);
		}
		else
			ReplyToCommand(client, "[SM] Usage: sm_setmaxhealth <#userid|name> <amount>");
	}
	else
	{
		int amount;
		int success = StringToIntEx(arg2, amount);
		
		if(!success)
		{
			PrintToChat(client, "[SM] %t", "Invalid Amount");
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
		
		for (int i = 0; i < target_count; i++)
		{
			PerformSetMaxHealth(client, target_list[i], amount);
		}
		
		if (tn_is_ml)
		{
			ShowActivity2(client, "[SM] ", "%t", "Set player max health", target_name, amount);
		}
		else
		{
			ShowActivity2(client, "[SM] ", "%t", "Set player max health", "_s", target_name, amount);
		}
	}
}