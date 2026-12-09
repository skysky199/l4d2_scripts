/*
 * SourceMod Admin Commands Plugin
 * Provides Spawn Zombie functionality
*/

bool Z_Spawn_Auto[MAXPLAYERS+1] = {false};

bool PerformZSpawn(int client, int type, char[] infected, bool isauto = false)
{
	LogAction(client, -1, "\"%L\" spawned \"%s\"", client, infected);
	
	float pos[3];
	if(!client || isauto)
	{
		if(!L4D_GetRandomPZSpawnPosition(client, type, 10, pos))
			return false;
	}
	else
		GetLookingPosition(client, pos);
	
	if(0 < type < 7)
	{
		int old_num = 0;
	
		for(int i = 1; i <= MaxClients; i++)
		{
			if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_INFECTED)
				old_num++;
		}
		
		//Temporary increase the in-game special limit to above sv_maxplayers.
		L4D2_ExecVScriptCode("\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		DirectorScript.AC_ZSpwan_Cache <-\n\
		{\n\
			MaxSpecials = \"MaxSpecials\" in DOTable ? DOTable.MaxSpecials : null,\n\
			cm_MaxSpecials = \"cm_MaxSpecials\" in DOTable ? DOTable.cm_MaxSpecials : null,\n\
		};\n\
		DOTable.MaxSpecials <- 99;\n\
		DOTable.cm_MaxSpecials <- 99;\n\
		");
		
		L4D2_SpawnSpecial(type, pos, NULL_VECTOR);
		
		L4D2_ExecVScriptCode("\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		foreach(n, v in DirectorScript.AC_ZSpwan_Cache)\n\
		{\n\
			if(n in DOTable && DOTable[n] == 99)\n\
			{\n\
				if(v == null)\n\
					delete DOTable[n];\n\
				else\n\
					DOTable[n] <- v;\n\
			}\n\
		}\n\
		delete DirectorScript.AC_ZSpwan_Cache;\n\
		");
		
		int new_num = 0;
	
		for(int i = 1; i <= MaxClients; i++)
		{
			if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_INFECTED)
				new_num++;
		}
		
		if(old_num == new_num)
			return false;
	}
	else if (type == 8)
	{
		int old_num = 0;
	
		for(int i = 1; i <= MaxClients; i++)
		{
			if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_INFECTED)
				old_num++;
		}
		
		//Temporarily increase the in-game tank limit to above sv_maxplayers.
		//Generally not needed, but some maps—such as No Mercy finale—have a limit of 1, which can prevent the Tank from spawning.
		L4D2_ExecVScriptCode("\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		DirectorScript.AC_ZSpwan_Cache <-\n\
		{\n\
			TankLimit = \"TankLimit\" in DOTable ? DOTable.TankLimit : null,\n\
			cm_TankLimit = \"cm_TankLimit\" in DOTable ? DOTable.cm_TankLimit : null,\n\
		};\n\
		DOTable.TankLimit <- 99;\n\
		DOTable.cm_TankLimit <- 99;\n\
		");
		
		L4D2_SpawnTank(pos, NULL_VECTOR);
		
		L4D2_ExecVScriptCode("\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		foreach(n, v in DirectorScript.AC_ZSpwan_Cache)\n\
		{\n\
			if(n in DOTable && DOTable[n] == 99)\n\
			{\n\
				if(v == null)\n\
					delete DOTable[n];\n\
				else\n\
					DOTable[n] <- v;\n\
			}\n\
		}\n\
		delete DirectorScript.AC_ZSpwan_Cache;\n\
		");
		
		int new_num = 0;
	
		for(int i = 1; i <= MaxClients; i++)
		{
			if(IsClientInGame(i) && GetClientTeam(i) == L4D_TEAM_INFECTED)
				new_num++;
		}
		
		if(old_num == new_num)
			return false;
	}
	else if (type == 7)
	{
		//Temporarily increase the in-game witch limit.
		//Generally not needed, but some maps—such as The Sacrifice finale—have a limit of 0, which can prevent the Witch from spawning.
		L4D2_ExecVScriptCode("\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		DirectorScript.AC_ZSpwan_Cache <-\n\
		{\n\
			WitchLimit = \"WitchLimit\" in DOTable ? DOTable.WitchLimit : null,\n\
			cm_WitchLimit = \"cm_WitchLimit\" in DOTable ? DOTable.cm_WitchLimit : null,\n\
		};\n\
		DOTable.WitchLimit <- 99;\n\
		DOTable.cm_WitchLimit <- 99;\n\
		");
		
		int witch = L4D2_SpawnWitch(pos, NULL_VECTOR);
		
		L4D2_ExecVScriptCode("\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		foreach(n, v in DirectorScript.AC_ZSpwan_Cache)\n\
		{\n\
			if(n in DOTable && DOTable[n] == 99)\n\
			{\n\
				if(v == null)\n\
					delete DOTable[n];\n\
				else\n\
					DOTable[n] <- v;\n\
			}\n\
		}\n\
		delete DirectorScript.AC_ZSpwan_Cache;\n\
		");
		
		return witch > MaxClients;
	}
	else if (type == 11)
	{
		//Same as the above.
		L4D2_ExecVScriptCode("\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		DirectorScript.AC_ZSpwan_Cache <-\n\
		{\n\
			WitchLimit = \"WitchLimit\" in DOTable ? DOTable.WitchLimit : null,\n\
			cm_WitchLimit = \"cm_WitchLimit\" in DOTable ? DOTable.cm_WitchLimit : null,\n\
		};\n\
		DOTable.WitchLimit <- 99;\n\
		DOTable.cm_WitchLimit <- 99;\n\
		");
		
		int witch = L4D2_SpawnWitchBride(pos, NULL_VECTOR);
		
		L4D2_ExecVScriptCode("\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		foreach(n, v in DirectorScript.AC_ZSpwan_Cache)\n\
		{\n\
			if(n in DOTable && DOTable[n] == 99)\n\
			{\n\
				if(v == null)\n\
					delete DOTable[n];\n\
				else\n\
					DOTable[n] <- v;\n\
			}\n\
		}\n\
		delete DirectorScript.AC_ZSpwan_Cache;\n\
		");
		
		return witch > MaxClients;
	}
	else
	{
		int flags = GetCommandFlags("z_spawn");
		SetCommandFlags("z_spawn", flags & ~FCVAR_CHEAT);
		FakeClientCommand(client, "z_spawn %s", infected);
		SetCommandFlags("z_spawn", flags);
	}
	
	return true;
}

