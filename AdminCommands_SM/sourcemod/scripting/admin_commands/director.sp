/*
 * SourceMod Admin Commands Plugin
 * Provides Director functionality
*/

char DOValue[128];

void PerformDirectorModify(int client, char[] option, char[] value)
{
	if(strcmp(value, "none", false) == 0)
	{
		PerformDeleteDirector(client, option);
		return;
	}
	else
	{
		char val[128];
		
		if(strcmp(value, "true") != 0 && strcmp(value, "false") != 0 && !IsNumeric(value))
			FormatEx(val, sizeof(val), "\"%s\"", value);
		else
			FormatEx(val, sizeof(val), "%s", value);
		
		char buffer[1024];
		
		LogAction(client, -1, "\"%L\" modified the director option \"%s\" to %s", client, option, value);
		
		FormatEx(buffer, 1024, "\
		try\n\
		{\n\
			local name = \"%s\";\n\
			local value = %s;\n\
			local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
			\n\
			if(\"AdminCommands_SM\" in getroottable())\n\
			{\n\
				if(name in DOTable)\n\
					::AdminCommands_SM.SavedDO[name] <- DOTable[name];\n\
				DOTable[name] <- value;\n\
				::AdminCommands_SM.DirectorOptions[name] <- DOTable[name];\n\
			}\n\
			else\n\
			{\n\
				DOTable[name] <- value;\n\
			}\n\
			\n\
			if(value == null)\n\
				r <- \"(null)\";\n\
			else if(typeof(value) == \"string\")\n\
				r <- \"\\\"\" + value + \"\\\"\";\n\
			else\n\
				r <- value.tostring();\n\
			\n\
			<RETURN>r</RETURN>\n\
		}\
		catch(a)\n\
		{\n\
			r <- \"error\";\n\
			<RETURN>r</RETURN>\n\
		};\n\
		", option, val);
		
		L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
	}
}

void PerformDirectorLookup(int client, char[] option)
{
	LogAction(client, -1, "\"%L\" looked up the director option \"%s\"", client, option);
	
	char buffer[1024];
	
	FormatEx(buffer, 1024, "\
	local ret = \"none\";\n\
	local name = \"%s\";\n\
	try\n\
	{\n\
		if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
			ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
		else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
			ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
		else if(name in DirectorScript.MapScript.DirectorOptions)\n\
			ret = DirectorScript.MapScript.DirectorOptions[name];\n\
		else if(name in DirectorScript.DirectorOptions)\n\
			ret = DirectorScript.DirectorOptions[name];\n\
	}\n\
	catch(a)\n\
	{\n\
		ret = \"error\";\n\
	}\n\
	if(ret == null)\n\
		r <- \"(null)\";\n\
	else if(typeof(ret) == \"string\")\n\
		r <- \"\\\"\" + ret + \"\\\"\";\n\
	else\n\
		r <- ret.tostring();\n\
	<RETURN>r</RETURN>\n\
	", option);
	
	L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
}

void PerformDeleteDirector(int client, char[] option, bool Restore = false)
{
	LogAction(client, -1, "\"%L\" deleted \"%s\"", client, option);
	
	char buffer[1024];
	
	if(Restore)
	{
		FormatEx(buffer, 1024, "\
		local name = \"%s\";\n\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		try\n\
		{\n\
			if(\"AdminCommands_SM\" in getroottable())\n\
			{\n\
				if(name in ::AdminCommands_SM.SavedDO)\n\
				{\n\
					DOTable[name] <- ::AdminCommands_SM.SavedDO[name];\n\
					delete ::AdminCommands_SM.SavedDO[name];\n\
				}\n\
				else if(name in DOTable)\n\
				{\n\
					delete DOTable[name];\n\
				};\n\
				if(name in ::AdminCommands_SM.DirectorOptions)\n\
					delete ::AdminCommands_SM.DirectorOptions[name];\n\
			}\n\
			else\n\
			{\n\
				if(name in DOTable)\n\
				{\n\
					delete DOTable[name];\n\
				};\n\
			}\n\
			r <- \"none\"; <RETURN>r</RETURN>;\n\
		}\n\
		catch(a)\n\
		{\n\
		}\n\
		", option);
	}
	else
	{
		FormatEx(buffer, 1024, "\
		local name = \"%s\";\n\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		try\n\
		{\n\
			if(name in DOTable)\n\
				delete DOTable[name];\n\
			if(\"AdminCommands_SM\" in getroottable())\n\
			{\n\
				if(name in ::AdminCommands_SM.SavedDO)\n\
					delete ::AdminCommands_SM.SavedDO[name];\n\
				if(name in ::AdminCommands_SM.DirectorOptions)\n\
					delete ::AdminCommands_SM.DirectorOptions[name];\n\
			}\n\
			r <- \"none\";\n\
			<RETURN>r</RETURN>\n\
		}\n\
		catch(a)\n\
		{\n\
		}\n\
		", option);
	}
	
	L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
}

void PerformListDirector(int client)
{
	LogAction(client, -1, "\"%L\" looked up all the current director options.", client);
	
	int length;
	char buffer[512];
	char name[128];
	char value[512];
	
	L4D2_ExecVScriptCode("\
	::ac_temp_table <- {[1] = [], [2] = [], [3] = [], [4] = [], [5] = []};\n\
	try\n\
	{\n\
		foreach(option, val in DirectorScript.DirectorOptions)\n\
			::ac_temp_table[1].append({name = option, value = val});\n\
	}\n\
	catch(a){}\n\
	try\n\
	{\n\
		foreach(option, val in DirectorScript.MapScript.DirectorOptions)\n\
		{\n\
			::ac_temp_table[2].append({name = option, value = val});\n\
			local index = null;\n\
			foreach(idx, tbl in ::ac_temp_table[5])\n\
			{\n\
				if(tbl.name == option)\n\
				{\n\
					index = idx;\n\
					break;\n\
				}\n\
			}\n\
			if(index == null)\n\
				::ac_temp_table[5].append({name = option, value = val});\n\
			else\n\
				::ac_temp_table[5][index] = {name = option, value = val};\n\
		}\n\
	}\n\
	catch(a){}\n\
	try\n\
	{\n\
		foreach(option, val in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
		{\n\
			::ac_temp_table[3].append({name = option, value = val});\n\
			local index = null;\n\
			foreach(idx, tbl in ::ac_temp_table[5])\n\
			{\n\
				if(tbl.name == option)\n\
				{\n\
					index = idx;\n\
					break;\n\
				}\n\
			}\n\
			if(index == null)\n\
				::ac_temp_table[5].append({name = option, value = val});\n\
			else\n\
				::ac_temp_table[5][index] = {name = option, value = val};\n\
		}\n\
	}\n\
	catch(a){}\n\
	try\n\
	{\n\
		foreach(option, val in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
		{\n\
			::ac_temp_table[4].append({name = option, value = val});\n\
			local index = null;\n\
			foreach(idx, tbl in ::ac_temp_table[5])\n\
			{\n\
				if(tbl.name == option)\n\
				{\n\
					index = idx;\n\
					break;\n\
				}\n\
			}\n\
			if(index == null)\n\
				::ac_temp_table[5].append({name = option, value = val});\n\
			else\n\
				::ac_temp_table[5][index] = {name = option, value = val};\n\
		}\n\
	}\n\
	catch(a){}\n\
	");
	
	PrintToConsole(client, "\nList of Director Options in DirectorScript:");
	
	L4D2_GetVScriptOutput("r <- ::ac_temp_table[1].len().tostring();<RETURN>r</RETURN>;", buffer, sizeof(buffer));
	length = StringToInt(buffer);
	
	if(length == 0)
	{
		PrintToConsole(client, "(null)");
	}
	else
	{
		for(int i = 0; i < length; i++)
		{
			FormatEx(buffer, sizeof(buffer), "r <- ::ac_temp_table[1][%d].name.tostring();<RETURN>r</RETURN>;", i);
			L4D2_GetVScriptOutput(buffer, name, sizeof(name));
			
			FormatEx(buffer, sizeof(buffer), "\
			local value = ::ac_temp_table[1][%d].value;\n\
			if(typeof(value) == \"array\")\n\
			{\n\
				local temp = \"Array[\";\n\
				foreach(i, v in value)\n\
					temp += v.tostring() + \" \";\n\
				temp = temp.slice(0, temp.len()-1) + \"]\";\n\
				value = temp;\n\
			}\n\
			else if(typeof(value) == \"string\")\n\
				value = \"\\\"\" + value + \"\\\"\";\n\
			else if(value == null)\n\
				value = \"(null)\";\n\
			else\n\
				value = value.tostring();\n\
			r <- value;<RETURN>r</RETURN>;\
			", i);
			
			L4D2_GetVScriptOutput(buffer, value, sizeof(value));
			
			PrintToConsole(client, "%s = %s", name, value);
		}
	}
	PrintToConsole(client, "\nList of Director Options in MapScript:");
	
	L4D2_GetVScriptOutput("r <- ::ac_temp_table[2].len().tostring();<RETURN>r</RETURN>;", buffer, sizeof(buffer));
	length = StringToInt(buffer);
	
	if(length == 0)
	{
		PrintToConsole(client, "(null)");
	}
	else
	{
		for(int i = 0; i < length; i++)
		{
			FormatEx(buffer, sizeof(buffer), "r <- ::ac_temp_table[2][%d].name.tostring();<RETURN>r</RETURN>;", i);
			L4D2_GetVScriptOutput(buffer, name, sizeof(name));
			
			FormatEx(buffer, sizeof(buffer), "\
			local value = ::ac_temp_table[2][%d].value;\n\
			if(typeof(value) == \"array\")\n\
			{\n\
				local temp = \"Array[\";\n\
				foreach(i, v in value)\n\
					temp += v.tostring() + \" \";\n\
				temp = temp.slice(0, temp.len()-1) + \"]\";\n\
				value = temp;\n\
			}\n\
			else if(typeof(value) == \"string\")\n\
				value = \"\\\"\" + value + \"\\\"\";\n\
			else if(value == null)\n\
				value = \"(null)\";\n\
			else\n\
				value = value.tostring();\n\
			r <- value;<RETURN>r</RETURN>;\
			", i);
			
			L4D2_GetVScriptOutput(buffer, value, sizeof(value));
			
			PrintToConsole(client, "%s = %s", name, value);
		}
	}
	
	PrintToConsole(client, "\nList of Director Options in LocalScript:");
	
	L4D2_GetVScriptOutput("r <- ::ac_temp_table[3].len().tostring();<RETURN>r</RETURN>;", buffer, sizeof(buffer));
	length = StringToInt(buffer);
	
	if(length == 0)
	{
		PrintToConsole(client, "(null)");
	}
	else
	{
		for(int i = 0; i < length; i++)
		{
			FormatEx(buffer, sizeof(buffer), "r <- ::ac_temp_table[3][%d].name.tostring();<RETURN>r</RETURN>;", i);
			L4D2_GetVScriptOutput(buffer, name, sizeof(name));
			
			FormatEx(buffer, sizeof(buffer), "\
			local value = ::ac_temp_table[3][%d].value;\n\
			if(typeof(value) == \"array\")\n\
			{\n\
				local temp = \"Array[\";\n\
				foreach(i, v in value)\n\
					temp += v.tostring() + \" \";\n\
				temp = temp.slice(0, temp.len()-1) + \"]\";\n\
				value = temp;\n\
			}\n\
			else if(typeof(value) == \"string\")\n\
				value = \"\\\"\" + value + \"\\\"\";\n\
			else if(value == null)\n\
				value = \"(null)\";\n\
			else\n\
				value = value.tostring();\n\
			r <- value;<RETURN>r</RETURN>;\
			", i);
			
			L4D2_GetVScriptOutput(buffer, value, sizeof(value));
			
			PrintToConsole(client, "%s = %s", name, value);
		}
	}
	
	PrintToConsole(client, "\nList of Director Options in ChallengeScript:");
	
	L4D2_GetVScriptOutput("r <- ::ac_temp_table[4].len().tostring();<RETURN>r</RETURN>;", buffer, sizeof(buffer));
	length = StringToInt(buffer);
	
	if(length == 0)
	{
		PrintToConsole(client, "(null)");
	}
	else
	{
		for(int i = 0; i < length; i++)
		{
			FormatEx(buffer, sizeof(buffer), "r <- ::ac_temp_table[4][%d].name.tostring();<RETURN>r</RETURN>;", i);
			L4D2_GetVScriptOutput(buffer, name, sizeof(name));
			
			FormatEx(buffer, sizeof(buffer), "\
			local value = ::ac_temp_table[4][%d].value;\n\
			if(typeof(value) == \"array\")\n\
			{\n\
				local temp = \"Array[\";\n\
				foreach(i, v in value)\n\
					temp += v.tostring() + \" \";\n\
				temp = temp.slice(0, temp.len()-1) + \"]\";\n\
				value = temp;\n\
			}\n\
			else if(typeof(value) == \"string\")\n\
				value = \"\\\"\" + value + \"\\\"\";\n\
			else if(value == null)\n\
				value = \"(null)\";\n\
			else\n\
				value = value.tostring();\n\
			r <- value;<RETURN>r</RETURN>;\
			", i);
			
			L4D2_GetVScriptOutput(buffer, value, sizeof(value));
			
			PrintToConsole(client, "%s = %s", name, value);
		}
	}
	PrintToConsole(client, "\nList of Director Options:");
	
	L4D2_GetVScriptOutput("r <- ::ac_temp_table[5].len().tostring();<RETURN>r</RETURN>;", buffer, sizeof(buffer));
	length = StringToInt(buffer);
	
	if(length == 0)
	{
		PrintToConsole(client, "(null)");
	}
	else
	{
		for(int i = 0; i < length; i++)
		{
			FormatEx(buffer, sizeof(buffer), "r <- ::ac_temp_table[5][%d].name.tostring();<RETURN>r</RETURN>;", i);
			L4D2_GetVScriptOutput(buffer, name, sizeof(name));
			
			FormatEx(buffer, sizeof(buffer), "\
			local value = ::ac_temp_table[5][%d].value;\n\
			if(typeof(value) == \"array\")\n\
			{\n\
				local temp = \"Array[\";\n\
				foreach(i, v in value)\n\
					temp += v.tostring() + \" \";\n\
				temp = temp.slice(0, temp.len()-1) + \"]\";\n\
				value = temp;\n\
			}\n\
			else if(typeof(value) == \"string\")\n\
				value = \"\\\"\" + value + \"\\\"\";\n\
			else if(value == null)\n\
				value = \"(null)\";\n\
			else\n\
				value = value.tostring();\n\
			r <- value;<RETURN>r</RETURN>;\
			", i);
			
			L4D2_GetVScriptOutput(buffer, value, sizeof(value));
			
			PrintToConsole(client, "%s = %s", name, value);
		}
	}
	
	L4D2_ExecVScriptCode("delete ::ac_temp_table;");
}

void DisplayDirectorMenu(int client)
{
	Menu menu = new Menu(MenuHandler_Director, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Director", client);
	menu.SetTitle(title);
	menu.ExitBackButton = CheckCommandAccess(client, "sm_admin", ADMFLAG_GENERIC, false);
	
	menu.AddItem(CHOICE1, "Choice director on");
	menu.AddItem(CHOICE2, "Choice director off");
	menu.AddItem(CHOICE3, "Choice director list");
	menu.AddItem(CHOICE4, "Choice director clear");
	menu.AddItem(CHOICE5, "Choice director lookup");
	menu.AddItem(CHOICE6, "Choice director quick settings");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayDirectorLookupMenu(int client)
{
	Menu menu = new Menu(MenuHandler_DirectorLookup, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Director options", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Choice general");
	menu.AddItem(CHOICE2, "Choice spawning limits");
	menu.AddItem(CHOICE3, "Choice EMS stage specific/related");
	menu.AddItem(CHOICE4, "Choice finale specific/related");
	menu.AddItem(CHOICE5, "Choice gauntlet specific/related");
	menu.AddItem(CHOICE6, "Choice versus specific/related");
	menu.AddItem(CHOICE7, "Choice scavenge specific/related");
	menu.AddItem(CHOICE8, "Choice survival specific/related");
	menu.AddItem(CHOICE9, "Choice mutation specific/related");
	menu.AddItem(CHOICE10, "Choice callback functions");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayDirectorLookupMenu_0(int client, int type = 0)
{
	Menu menu = new Menu(MenuHandler_DirectorLookup_0, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Director options", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	if(type == 0)
	{
		char Names[54][] = 
		{
			"AlwaysAllowWanderers", "BuildUpMinInterval", "ClearedWandererRespawnChance", "DisallowThreatType",
			"FarAcquireRange", "NearAcquireRange", "FarAcquireTime", "NearAcquireTime",
			"GasCansOnBacks", "GetSpecialSlotCountdownTime", "IgnoreNavThreatAreas", "InfectedFlags",
			"IntensityRelaxAllowWanderersThreshold", "IntensityRelaxThreshold", "JournalString", "LockTempo",
			"MobRechargeRate", "MobSpawnMaxTime", "MobSpawnMinTime", "MusicDynamicMobScanStopSize",
			"MusicDynamicMobSpawnSize", "MusicDynamicMobStopSize", "NumReservedWanderers", "PanicForever",
			"PausePanicWhenRelaxing", "PreferredMobDirection", "PreferredMobPosition", "PreferredMobPositionRange",
			"PreferredSpecialDirection", "ProhibitBosses", "RelaxMaxFlowTravel", "RelaxMaxInterval",
			"RelaxMinInterval", "ShouldAllowMobsWithTank", "ShouldAllowSpecialsWithTank", "ShouldConstrainLargeVolumeSpawn",
			"ShouldIgnoreClearStateForSpawn", "SpawnBehindSurvivorsDistance", "SpecialInfectedAssault", "SpecialInitialSpawnDelayMax",
			"SpecialInitialSpawnDelayMin", "SpecialRespawnInterval", "SurvivorMaxIncapacitatedCount", "SustainPeakMaxTime",
			"SustainPeakMinTime", "TankHitDamageModifierCoop", "TankRunSpawnDelay", "WanderingZombieDensityModifier",
			"WaterSlowsMovement", "ZombieDiscardRange", "ZombieDontClear", "ZombieSpawnInFog",
			"ZombieSpawnRange", "ZombieTankHealth"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 1)
	{
		char Names[18][] = 
		{
			"BileMobSize", "BoomerLimit", "ChargerLimit", "CommonLimit",
			"DominatorLimit", "HunterLimit", "JockeyLimit", "MaxSpecials",
			"MegaMobSize", "MobMaxPending", "MobMaxSize", "MobMinSize",
			"MobSpawnSize", "PreTankMobMax", "SmokerLimit", "SpitterLimit",
			"TankLimit", "WitchLimit"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 2)
	{
		char Names[19][] = 
		{
			"AddToSpawnTimer", "AllowCrescendoEvents", "PanicSpecialsOnly", "PanicWavePauseMax",
			"PanicWavePauseMin", "ScriptedStageType", "ScriptedStageValue", "SpawnDirectionCount",
			"SpawnDirectionMask", "SpawnSetPosition", "SpawnSetRadius", "SpawnSetRule",
			"TotalBoomers", "TotalChargers", "TotalHunters", "TotalJockeys",
			"TotalSmokers", "TotalSpecials", "TotalSpitters"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 3)
	{
		char Names[4][] = 
		{
			"EnforceFinaleNavSpawnRules", "HordeEscapeCommonLimit", "EscapeSpawnTanks", "MinimumStageTime"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 4)
	{
		char Names[5][] = 
		{
			"CustomTankKiteDistance", "GauntletMovementThreshold", "GauntletMovementTimerLength", "GauntletMovementBonus",
			"GauntletMovementBonusMax"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 5)
	{
		char Names[3][] = 
		{
			"TankHitDamageModifierVersus", "ZombieGhostDelayMax", "ZombieGhostDelayMin"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 6)
	{
		char Names[3][] = 
		{
			"ScavengeClusterBonusTime", "ScavengeRoundInitialTime", "ScavengeScoreBonusTime"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 7)
	{
		char Names[1][] = 
		{
			"SurvivalSetupTime"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 8)
	{
		char Names[31][] = 
		{
			"ActiveChallenge", "AllowWitchesInCheckpoints", "cm_AggressiveSpecials", "cm_AllowPillConversion",
			"cm_AllowSurvivorRescue", "cm_AutoReviveFromSpecialIncap", "cm_AutoSpawnInfectedGhosts", "cm_BaseCommonAttackDamage",
			"cm_BaseSpecialLimit", "cm_CommonLimit", "cm_FirstManOut", "cm_HeadshotOnly",
			"cm_HealingGnome", "cm_InfiniteFuel", "cm_MaxSpecials", "cm_NoSurvivorBots",
			"cm_ProhibitBosses", "cm_ShouldEscortHumanPlayers", "cm_ShouldHurry", "cm_SingleScavengeCluster",
			"cm_SpecialRespawnInterval", "cm_SpecialSlotCountdownTime", "cm_SpecialsRetreatToCover", "cm_TankLimit",
			"cm_TankRun", "cm_TempHealthOnly", "cm_VIPTarget", "cm_WanderingZombieDensityModifier",
			"cm_WitchLimit", "NoMobSpawns", "TempHealthDecayRate"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	else if (type == 9)
	{
		char Names[8][] = 
		{
			"AllowFallenSurvivorItem", "AllowWeaponSpawn", "ConvertWeaponSpawn", "ConvertZombieClass",
			"EndScriptedMode", "GetDefaultItem", "ShouldAvoidItem", "ShouldPlayBossMusic"
		};
		
		char buffer[1024];
		char option[64];
		
		for (int i = 0; i < sizeof(Names); i++)
		{
			strcopy(option, sizeof(option), Names[i]);
			
			FormatEx(buffer, 1024, "\
			local ret = \"none\";\n\
			local name = \"%s\";\n\
			try\n\
			{\n\
				if(name in DirectorScript.MapScript.ChallengeScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.ChallengeScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.LocalScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.LocalScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.MapScript.DirectorOptions)\n\
					ret = DirectorScript.MapScript.DirectorOptions[name];\n\
				else if(name in DirectorScript.DirectorOptions)\n\
					ret = DirectorScript.DirectorOptions[name];\n\
			}\n\
			catch(a)\n\
			{\n\
			}\n\
			try\n\
			{\n\
				r <- ret.tostring();\n\
			}\n\
			catch(a)\n\
			{\n\
				r <- \"null\";\n\
			};\n\
			<RETURN>r</RETURN>;\n\
			", option);
			
			L4D2_GetVScriptOutput(buffer, DOValue, sizeof(DOValue));
			
			FormatEx(buffer, sizeof(buffer), "%s = %s", option, DOValue);
			menu.AddItem(option, buffer);
		}
	}
	menu.Display(client, MENU_TIME_FOREVER);
}

void DisplayDirectorQuickSettingsMenu(int client)
{
	Menu menu = new Menu(MenuHandler_DirectorQuickSettings, MENU_ACTIONS_ALL);
	
	char title[100];
	Format(title, sizeof(title), "%T:", "Director", client);
	menu.SetTitle(title);
	menu.ExitBackButton = true;
	
	menu.AddItem(CHOICE1, "Hard eight");
	menu.AddItem(CHOICE2, "Hunting party");
	menu.AddItem(CHOICE3, "Flu season");
	menu.AddItem(CHOICE4, "Special delivery");
	menu.AddItem(CHOICE5, "Assault");
	menu.AddItem(CHOICE6, "Zero init spawn time");
	menu.AddItem(CHOICE7, "Assist tank");
	
	menu.Display(client, MENU_TIME_FOREVER);
}

public void AdminMenu_Director(TopMenu topmenu, 
					  TopMenuAction action,
					  TopMenuObject object_id,
					  int param,
					  char[] buffer,
					  int maxlength)
{
	if (action == TopMenuAction_DisplayOption)
	{
		Format(buffer, maxlength, "%T", "Director", param);
	}
	else if (action == TopMenuAction_SelectOption)
	{
		DisplayDirectorMenu(param);
	}
}

public int MenuHandler_Director(Menu menu, MenuAction action, int param1, int param2)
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
			Director(param1, 1, "on");
			DisplayDirectorMenu(param1);
		}
		else if(StrEqual(info, CHOICE2))
		{
			Director(param1, 1, "off");
			DisplayDirectorMenu(param1);
		}
		else if(StrEqual(info, CHOICE3))
		{
			Director(param1, 1, "list");
			DisplayDirectorMenu(param1);
		}
		else if(StrEqual(info, CHOICE4))
		{
			Director(param1, 1, "clear");
			DisplayDirectorMenu(param1);
		}
		else if(StrEqual(info, CHOICE5))
		{
			DisplayDirectorLookupMenu(param1);
		}
		else if(StrEqual(info, CHOICE6))
		{
			DisplayDirectorQuickSettingsMenu(param1);
		}
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice director on", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice director off", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice director list", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice director clear", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice director lookup", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice director quick settings", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_DirectorLookup(Menu menu, MenuAction action, int param1, int param2)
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
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayDirectorMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if(StrEqual(info, CHOICE1))
			DisplayDirectorLookupMenu_0(param1, 0);
		else if(StrEqual(info, CHOICE2))
			DisplayDirectorLookupMenu_0(param1, 1);
		else if(StrEqual(info, CHOICE3))
			DisplayDirectorLookupMenu_0(param1, 2);
		else if(StrEqual(info, CHOICE4))
			DisplayDirectorLookupMenu_0(param1, 3);
		else if(StrEqual(info, CHOICE5))
			DisplayDirectorLookupMenu_0(param1, 4);
		else if(StrEqual(info, CHOICE6))
			DisplayDirectorLookupMenu_0(param1, 5);
		else if(StrEqual(info, CHOICE7))
			DisplayDirectorLookupMenu_0(param1, 6);
		else if(StrEqual(info, CHOICE8))
			DisplayDirectorLookupMenu_0(param1, 7);
		else if(StrEqual(info, CHOICE9))
			DisplayDirectorLookupMenu_0(param1, 8);
		else if(StrEqual(info, CHOICE10))
			DisplayDirectorLookupMenu_0(param1, 9);
		
		delete menu;
	}
	else if (action == MenuAction_DisplayItem)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
	 
		char display[64];
		
		if (StrEqual(info, CHOICE1))
		{
			Format(display, sizeof(display), "%T", "Choice general", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE2))
		{
			Format(display, sizeof(display), "%T", "Choice spawning limits", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE3))
		{
			Format(display, sizeof(display), "%T", "Choice EMS stage specific/related", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE4))
		{
			Format(display, sizeof(display), "%T", "Choice finale specific/related", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE5))
		{
			Format(display, sizeof(display), "%T", "Choice gauntlet specific/related", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE6))
		{
			Format(display, sizeof(display), "%T", "Choice versus specific/related", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE7))
		{
			Format(display, sizeof(display), "%T", "Choice scavenge specific/related", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE8))
		{
			Format(display, sizeof(display), "%T", "Choice survival specific/related", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE9))
		{
			Format(display, sizeof(display), "%T", "Choice mutation specific/related", param1);
			return RedrawMenuItem(display);
		}
		else if (StrEqual(info, CHOICE10))
		{
			Format(display, sizeof(display), "%T", "Choice callback functions", param1);
			return RedrawMenuItem(display);
		}
	}

	return 0;
}

public int MenuHandler_DirectorLookup_0(Menu menu, MenuAction action, int param1, int param2)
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
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayDirectorLookupMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		menu.GetItem(param2, info, sizeof(info));
		PrintToChat(param1, "%s", info);
		
		DisplayMenuAtItem(menu, param1, GetMenuSelectionPosition(), MENU_TIME_FOREVER);
	}

	return 0;
}

public int MenuHandler_DirectorQuickSettings(Menu menu, MenuAction action, int param1, int param2)
{
	if (action == MenuAction_End)
	{
		delete menu;
	}
	else if (action == MenuAction_Cancel)
	{
		if (param2 == MenuCancel_ExitBack && hTopMenu != null)
		{
			DisplayDirectorMenu(param1);
		}
	}
	else if (action == MenuAction_Select)
	{
		char info[32];
		
		menu.GetItem(param2, info, sizeof(info));
		
		if(StrEqual(info, CHOICE1))
		{
			Director(param1, 2, "ActiveChallenge", "1");
			Director(param1, 2, "cm_SpecialRespawnInterval", "15");
			Director(param1, 2, "cm_MaxSpecials", "8");
			//Director(param1, 2, "cm_BaseSpecialLimit", "2");
			Director(param1, 2, "HunterLimit", "2");
			Director(param1, 2, "BoomerLimit", "2");
			Director(param1, 2, "SmokerLimit", "2");
			Director(param1, 2, "SpitterLimit", "2");
			Director(param1, 2, "ChargerLimit", "2");
			Director(param1, 2, "JockeyLimit", "2");
			Director(param1, 2, "DominatorLimit", "4");
			DisplayDirectorQuickSettingsMenu(param1);
		}
		else if(StrEqual(info, CHOICE2))
		{
			Director(param1, 2, "ActiveChallenge", "1");
			Director(param1, 2, "cm_SpecialSlotCountdownTime", "15");
			Director(param1, 2, "cm_SpecialRespawnInterval", "1");
			Director(param1, 2, "cm_MaxSpecials", "4");
			Director(param1, 2, "HunterLimit", "4");
			Director(param1, 2, "BoomerLimit", "0");
			Director(param1, 2, "SmokerLimit", "0");
			Director(param1, 2, "SpitterLimit", "0");
			Director(param1, 2, "ChargerLimit", "0");
			Director(param1, 2, "JockeyLimit", "0");
			Director(param1, 2, "DominatorLimit", "4");
			DisplayDirectorQuickSettingsMenu(param1);
		}
		else if(StrEqual(info, CHOICE3))
		{
			Director(param1, 2, "ActiveChallenge", "1");
			Director(param1, 2, "RelaxMinInterval", "5");
			Director(param1, 2, "RelaxMaxInterval", "10");
			Director(param1, 2, "cm_SpecialRespawnInterval", "8");
			Director(param1, 2, "SpecialInitialSpawnDelayMin", "1");
			Director(param1, 2, "SpecialInitialSpawnDelayMax", "5");
			Director(param1, 2, "cm_MaxSpecials", "8");
			Director(param1, 2, "BoomerLimit", "4");
			Director(param1, 2, "SpitterLimit", "4");
			Director(param1, 2, "SpitterLimit", "0");
			Director(param1, 2, "SmokerLimit", "0");
			Director(param1, 2, "HunterLimit", "0");
			Director(param1, 2, "ChargerLimit", "0");
			Director(param1, 2, "JockeyLimit", "0");
			Director(param1, 2, "ProhibitBosses", "1");
			Director(param1, 2, "MegaMobSize", "0");
			DisplayDirectorQuickSettingsMenu(param1);
		}
		else if(StrEqual(info, CHOICE4))
		{
			Director(param1, 2, "cm_CommonLimit", "0");
			Director(param1, 2, "cm_DominatorLimit", "8");
			Director(param1, 2, "cm_MaxSpecials", "8");
			Director(param1, 2, "cm_ProhibitBosses", "false");
			Director(param1, 2, "cm_SpecialRespawnInterval", "0");
			Director(param1, 2, "cm_AggressiveSpecials", "false");
			Director(param1, 2, "SpecialInitialSpawnDelayMin", "0");
			Director(param1, 2, "SpecialInitialSpawnDelayMax", "5");
			Director(param1, 2, "ShouldAllowSpecialsWithTank", "true");
			Director(param1, 2, "EscapeSpawnTanks", "true");
			Director(param1, 2, "MobMinSize", "0");
			Director(param1, 2, "MobMaxSize", "0");
			Director(param1, 2, "NoMobSpawns", "true");
			Director(param1, 2, "SmokerLimit", "2");
			Director(param1, 2, "BoomerLimit", "2");
			Director(param1, 2, "HunterLimit", "2");
			Director(param1, 2, "SpitterLimit", "2");
			Director(param1, 2, "JockeyLimit", "2");
			Director(param1, 2, "ChargerLimit", "2");
			DisplayDirectorQuickSettingsMenu(param1);
		}
		else if(StrEqual(info, CHOICE5))
		{
			Director(param1, 2, "SpecialInfectedAssault", "true");
			Director(param1, 2, "cm_AggressiveSpecials", "true");
			DisplayDirectorQuickSettingsMenu(param1);
		}
		else if(StrEqual(info, CHOICE6))
		{
			Director(param1, 2, "SpecialInitialSpawnDelayMax", "0.0");
			Director(param1, 2, "SpecialInitialSpawnDelayMin", "0.0");
			DisplayDirectorQuickSettingsMenu(param1);
		}
		else if(StrEqual(info, CHOICE7))
		{
			Director(param1, 2, "ShouldAllowMobsWithTank", "true");
			Director(param1, 2, "ShouldAllowSpecialsWithTank", "true");
			DisplayDirectorQuickSettingsMenu(param1);
		}
	}

	return 0;
}

public Action Command_Director(int client, int args)
{
	if (args < 1)
	{
		if (client != 0)
		{
			DisplayDirectorMenu(client);
		}
		else
		{
			ReplyToCommand(client, "[SM] Usage: sm_director <option> [value]");
		}
		return Plugin_Handled;
	}
	else if(args == 1)
	{
		char arg[128];
		GetCmdArg(1, arg, sizeof(arg));
		
		Director(client, args, arg);
	}
	else
	{
		char arg[128];
		char arg2[128] = "";
		
		for(int i = 2; i <= args; i++)
		{
			GetCmdArg(i, arg, sizeof(arg));
			StrCat(arg2, sizeof(arg2), arg);
		}
		
		GetCmdArg(1, arg, sizeof(arg));
		
		Director(client, args, arg, arg2);
	}
	
	return Plugin_Handled;
}

void Director(int client, int args, char[] arg, char[] arg2 = NULL_STRING)
{
	if(strcmp(arg, "off", false) == 0 || strcmp(arg, "stop", false) == 0)
	{
		if(IsDirectorDisabled(false))
			return;
		
		L4D2_ExecVScriptCode("\
		if(\"AdminCommands_SM\" in getroottable())\n\
			::AdminCommands_SM.DirectorDisabled <- true;\n\
		");
		
		PerformDirectorModify(client, "SmokerLimit", "0");
		PerformDirectorModify(client, "JockeyLimit", "0");
		PerformDirectorModify(client, "BoomerLimit", "0");
		PerformDirectorModify(client, "HunterLimit", "0");
		PerformDirectorModify(client, "SpitterLimit", "0");
		PerformDirectorModify(client, "ChargerLimit", "0");
		PerformDirectorModify(client, "WitchLimit", "0");
		PerformDirectorModify(client, "cm_WitchLimit", "0");
		PerformDirectorModify(client, "TankLimit", "0");
		PerformDirectorModify(client, "cm_TankLimit", "0");
		PerformDirectorModify(client, "CommonLimit", "0");
		PerformDirectorModify(client, "cm_CommonLimit", "0");
		PerformDirectorModify(client, "NoMobSpawns", "true");
		
		for(int ent = -1; (ent = FindEntityByClassname(ent, "infected")) != INVALID_ENT_REFERENCE; )
		{
			RemoveEntity(ent);
		}
		for(int ent = -1; (ent = FindEntityByClassname(ent, "witch")) != INVALID_ENT_REFERENCE; )
		{
			RemoveEntity(ent);
		}
		for(int player = 1; player <= MaxClients; player++)
		{
			if(IsClientInGame(player) && GetClientTeam(player) == L4D_TEAM_INFECTED && IsFakeClient(player))
				RemoveEntity(player);
		}
		
		ShowActivity2(client, "[SM] ", "%t", "Disabled director");
	}
	else if(strcmp(arg, "on", false) == 0 || strcmp(arg, "start", false) == 0)
	{
		if(!IsDirectorDisabled(true))
			return;
		
		L4D2_ExecVScriptCode("\
		if(\"AdminCommands_SM\" in getroottable())\n\
		{\n\
			::AdminCommands_SM.DirectorDisabled <- true;\n\
			delete ::AdminCommands_SM.DirectorDisabled;\n\
		}\n\
		");
		
		PerformDeleteDirector(client, "SmokerLimit", true);
		PerformDeleteDirector(client, "JockeyLimit", true);
		PerformDeleteDirector(client, "BoomerLimit", true);
		PerformDeleteDirector(client, "HunterLimit", true);
		PerformDeleteDirector(client, "SpitterLimit", true);
		PerformDeleteDirector(client, "ChargerLimit", true);
		PerformDeleteDirector(client, "WitchLimit", true);
		PerformDeleteDirector(client, "cm_WitchLimit", true);
		PerformDeleteDirector(client, "TankLimit", true);
		PerformDeleteDirector(client, "cm_TankLimit", true);
		PerformDeleteDirector(client, "CommonLimit", true);
		PerformDeleteDirector(client, "cm_CommonLimit", true);
		PerformDeleteDirector(client, "NoMobSpawns", true);
		
		ShowActivity2(client, "[SM] ", "%t", "Enabled director");
	}
	else if(strcmp(arg, "clear", false) == 0)
	{
		LogAction(client, -1, "\"%L\" cleared director options", client);
		
		L4D2_ExecVScriptCode("\
		if(\"AdminCommands_SM\" in getroottable())\n\
		{\n\
			::AdminCommands_SM.DirectorDisabled <- true;\n\
			delete ::AdminCommands_SM.DirectorDisabled;\n\
		}\n\
		");
		
		L4D2_ExecVScriptCode("\n\
		local DOTable = \"SessionOptions\" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();\n\
		local table = clone(DOTable);\n\
		try\n\
		{\n\
			foreach(option, value in table)\n\
				delete DOTable[option];\n\
			if(\"AdminCommands_SM\" in getroottable())\n\
			{\n\
				::AdminCommands_SM.DirectorOptions.clear();\n\
				::AdminCommands_SM.SavedDO.clear();\n\
			}\n\
		}\n\
		catch(a)\n\
		{\n\
		}\n\
		");
		
		ShowActivity2(client, "[SM] ", "%t", "Cleared director");
	}
	else if(strcmp(arg, "list", false) == 0)
	{
		PerformListDirector(client);
		if(client)
			PrintToChat(client, "[SM] %t", "See console for output");
	}
	else
	{
		if(args == 1)
		{
			PerformDirectorLookup(client, arg);
			ShowActivity2(client, "[SM] ", "%t", "Looked up director", arg, DOValue);
		}
		else
		{
			PerformDirectorModify(client, arg, arg2);
			ShowActivity2(client, "[SM] ", "%t", "Modified director", arg, DOValue);
		}
	}
}

bool IsDirectorDisabled(bool value_if_fail)
{
	L4D2_GetVScriptOutput("\
	if(\"AdminCommands_SM\" in getroottable())\n\
	{\n\
		if(\"DirectorDisabled\" in ::AdminCommands_SM)\n\
			r <- \"1\";\n\
		else\n\
			r <- \"0\";\n\
	}\n\
	else\n\
		r <- \"-1\";\n\
	<RETURN>r</RETURN>\n\
	", DOValue, sizeof(DOValue));
	
	if(strcmp(DOValue, "-1") == 0)
		return value_if_fail;
	
	return strcmp(DOValue, "1") == 0;
}