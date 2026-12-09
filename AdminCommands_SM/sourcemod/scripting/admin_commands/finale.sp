/*
 * SourceMod Admin Commands Plugin
 * Provides Finale functionality
*/

void PerformFinaleStart()
{	
	int finale = FindEntityByClassname(-1, "trigger_finale");
	
	if(finale != -1)
	{
		char map[64];
		GetCurrentMap(map, sizeof(map));
		
		if(strcmp(map, "c2m5_concert") == 0)
		{
			int ent = -1;
			while((ent = FindEntityByClassname(ent, "func_button")) != -1)
				AcceptEntityInput(ent, "Press");
			
			if(!L4D_AreAllSurvivorsInFinaleArea())
			{
				while((ent = FindEntityByClassname(ent, "logic_relay")) != -1)
				{
					GetEntPropString(ent, Prop_Data, "m_iName", map, sizeof(map));
					if(strcmp(map, "stadium_entrance_door_relay") == 0)
					{
						AcceptEntityInput(ent, "Disable");
						break;
					}
				}
			}
		}
		
		int nav_saved[MAXPLAYERS+1] = {0,...};
		int flags_saved[MAXPLAYERS+1] = {0,...};
		
		for(int i = 1; i <= MaxClients; i++)
		{
			if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR && IsPlayerAlive(i))
			{
				float pos[3];
				GetEntPropVector(i, Prop_Send, "m_vecOrigin", pos);
				int nav = L4D_GetNearestNavArea(pos);
				if(nav > 0)
				{
					nav_saved[i] = nav;
					flags_saved[i] = L4D_GetNavArea_SpawnAttributes(view_as<Address>(nav));
					L4D_SetNavArea_SpawnAttributes(view_as<Address>(nav), NAV_SPAWN_FINALE);
				}
			}
		}
		
		AcceptEntityInput(finale, "ForceFinaleStart");
		
		for(int i = 1; i <= MaxClients; i++)
		{
			if(nav_saved[i] > 0)
			{
				L4D_SetNavArea_SpawnAttributes(view_as<Address>(nav_saved[i]), flags_saved[i]);
			}
		}
	}
}

void PerformFinaleRescue()
{
	PerformFinaleStart();
	
	int finale = FindEntityByClassname(-1, "trigger_finale");
	
	if(finale != -1)
	{
		AcceptEntityInput(finale, "FinaleEscapeStarted");
		
		L4D2_ExecVScriptCode("\
		EntFire(\"relay_car_ready\", \"Trigger\");\
		NavMesh.UnblockRescueVehicleNav();\
		");
		
		L4D2_ChangeFinaleStage(FINALE_HORDE_ESCAPE, "");
	}
}

void PerformFinaleNext()
{
	L4D2_ForceNextStage();
}

void PerformEndGame()
{
	int finale = CreateEntityByName("trigger_finale");
	
	DispatchKeyValue(finale, "disableshadows", "1");
	DispatchKeyValue(finale, "model", "models/props/terror/hamradio.mdl");
	DispatchKeyValue(finale, "skin", "0");
	DispatchKeyValue(finale, "VersusTravelCompletion", "0.2");
	DispatchSpawn(finale);
	
	int fade = CreateEntityByName("env_fade");
	
	DispatchKeyValue(fade, "duration", "0");
	DispatchKeyValue(fade, "holdtime", "0");
	DispatchKeyValue(fade, "renderamt", "255");
	DispatchKeyValue(fade, "rendercolor", "0 0 0");
	DispatchKeyValue(fade, "spawnflags", "8");
	DispatchSpawn(fade);
	
	int outtro = CreateEntityByName("env_outtro_stats");
	DispatchSpawn(outtro);
	
	int gameevent = CreateEntityByName("info_game_event_proxy");
	
	DispatchKeyValue(gameevent, "event_name", "gameinstructor_nodraw");
	DispatchKeyValue(gameevent, "range", "0");
	DispatchKeyValue(gameevent, "spawnflags", "0");
	DispatchKeyValue(gameevent, "targetname", "ad_temp");
	DispatchSpawn(gameevent);
	AcceptEntityInput(gameevent, "GenerateGameEvent");
	RemoveEntity(gameevent);
	
	for(int i = 1; i <= MaxClients; i++)
	{
		if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR)
			SetEntProp(i, Prop_Data, "m_takedamage", 0);
	}
	
	AcceptEntityInput(finale, "FinaleEscapeFinished");
	AcceptEntityInput(finale, "FinaleEscapeForceSurvivorPositions");
	AcceptEntityInput(outtro, "RollStatsCrawl");
	
	SetVariantString("255");
	AcceptEntityInput(fade, "Alpha");
	AcceptEntityInput(fade, "Fade");
}