bool PerformSpawnZombie(int client, char[] mdl)
{
	LogAction(client, -1, "\"%L\" tried spawning \"%s\"", client, mdl);
	
	char modelname[128];
	FormatEx(modelname, 128, "models/infected/%s.mdl", mdl);
	
	if(!IsModelPrecached(modelname))
		PrecacheModel(modelname);
	
	int entity = CreateEntityByName("commentary_zombie_spawner");
	if(entity != -1)
	{
		float pos[3];
		if (!client)
		{
			if(!L4D_GetRandomPZSpawnPosition(client, 0, 10, pos))
				return false;
		}
		else
			GetLookingPosition(client, pos);
		
		DispatchKeyValueVector(entity, "origin", pos);
		DispatchSpawn(entity);
		TeleportEntity(entity, pos, NULL_VECTOR, NULL_VECTOR);
		
		SetVariantString(mdl);
		AcceptEntityInput(entity, "SpawnZombie");
		RemoveEntity(entity);
	}
	else
		return false;
	return true;
}

public void AdminMenu_SpawnZombie(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Spawn zombie", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplaySpawnZombieMenu(param);
	}
}

void DisplaySpawnZombieMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnZombie, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn zombie", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice toggle auto spawn");
	menu.AddItem(CHOICE2, "Choice special infected");
	menu.AddItem(CHOICE3, "Choice common infected");
	menu.AddItem(CHOICE4, "Choice horde");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySpawnSpecialMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnSpecial, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn special infected", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice Smoker");
	menu.AddItem(CHOICE2, "Choice Boomer");
	menu.AddItem(CHOICE3, "Choice Hunter");
	menu.AddItem(CHOICE4, "Choice Spitter");
	menu.AddItem(CHOICE5, "Choice Jockey");
	menu.AddItem(CHOICE6, "Choice Charger");
	menu.AddItem(CHOICE7, "Choice Tank");
	menu.AddItem(CHOICE8, "Choice Witch");
	menu.AddItem(CHOICE9, "Choice Witch Bride");

	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySpawnCommonMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnCommon, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn common infected", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Spawn common infected");
	menu.AddItem(CHOICE2, "Spawn l4d2 uncommon infected");
	menu.AddItem(CHOICE3, "Spawn l4d1 uncommon infected");
	menu.AddItem(CHOICE4, "Spawn l4d2 male common infected");
	menu.AddItem(CHOICE5, "Spawn l4d1 male common infected");
	menu.AddItem(CHOICE6, "Spawn l4d2 female common infected");
	menu.AddItem(CHOICE7, "Spawn l4d1 female common infected");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySpawnL4D2UncommonMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnL4D2Uncommon, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn l4d2 uncommon infected", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "common_male_jimmy");
	menu.AddItem(CHOICE2, "common_male_ceda");
	menu.AddItem(CHOICE3, "common_male_clown");
	menu.AddItem(CHOICE4, "common_male_mud");
	menu.AddItem(CHOICE5, "common_male_roadcrew");
	menu.AddItem(CHOICE6, "common_male_riot");
	menu.AddItem(CHOICE7, "common_male_fallen_survivor");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySpawnL4D1UncommonMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnL4D1Uncommon, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn l4d1 uncommon infected", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "common_male_ceda_l4d1");
	menu.AddItem(CHOICE2, "common_male_mud_l4d1");
	menu.AddItem(CHOICE3, "common_male_roadcrew_l4d1");
	menu.AddItem(CHOICE4, "common_male_riot_l4d1");
	menu.AddItem(CHOICE5, "common_male_fallen_survivor_l4d1");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySpawnL4D2MaleCommonMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnL4D2MaleCommon, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn l4d2 male common infected", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "common_male_biker");
	menu.AddItem(CHOICE2, "common_male_formal");
	menu.AddItem(CHOICE3, "common_male_polo_jeans");
	menu.AddItem(CHOICE4, "common_male_tshirt_cargos");
	menu.AddItem(CHOICE5, "common_male_tanktop_jeans");
	menu.AddItem(CHOICE6, "common_male_tanktop_overalls");
	menu.AddItem(CHOICE7, "common_male_dressshirt_jeans");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySpawnL4D1MaleCommonMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnL4D1MaleCommon, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn l4d1 male common infected", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "common_male01");
	menu.AddItem(CHOICE2, "common_male02");
	menu.AddItem(CHOICE3, "common_male_suit");
	menu.AddItem(CHOICE4, "common_male_rural01");
	menu.AddItem(CHOICE5, "common_worker_male01");
	menu.AddItem(CHOICE6, "common_police_male01");
	menu.AddItem(CHOICE7, "common_military_male01");
	menu.AddItem(CHOICE8, "common_surgeon_male01");
	menu.AddItem(CHOICE9, "common_patient_male01");
	menu.AddItem(CHOICE10, "common_male_pilot");
	menu.AddItem(CHOICE11, "common_tsaagent_male01");
	menu.AddItem(CHOICE12, "common_male_baggagehandler_01");
	menu.AddItem(CHOICE13, "common_male_baggagehandler_02");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySpawnL4D2FemaleCommonMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnL4D2FemaleCommon, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn l4d2 female common infected", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "common_female_formal");
	menu.AddItem(CHOICE2, "common_female_tshirt_skirt");
	menu.AddItem(CHOICE3, "common_female_tanktop_jeans");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplaySpawnL4D1FemaleCommonMenu(int client)
{
	Menu menu = new Menu(MenuHandler_SpawnL4D1FemaleCommon, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Spawn l4d1 female common infected", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "common_female01");
	menu.AddItem(CHOICE2, "common_female01_suit");
	menu.AddItem(CHOICE3, "common_female_rural01");
	menu.AddItem(CHOICE4, "common_female_nurse01");
	menu.AddItem(CHOICE5, "common_female_baggagehandler_01");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public int MenuHandler_SpawnZombie(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		//delete menu;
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
		{
			Z_Spawn_Auto[param1] = !Z_Spawn_Auto[param1];
			if(Z_Spawn_Auto[param1])
				PrintToChat(param1, "[SM] %t", "Auto spawn enabled");
			else
				PrintToChat(param1, "[SM] %t", "Auto spawn disabled");
			DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
		}
		else if (StrEqual(info, CHOICE2))
			DisplaySpawnSpecialMenu(param1);
		else if (StrEqual(info, CHOICE3))
			DisplaySpawnCommonMenu(param1);
		else if (StrEqual(info, CHOICE4))
		{
			ZSpawn(param1, 1, "mob");
			DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
		}
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice toggle auto spawn", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice special infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice common infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice horde", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public int MenuHandler_SpawnSpecial(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplaySpawnZombieMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		char auto[8] = "";
		
		if(Z_Spawn_Auto[param1])
			strcopy(auto, 8, "auto");
		
		if (StrEqual(info, CHOICE1))
			ZSpawn(param1, 2, "smoker", auto);
		else if (StrEqual(info, CHOICE2))
			ZSpawn(param1, 2, "boomer", auto);
		else if (StrEqual(info, CHOICE3))
			ZSpawn(param1, 2, "hunter", auto);
		else if (StrEqual(info, CHOICE4))
			ZSpawn(param1, 2, "spitter", auto);
		else if (StrEqual(info, CHOICE5))
			ZSpawn(param1, 2, "jockey", auto);
		else if (StrEqual(info, CHOICE6))
			ZSpawn(param1, 2, "charger", auto);
		else if (StrEqual(info, CHOICE7))
			ZSpawn(param1, 2, "tank", auto);
		else if (StrEqual(info, CHOICE8))
			ZSpawn(param1, 2, "witch", auto);
		else if (StrEqual(info, CHOICE9))
			ZSpawn(param1, 2, "witch_bride", auto);
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice Smoker", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice Boomer", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice Hunter", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice Spitter", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice Jockey", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice Charger", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "Choice Tank", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "Choice Witch", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "Choice Witch Bride", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public int MenuHandler_SpawnCommon(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplaySpawnZombieMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
		{
			ZSpawn(param1, 1, "infected");
			DisplaySpawnCommonMenu(param1);
		}
		if (StrEqual(info, CHOICE2))
			DisplaySpawnL4D2UncommonMenu(param1);
		else if (StrEqual(info, CHOICE3))
			DisplaySpawnL4D1UncommonMenu(param1);
		else if (StrEqual(info, CHOICE4))
			DisplaySpawnL4D2MaleCommonMenu(param1);
		else if (StrEqual(info, CHOICE5))
			DisplaySpawnL4D1MaleCommonMenu(param1);
		else if (StrEqual(info, CHOICE6))
			DisplaySpawnL4D2FemaleCommonMenu(param1);
		else if (StrEqual(info, CHOICE7))
			DisplaySpawnL4D1FemaleCommonMenu(param1);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Spawn common infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Spawn l4d2 uncommon infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Spawn l4d1 uncommon infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Spawn l4d2 male common infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Spawn l4d1 male common infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Spawn l4d2 female common infected", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "Spawn l4d1 female common infected", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public int MenuHandler_SpawnL4D2Uncommon(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplaySpawnCommonMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnCommon(param1, "common_male_jimmy");
		else if (StrEqual(info, CHOICE2))
			SpawnCommon(param1, "common_male_ceda");
		else if (StrEqual(info, CHOICE3))
			SpawnCommon(param1, "common_male_clown");
		else if (StrEqual(info, CHOICE4))
			SpawnCommon(param1, "common_male_mud");
		else if (StrEqual(info, CHOICE5))
			SpawnCommon(param1, "common_male_roadcrew");
		else if (StrEqual(info, CHOICE6))
			SpawnCommon(param1, "common_male_riot");
		else if (StrEqual(info, CHOICE7))
			SpawnCommon(param1, "common_male_fallen_survivor");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "common_male_jimmy", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "common_male_ceda", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "common_male_clown", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "common_male_mud", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "common_male_roadcrew", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "common_male_riot", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "common_male_fallen_survivor", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public int MenuHandler_SpawnL4D1Uncommon(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplaySpawnCommonMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnCommon(param1, "common_male_ceda_l4d1");
		else if (StrEqual(info, CHOICE2))
			SpawnCommon(param1, "common_male_mud_l4d1");
		else if (StrEqual(info, CHOICE3))
			SpawnCommon(param1, "common_male_roadcrew_l4d1");
		else if (StrEqual(info, CHOICE4))
			SpawnCommon(param1, "common_male_riot_l4d1");
		else if (StrEqual(info, CHOICE5))
			SpawnCommon(param1, "common_male_fallen_survivor_l4d1");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "common_male_ceda_l4d1", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "common_male_mud_l4d1", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "common_male_roadcrew_l4d1", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "common_male_riot_l4d1", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "common_male_fallen_survivor_l4d1", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public int MenuHandler_SpawnL4D2MaleCommon(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplaySpawnCommonMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnCommon(param1, "common_male_biker");
		else if (StrEqual(info, CHOICE2))
			SpawnCommon(param1, "common_male_formal");
		else if (StrEqual(info, CHOICE3))
			SpawnCommon(param1, "common_male_polo_jeans");
		else if (StrEqual(info, CHOICE4))
			SpawnCommon(param1, "common_male_tshirt_cargos");
		else if (StrEqual(info, CHOICE5))
			SpawnCommon(param1, "common_male_tanktop_jeans");
		else if (StrEqual(info, CHOICE6))
			SpawnCommon(param1, "common_male_tanktop_overalls");
		else if (StrEqual(info, CHOICE7))
			SpawnCommon(param1, "common_male_dressshirt_jeans");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "common_male_biker", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "common_male_formal", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "common_male_polo_jeans", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "common_male_tshirt_cargos", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "common_male_tanktop_jeans", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "common_male_tanktop_overalls", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "common_male_dressshirt_jeans", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public int MenuHandler_SpawnL4D1MaleCommon(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplaySpawnCommonMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnCommon(param1, "common_male01");
		else if (StrEqual(info, CHOICE2))
			SpawnCommon(param1, "common_male02");
		else if (StrEqual(info, CHOICE3))
			SpawnCommon(param1, "common_male_suit");
		else if (StrEqual(info, CHOICE4))
			SpawnCommon(param1, "common_male_rural01");
		else if (StrEqual(info, CHOICE5))
			SpawnCommon(param1, "common_worker_male01");
		else if (StrEqual(info, CHOICE6))
			SpawnCommon(param1, "common_police_male01");
		else if (StrEqual(info, CHOICE7))
			SpawnCommon(param1, "common_military_male01");
		else if (StrEqual(info, CHOICE8))
			SpawnCommon(param1, "common_surgeon_male01");
		else if (StrEqual(info, CHOICE9))
			SpawnCommon(param1, "common_patient_male01");
		else if (StrEqual(info, CHOICE10))
			SpawnCommon(param1, "common_male_pilot");
		else if (StrEqual(info, CHOICE11))
			SpawnCommon(param1, "common_tsaagent_male01");
		else if (StrEqual(info, CHOICE12))
			SpawnCommon(param1, "common_male_baggagehandler_01");
		else if (StrEqual(info, CHOICE13))
			SpawnCommon(param1, "common_male_baggagehandler_02");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "common_male01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "common_male02", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "common_male_suit", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "common_male_rural01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "common_worker_male01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "common_police_male01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "common_military_male01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "common_surgeon_male01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "common_patient_male01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "common_male_pilot", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE11))
		{
			Format(display, sizeof(display), "%T", "common_tsaagent_male01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE12))
		{
			Format(display, sizeof(display), "%T", "common_male_baggagehandler_01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE13))
		{
			Format(display, sizeof(display), "%T", "common_male_baggagehandler_02", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public int MenuHandler_SpawnL4D2FemaleCommon(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplaySpawnCommonMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnCommon(param1, "common_female_formal");
		else if (StrEqual(info, CHOICE2))
			SpawnCommon(param1, "common_female_tshirt_skirt");
		else if (StrEqual(info, CHOICE3))
			SpawnCommon(param1, "common_female_tanktop_jeans");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "common_female_formal", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "common_female_tshirt_skirt", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "common_female_tanktop_jeans", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public int MenuHandler_SpawnL4D1FemaleCommon(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		if(param1 != MenuEnd_Selected)
		{
			if(IsValidHandle(menu))
				delete menu;
		}
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack)
		{
			DisplaySpawnCommonMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if (StrEqual(info, CHOICE1))
			SpawnCommon(param1, "common_female01");
		else if (StrEqual(info, CHOICE2))
			SpawnCommon(param1, "common_female01_suit");
		else if (StrEqual(info, CHOICE3))
			SpawnCommon(param1, "common_female_rural01");
		else if (StrEqual(info, CHOICE4))
			SpawnCommon(param1, "common_female_nurse01");
		else if (StrEqual(info, CHOICE5))
			SpawnCommon(param1, "common_female_baggagehandler_01");
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "common_female01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "common_female01_suit", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "common_female_rural01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "common_female_nurse01", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "common_female_baggagehandler_01", param1);
			return RedrawMenuItem(display);
		}
	}
	return 0;
}

public Action Command_ZSpawn(int client, int args)
{
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_z_spawn <infected name>");
		return Plugin_Handled;
	}
	else if (args == 2)
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		for (int i = 0; i < MAX_TARGET_LENGTH; i++)
			arg[i] = CharToLower(arg[i]);
		
		ZSpawn(client, args, arg);
	}
	else
	{
		char arg[MAX_TARGET_LENGTH];
		GetCmdArg(1, arg, sizeof(arg));
		
		char arg2[MAX_TARGET_LENGTH];
		GetCmdArg(2, arg2, sizeof(arg2));
		
		for (int i = 0; i < MAX_TARGET_LENGTH; i++)
			arg[i] = CharToLower(arg[i]);
		
		ZSpawn(client, args, arg, arg2);
	}
	return Plugin_Handled;
}

public Action Command_Zombie(int client, int args)
{
	if (args < 1)
	{
		ReplyToCommand(client, "[SM] Usage: sm_zombie <infected model>");
		return Plugin_Handled;
	}

	char arg[MAX_TARGET_LENGTH];
	GetCmdArg(1, arg, sizeof(arg));
	
	//for (int i = 0; i < MAX_TARGET_LENGTH; i++)
		//arg[i] = CharToLower(arg[i]);
		
	SpawnCommon(client, arg);
	
	return Plugin_Handled;
}

public Action Command_ZSpawn_ShowMenu(int client, int args)
{
	if(client == 0)
		PrintToServer("[SM] This command can only be used in-game.");
	else
		DisplaySpawnZombieMenu(client);
	
	return Plugin_Handled;
}

void ZSpawn(int client, int args, char[] arg, char[] arg2 = "")
{
	if (args == 1)
	{
		if (strcmp(arg, "smoker") == 0)
		{
			if (PerformZSpawn(client, 1, "smoker"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Smoker");
		}
		else if (strcmp(arg, "boomer") == 0)
		{
			if (PerformZSpawn(client, 2, "boomer"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Boomer");
		}
		else if (strcmp(arg, "hunter") == 0)
		{
			if (PerformZSpawn(client, 3, "hunter"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Hunter");
		}
		else if (strcmp(arg, "spitter") == 0)
		{
			if (PerformZSpawn(client, 4, "spitter"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Spitter");
		}
		else if (strcmp(arg, "jockey") == 0)
		{
			if (PerformZSpawn(client, 5, "jockey"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Jockey");
		}
		else if (strcmp(arg, "charger") == 0)
		{
			if (PerformZSpawn(client, 6, "charger"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Charger");
		}
		else if (strcmp(arg, "witch") == 0)
		{
			if (PerformZSpawn(client, 7, "witch"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Witch");
		}
		else if (strcmp(arg, "tank") == 0)
		{
			if (PerformZSpawn(client, 8, "tank"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Tank");
		}
		else if (strcmp(arg, "witch_bride") == 0)
		{
			if (PerformZSpawn(client, 11, "witch bride"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "Witch Bride");
		}
		else if (strcmp(arg, "mob") == 0)
		{
			if (PerformZSpawn(client, 10, "mob"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "Horde");
		}
		else if (strcmp(arg, "common") == 0 || strcmp(arg, "infected") == 0)
		{
			if (PerformZSpawn(client, 0, "common infected"))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "Common infected");
		}
	}
	else
	{
		bool isauto = false;
		
		if(strcmp(arg2, "auto", false) == 0)
			isauto = true;
		
		if (strcmp(arg, "smoker") == 0)
		{
			if (PerformZSpawn(client, 1, "smoker", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Smoker");
		}
		else if (strcmp(arg, "boomer") == 0)
		{
			if (PerformZSpawn(client, 2, "boomer", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Boomer");
		}
		else if (strcmp(arg, "hunter") == 0)
		{
			if (PerformZSpawn(client, 3, "hunter", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Hunter");
		}
		else if (strcmp(arg, "spitter") == 0)
		{
			if (PerformZSpawn(client, 4, "spitter", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Spitter");
		}
		else if (strcmp(arg, "jockey") == 0)
		{
			if (PerformZSpawn(client, 5, "jockey", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Jockey");
		}
		else if (strcmp(arg, "charger") == 0)
		{
			if (PerformZSpawn(client, 6, "charger", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Charger");
		}
		else if (strcmp(arg, "witch") == 0)
		{
			if (PerformZSpawn(client, 7, "witch", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Witch");
		}
		else if (strcmp(arg, "tank") == 0)
		{
			if (PerformZSpawn(client, 8, "tank", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "_s", "Tank");
		}
		else if (strcmp(arg, "witch_bride") == 0)
		{
			if (PerformZSpawn(client, 11, "witch bride", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "Witch Bride");
		}
		else if (strcmp(arg, "mob") == 0)
		{
			if (PerformZSpawn(client, 10, "mob", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "Horde");
		}
		else if (strcmp(arg, "common") == 0 || strcmp(arg, "infected") == 0)
		{
			if (PerformZSpawn(client, 0, "common infected", isauto))
				ShowActivity2(client, "[SM] ", "%t", "Spawned infected", "Common infected");
		}
	}
}

void SpawnCommon(int client, char[] arg)
{
	if (PerformSpawnZombie(client, arg))
		ShowActivity2(client, "[SM] ", "%t", "Try spawning infected", arg);
}