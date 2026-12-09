/*
 * SourceMod Admin Commands Plugin
 * Provides Timescale functionality
*/

int entref_func_timescale = INVALID_ENT_REFERENCE;

void PerformTimescale(int client, float scale, float duration = 0.0)
{
	LogAction(client, -1, "\"%L\" changed timescale to \"%.2f\"", client, scale);
	
	int func_timescale = EntRefToEntIndex(entref_func_timescale);
	if(func_timescale == -1)
	{
		int ent = 0;
		char name[32];
		while((ent = FindEntityByClassname(ent, "func_timescale")) != -1)
		{
			GetEntPropString(ent, Prop_Data, "m_iName", name, sizeof(name));
			
			if(strcmp(name, "admincommands_timescale") == 0)
			{
				func_timescale = ent;
				break;
			}
		}
	}
		
	if(func_timescale == -1)
	{
		func_timescale = CreateEntityByName("func_timescale");
		DispatchKeyValue(func_timescale, "targetname", "admincommands_timescale");
		DispatchKeyValue(func_timescale, "desiredTimescale", "1.0");
		DispatchKeyValue(func_timescale, "acceleration", "2.0");
		DispatchKeyValue(func_timescale, "minBlendRate", "1.0");
		DispatchKeyValue(func_timescale, "blendDeltaMultiplier", "2.0");
		DispatchSpawn(func_timescale);
	}
	
	if(!IsValidEntity(func_timescale))
		return;
	
	SetEntPropFloat(func_timescale, Prop_Data, "m_flDesiredTimescale", scale);
	SetEntPropFloat(func_timescale, Prop_Data, "m_flAcceleration", 2.0);
	SetEntPropFloat(func_timescale, Prop_Data, "m_flMinBlendRate", 1.0);
	SetEntPropFloat(func_timescale, Prop_Data, "m_flBlendDeltaMultiplier", 2.0);
	
	if(scale == 1.0)
	{
		AcceptEntityInput(func_timescale, "Start");
		AcceptEntityInput(func_timescale, "Stop");
	}
	else
	{
		AcceptEntityInput(func_timescale, "Stop");
		AcceptEntityInput(func_timescale, "Start");
	}
	
	if(duration > 0.0)
	{
		CreateTimer(duration * scale, Timer_ResetTimescale, EntIndexToEntRef(client), TIMER_FLAG_NO_MAPCHANGE);
	}
}

public Action Timer_ResetTimescale(Handle timer, int client_ref)
{
	int client = EntRefToEntIndex(client_ref);
	
	if(client == INVALID_ENT_REFERENCE)
		client = 0;
	
	Timescale(client, "1.0");
	
	return Plugin_Stop; // Stop the timer, or use Plugin_Continue to repeat
}

void DisplayTimescaleMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Timescale, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Change Timescale", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem("1.0", "1.0");
	menu.AddItem("0.1", "0.1");
	menu.AddItem("0.5", "0.5");
	menu.AddItem("1.5", "1.5");
	menu.AddItem("2.0", "2.0");
	menu.AddItem("5.0", "5.0");
	menu.AddItem("10.0", "10.0");
	menu.AddItem("15.0", "15.0");
	menu.AddItem("30.0", "30.0");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Timescale(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Change Timescale", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayTimescaleMenu(param);
	}
}

public int MenuHandler_Timescale(Menu menu, MenuAction action, int param1, int param2)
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
		
		Timescale(param1, info);
		
		DisplayTimescaleMenu(param1);
	}
	/*else if (action == MenuAction_DisplayItem)
	{
		
	}*/

	return 0;
}

public Action Command_Timescale(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayTimescaleMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_timescale <scale> [duration]");
		}
		return Plugin_Handled;
	}
	else if(args == 1)
	{
		char arg[32];
		GetCmdArg(1, arg, sizeof(arg));
		
		if(strcmp(arg, "slow", false) == 0)
			Timescale(client, "0.5");
		else if (strcmp(arg, "fast", false) == 0)
			Timescale(client, "1.5");
		else if (strcmp(arg, "normal", false) == 0 || strcmp(arg, "resume", false) == 0)
			Timescale(client, "1.0");
		else
			Timescale(client, arg);
	}
	else
	{
		char arg[32];
		GetCmdArg(1, arg, sizeof(arg));
		char arg2[32];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		if(strcmp(arg, "slow", false) == 0)
			Timescale(client, "0.5", arg2);
		else if (strcmp(arg, "fast", false) == 0)
			Timescale(client, "1.5", arg2);
		else if (strcmp(arg, "normal", false) == 0 || strcmp(arg, "resume", false) == 0)
			Timescale(client, "1.0", arg2);
		else
			Timescale(client, arg, arg2);
	}
	
	return Plugin_Handled;
}

void Timescale(int client, char[] arg, char[] arg2 = "")
{
	float scale;
	if (StringToFloatEx(arg, scale) <= 0)
		return;
	
	if(scale < 0.1)
		scale = 0.1;
	else if (scale > 30.0)
		scale = 30.0;
	
	float duration;
	if (StringToFloatEx(arg2, duration) <= 0)
		duration = 0.0;
		
	PerformTimescale(client, scale, duration);
	
	ShowActivity2(client, "[SM] ", "%t", "Changed timescale", scale);
}