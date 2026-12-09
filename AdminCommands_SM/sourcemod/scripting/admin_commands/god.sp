/*
 * SourceMod Admin Commands Plugin
 * Provides God functionality
*/

bool IsGod[MAXPLAYERS+1] = {false};

void PerformGod(int client, int target)
{
	if(!target)
		return;
		
	LogAction(client, target, "\"%L\" toggled god on \"%L\"", client, target);
	
	SDKUnhook(target, SDKHook_OnTakeDamage, OnTakeDamage_God);
	SDKHook(target, SDKHook_OnTakeDamage, OnTakeDamage_God);
	
	IsGod[target] = !IsGod[target];
}

void PerformUnGod(int client)
{
	LogAction(client, -1, "\"%L\" reset god mode", client);
	
	for(int i = 1; i <= MaxClients; i++)
		IsGod[i] = false;
}

public void OnClientPostAdminCheck(int client)
{
	SDKHook(client, SDKHook_OnTakeDamage, OnTakeDamage_God);
}

public Action OnTakeDamage_God(int client, int &attacker, int &inflictor, float &damage, int &damagetype, int &weapon, float damageForce[3], float damagePosition[3], int damagecustom)
{
	if(IsGod[client])
	{
		damage = 0.0;
		return Plugin_Changed;
	}
	
	return Plugin_Continue;
}

void DisplayGodMenu(int client)
{
	Menu menu = new Menu(MenuHandler_God, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "God player", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice reset god mode");
	AddTargetsToMenu(menu, client, true, false);
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_God(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "God player", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayGodMenu(param);
	}
}

public int MenuHandler_God(Menu menu, MenuAction action, int param1, int param2)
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
			PerformUnGod(param1);
			ShowActivity2(param1, "[SM] ", "%t", "Reset god mode");
		}
		else
		{
			userid = StringToInt(info);
			
			if ((target = GetClientOfUserId(userid)) == 0)
				PrintToChat(param1, "[SM] %t", "Player no longer available");
			else if (!CanUserTarget(param1, target))
				PrintToChat(param1, "[SM] %t", "Unable to target");
			else
			{
				char name[MAX_NAME_LENGTH];
				GetClientName(target, name, sizeof(name));
				PerformGod(param1, target);
				ShowActivity2(param1, "[SM] ", "%t", "Toggled god on target", "_s", name);
			}
		}
		DisplayGodMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice reset god mode", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_God(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayGodMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_god <#userid|name>");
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
			COMMAND_FILTER_CONNECTED,
			target_name,
			sizeof(target_name),
			tn_is_ml)) <= 0)
	{
		ReplyToTargetError(client, target_count);
		return Plugin_Handled;
	}

	for (int i = 0; i < target_count; i++)
	{
		PerformGod(client, target_list[i]);
	}
	
	if (tn_is_ml)
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled god on target", target_name);
	}
	else
	{
		ShowActivity2(client, "[SM] ", "%t", "Toggled god on target", "_s", target_name);
	}

	return Plugin_Handled;
}

public Action Command_UnGod(int client, int args)
{
	PerformUnGod(client);
	ShowActivity2(client, "[SM] ", "%t", "Reset god mode");

	return Plugin_Handled;
}