void PerformEndRound(int method = 0)
{
	if(method == 0)
	{
		L4D2_ExecVScriptCode("\
		DirectorScript.GetDirectorOptions().A_CustomFinale_StageCount <- 1;\
		DirectorScript.GetDirectorOptions().A_CustomFinale1 <- 8;\
		DirectorScript.GetDirectorOptions().A_CustomFinaleValue1 <- 0;\
		");
		
		int info_dir = FindEntityByClassname(-1, "info_director");
		
		if(info_dir <= 0)
		{
			info_dir = CreateEntityByName("info_director");
			AcceptEntityInput(info_dir, "ScriptedPanicEvent");
			AcceptEntityInput(info_dir, "Kill");
		}
		else
			AcceptEntityInput(info_dir, "ScriptedPanicEvent");
	}
	else
	{
		for(int i = 1; i <= MaxClients; i++)
		{
			if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_SURVIVOR && IsPlayerAlive(i))
				ForcePlayerSuicide(i);
		}
	}
}

void DisplayFinaleMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Finale, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Trigger finale", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice force finale start");
	menu.AddItem(CHOICE2, "Choice force finale rescue arrive");
	menu.AddItem(CHOICE3, "Choice force next stage");
	menu.AddItem(CHOICE4, "Choice game end");
	menu.AddItem(CHOICE5, "Choice round end 1");
	menu.AddItem(CHOICE6, "Choice round end 2");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Finale(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Trigger finale", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayFinaleMenu(param);
	}
}

public int MenuHandler_Finale(Menu menu, MenuAction action, int param1, int param2)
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
			if(L4D_IsMissionFinalMap(true) && L4D2_GetCurrentFinaleStage() == FINALE_NONE)
			{
				PerformFinaleStart();
				ShowActivity2(param1, "[SM] ", "%t", "Forced finale start");
			}
		}
		else if(StrEqual(info, CHOICE2))
		{
			int stage = L4D2_GetCurrentFinaleStage();
			if(L4D_IsMissionFinalMap(true) && stage != FINALE_HORDE_ESCAPE && stage != FINALE_GAUNTLET_ESCAPE)
			{
				PerformFinaleRescue();
				ShowActivity2(param1, "[SM] ", "%t", "Forced finale rescue arrive");
			}
		}
		else if(StrEqual(info, CHOICE3))
		{
			int stage = L4D2_GetCurrentFinaleStage();
			if(L4D_IsMissionFinalMap(true) && stage != FINALE_NONE && stage != FINALE_HORDE_ESCAPE && stage != FINALE_GAUNTLET_ESCAPE)
			{
				PerformFinaleNext();
				ShowActivity2(param1, "[SM] ", "%t", "Forced finale to next stage");
			}
		}
		else if(StrEqual(info, CHOICE4))
		{
			PerformEndGame();
			ShowActivity2(param1, "[SM] ", "%t", "Forced game end");
		}
		else if(StrEqual(info, CHOICE5))
		{
			PerformEndRound();
			ShowActivity2(param1, "[SM] ", "%t", "Forced round end");
		}
		else if(StrEqual(info, CHOICE6))
		{
			PerformEndRound(1);
			ShowActivity2(param1, "[SM] ", "%t", "Forced round end");
		}
		
		DisplayFinaleMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice force finale start", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice force finale rescue arrive", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice force next stage", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice game end", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice round end 1", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice round end 2", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public Action Command_Finale(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayFinaleMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_finale <start|rescue|next>");
		}
		return Plugin_Handled;
	}
	
	if (!L4D_IsMissionFinalMap(true))
		return Plugin_Handled;

	char arg[MAX_TARGET_LENGTH];
	GetCmdArg(1, arg, sizeof(arg));
	
	for (int i = 0; i < MAX_TARGET_LENGTH; i++)
		arg[i] = CharToLower(arg[i]);
		
	if (strcmp(arg, "start") == 0)
	{
		if(L4D2_GetCurrentFinaleStage() == FINALE_NONE)
		{
			PerformFinaleStart();
			ShowActivity2(client, "[SM] ", "%t", "Forced finale start");
		}
	}
	else if (strcmp(arg, "rescue") == 0)
	{
		int stage = L4D2_GetCurrentFinaleStage();
		if(stage != FINALE_HORDE_ESCAPE && stage != FINALE_GAUNTLET_ESCAPE)
		{
			PerformFinaleRescue();
			ShowActivity2(client, "[SM] ", "%t", "Forced finale rescue arrive");
		}
	}
	else if (strcmp(arg, "next") == 0)
	{
		int stage = L4D2_GetCurrentFinaleStage();
		if(stage != FINALE_NONE && stage != FINALE_HORDE_ESCAPE && stage != FINALE_GAUNTLET_ESCAPE)
		{
			PerformFinaleNext();
			ShowActivity2(client, "[SM] ", "%t", "Forced finale to next stage");
		}
	}

	return Plugin_Handled;
}

public Action Command_EndGame(int client, int args)
{
	PerformEndGame();
	ShowActivity2(client, "[SM] ", "%t", "Forced game end");

	return Plugin_Handled;
}

public Action Command_EndRound(int client, int args)
{
	if (args < 1)
	{
		PerformEndRound();
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		int choice = 0;
		
		if (StringToIntEx(arg, choice) > 0)
		{
			PerformEndRound(choice);
		}
		else
		{
			PerformEndRound();
		}
	}
	
	ShowActivity2(client, "[SM] ", "%t", "Forced round end");
	return Plugin_Handled;
}