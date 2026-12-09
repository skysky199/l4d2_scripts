/*
	SI Spawner by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnConsoleCommand");
IncludeScript("EventLib/OnFinaleStart");
IncludeScript("EventLib/OnSpawn");

local SessionOptions = DirectorScript.GetDirectorOptions();

if(!("SISpawnerCache" in getroottable()))
{
	::SISpawnerCache <- {};
}

::SISpawner <-
{
	Selection = 0
	SIPool = 0
	
	Phrases = 
	{
		SI =
		{
			english = "{orange}SI Spawner{default}: Current setting:"
			tchinese = "{orange}SI Spawner{default}: 目前設定:"
			schinese = "{orange}SI Spawner{default}: 目前设定:"
		}
		SI_Disable =
		{
			english = "{orange}SI Spawner{default}: Inactive."
			tchinese = "{orange}SI Spawner{default}: 未啟用"
			schinese = "{orange}SI Spawner{default}: 未启用"
		}
		SI_Director =
		{
			english = "\tDirector: {olive}{1} SIs {2} Secs{default}."
			tchinese = "\tDirector: {olive}{1} 特 {2} 秒{default}"
			schinese = "\tDirector: {olive}{1} 特 {2} 秒{default}"
		}
		SI_Director_1 =
		{
			english = "\tDirector: {olive}{1} SIs {2} Secs {3} HU{default}."
			tchinese = "\tDirector: {olive}{1} 特 {2} 秒 {3} HU{default}"
			schinese = "\tDirector: {olive}{1} 特 {2} 秒 {3} HU{default}"
		}
		SI_Director_2 =
		{
			english = "\tDirector: {olive}{1}({2}) SIs {3} Secs{default}."
			tchinese = "\tDirector: {olive}{1}({2}) 特 {3} 秒{default}"
			schinese = "\tDirector: {olive}{1}({2}) 特 {3} 秒{default}"
		}
		SI_Director_3 =
		{
			english = "\tDirector: {olive}{1}({2}) SIs {3} Secs {4} HU{default}."
			tchinese = "\tDirector: {olive}{1}({2}) 特 {3} 秒 {4} HU{default}"
			schinese = "\tDirector: {olive}{1}({2}) 特 {3} 秒 {4} HU{default}"
		}
		SI_Timer =
		{
			english = "\tTimer: {olive}{1}({2}) SIs {3} Secs{default}."
			tchinese = "\tTimer: {olive}{1}({2}) 特 {3} 秒{default}"
			schinese = "\tTimer: {olive}{1}({2}) 特 {3} 秒{default}"
		}
		SI_Distance =
		{
			english = "\tDistance: {olive}{1}({2}) SIs {3} HU{default}."
			tchinese = "\tDistance: {olive}{1}({2}) 特 {3} HU{default}"
			schinese = "\tDistance: {olive}{1}({2}) 特 {3} HU{default}"
		}
		
		Modify =
		{
			english = "{orange}SI Spawner{default}: Modified \"%s\" to \"%s\"."
			tchinese = "{orange}SI Spawner{default}: \"%s\" 已變更為 \"%s\""
			schinese = "{orange}SI Spawner{default}: \"%s\" 已变更为 \"%s\""
		}
		NotFound =
		{
			english = "{orange}SI Spawner{default}: Failed! Unable to find \"%s\" in settings."
			tchinese = "{orange}SI Spawner{default}: 失敗! 在設定中找不到 \"%s\""
			schinese = "{orange}SI Spawner{default}: 失败! 在设定中找不到 \"%s\""
		}
		LookUp =
		{
			english = "{orange}SI Spawner{default}: Current setting value of \"%s\" is \"%s\"."
			tchinese = "{orange}SI Spawner{default}: 目前 \"%s\" 的值為 \"%s\""
			schinese = "{orange}SI Spawner{default}: 目前 \"%s\" 的值为 \"%s\""
		}
		List = 
		{
			english = "{orange}List of SI Spawner settings{default}:"
			tchinese = "{orange}SI Spawner 設定列表{default}:"
			schinese = "{orange}SI Spawner 设定列表{default}:"
		}
		Quick = 
		{
			english = "{orange}SI Spawner{default}: This quick setting has been applied."
			tchinese = "{orange}SI Spawner{default}: 已應用此快速設定"
			schinese = "{orange}SI Spawner{default}: 已应用此快速设定"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SI Spawner");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SI Spawner", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					if(name == "SI")
					{
						foreach(lang, phrase in lan)
						{
							if(phrase == "")
							{
								Phrases[name][lang] <- "(o゜▽゜)o☆";
								delete Phrases[name][lang];
							}
							else
							{
								phrase = HelperLib.StringReplace(phrase, "%d", "%s");
								Phrases[name][lang] <- phrase;
							}
						}
					}
					else
					{
						foreach(lang, phrase in lan)
						{
							if(phrase == "")
							{
								Phrases[name][lang] <- "(o゜▽゜)o☆";
								delete Phrases[name][lang];
							}
							else
								Phrases[name][lang] <- phrase;
						}
					}
				}
			}
		}
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	AdminList = {}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("SI Spawner/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("SI Spawner/admins.txt", "\n");
			}
			else
			{
				TimerLib.AddTimer(0.1, function()
				{
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("SI Spawner/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName() + "\n");
							SISpawner.LoadAdmins();
							
							return false;
						}
					}
					
					return true;
				}, null, TIMER_REPEAT);
				
				return;
			}
		}
		
		SISpawner.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	Settings = 
	{
		Enable = 1
		KickWhenDead = 0
		
		director_LimitMode = 0 //0 = none, 1 = same, 2 = random (all <= 5), 3 = multiplied by map script
		director_WithTank = 0 //0 = none, 1 = ShouldAllowSpecialsWithTank = true, 2 = disable
		director_TankLower = 0
		director_RelaxMode = 0 //0 = none, 1 = map script takes priority, 2 = min(map, this)
		
		timer_FinaleSpawnBlock = 1
		timer_LimitMode = 2 // 0 = average, 1 = same, 2 = random
		timer_WithTank = 0 // 0 = none, 1 = director, 2 = stop
		timer_ReCountDown = 0 // 0 = after finishing, 1 = 1 SI got killed, 2 = all SI got killed.
		timer_IncapBonus = 0
		timer_KillBonus = 0
		timer_TankLower = 0
		
		distance_LimitMode = 2 // 0 = average, 1 = same, 2 = random
		distance_ReCountDown = 0 //1 = reset timer countdown when distance triggers
		distance_TankLower = 0
		distance_TargetMode = 0 //0 = average, 1 = highest, 2 = lowest distance flow survivor
		distance_SpanSpawn = 0
		distance_SpanSpawnInterval = 15
		
		timer_ManualSearch = 0
		timer_SearchRangeMin = 2000
		timer_SearchRangeMax = 3000
		timer_AllowVisible = 0 //0 = not allow, 1 = allow, 2 = force spawning in visible pos
		
		distance_ManualSearch = 0
		distance_SearchRangeMin = 2000
		distance_SearchRangeMax = 3000
		distance_AllowVisible = 0 //0 = not allow, 1 = allow, 2 = force spawning in visible pos
		
		timer_TotalSI = -1
		timer_MaxSI = 8
		timer_BoomerLimit = 5
		timer_ChargerLimit = 5
		timer_HunterLimit = 5
		timer_JockeyLimit = 5
		timer_SmokerLimit = 5
		timer_SpitterLimit = 5
		timer_Interval = 15
		timer_InitialMin = 30
		timer_InitialMax = 30
		
		finale_timer_TotalSI = -1
		finale_timer_MaxSI = -1
		finale_timer_BoomerLimit = -1
		finale_timer_ChargerLimit = -1
		finale_timer_HunterLimit = -1
		finale_timer_JockeyLimit = -1
		finale_timer_SmokerLimit = -1
		finale_timer_SpitterLimit = -1
		finale_timer_Interval = -1
		
		distance_TotalSI = -1
		distance_MaxSI = 0
		distance_BoomerLimit = 5
		distance_ChargerLimit = 5
		distance_HunterLimit = 5
		distance_JockeyLimit = 5
		distance_SmokerLimit = 5
		distance_SpitterLimit = 5
		distance_Distance = 1000
		distance_InitialMin = 0
		distance_InitialMax = 0
		
		finale_distance_TotalSI = -1
		finale_distance_MaxSI = -1
		finale_distance_BoomerLimit = -1
		finale_distance_ChargerLimit = -1
		finale_distance_HunterLimit = -1
		finale_distance_JockeyLimit = -1
		finale_distance_SmokerLimit = -1
		finale_distance_SpitterLimit = -1
		finale_distance_Distance = -1
		
		director_TotalSI = -1
		director_cm_MaxSpecials = 8
		director_DominatorLimit = 4
		director_BoomerLimit = 0
		director_ChargerLimit = 0
		director_HunterLimit = 0
		director_JockeyLimit = 0
		director_SmokerLimit = 0
		director_SpitterLimit = 0
		director_cm_SpecialRespawnInterval = 15
		director_SpecialInitialSpawnDelayMin = 30
		director_SpecialInitialSpawnDelayMax = 30
		director_cm_AggressiveSpecials = 1
		director_SpecialInfectedAssault = -1
		director_RelaxMaxFlowTravel = -1
		director_RelaxMinInterval = -1
		director_RelaxMaxInterval = -1
		
		finale_director_TotalSI = -1
		finale_director_cm_MaxSpecials = -1
		finale_director_DominatorLimit = -1
		finale_director_BoomerLimit = -1
		finale_director_ChargerLimit = -1
		finale_director_HunterLimit = -1
		finale_director_JockeyLimit = -1
		finale_director_SmokerLimit = -1
		finale_director_SpitterLimit = -1
		finale_director_cm_SpecialRespawnInterval = -1
		finale_director_SpecialInitialSpawnDelayMin = -1
		finale_director_SpecialInitialSpawnDelayMax = -1
		finale_director_cm_AggressiveSpecials = -1
		finale_director_SpecialInfectedAssault = -1
		finale_director_RelaxMaxFlowTravel = -1
		finale_director_RelaxMinInterval = -1
		finale_director_RelaxMaxInterval = -1
	}
	
	function LoadSettings()
	{
		SISpawner.path = "SI Spawner/maps/" + Director.GetMapName();
		
		local Table = HelperLib.LoadTable(SISpawner.path, SISpawner.Settings.len());
		if (Table == null)
		{
			SISpawner.path = "SI Spawner/Settings";
			
			Table = HelperLib.LoadTable("SI Spawner/Settings", SISpawner.Settings.len());
			if (Table == null)
			{
				local Array = 
				[
					"Enable = 1"
					"KickWhenDead = 0"
					""
					"director_LimitMode = 0"
					"director_WithTank = 0"
					"director_TankLower = 0"
					"director_RelaxMode = 0"
					""
					"timer_FinaleSpawnBlock = 1"
					"timer_LimitMode = 2"
					"timer_WithTank = 0"
					"timer_ReCountDown = 0"
					"timer_IncapBonus = 0"
					"timer_KillBonus = 0"
					"timer_TankLower = 0"
					""
					"distance_LimitMode = 2"
					"distance_ReCountDown = 0"
					"distance_TankLower = 0"
					"distance_TargetMode = 0"
					"distance_SpanSpawn = 0"
					"distance_SpanSpawnInterval = 15"
					""
					"timer_ManualSearch = 0"
					"timer_SearchRangeMin = 2000"
					"timer_SearchRangeMax = 3000"
					"timer_AllowVisible = 0"
					""
					"distance_ManualSearch = 0"
					"distance_SearchRangeMin = 2000"
					"distance_SearchRangeMax = 3000"
					"distance_AllowVisible = 0"
					""
					"timer_TotalSI = -1"
					"timer_MaxSI = 8"
					"timer_BoomerLimit = 5"
					"timer_ChargerLimit = 5"
					"timer_HunterLimit = 5"
					"timer_JockeyLimit = 5"
					"timer_SmokerLimit = 5"
					"timer_SpitterLimit = 5"
					"timer_Interval = 15"
					"timer_InitialMin = 30"
					"timer_InitialMax = 30"
					""
					"finale_timer_TotalSI = -1"
					"finale_timer_MaxSI = -1"
					"finale_timer_BoomerLimit = -1"
					"finale_timer_ChargerLimit = -1"
					"finale_timer_HunterLimit = -1"
					"finale_timer_JockeyLimit = -1"
					"finale_timer_SmokerLimit = -1"
					"finale_timer_SpitterLimit = -1"
					"finale_timer_Interval = -1"
					""
					"distance_TotalSI = -1"
					"distance_MaxSI = 0"
					"distance_BoomerLimit = 5"
					"distance_ChargerLimit = 5"
					"distance_HunterLimit = 5"
					"distance_JockeyLimit = 5"
					"distance_SmokerLimit = 5"
					"distance_SpitterLimit = 5"
					"distance_Distance = 1000"
					"distance_InitialMin = 0"
					"distance_InitialMax = 0"
					""
					"finale_distance_TotalSI = -1"
					"finale_distance_MaxSI = -1"
					"finale_distance_BoomerLimit = -1"
					"finale_distance_ChargerLimit = -1"
					"finale_distance_HunterLimit = -1"
					"finale_distance_JockeyLimit = -1"
					"finale_distance_SmokerLimit = -1"
					"finale_distance_SpitterLimit = -1"
					"finale_distance_Distance = -1"
					""
					"director_TotalSI = -1"
					"director_cm_MaxSpecials = 8"
					"director_DominatorLimit = 4"
					"director_BoomerLimit = 0"
					"director_ChargerLimit = 0"
					"director_HunterLimit = 0"
					"director_JockeyLimit = 0"
					"director_SmokerLimit = 0"
					"director_SpitterLimit = 0"
					"director_cm_SpecialRespawnInterval = 15"
					"director_SpecialInitialSpawnDelayMin = 30"
					"director_SpecialInitialSpawnDelayMax = 30"
					"director_cm_AggressiveSpecials = 1"
					"director_SpecialInfectedAssault = -1"
					"director_RelaxMaxFlowTravel = -1"
					"director_RelaxMinInterval = -1"
					"director_RelaxMaxInterval = -1"
					""
					"finale_director_TotalSI = -1"
					"finale_director_cm_MaxSpecials = -1"
					"finale_director_DominatorLimit = -1"
					"finale_director_BoomerLimit = -1"
					"finale_director_ChargerLimit = -1"
					"finale_director_HunterLimit = -1"
					"finale_director_JockeyLimit = -1"
					"finale_director_SmokerLimit = -1"
					"finale_director_SpitterLimit = -1"
					"finale_director_cm_SpecialRespawnInterval = -1"
					"finale_director_SpecialInitialSpawnDelayMin = -1"
					"finale_director_SpecialInitialSpawnDelayMax = -1"
					"finale_director_cm_AggressiveSpecials = 1"
					"finale_director_SpecialInfectedAssault = -1"
					"finale_director_RelaxMaxFlowTravel = -1"
					"finale_director_RelaxMinInterval = -1"
					"finale_director_RelaxMaxInterval = -1"
				]
				
				HelperLib.SaveTable("SI Spawner/Settings", {}, Array);
			}
			else
			{
				if("TotalSI" in Table)
				{
					Table.timer_TotalSI <- Table.TotalSI;
					Table.distance_TotalSI <- Table.TotalSI;
				}
				else if ("finale_TotalSI" in Table)
				{
					Table.finale_timer_TotalSI <- Table.finale_TotalSI;
					Table.finale_distance_TotalSI <- Table.finale_TotalSI;
				}
				
				foreach(name, value in Table)
				{
					if (name in SISpawner.Settings)
					{
						SISpawner.Settings[name] = value.tointeger();
					}
				}
			}
		}
		else
		{
			if("TotalSI" in Table)
			{
				Table.timer_TotalSI <- Table.TotalSI;
				Table.distance_TotalSI <- Table.TotalSI;
			}
			else if ("finale_TotalSI" in Table)
			{
				Table.finale_timer_TotalSI <- Table.finale_TotalSI;
				Table.finale_distance_TotalSI <- Table.finale_TotalSI;
			}
			
			foreach(name, value in Table)
			{
				if (name in SISpawner.Settings)
				{
					SISpawner.Settings[name] = value.tointeger();
				}
			}
		}
		
		if ("DirLimitMode" in SISpawner.Settings)
		{
			SISpawner.Settings.director_LimitMode <- SISpawner.Settings.DirLimitMode;
			if("DirWithTank" in SISpawner.Settings)
				SISpawner.Settings.director_WithTank <- SISpawner.Settings.DirWithTank;
			if("DirTankLower" in SISpawner.Settings)
				SISpawner.Settings.director_TankLower <- SISpawner.Settings.DirTankLower;
		}
		
		if ("finale_cm_MaxSpecials" in SISpawner.Settings)
		{
			SISpawner.Settings.finale_director_cm_MaxSpecials <- SISpawner.Settings.finale_cm_MaxSpecials;
			if ("finale_DominatorLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_director_DominatorLimit <- SISpawner.Settings.finale_DominatorLimit;
			if ("finale_BoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_director_BoomerLimit <- SISpawner.Settings.finale_BoomerLimit;
			if ("finale_ChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_director_ChargerLimit <- SISpawner.Settings.finale_ChargerLimit;
			if ("finale_HunterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_director_HunterLimit <- SISpawner.Settings.finale_HunterLimit;
			if ("finale_JockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_director_JockeyLimit <- SISpawner.Settings.finale_JockeyLimit;
			if ("finale_SmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_director_SmokerLimit <- SISpawner.Settings.finale_SmokerLimit;
			if ("finale_SpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_director_SpitterLimit <- SISpawner.Settings.finale_SpitterLimit;
			if ("finale_cm_SpecialRespawnInterval" in SISpawner.Settings)
				SISpawner.Settings.finale_director_cm_SpecialRespawnInterval <- SISpawner.Settings.finale_cm_SpecialRespawnInterval;
			if ("finale_SpecialInitialSpawnDelayMin" in SISpawner.Settings)
				SISpawner.Settings.finale_director_SpecialInitialSpawnDelayMin <- SISpawner.Settings.finale_SpecialInitialSpawnDelayMin;
			if ("finale_SpecialInitialSpawnDelayMax" in SISpawner.Settings)
				SISpawner.Settings.finale_director_SpecialInitialSpawnDelayMax <- SISpawner.Settings.finale_SpecialInitialSpawnDelayMax;
			if ("finale_cm_AggressiveSpecials" in SISpawner.Settings)
				SISpawner.Settings.finale_director_cm_AggressiveSpecials <- SISpawner.Settings.finale_cm_AggressiveSpecials;
			if ("finale_SpecialInfectedAssault" in SISpawner.Settings)
				SISpawner.Settings.finale_director_SpecialInfectedAssault <- SISpawner.Settings.finale_SpecialInfectedAssault;
			if ("finale_RelaxMaxFlowTravel" in SISpawner.Settings)
				SISpawner.Settings.finale_director_RelaxMaxFlowTravel <- SISpawner.Settings.finale_RelaxMaxFlowTravel;
			if ("finale_RelaxMinInterval" in SISpawner.Settings)
				SISpawner.Settings.finale_director_RelaxMinInterval <- SISpawner.Settings.finale_RelaxMinInterval;
			if ("finale_RelaxMaxInterval" in SISpawner.Settings)
				SISpawner.Settings.finale_director_RelaxMaxInterval <- SISpawner.Settings.finale_RelaxMaxInterval;
		}
		
		if ("TimLimitMode" in SISpawner.Settings)
		{
			SISpawner.Settings.timer_LimitMode <- SISpawner.Settings.TimLimitMode;
			if ("TimWithTank" in SISpawner.Settings)
				SISpawner.Settings.timer_WithTank <- SISpawner.Settings.TimWithTank;
			if ("TimReCountDown" in SISpawner.Settings)
				SISpawner.Settings.timer_ReCountDown <- SISpawner.Settings.TimReCountDown;
			if ("TimIncapBonus" in SISpawner.Settings)
				SISpawner.Settings.timer_IncapBonus <- SISpawner.Settings.TimIncapBonus;
			if ("TimKillBonus" in SISpawner.Settings)
				SISpawner.Settings.timer_KillBonus <- SISpawner.Settings.TimKillBonus;
			if ("TimFinaleSpawnBlock" in SISpawner.Settings)
				SISpawner.Settings.timer_FinaleSpawnBlock <- SISpawner.Settings.TimFinaleSpawnBlock;
			if ("TimTankLower" in SISpawner.Settings)
				SISpawner.Settings.timer_TankLower <- SISpawner.Settings.TimTankLower;
			if ("TimManualSearch" in SISpawner.Settings)
				SISpawner.Settings.timer_ManualSearch <- SISpawner.Settings.TimManualSearch;
			if ("TimSearchRangeMin" in SISpawner.Settings)
				SISpawner.Settings.timer_SearchRangeMin <- SISpawner.Settings.TimSearchRangeMin;
			if ("TimSearchRangeMax" in SISpawner.Settings)
				SISpawner.Settings.timer_SearchRangeMax <- SISpawner.Settings.TimSearchRangeMax;
			if ("TimAllowVisible" in SISpawner.Settings)
				SISpawner.Settings.timer_AllowVisible <- SISpawner.Settings.TimAllowVisible;
			if ("TimTotalSI" in SISpawner.Settings)
				SISpawner.Settings.timer_TotalSI <- SISpawner.Settings.TimTotalSI;
			if ("TimMaxSI" in SISpawner.Settings)
				SISpawner.Settings.timer_MaxSI <- SISpawner.Settings.TimMaxSI;
			if ("TimBoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_BoomerLimit <- SISpawner.Settings.TimBoomerLimit;
			if ("TimChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_ChargerLimit <- SISpawner.Settings.TimChargerLimit;
			if ("TimHunterLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_HunterLimit <- SISpawner.Settings.TimHunterLimit;
			if ("TimJockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_JockeyLimit <- SISpawner.Settings.TimJockeyLimit;
			if ("TimSmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_SmokerLimit <- SISpawner.Settings.TimSmokerLimit;
			if ("TimSpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_SpitterLimit <- SISpawner.Settings.TimSpitterLimit;
			if ("TimInterval" in SISpawner.Settings)
				SISpawner.Settings.timer_Interval <- SISpawner.Settings.TimInterval;
			if ("TimInitialMin" in SISpawner.Settings)
				SISpawner.Settings.timer_InitialMin <- SISpawner.Settings.TimInitialMin;
			if ("TimInitialMax" in SISpawner.Settings)
				SISpawner.Settings.timer_InitialMax <- SISpawner.Settings.TimInitialMax;
		}
		
		if ("finale_TimTotalSI" in SISpawner.Settings)
		{
			SISpawner.Settings.finale_timer_TotalSI <- SISpawner.Settings.finale_TimTotalSI;
			if ("finale_TimMaxSI" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_MaxSI <- SISpawner.Settings.finale_TimMaxSI;
			if ("finale_TimBoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_BoomerLimit <- SISpawner.Settings.finale_TimBoomerLimit;
			if ("finale_TimChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_ChargerLimit <- SISpawner.Settings.finale_TimChargerLimit;
			if ("finale_TimHunterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_HunterLimit <- SISpawner.Settings.finale_TimHunterLimit;
			if ("finale_TimJockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_JockeyLimit <- SISpawner.Settings.finale_TimJockeyLimit;
			if ("finale_TimSmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_SmokerLimit <- SISpawner.Settings.finale_TimSmokerLimit;
			if ("finale_TimSpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_SpitterLimit <- SISpawner.Settings.finale_TimSpitterLimit;
			if ("finale_TimInterval" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_Interval <- SISpawner.Settings.finale_TimInterval;
		}
		
		if ("DisLimitMode" in SISpawner.Settings)
		{
			SISpawner.Settings.distance_LimitMode <- SISpawner.Settings.DisLimitMode;
			if ("DisTankLower" in SISpawner.Settings)
				SISpawner.Settings.distance_TankLower <- SISpawner.Settings.DisTankLower;
			if ("DisManualSearch" in SISpawner.Settings)
				SISpawner.Settings.distance_ManualSearch <- SISpawner.Settings.DisManualSearch;
			if ("DisSearchRangeMin" in SISpawner.Settings)
				SISpawner.Settings.distance_SearchRangeMin <- SISpawner.Settings.DisSearchRangeMin;
			if ("DisSearchRangeMax" in SISpawner.Settings)
				SISpawner.Settings.distance_SearchRangeMax <- SISpawner.Settings.DisSearchRangeMax;
			if ("DisAllowVisible" in SISpawner.Settings)
				SISpawner.Settings.distance_AllowVisible <- SISpawner.Settings.DisAllowVisible;
			if ("DisTotalSI" in SISpawner.Settings)
				SISpawner.Settings.distance_TotalSI <- SISpawner.Settings.DisTotalSI;
			if ("DisMaxSI" in SISpawner.Settings)
				SISpawner.Settings.distance_MaxSI <- SISpawner.Settings.DisMaxSI;
			if ("DisBoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_BoomerLimit <- SISpawner.Settings.DisBoomerLimit;
			if ("DisChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_ChargerLimit <- SISpawner.Settings.DisChargerLimit;
			if ("DisHunterLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_HunterLimit <- SISpawner.Settings.DisHunterLimit;
			if ("DisJockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_JockeyLimit <- SISpawner.Settings.DisJockeyLimit;
			if ("DisSmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_SmokerLimit <- SISpawner.Settings.DisSmokerLimit;
			if ("DisSpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_SpitterLimit <- SISpawner.Settings.DisSpitterLimit;
			if ("DisDistance" in SISpawner.Settings)
				SISpawner.Settings.distance_Distance <- SISpawner.Settings.DisDistance;
			if ("DisInitialMin" in SISpawner.Settings)
				SISpawner.Settings.distance_InitialMin <- SISpawner.Settings.DisInitialMin;
			if ("DisInitialMax" in SISpawner.Settings)
				SISpawner.Settings.distance_InitialMax <- SISpawner.Settings.DisInitialMax;
		}
		
		if ("finale_DisTotalSI" in SISpawner.Settings)
		{
			SISpawner.Settings.finale_distance_TotalSI <- SISpawner.Settings.finale_DisTotalSI;
			if ("finale_DisMaxSI" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_MaxSI <- SISpawner.Settings.finale_DisMaxSI;
			if ("finale_DisBoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_BoomerLimit <- SISpawner.Settings.finale_DisBoomerLimit;
			if ("finale_DisChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_ChargerLimit <- SISpawner.Settings.finale_DisChargerLimit;
			if ("finale_DisHunterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_HunterLimit <- SISpawner.Settings.finale_DisHunterLimit;
			if ("finale_DisJockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_JockeyLimit <- SISpawner.Settings.finale_DisJockeyLimit;
			if ("finale_DisSmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_SmokerLimit <- SISpawner.Settings.finale_DisSmokerLimit;
			if ("finale_DisSpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_SpitterLimit <- SISpawner.Settings.finale_DisSpitterLimit;
			if ("finale_DisDistance" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_Distance <- SISpawner.Settings.finale_DisDistance;
		}
		
		local name = "";
		
		foreach(n, v in SISpawner.DO)
		{
			name = "director_" + n;
			if(name in SISpawner.Settings)
			{
				SISpawner.DO[n] = SISpawner.Settings[name];
			}
		}
		
		foreach(n, v in SISpawner.FinaleDO)
		{
			name = "finale_director_" + n;
			if(name in SISpawner.Settings)
			{
				SISpawner.FinaleDO[n] = SISpawner.Settings[name];
			}
		}
		
		delete LoadSettings;
	}
	
	QuickNames = []
	
	function LoadQuickNames()
	{
		local Table = HelperLib.LoadTable("SI Spawner/Quick");
		if (Table == null)
		{
			local Array = 
			[
				"QuickSettings ="
				"["
				"	{"
				"		name = \"default\""
				"		settings ="
				"		{"
				"		}"
				"	},"
				"	{"
				"		name = \"dir8\""
				"		settings ="
				"		{"
				"			timer_MaxSI = 0"
				"			director_cm_MaxSpecials = 8"
				"			director_BoomerLimit = 2"
				"			director_ChargerLimit = 2"
				"			director_HunterLimit = 2"
				"			director_JockeyLimit = 2"
				"			director_SmokerLimit = 2"
				"			director_SpitterLimit = 2"
				"			director_cm_AggressiveSpecials = -1"
				"		}"
				"	},"
				"	{"
				"		name = \"tim8\""
				"		settings ="
				"		{"
				"			timer_MaxSI = 8"
				"		}"
				"	},"
				"	{"
				"		name = \"dis8\""
				"		settings ="
				"		{"
				"			timer_MaxSI = 0"
				"			distance_MaxSI = 8"
				"		}"
				"	},"
				"]"
			]
			
			HelperLib.SaveTable("SI Spawner/Quick", {}, Array);
			
			SISpawner.QuickNames.append("default");
			SISpawner.QuickNames.append("dir8");
			SISpawner.QuickNames.append("tim8");
			SISpawner.QuickNames.append("dis8");
		}
		else
		{
			if("QuickSettings" in Table)
			{
				foreach(idx, tbl in Table.QuickSettings)
				{
					if(typeof(tbl) == "table" && "name" in tbl && "settings" in tbl)
						SISpawner.QuickNames.append(tbl.name.tolower());
				}
			}
		}
		
		delete LoadQuickNames;
	}
	
	DO = 
	{
		cm_MaxSpecials = 8
		DominatorLimit = 4
		BoomerLimit = 2
		ChargerLimit = 2
		HunterLimit = 2
		JockeyLimit = 2
		SmokerLimit = 2
		SpitterLimit = 2
		cm_SpecialRespawnInterval = 15
		SpecialInitialSpawnDelayMin = 30
		SpecialInitialSpawnDelayMax = 30
		cm_AggressiveSpecials = -1
		SpecialInfectedAssault = -1
		RelaxMaxFlowTravel = -1
		RelaxMinInterval = -1
		RelaxMaxInterval = -1
	}
	FinaleDO = 
	{
		cm_MaxSpecials = -1
		DominatorLimit = -1
		BoomerLimit = -1
		ChargerLimit = -1
		HunterLimit = -1
		JockeyLimit = -1
		SmokerLimit = -1
		SpitterLimit = -1
		cm_SpecialRespawnInterval = -1
		SpecialInitialSpawnDelayMin = -1
		SpecialInitialSpawnDelayMax = -1
		cm_AggressiveSpecials = -1
		SpecialInfectedAssault = -1
		RelaxMaxFlowTravel = -1
		RelaxMinInterval = -1
		RelaxMaxInterval = -1
	}
	
	Current = 
	{
		timer_TotalSI = 8
		timer_MaxSI = 8
		timer_BoomerLimit = 5
		timer_ChargerLimit = 5
		timer_HunterLimit = 5
		timer_JockeyLimit = 5
		timer_SmokerLimit = 5
		timer_SpitterLimit = 5
		timer_Interval = 15
		
		distance_TotalSI = 0
		distance_MaxSI = 0
		distance_BoomerLimit = 5
		distance_ChargerLimit = 5
		distance_HunterLimit = 5
		distance_JockeyLimit = 5
		distance_SmokerLimit = 5
		distance_SpitterLimit = 5
		distance_Distance = 1000
		
		director_TotalSI = -1
	}
	
	BlockSpawn = false
	TankBlockSpawn = false
	BlockChangeLimit = false
	CountDown = -1
	ForceRespawn = -1
	SpawnRetry = 3
	Stack = []
	StackLen = 0
	LastSpawnDist = 0.0
	InitSpawnDist = 0.0
	SpanSpawnCounter = -1
	SearchResult = []
	IsLowering = 0
	
	LastAliveSINum = 0
	MaxSIChangeCounter = -1
	
	Cache = ::SISpawnerCache
	
	path = ""
	
	function UpdateCurrent()
	{
		local current = ::SISpawner.Current;
		local settings = ::SISpawner.Settings;
		if(Director.IsFinale())
		{
			current.timer_MaxSI				= settings.finale_timer_MaxSI < 0			? settings.timer_MaxSI				: settings.finale_timer_MaxSI;
			current.timer_BoomerLimit		= settings.finale_timer_BoomerLimit < 0		? settings.timer_BoomerLimit		: settings.finale_timer_BoomerLimit;
			current.timer_ChargerLimit 		= settings.finale_timer_ChargerLimit < 0	? settings.timer_ChargerLimit		: settings.finale_timer_ChargerLimit;
			current.timer_HunterLimit		= settings.finale_timer_HunterLimit < 0		? settings.timer_HunterLimit		: settings.finale_timer_HunterLimit;
			current.timer_JockeyLimit		= settings.finale_timer_JockeyLimit < 0		? settings.timer_JockeyLimit		: settings.finale_timer_JockeyLimit;
			current.timer_SmokerLimit		= settings.finale_timer_SmokerLimit < 0		? settings.timer_SmokerLimit		: settings.finale_timer_SmokerLimit;
			current.timer_SpitterLimit 		= settings.finale_timer_SpitterLimit < 0	? settings.timer_SpitterLimit		: settings.finale_timer_SpitterLimit;
			current.timer_Interval			= settings.finale_timer_Interval < 0		? settings.timer_Interval			: settings.finale_timer_Interval;
			
			current.distance_MaxSI			= settings.finale_distance_MaxSI < 0		? settings.distance_MaxSI			: settings.finale_distance_MaxSI;
			current.distance_BoomerLimit	= settings.finale_distance_BoomerLimit < 0	? settings.distance_BoomerLimit		: settings.finale_distance_BoomerLimit;
			current.distance_ChargerLimit 	= settings.finale_distance_ChargerLimit < 0	? settings.distance_ChargerLimit	: settings.finale_distance_ChargerLimit;
			current.distance_HunterLimit	= settings.finale_distance_HunterLimit < 0	? settings.distance_HunterLimit		: settings.finale_distance_HunterLimit;
			current.distance_JockeyLimit	= settings.finale_distance_JockeyLimit < 0	? settings.distance_JockeyLimit		: settings.finale_distance_JockeyLimit;
			current.distance_SmokerLimit	= settings.finale_distance_SmokerLimit < 0	? settings.distance_SmokerLimit		: settings.finale_distance_SmokerLimit;
			current.distance_SpitterLimit	= settings.finale_distance_SpitterLimit < 0	? settings.distance_SpitterLimit	: settings.finale_distance_SpitterLimit;
			current.distance_Distance		= settings.finale_distance_Distance < 0		? settings.distance_Distance		: settings.finale_distance_Distance;
			
			current.timer_TotalSI			= settings.finale_timer_TotalSI < 0			? settings.timer_TotalSI			: settings.finale_timer_TotalSI;
			if (current.timer_TotalSI < 0)
				current.timer_TotalSI		= current.timer_MaxSI;
			current.distance_TotalSI		= settings.finale_distance_TotalSI < 0		? settings.distance_TotalSI			: settings.finale_distance_TotalSI;
			if (current.distance_TotalSI < 0)
				current.distance_TotalSI	= current.distance_MaxSI;
			
			current.director_TotalSI		= settings.finale_director_TotalSI >= 0		? settings.finale_director_TotalSI	: settings.director_TotalSI;
		}
		else
		{
			current.timer_MaxSI				= settings.timer_MaxSI;
			current.timer_BoomerLimit		= settings.timer_BoomerLimit;
			current.timer_ChargerLimit		= settings.timer_ChargerLimit;
			current.timer_HunterLimit		= settings.timer_HunterLimit;
			current.timer_JockeyLimit		= settings.timer_JockeyLimit;
			current.timer_SmokerLimit		= settings.timer_SmokerLimit;
			current.timer_SpitterLimit		= settings.timer_SpitterLimit;
			current.timer_Interval			= settings.timer_Interval;
			
			current.distance_MaxSI			= settings.distance_MaxSI;
			current.distance_BoomerLimit	= settings.distance_BoomerLimit;
			current.distance_ChargerLimit	= settings.distance_ChargerLimit;
			current.distance_HunterLimit	= settings.distance_HunterLimit;
			current.distance_JockeyLimit	= settings.distance_JockeyLimit;
			current.distance_SmokerLimit	= settings.distance_SmokerLimit;
			current.distance_SpitterLimit	= settings.distance_SpitterLimit;
			current.distance_Distance		= settings.distance_Distance;
			
			current.timer_TotalSI			= settings.timer_TotalSI < 0	? current.timer_MaxSI		: settings.timer_TotalSI;
			current.distance_TotalSI		= settings.distance_TotalSI < 0	? current.distance_MaxSI	: settings.distance_TotalSI;
			
			current.director_TotalSI		= settings.director_TotalSI;
		}
	}
	
	function ReplaceDirector()
	{
		this.Cache.Enable <- true;
		foreach(name, value in this.DO)
		{
			if(value >= 0)
				SessionOptions[name] <- value;
		}
	}
	
	function RestoreDirector()
	{
		if (!("Enable" in this.Cache))
			return;
		
		//Disable this script when the director is currently OFF will cause a bug - SI will not be spawned when you turn on the director.
		//If you have another script which can disable the director, you should modify this part.
		
		if ("VSLib" in getroottable() && VSLib_DirectorDisabled)//This is what Admin System uses.
		{
			Utils.StartDirector();//Turn on the director.
			
			foreach(name, value in this.DO)
			{
				if (name in SessionOptions)
					delete SessionOptions[name];
			}
			
			Utils.StopDirector();//Turn off the director.
		}
		else if ("AdminCommands" in getroottable() && "DirectorDisabled" in AdminCommands.Cache)//This is what Admin Commands uses.
		{
			delete AdminCommands.Cache.DirectorDisabled;
			
			local tbl = 
			{
				SmokerLimit = 0
				JockeyLimit = 0
				BoomerLimit = 0
				HunterLimit = 0
				SpitterLimit = 0
				ChargerLimit = 0
				cm_WitchLimit = 0
				WitchLimit = 0
				cm_TankLimit = 0
				TankLimit = 0
				cm_CommonLimit = 0
				CommonLimit = 0
				NoMobSpawns = true
			}
			
			local DOTable = "SessionOptions" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();
			
			foreach(option, value in tbl)
			{
				if(option in AdminCommands.Cache.DirOpt)
					delete AdminCommands.Cache.DirOpt[option];
				if(option in DOTable)
					delete DOTable[option];
					
				if(option in AdminCommands.Cache.DirectorSaved)
				{
					DOTable[option] <- AdminCommands.Cache.DirectorSaved[option];
					delete AdminCommands.Cache.DirectorSaved[option];
				}
			}
			
			foreach(name, value in this.DO)
			{
				if (name in SessionOptions)
					delete SessionOptions[name];
			}
			
			AdminCommands.Cache.DirectorDisabled <- true;
			
			foreach(option, value in tbl)
			{
				if(option in DOTable)
					AdminCommands.Cache.DirectorSaved[option] <- DOTable[option];
				
				DOTable[option] <- value;
				AdminCommands.Cache.DirOpt[option] <- value;
			}
			
			foreach(infected in HelperLib.GetInfectedBots())
				infected.Kill();
			foreach(infected in HelperLib.GetEntities("infected"))
				infected.Kill();
			foreach(infected in HelperLib.GetEntities("witch"))
				infected.Kill();
		}
		else
		{
			foreach(name, value in this.DO)
			{
				if (name in SessionOptions)
					delete SessionOptions[name];
			}
		}
	}
	
	GetMapDO = function(do_name)
	{
		if(do_name in g_MapScript.LocalScript.DirectorOptions)
			return g_MapScript.LocalScript.DirectorOptions[do_name];
		
		if(do_name in g_MapScript.DirectorOptions)
			return g_MapScript.DirectorOptions[do_name];
		
		return null;
	}
	
	GetAliveSINum = function()
	{
		local ret = 0;
		local p;
		for(local i = 1; i <= MaxClients; i++)
		{
			p = PlayerInstanceFromIndex(i);
			if(p)
			{
				if(!p.IsDead() && !p.IsDying() && NetProps.GetPropInt(p, "m_iTeamNum") == 3)
				{
					ret++;
				}
			}
		}
		
		return ret;
	}
	
	DirThink = function()
	{
		if(!this.BlockChangeLimit && this.Settings.director_LimitMode == 3)
		{
			local MapDO =
			{
				SmokerLimit = this.GetMapDO("SmokerLimit")
				BoomerLimit = this.GetMapDO("BoomerLimit")
				HunterLimit = this.GetMapDO("HunterLimit")
				SpitterLimit = this.GetMapDO("SpitterLimit")
				JockeyLimit = this.GetMapDO("JockeyLimit")
				ChargerLimit = this.GetMapDO("ChargerLimit")
			}
			
			foreach(d, v in MapDO)
			{
				if(this.DO[d] < 0)
					continue;
				
				if(v != null)
				{
					SessionOptions[d] <- this.DO[d] * v;
				}
				else
				{
					SessionOptions[d] <- this.DO[d];
				}
			}
		}
		
		if(this.Settings.director_RelaxMode == 1)
		{
			local MapDO =
			{
				RelaxMaxFlowTravel = this.GetMapDO("RelaxMaxFlowTravel")
				RelaxMaxInterval = this.GetMapDO("RelaxMaxInterval")
				RelaxMinInterval = this.GetMapDO("RelaxMinInterval")
			}
			
			foreach(d, v in MapDO)
			{
				if(this.DO[d] < 0)
					continue;
				
				if(v != null)
				{
					if(d in SessionOptions)
					{
						delete SessionOptions[d];
					}
				}
				else
				{
					SessionOptions[d] <- this.DO[d];
				}
			}
		}
		else if(this.Settings.director_RelaxMode == 2)
		{
			local MapDO =
			{
				RelaxMaxFlowTravel = this.GetMapDO("RelaxMaxFlowTravel")
				RelaxMaxInterval = this.GetMapDO("RelaxMaxInterval")
				RelaxMinInterval = this.GetMapDO("RelaxMinInterval")
			}
			
			foreach(d, v in MapDO)
			{
				if(this.DO[d] < 0)
					continue;
				
				if(v != null)
				{
					if(v <= this.DO[d])
						SessionOptions[d] <- v;
					else
						SessionOptions[d] <- this.DO[d];
				}
				else
				{
					SessionOptions[d] <- this.DO[d];
				}
			}
		}
		
		if(this.Current.director_TotalSI >= 0)
		{
			//ClientPrint(null, HUD_PRINTTALK, format("num: %d, change: %d, max: %d", this.GetAliveSINum(), this.MaxSIChangeCounter, SessionOptions.cm_MaxSpecials));
			
			if(this.MaxSIChangeCounter > 0)
			{
				this.MaxSIChangeCounter--;
				
				if(this.MaxSIChangeCounter == 0)
				{
					this.MaxSIChangeCounter--;
					
					local num = this.GetAliveSINum();
					local total = this.DO.cm_MaxSpecials + num;
					if(total > this.Current.director_TotalSI)
						total = this.Current.director_TotalSI;
					
					SessionOptions.cm_MaxSpecials <- total;
					
					this.LastAliveSINum = num;
					
					TimerLib.TriggerTimer("SISpawner_DirChangeLimit");
				}
			}
			else
			{
				local num = this.GetAliveSINum();
				if(this.LastAliveSINum < num)
				{
					if(this.MaxSIChangeCounter < 0)
						this.MaxSIChangeCounter = this.DO.cm_SpecialRespawnInterval;
				}
				
				this.LastAliveSINum = num;
			}
		}
		
		return true;
	}
	
	DirChangeLimit = function()
	{
		if(!this.BlockChangeLimit)
		{
			local lims = 
			[
				{name = "SmokerLimit",  limit = this.DO.SmokerLimit},
				{name = "BoomerLimit",  limit = this.DO.BoomerLimit},
				{name = "HunterLimit",  limit = this.DO.HunterLimit},
				{name = "SpitterLimit", limit = this.DO.SpitterLimit},
				{name = "JockeyLimit",  limit = this.DO.JockeyLimit},
				{name = "ChargerLimit", limit = this.DO.ChargerLimit},
			];
			
			local available = [];
			local avacount = 0
			
			foreach (idx, tbl in lims)
			{
				if(tbl.limit >= 0)
				{
					SessionOptions[tbl.name] <- 0;
					
					if(tbl.limit > 0)
					{
						available.append(idx);
						avacount++;
					}
				}
			}
			
			local TotalLimit = "cm_MaxSpecials" in SessionOptions ? SessionOptions.cm_MaxSpecials : this.DO.cm_MaxSpecials;
			if(this.Current.director_TotalSI > TotalLimit)
				TotalLimit = this.Current.director_TotalSI;
			
			local count = 0;
			
			if (this.Settings.director_LimitMode == 1)
			{
				local i, idx, tbl;
				while (count < TotalLimit && avacount > 0)
				{
					i = RandomInt(0, avacount - 1);
					idx = available[i];
					tbl = lims[idx];
					
					if (count + tbl.limit > TotalLimit)
					{
						tbl.limit = TotalLimit - count;
					}
					
					SessionOptions[tbl.name] <- tbl.limit;
					count += tbl.limit;
					available.remove(i);
					avacount--;
				}
			}
			else if(this.Settings.director_LimitMode == 2)
			{
				local result = array(6, 0);
				TotalLimit = ((TotalLimit + 5) / 6) * 6; //ceil(x/6)*6
				
				local i, idx, tbl;
				while (count < TotalLimit && avacount > 0)
				{
					i = RandomInt(0, avacount - 1);
					idx = available[i];
					tbl = lims[idx];
					
					tbl.limit--;
					result[idx]++;
					count++;
					
					if (tbl.limit <= 0 || result[idx] >= 5)
					{
						available.remove(i);
						avacount--;
					}
				}
				
				foreach (idx, num in result)
				{
					if(lims[idx].limit >= 0)
					{
						SessionOptions[lims[idx].name] <- num;
					}
				}
			}
		}
		
		return true;
	}
	
	FinaleBlock = function()
	{
		this.BlockSpawn = false;
		
		if (Director.IsFinale())
		{
			return false;
		}
		else if (Director.AreAllSurvivorsInFinaleArea())
		{
			this.BlockSpawn = true;
		}
		
		return true;
	}
	
	SpawnCountDown = function()
	{
		if (this.BlockSpawn || this.TankBlockSpawn)
			return true;
			
		this.CountDown--;
		this.ForceRespawn--;
		
		//ClientPrint(null, HUD_PRINTTALK, this.CountDown.tostring());
		
		if (!this.ForceRespawn)
		{
			if(this.SIPool)
			{
				foreach (SI in ::HelperLib.GetInfectedBots())
				{
					if (SI.GetZombieType() == 8)
						continue;
					::HelperLib.KillPlayer(SI);
				}
			}
			else
			{
				foreach (SI in ::HelperLib.GetInfectedBots())
				{
					if (SI.GetZombieType() == 8)
						continue;
					::HelperLib.KillPlayer(SI);
					SI.Kill();
				}
			}
			
			this.ForceRespawn = this.Current.timer_Interval + 30;
			this.CountDown = 0;
		}
		
		if (!this.CountDown)
		{
			if(this.StackLen > 0)
			{
				this.CountDown++;
				return true;
			}
			
			this.FillStack(this.Current.timer_MaxSI, this.Settings.timer_LimitMode, this.Current.timer_TotalSI, 0);
			TimerLib.AddTimer(0.1, this.Spawn.bindenv(this), 0, TIMER_REPEAT);
			
			if(this.Settings.timer_ManualSearch && this.StackLen > 0)
				this.FillPosition(this.Settings.timer_SearchRangeMin, this.Settings.timer_SearchRangeMax, this.Settings.timer_AllowVisible);
		}
		
		return true;
	}
	
	DistanceCheck = function()
	{
		if(this.Settings.distance_SpanSpawn > 0)
		{
			//ClientPrint(null, HUD_PRINTTALK, Director.GetAveragedSurvivorSpan().tostring());
			//ClientPrint(null, HUD_PRINTTALK, this.SpanSpawnCounter.tostring());
			
			if(this.SpanSpawnCounter <= 0)
			{
				local spandist = Director.GetAveragedSurvivorSpan().tointeger();
				if(spandist > this.Settings.distance_SpanSpawn)
				{
					if(this.StackLen > 0)
						return true;
					
					this.FillStack(this.Current.distance_MaxSI, this.Settings.distance_LimitMode, this.Current.distance_TotalSI, 1);
					TimerLib.AddTimer(0.1, this.Spawn.bindenv(this), null, TIMER_REPEAT);
					
					if(this.Settings.distance_ManualSearch && this.StackLen > 0)
						this.FillPosition(this.Settings.distance_SearchRangeMin, this.Settings.distance_SearchRangeMax, this.Settings.distance_AllowVisible);
						
					this.SpanSpawnCounter = this.Settings.distance_SpanSpawnInterval;
					
					return true;
				}
			}
			else
			{
				this.SpanSpawnCounter--;
			}
		}
		
		local curdist = -1.0;
		
		if(this.Settings.distance_TargetMode == 0)
		{
			curdist = GetAverageSurvivorFlowDistance();
		}
		else if(this.Settings.distance_TargetMode == 1)
		{
			local surv = Director.GetHighestFlowSurvivor();
			if(surv)
			{
				curdist = GetCurrentFlowDistanceForPlayer(surv);
			}
		}
		else if(this.Settings.distance_TargetMode == 2)
		{
			local surv = Director.GetLowestFlowSurvivor();
			if(surv)
			{
				curdist = GetCurrentFlowDistanceForPlayer(surv);
			}
		}
		
		//ClientPrint(null, HUD_PRINTTALK, curdist.tostring());
		
		if (curdist <= 0.0)
			return true;
		
		local diff = curdist - this.LastSpawnDist;
		
		if(fabs(diff) >= this.Current.distance_Distance)
		{
			if(this.StackLen > 0)
				return true;
			
			this.FillStack(this.Current.distance_MaxSI, this.Settings.distance_LimitMode, this.Current.distance_TotalSI, 1);
			TimerLib.AddTimer(0.1, this.Spawn.bindenv(this), 1, TIMER_REPEAT);
			
			if(this.Settings.distance_ManualSearch && this.Stack.len())
				this.FillPosition(this.Settings.distance_SearchRangeMin, this.Settings.distance_SearchRangeMax, this.Settings.distance_AllowVisible);
			
			this.LastSpawnDist = diff > 0.0 ? this.LastSpawnDist + this.Current.distance_Distance : this.LastSpawnDist - this.Current.distance_Distance;
			
			if(this.Settings.distance_ReCountDown)
			{
				if(this.Current.timer_Interval > this.CountDown)
				{
					this.CountDown = this.Current.timer_Interval + 1;
					
					if(this.CountDown < 1)
						this.CountDown = 1;
				}
			}
		}
		
		return true;
	}
	
	function GetSeparateAliveSINumber()
	{
		local number = [0,0,0,0,0,0,0];
		
		local ZClass;
		
		foreach (SI in ::HelperLib.GetInfectedPlayers())
		{
			if (!(SI.IsDead() || SI.IsDying()))
			{
				ZClass = SI.GetZombieType();
				if (ZClass == 8)
					continue;
				else
					number[ZClass - 1]++;
				number[6]++;
			}
		}
		return number;
	}
	
	function FillStack(amount, limit_mode, total_si, type = 0) // 0 = timer, 1 = distance
	{
		local spawn = this.GetSeparateAliveSINumber();
		local limit = [];
		
		if(type == 0)
		{
			limit = 
			[
				this.Current.timer_SmokerLimit, this.Current.timer_BoomerLimit,
				this.Current.timer_HunterLimit, this.Current.timer_SpitterLimit,
				this.Current.timer_JockeyLimit, this.Current.timer_ChargerLimit
			]
		}
		else
		{
			limit = 
			[
				this.Current.distance_SmokerLimit, this.Current.distance_BoomerLimit,
				this.Current.distance_HunterLimit, this.Current.distance_SpitterLimit,
				this.Current.distance_JockeyLimit, this.Current.distance_ChargerLimit
			]
		}
		
		local max = total_si - spawn[6];
		if (max <= 0)
			return;
			
		if (amount > max)
			amount = max;
		
		local players;
			
		if(this.SIPool)
		{
			players = 0;
			local zc;
			foreach(p in ::HelperLib.GetPlayers())
			{
				zc = p.GetZombieType();
				if(zc > 0 && zc < 9)
				{
					if(!(p.IsDead() || p.IsDying()))
						players++;
				}
				else
				{
					players++;
				}
			}
		}
		else
		{
			players = ::HelperLib.GetPlayers().len();
		}
		
		if ((amount + players) > MaxClients)
		{
			amount = MaxClients - players;
		}
		
		if (amount <= 0) 
			return;
		
		local count = 0;
		local i;
		local AvailableNum = -1;
		local Available = [0 0 0 0 0 0]
		
		for (i = 0; i < 6; i++)
		{
			if (spawn[i] < limit[i])
			{
				AvailableNum++;
				Available[AvailableNum] = i;
			}
		}
		
		local len, start, idx;
		
		while(count < amount)
		{
			if (AvailableNum == -1)
				break;
			
			for (;;)
			{
				if (count >= amount)
					break;
				
				if(limit_mode == 0)
				{
					len = Available.len();
					if (len > 0)
					{
						start = RandomInt(0, len - 1);

						for (local offset = 0; offset < len; offset++)
						{
							idx = (start + offset) % len;
							i = Available[idx];

							if (spawn[i] < limit[i])
							{
								spawn[i]++;
								count++;
								this.Stack.append(i + 1);
								this.StackLen++;
							}
							
							if (count >= amount)
								break;
						}
					}
					
					break;
				}
				else if (limit_mode == 1)
				{
					i = Available[RandomInt(0, AvailableNum)];
					
					while (spawn[i] < limit[i])
					{
						spawn[i]++;
						count++;
						this.Stack.append(i + 1);
						this.StackLen++;
						
						if (count >= amount)
							break;
					}
					break;
				}
				else 
				{
					i = Available[RandomInt(0, AvailableNum)];
					
					if (spawn[i] < limit[i])
					{
						spawn[i]++;
						count++;
						this.Stack.append(i + 1);
						this.StackLen++;
					}
					else
						break;
				}
			}
			
			if (count >= amount)
				break;
			
			AvailableNum = -1;
			for (i = 0; i < 6; i++)
			{
				if (spawn[i] < limit[i])
				{
					AvailableNum++;
					Available[AvailableNum] = i;
				}
			}
		}
	}
	
	Spawn = function(type = 0) // 0 = timer, 1 = distance
	{
		if (!this.SpawnRetry)
		{
			this.SpawnRetry = 3;
			this.Stack.pop();
			this.StackLen--;
			
			printl("SI Spawner Warning: Stop Retrying...");
			return true;
		}
		
		if(type == 0)
		{
			if (this.StackLen > 0)
			{
				local zclass = this.Stack.pop();
				this.StackLen--;
				
				if(this.Settings.timer_ManualSearch && this.SearchResult.len())
				{
					if (this.SpawnZombie(zclass))
					{
						return true;
					}
					else
					{
						printl("SI Spawner Warning: Fail to spawn SI. Retry...");
						
						if(!this.SIPool)
						{
							foreach (SI in ::HelperLib.GetInfectedBots())
							{
								if (SI.IsDead() || SI.IsDying())
									SI.Kill();
							}
						}
						
						this.SpawnRetry--;
						this.Stack.append(zclass);
						this.StackLen++;
						return true;
					}
				}
				else
				{
					if (::HelperLib.SpawnZombie(zclass))
					{
						return true;
					}
					else
					{
						printl("SI Spawner Warning: Fail to spawn SI. Retry...");
						
						if(!this.SIPool)
						{
							foreach (SI in ::HelperLib.GetInfectedBots())
							{
								if (SI.IsDead() || SI.IsDying())
									SI.Kill();
							}
						}
						
						this.SpawnRetry--;
						this.Stack.append(zclass);
						this.StackLen++;
						return true;
					}
				}
			}
			else
			{
				this.SpawnRetry = 3;
				
				if (this.Settings.timer_ReCountDown == 0)
				{
					this.CountDown = this.Current.timer_Interval;
					if(this.CountDown < 1)
						this.CountDown = 1;
				}
			}
		}
		else
		{
			if (this.StackLen > 0)
			{
				local zclass = this.Stack.pop();
				this.StackLen--;
				
				if(this.Settings.distance_ManualSearch && this.SearchResult.len())
				{
					if (this.SpawnZombie(zclass))
					{
						return true;
					}
					else
					{
						printl("SI Spawner Warning: Fail to spawn SI. Retry...");
						
						if(!this.SIPool)
						{
							foreach (SI in ::HelperLib.GetInfectedBots())
							{
								if (SI.IsDead() || SI.IsDying())
									SI.Kill();
							}
						}
						
						this.SpawnRetry--;
						this.Stack.append(zclass);
						this.StackLen++;
						return true;
					}
				}
				else
				{
					if (::HelperLib.SpawnZombie(zclass))
					{
						return true;
					}
					else
					{
						printl("SI Spawner Warning: Fail to spawn SI. Retry...");
						
						if(!this.SIPool)
						{
							foreach (SI in ::HelperLib.GetInfectedBots())
							{
								if (SI.IsDead() || SI.IsDying())
									SI.Kill();
							}
						}
						
						this.SpawnRetry--;
						this.Stack.append(zclass);
						this.StackLen++;
						return true;
					}
				}
			}
			else
			{
				this.SpawnRetry = 3;
			}
		}
		
		return false;
	}
	
	IsPositionValid = function(pos)
	{
		local TraceTable = 
		{
			start = pos + Vector(0.0, 0.0, 100.0)
			end = pos
			mask = -1 //TRACE_MASK_ALL
		}
		
		if (!TraceLine(TraceTable))
			return true;
		
		if(TraceTable.fraction < 0.99)
			return false;
		
		TraceTable = 
		{
			start = pos + Vector(30.0, 30.0, 30.0)
			end = pos + Vector(-30.0, -30.0, 30.0)
			mask = -1 //TRACE_MASK_ALL
		}
		
		if (!TraceLine(TraceTable))
			return true;
		
		if(TraceTable.fraction < 0.99)
			return false;
		
		TraceTable = 
		{
			start = pos + Vector(-30.0, 30.0, 30.0)
			end = pos + Vector(30.0, -30.0, 30.0)
			mask = -1 //TRACE_MASK_ALL
		}
		
		if (!TraceLine(TraceTable))
			return true;
		
		if(TraceTable.fraction < 0.99)
			return false;
			
		return true;
	}
	
	FillPosition = function (min, max, allow_visible = 0)
	{
		this.SearchResult.clear();
		
		local isfinale = Director.IsFinale();
		
		local player;
		if(isfinale && this.Cache.FinaleType != FINALE_GAUNTLET)
			player = Director.GetRandomSurvivor();
		else
			player = RandomInt(0, 9) ? Director.GetHighestFlowSurvivor() : Director.GetLowestFlowSurvivor();
		
		if(!player)
			return;
		
		local player_pos = player.GetOrigin();
		
		local player_nav = NavMesh.GetNearestNavArea(player_pos, 100.0, true, true);
		if(!player_nav)
		{
			player = RandomInt(0, 1) ? Director.GetHighestFlowSurvivor() : Director.GetLowestFlowSurvivor();
			if(!player)
				return;
			player_pos = player.GetOrigin();
			player_nav = NavMesh.GetNearestNavArea(player_pos, 100.0, true, true);
		}
		
		local result = [];
		
		local navAreas = {};
		NavMesh.GetNavAreasInRadius(player_pos, max, navAreas);
		
		local length = navAreas.len();
		local areas = [];
		foreach(name, nav in navAreas)
		{
			areas.append(nav);
		}
		
		local j, temp;
		
		for (local i = length-1; i > 0; i--)
		{
			j = RandomInt(0, i);
			temp = areas[i];
			areas[i] = areas[j];
			areas[j] = temp;
		}
		
		local count = 0;
		local total = 0;
		
		local survivors = ::HelperLib.GetAliveSurvivors();
		
		local pos;
		local min_sqr = min*min;
		
		local IsDistanceValid;
		foreach(idx, nav in areas)
		{
			total++
			if(total > 256)
				break;
			else if(total > 128 && count > 16)
				break;
			
			if(allow_visible == 2)
			{
				if (!nav.IsCompletelyVisibleToTeam(2))
					continue;
			}
			else if (allow_visible != 1)
			{
				if (!nav.IsSpawningAllowed() || nav.IsPotentiallyVisibleToTeam(2))
					continue;
			}
			
			pos = nav.FindRandomSpot();
			
			if(pos)
			{
				IsDistanceValid = true;
				foreach(sur in survivors)
				{
					if((sur.GetOrigin() - pos).LengthSqr() < min_sqr)
					{
						IsDistanceValid = false;
						break;
					}
				}
				
				if(!IsDistanceValid)
					continue;
				
				if(this.IsPositionValid(pos))
				{
					result.append({nav = nav, pos = pos});
				}
			}
			
			count++;
			if(count > 32)
				break;
		}
		
		length = result.len();
		
		if(length == 0)
			return;
		
		local arr = [];
		count = 0;
		
		if(player_nav)
		{
			local nav_max = max + 500.0;
			local nav_dist = 0.0;
			
			foreach(idx, tbl in result)
			{
				nav_dist = NavMesh.NavAreaTravelDistance(tbl.nav, player_nav, nav_max);
				if(nav_dist < 0.0)
					continue;
				
				arr.append(tbl.pos);
				count++;
				
				if(count > 16)
					break;
			}
		}
		else
		{
			foreach(idx, tbl in result)
			{
				arr.append(tbl.pos);
			}
		}
		
		this.SearchResult = arr;
	}
	
	SpawnZombie = function(zcalss)
	{
		local ret = true;
		
		local pos = this.SearchResult[RandomInt(0, this.SearchResult.len()-1)];
		
		local maxsi = "cm_MaxSpecials" in SessionOptions ? SessionOptions.cm_MaxSpecials : null;
		SessionOptions.cm_MaxSpecials <- 111;
		
		::EventLib.OnSpawn.Specials.SISpawner <- function (Player, PlayerID)
		{
			Player.SetOrigin(pos);
		}
		
		if (!(ZSpawn({type = zcalss, pos = pos})))
			ret = false;
		
		if (maxsi == null)
			delete SessionOptions.cm_MaxSpecials;
		else if("cm_MaxSpecials" in SessionOptions && SessionOptions.cm_MaxSpecials == 111)
			SessionOptions.cm_MaxSpecials <- maxsi;
		
		delete ::EventLib.OnSpawn.Specials.SISpawner;
		
		return ret;
	}
	
	SaveSettings = function()
	{
		local settings = ::SISpawner.Settings;
		
		local Array = 
		[
			format("Enable = %d", settings.Enable),
			format("KickWhenDead = %d", settings.KickWhenDead),
			""
			format("director_LimitMode = %d", settings.director_LimitMode),
			format("director_WithTank = %d", settings.director_WithTank),
			format("director_TankLower = %d", settings.director_TankLower),
			format("director_RelaxMode = %d", settings.director_RelaxMode),
			""
			format("timer_FinaleSpawnBlock = %d", settings.timer_FinaleSpawnBlock),
			format("timer_LimitMode = %d", settings.timer_LimitMode),
			format("timer_WithTank = %d", settings.timer_WithTank),
			format("timer_ReCountDown = %d", settings.timer_ReCountDown),
			format("timer_IncapBonus = %d", settings.timer_IncapBonus),
			format("timer_KillBonus = %d", settings.timer_KillBonus),
			format("timer_TankLower = %d", settings.timer_TankLower),
			""
			format("distance_LimitMode = %d", settings.distance_LimitMode),
			format("distance_ReCountDown = %d", settings.distance_ReCountDown),
			format("distance_TankLower = %d", settings.distance_TankLower),
			format("distance_TargetMode = %d", settings.distance_TargetMode),
			format("distance_SpanSpawn = %d", settings.distance_SpanSpawn),
			format("distance_SpanSpawnInterval = %d", settings.distance_SpanSpawnInterval),
			""
			format("timer_ManualSearch = %d", settings.timer_ManualSearch),
			format("timer_SearchRangeMin = %d", settings.timer_SearchRangeMin),
			format("timer_SearchRangeMax = %d", settings.timer_SearchRangeMax),
			format("timer_AllowVisible = %d", settings.timer_AllowVisible),
			""
			format("distance_ManualSearch = %d", settings.distance_ManualSearch),
			format("distance_SearchRangeMin = %d", settings.distance_SearchRangeMin),
			format("distance_SearchRangeMax = %d", settings.distance_SearchRangeMax),
			format("distance_AllowVisible = %d", settings.distance_AllowVisible),
			""
			format("timer_TotalSI = %d", settings.timer_TotalSI),
			format("timer_MaxSI = %d", settings.timer_MaxSI),
			format("timer_BoomerLimit = %d", settings.timer_BoomerLimit),
			format("timer_ChargerLimit = %d", settings.timer_ChargerLimit),
			format("timer_HunterLimit = %d", settings.timer_HunterLimit),
			format("timer_JockeyLimit = %d", settings.timer_JockeyLimit),
			format("timer_SmokerLimit = %d", settings.timer_SmokerLimit),
			format("timer_SpitterLimit = %d", settings.timer_SpitterLimit),
			format("timer_Interval = %d", settings.timer_Interval),
			format("timer_InitialMin = %d", settings.timer_InitialMin),
			format("timer_InitialMax = %d", settings.timer_InitialMax),
			""
			format("finale_timer_TotalSI = %d", settings.finale_timer_TotalSI),
			format("finale_timer_MaxSI = %d", settings.finale_timer_MaxSI),
			format("finale_timer_BoomerLimit = %d", settings.finale_timer_BoomerLimit),
			format("finale_timer_ChargerLimit = %d", settings.finale_timer_ChargerLimit),
			format("finale_timer_HunterLimit = %d", settings.finale_timer_HunterLimit),
			format("finale_timer_JockeyLimit = %d", settings.finale_timer_JockeyLimit),
			format("finale_timer_SmokerLimit = %d", settings.finale_timer_SmokerLimit),
			format("finale_timer_SpitterLimit = %d", settings.finale_timer_SpitterLimit),
			format("finale_timer_Interval = %d", settings.finale_timer_Interval),
			""
			format("distance_TotalSI = %d", settings.distance_TotalSI),
			format("distance_MaxSI = %d", settings.distance_MaxSI),
			format("distance_BoomerLimit = %d", settings.distance_BoomerLimit),
			format("distance_ChargerLimit = %d", settings.distance_ChargerLimit),
			format("distance_HunterLimit = %d", settings.distance_HunterLimit),
			format("distance_JockeyLimit = %d", settings.distance_JockeyLimit),
			format("distance_SmokerLimit = %d", settings.distance_SmokerLimit),
			format("distance_SpitterLimit = %d", settings.distance_SpitterLimit),
			format("distance_Distance = %d", settings.distance_Distance),
			format("distance_InitialMin = %d", settings.distance_InitialMin),
			format("distance_InitialMax = %d", settings.distance_InitialMax),
			""
			format("finale_distance_TotalSI = %d", settings.finale_distance_TotalSI),
			format("finale_distance_MaxSI = %d", settings.finale_distance_MaxSI),
			format("finale_distance_BoomerLimit = %d", settings.finale_distance_BoomerLimit),
			format("finale_distance_ChargerLimit = %d", settings.finale_distance_ChargerLimit),
			format("finale_distance_HunterLimit = %d", settings.finale_distance_HunterLimit),
			format("finale_distance_JockeyLimit = %d", settings.finale_distance_JockeyLimit),
			format("finale_distance_SmokerLimit = %d", settings.finale_distance_SmokerLimit),
			format("finale_distance_SpitterLimit = %d", settings.finale_distance_SpitterLimit),
			format("finale_distance_Distance = %d", settings.finale_distance_Distance),
			""
			format("director_TotalSI = %d", settings.director_TotalSI),
			format("director_cm_MaxSpecials = %d", settings.director_cm_MaxSpecials),
			format("director_DominatorLimit = %d", settings.director_DominatorLimit),
			format("director_BoomerLimit = %d", settings.director_BoomerLimit),
			format("director_ChargerLimit = %d", settings.director_ChargerLimit),
			format("director_HunterLimit = %d", settings.director_HunterLimit),
			format("director_JockeyLimit = %d", settings.director_JockeyLimit),
			format("director_SmokerLimit = %d", settings.director_SmokerLimit),
			format("director_SpitterLimit = %d", settings.director_SpitterLimit),
			format("director_cm_SpecialRespawnInterval = %d", settings.director_cm_SpecialRespawnInterval),
			format("director_SpecialInitialSpawnDelayMin = %d", settings.director_SpecialInitialSpawnDelayMin),
			format("director_SpecialInitialSpawnDelayMax = %d", settings.director_SpecialInitialSpawnDelayMax),
			format("director_cm_AggressiveSpecials = %d", settings.director_cm_AggressiveSpecials),
			format("director_SpecialInfectedAssault = %d", settings.director_SpecialInfectedAssault),
			format("director_RelaxMaxFlowTravel = %d", settings.director_RelaxMaxFlowTravel),
			format("director_RelaxMinInterval = %d", settings.director_RelaxMinInterval),
			format("director_RelaxMaxInterval = %d", settings.director_RelaxMaxInterval),
			""
			format("finale_director_TotalSI = %d", settings.finale_director_TotalSI),
			format("finale_director_cm_MaxSpecials = %d", settings.finale_director_cm_MaxSpecials),
			format("finale_director_DominatorLimit = %d", settings.finale_director_DominatorLimit),
			format("finale_director_BoomerLimit = %d", settings.finale_director_BoomerLimit),
			format("finale_director_ChargerLimit = %d", settings.finale_director_ChargerLimit),
			format("finale_director_HunterLimit = %d", settings.finale_director_HunterLimit),
			format("finale_director_JockeyLimit = %d", settings.finale_director_JockeyLimit),
			format("finale_director_SmokerLimit = %d", settings.finale_director_SmokerLimit),
			format("finale_director_SpitterLimit = %d", settings.finale_director_SpitterLimit),
			format("finale_director_cm_SpecialRespawnInterval = %d", settings.finale_director_cm_SpecialRespawnInterval),
			format("finale_director_SpecialInitialSpawnDelayMin = %d", settings.finale_director_SpecialInitialSpawnDelayMin),
			format("finale_director_SpecialInitialSpawnDelayMax = %d", settings.finale_director_SpecialInitialSpawnDelayMax),
			format("finale_director_cm_AggressiveSpecials = %d", settings.finale_director_cm_AggressiveSpecials),
			format("finale_director_SpecialInfectedAssault = %d", settings.finale_director_SpecialInfectedAssault),
			format("finale_director_RelaxMaxFlowTravel = %d", settings.finale_director_RelaxMaxFlowTravel),
			format("finale_director_RelaxMinInterval = %d", settings.finale_director_RelaxMinInterval),
			format("finale_director_RelaxMaxInterval = %d", settings.finale_director_RelaxMaxInterval)
		]
		
		HelperLib.SaveTable(::SISpawner.path, {}, Array);
	}
	
	Command = 
	{
		SI = function (player)
		{
			local SISpawner = ::SISpawner;
			
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			
			if(SISpawner.Settings.Enable)
			{
				local max;
				if(SISpawner.DO.BoomerLimit + SISpawner.DO.ChargerLimit + SISpawner.DO.HunterLimit + SISpawner.DO.JockeyLimit + SISpawner.DO.SmokerLimit + SISpawner.DO.SpitterLimit == 0)
					max = 0;
				else
					max = SISpawner.DO.cm_MaxSpecials;
				
				local text = PrintLib.FormatPhrase(UserLan, SISpawner.Phrases.SI);
				if(text && text != "")
					PrintLib.PrintToChatEx(0.1, player, text);
				
				if(SISpawner.DO.RelaxMaxFlowTravel >= 0)
				{
					if(SISpawner.Current.director_TotalSI >= 0)
					{
						text = PrintLib.FormatPhraseEx(UserLan, SISpawner.Phrases.SI_Director_3, max.tostring(), SISpawner.Current.director_TotalSI.tostring(), SISpawner.DO.cm_SpecialRespawnInterval.tostring(), SISpawner.DO.RelaxMaxFlowTravel.tostring());
						if(text && text != "")
							PrintLib.PrintToChatEx(0.1, player, text);
					}
					else
					{
						text = PrintLib.FormatPhraseEx(UserLan, SISpawner.Phrases.SI_Director_1, max.tostring(), SISpawner.DO.cm_SpecialRespawnInterval.tostring(), SISpawner.DO.RelaxMaxFlowTravel.tostring());
						if(text && text != "")
							PrintLib.PrintToChatEx(0.1, player, text);
					}
				}
				else
				{
					if(SISpawner.Current.director_TotalSI >= 0)
					{
						text = PrintLib.FormatPhraseEx(UserLan, SISpawner.Phrases.SI_Director_2, max.tostring(), SISpawner.Current.director_TotalSI.tostring(), SISpawner.DO.cm_SpecialRespawnInterval.tostring());
						if(text && text != "")
							PrintLib.PrintToChatEx(0.1, player, text);
					}
					else
					{
						text = PrintLib.FormatPhraseEx(UserLan, SISpawner.Phrases.SI_Director, max.tostring(), SISpawner.DO.cm_SpecialRespawnInterval.tostring());
						if(text && text != "")
							PrintLib.PrintToChatEx(0.1, player, text);
					}
				}
				
				text = PrintLib.FormatPhraseEx(UserLan, SISpawner.Phrases.SI_Timer, SISpawner.Current.timer_MaxSI.tostring(), SISpawner.Current.timer_TotalSI.tostring(), SISpawner.Current.timer_Interval.tostring());
				if(text && text != "")
					PrintLib.PrintToChatEx(0.1, player, text);
				
				text = PrintLib.FormatPhraseEx(UserLan, SISpawner.Phrases.SI_Distance, SISpawner.Current.distance_MaxSI.tostring(), SISpawner.Current.distance_TotalSI.tostring(), SISpawner.Current.distance_Distance.tostring());
				if(text && text != "")
					PrintLib.PrintToChatEx(0.1, player, text);
			}
			else
			{
				local text = PrintLib.FormatPhrase(UserLan, SISpawner.Phrases.SI_Disable);
				if(text && text != "")
					PrintLib.PrintToChatEx(0.1, player, text);
			}
		}
		
		List = function (player)
		{
			local SISpawner = ::SISpawner;
			local settings = SISpawner.Settings;
			
			PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.List);
			
			local list = 
			[
				format("Enable = %d", settings.Enable),
				format("KickWhenDead = %d", settings.KickWhenDead),
				" "
				format("director_LimitMode = %d", settings.director_LimitMode),
				format("director_WithTank = %d", settings.director_WithTank),
				format("director_TankLower = %d", settings.director_TankLower),
				format("director_RelaxMode = %d", settings.director_RelaxMode),
				" "
				format("timer_FinaleSpawnBlock = %d", settings.timer_FinaleSpawnBlock),
				format("timer_LimitMode = %d", settings.timer_LimitMode),
				format("timer_WithTank = %d", settings.timer_WithTank),
				format("timer_ReCountDown = %d", settings.timer_ReCountDown),
				format("timer_IncapBonus = %d", settings.timer_IncapBonus),
				format("timer_KillBonus = %d", settings.timer_KillBonus),
				format("timer_TankLower = %d", settings.timer_TankLower),
				" "
				format("distance_LimitMode = %d", settings.distance_LimitMode),
				format("distance_ReCountDown = %d", settings.distance_ReCountDown),
				format("distance_TankLower = %d", settings.distance_TankLower),
				format("distance_TargetMode = %d", settings.distance_TargetMode),
				format("distance_SpanSpawn = %d", settings.distance_SpanSpawn),
				format("distance_SpanSpawnInterval = %d", settings.distance_SpanSpawnInterval),
				" "
				format("timer_ManualSearch = %d", settings.timer_ManualSearch),
				format("timer_SearchRangeMin = %d", settings.timer_SearchRangeMin),
				format("timer_SearchRangeMax = %d", settings.timer_SearchRangeMax),
				format("timer_AllowVisible = %d", settings.timer_AllowVisible),
				" "
				format("distance_ManualSearch = %d", settings.distance_ManualSearch),
				format("distance_SearchRangeMin = %d", settings.distance_SearchRangeMin),
				format("distance_SearchRangeMax = %d", settings.distance_SearchRangeMax),
				format("distance_AllowVisible = %d", settings.distance_AllowVisible),
				" "
				format("timer_TotalSI = %d", settings.timer_TotalSI),
				format("timer_MaxSI = %d", settings.timer_MaxSI),
				format("timer_BoomerLimit = %d", settings.timer_BoomerLimit),
				format("timer_ChargerLimit = %d", settings.timer_ChargerLimit),
				format("timer_HunterLimit = %d", settings.timer_HunterLimit),
				format("timer_JockeyLimit = %d", settings.timer_JockeyLimit),
				format("timer_SmokerLimit = %d", settings.timer_SmokerLimit),
				format("timer_SpitterLimit = %d", settings.timer_SpitterLimit),
				format("timer_Interval = %d", settings.timer_Interval),
				format("timer_InitialMin = %d", settings.timer_InitialMin),
				format("timer_InitialMax = %d", settings.timer_InitialMax),
				" "
				format("finale_timer_TotalSI = %d", settings.finale_timer_TotalSI),
				format("finale_timer_MaxSI = %d", settings.finale_timer_MaxSI),
				format("finale_timer_BoomerLimit = %d", settings.finale_timer_BoomerLimit),
				format("finale_timer_ChargerLimit = %d", settings.finale_timer_ChargerLimit),
				format("finale_timer_HunterLimit = %d", settings.finale_timer_HunterLimit),
				format("finale_timer_JockeyLimit = %d", settings.finale_timer_JockeyLimit),
				format("finale_timer_SmokerLimit = %d", settings.finale_timer_SmokerLimit),
				format("finale_timer_SpitterLimit = %d", settings.finale_timer_SpitterLimit),
				format("finale_timer_Interval = %d", settings.finale_timer_Interval),
				" "
				format("distance_TotalSI = %d", settings.distance_TotalSI),
				format("distance_MaxSI = %d", settings.distance_MaxSI),
				format("distance_BoomerLimit = %d", settings.distance_BoomerLimit),
				format("distance_ChargerLimit = %d", settings.distance_ChargerLimit),
				format("distance_HunterLimit = %d", settings.distance_HunterLimit),
				format("distance_JockeyLimit = %d", settings.distance_JockeyLimit),
				format("distance_SmokerLimit = %d", settings.distance_SmokerLimit),
				format("distance_SpitterLimit = %d", settings.distance_SpitterLimit),
				format("distance_Distance = %d", settings.distance_Distance),
				format("distance_InitialMin = %d", settings.distance_InitialMin),
				format("distance_InitialMax = %d", settings.distance_InitialMax),
				" "
				format("finale_distance_TotalSI = %d", settings.finale_distance_TotalSI),
				format("finale_distance_MaxSI = %d", settings.finale_distance_MaxSI),
				format("finale_distance_BoomerLimit = %d", settings.finale_distance_BoomerLimit),
				format("finale_distance_ChargerLimit = %d", settings.finale_distance_ChargerLimit),
				format("finale_distance_HunterLimit = %d", settings.finale_distance_HunterLimit),
				format("finale_distance_JockeyLimit = %d", settings.finale_distance_JockeyLimit),
				format("finale_distance_SmokerLimit = %d", settings.finale_distance_SmokerLimit),
				format("finale_distance_SpitterLimit = %d", settings.finale_distance_SpitterLimit),
				format("finale_distance_Distance = %d", settings.finale_distance_Distance),
				" "
				format("director_TotalSI = %d", settings.director_TotalSI),
				format("director_cm_MaxSpecials = %d", settings.director_cm_MaxSpecials),
				format("director_DominatorLimit = %d", settings.director_DominatorLimit),
				format("director_BoomerLimit = %d", settings.director_BoomerLimit),
				format("director_ChargerLimit = %d", settings.director_ChargerLimit),
				format("director_HunterLimit = %d", settings.director_HunterLimit),
				format("director_JockeyLimit = %d", settings.director_JockeyLimit),
				format("director_SmokerLimit = %d", settings.director_SmokerLimit),
				format("director_SpitterLimit = %d", settings.director_SpitterLimit),
				format("director_cm_SpecialRespawnInterval = %d", settings.director_cm_SpecialRespawnInterval),
				format("director_SpecialInitialSpawnDelayMin = %d", settings.director_SpecialInitialSpawnDelayMin),
				format("director_SpecialInitialSpawnDelayMax = %d", settings.director_SpecialInitialSpawnDelayMax),
				format("director_cm_AggressiveSpecials = %d", settings.director_cm_AggressiveSpecials),
				format("director_SpecialInfectedAssault = %d", settings.director_SpecialInfectedAssault),
				format("director_RelaxMaxFlowTravel = %d", settings.director_RelaxMaxFlowTravel),
				format("director_RelaxMinInterval = %d", settings.director_RelaxMinInterval),
				format("director_RelaxMaxInterval = %d", settings.director_RelaxMaxInterval),
				" "
				format("finale_director_TotalSI = %d", settings.finale_director_TotalSI),
				format("finale_director_cm_MaxSpecials = %d", settings.finale_director_cm_MaxSpecials),
				format("finale_director_DominatorLimit = %d", settings.finale_director_DominatorLimit),
				format("finale_director_BoomerLimit = %d", settings.finale_director_BoomerLimit),
				format("finale_director_ChargerLimit = %d", settings.finale_director_ChargerLimit),
				format("finale_director_HunterLimit = %d", settings.finale_director_HunterLimit),
				format("finale_director_JockeyLimit = %d", settings.finale_director_JockeyLimit),
				format("finale_director_SmokerLimit = %d", settings.finale_director_SmokerLimit),
				format("finale_director_SpitterLimit = %d", settings.finale_director_SpitterLimit),
				format("finale_director_cm_SpecialRespawnInterval = %d", settings.finale_director_cm_SpecialRespawnInterval),
				format("finale_director_SpecialInitialSpawnDelayMin = %d", settings.finale_director_SpecialInitialSpawnDelayMin),
				format("finale_director_SpecialInitialSpawnDelayMax = %d", settings.finale_director_SpecialInitialSpawnDelayMax),
				format("finale_director_cm_AggressiveSpecials = %d", settings.finale_director_cm_AggressiveSpecials),
				format("finale_director_SpecialInfectedAssault = %d", settings.finale_director_SpecialInfectedAssault),
				format("finale_director_RelaxMaxFlowTravel = %d", settings.finale_director_RelaxMaxFlowTravel),
				format("finale_director_RelaxMinInterval = %d", settings.finale_director_RelaxMinInterval),
				format("finale_director_RelaxMaxInterval = %d", settings.finale_director_RelaxMaxInterval)
			]
			
			foreach (n in list)
				PrintLib.PrintToChatEx(0.2, player, n);
		}
		
		LookUp = function (player, name)
		{
			local SISpawner = ::SISpawner;
			
			foreach (n, val in SISpawner.Settings)
			{
				if (name.tolower() == n.tolower())
				{
					PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.LookUp, n, val.tostring());
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.NotFound, name);
		}
		
		Modify = function (player, name, value, qs = false)
		{
			local SISpawner = ::SISpawner;
			
			local val_str = value;
			local do_name = name;
			name = name.tolower();
			
			foreach (n, val in SISpawner.Settings)
			{
				if (name == n.tolower())
				{
					if (value == "true")
					{
						value = 1;
						val_str = "1";
					}
					else if (value == "false")
					{
						value = 0;
						val_str = "0";
					}
					else
						value = value.tointeger();
					
					SISpawner.Settings[n] = value;
					
					if(name.find("finale_") != null)
					{
						do_name = do_name.slice(do_name.find("_", do_name.find("_")+1)+1, do_name.len()).tolower();
						
						foreach(a, b in SISpawner.FinaleDO)
						{
							if(a.tolower() == do_name)
							{
								SISpawner.FinaleDO[a] = value;
								
								if(Director.IsFinale())
									SISpawner.DO[a] = value;
								
								break;
							}
						}
					}
					else if(name.find("director_") != null)
					{
						do_name = do_name.slice(do_name.find("_")+1, do_name.len()).tolower();
						foreach(a, b in SISpawner.DO)
						{
							if(a.tolower() == do_name)
							{
								SISpawner.DO[a] = value;
								break;
							}
						}
					}
					
					if (SISpawner.Settings.Enable)
					{
						SISpawner.ReplaceDirector();
						SISpawner.UpdateCurrent();
						
						if ("CloneEvents" in SISpawner)
						{
							::SISpawnerEvents <- ::SISpawner.CloneEvents;
							delete ::SISpawner.CloneEvents;
							__CollectEventCallbacks(::SISpawnerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
						}
						
						if (Director.HasAnySurvivorLeftSafeArea())
						{
							if((SISpawner.Settings.director_LimitMode == 1 || SISpawner.Settings.director_LimitMode == 2) && SISpawner.DO.cm_MaxSpecials > 0)
							{
								SISpawner.DirChangeLimit();
								local time = SISpawner.DO.cm_SpecialRespawnInterval+1.0;
								if(time < 2.0)
									time = 2.0;
								TimerLib.AddTimerByName("SISpawner_DirChangeLimit", time, SISpawner.DirChangeLimit.bindenv(SISpawner), null, TIMER_REPEAT);
							}
							else
							{
								TimerLib.KillTimer("SISpawner_DirChangeLimit");
							}
							
							if((SISpawner.Settings.director_RelaxMode > 0 || SISpawner.Settings.director_LimitMode == 3 || SISpawner.Current.director_TotalSI >= 0) && SISpawner.DO.cm_MaxSpecials > 0)
							{
								TimerLib.AddTimerByName("SISpawner_DirThink", 1.0, SISpawner.DirThink.bindenv(SISpawner), null, TIMER_REPEAT);
							}
							else
							{
								TimerLib.KillTimer("SISpawner_DirThink");
							}
							
							if(SISpawner.Current.timer_MaxSI > 0)
							{
								SISpawner.CountDown = SISpawner.Current.timer_Interval;
								if(SISpawner.CountDown < 1)
									SISpawner.CountDown = 1;
								SISpawner.ForceRespawn = SISpawner.CountDown + 30;
								
								TimerLib.AddTimerByName("SISpawner_SpawnCountDown", 1.0, SISpawner.SpawnCountDown.bindenv(SISpawner), null, TIMER_REPEAT);
								
								if (SISpawner.Settings.timer_FinaleSpawnBlock && HelperLib.IsFinalMap())
									TimerLib.AddTimerByName("SISpawner_FinaleBlock", 1.0, SISpawner.FinaleBlock.bindenv(SISpawner), null, TIMER_REPEAT);
							}
							else
							{
								TimerLib.KillTimer("SISpawner_SpawnCountDown");
								TimerLib.KillTimer("SISpawner_FinaleBlock");
							}
							
							if(SISpawner.Current.distance_MaxSI > 0)
								TimerLib.AddTimerByName("SISpawner_DistanceCheck", 1.0, SISpawner.DistanceCheck.bindenv(SISpawner), null, TIMER_REPEAT);
							else
							{
								TimerLib.KillTimer("SISpawner_InitDistance");
								TimerLib.KillTimer("SISpawner_DistanceCheck");
							}
						}
					}
					else
					{
						if (!("CloneEvents" in SISpawner))
						{
							SISpawner.RestoreDirector();
							::SISpawner.CloneEvents <- clone(::SISpawnerEvents);
							delete ::SISpawnerEvents;
						}
						
						TimerLib.KillTimer("SISpawner_DirChangeLimit");
						TimerLib.KillTimer("SISpawner_DirThink");
							
						TimerLib.KillTimer("SISpawner_SpawnCountDown");
						TimerLib.KillTimer("SISpawner_FinaleBlock");
						
						TimerLib.KillTimer("SISpawner_InitDistance");
						TimerLib.KillTimer("SISpawner_DistanceCheck");
					}
					
					if(!qs)
						PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.Modify, n, val_str);
					
					SISpawner.HaveModified <- true;
					return;
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.NotFound, name);
		}
		
		Quick = function(player, name)
		{
			local Table = HelperLib.LoadTable("SI Spawner/Quick");
			local def = 
			{
				Enable = 1
				KickWhenDead = 0
				
				director_LimitMode = 0
				director_WithTank = 0
				director_TankLower = 0
				director_RelaxMode = 0
				
				timer_FinaleSpawnBlock = 1
				timer_LimitMode = 2
				timer_WithTank = 0
				timer_ReCountDown = 0
				timer_IncapBonus = 0
				timer_KillBonus = 0
				timer_TankLower = 0
				
				distance_LimitMode = 2
				distance_ReCountDown = 0
				distance_TankLower = 0
				distance_TargetMode = 0
				distance_SpanSpawn = 0
				distance_SpanSpawnInterval = 15
				
				timer_ManualSearch = 0
				timer_SearchRangeMin = 2000
				timer_SearchRangeMax = 3000
				timer_AllowVisible = 0
				
				distance_ManualSearch = 0
				distance_SearchRangeMin = 2000
				distance_SearchRangeMax = 3000
				distance_AllowVisible = 0
				
				timer_TotalSI = -1
				timer_MaxSI = 8
				timer_BoomerLimit = 5
				timer_ChargerLimit = 5
				timer_HunterLimit = 5
				timer_JockeyLimit = 5
				timer_SmokerLimit = 5
				timer_SpitterLimit = 5
				timer_Interval = 15
				timer_InitialMin = 30
				timer_InitialMax = 30
				
				finale_timer_TotalSI = -1
				finale_timer_MaxSI = -1
				finale_timer_BoomerLimit = -1
				finale_timer_ChargerLimit = -1
				finale_timer_HunterLimit = -1
				finale_timer_JockeyLimit = -1
				finale_timer_SmokerLimit = -1
				finale_timer_SpitterLimit = -1
				finale_timer_Interval = -1
				
				distance_TotalSI = -1
				distance_MaxSI = 0
				distance_BoomerLimit = 5
				distance_ChargerLimit = 5
				distance_HunterLimit = 5
				distance_JockeyLimit = 5
				distance_SmokerLimit = 5
				distance_SpitterLimit = 5
				distance_Distance = 1000
				distance_InitialMin = 0
				distance_InitialMax = 0
				
				finale_distance_TotalSI = -1
				finale_distance_MaxSI = -1
				finale_distance_BoomerLimit = -1
				finale_distance_ChargerLimit = -1
				finale_distance_HunterLimit = -1
				finale_distance_JockeyLimit = -1
				finale_distance_SmokerLimit = -1
				finale_distance_SpitterLimit = -1
				finale_distance_Distance = -1
				
				director_TotalSI = -1
				director_cm_MaxSpecials = 8
				director_DominatorLimit = 4
				director_BoomerLimit = 0
				director_ChargerLimit = 0
				director_HunterLimit = 0
				director_JockeyLimit = 0
				director_SmokerLimit = 0
				director_SpitterLimit = 0
				director_cm_SpecialRespawnInterval = 15
				director_SpecialInitialSpawnDelayMin = 30
				director_SpecialInitialSpawnDelayMax = 30
				director_cm_AggressiveSpecials = 1
				director_SpecialInfectedAssault = -1
				director_RelaxMaxFlowTravel = -1
				director_RelaxMinInterval = -1
				director_RelaxMaxInterval = -1
				
				finale_director_TotalSI = -1
				finale_director_cm_MaxSpecials = -1
				finale_director_DominatorLimit = -1
				finale_director_BoomerLimit = -1
				finale_director_ChargerLimit = -1
				finale_director_HunterLimit = -1
				finale_director_JockeyLimit = -1
				finale_director_SmokerLimit = -1
				finale_director_SpitterLimit = -1
				finale_director_cm_SpecialRespawnInterval = -1
				finale_director_SpecialInitialSpawnDelayMin = -1
				finale_director_SpecialInitialSpawnDelayMax = -1
				finale_director_cm_AggressiveSpecials = -1
				finale_director_SpecialInfectedAssault = -1
				finale_director_RelaxMaxFlowTravel = -1
				finale_director_RelaxMinInterval = -1
				finale_director_RelaxMaxInterval = -1
			}
			
			foreach(idx, tbl in Table.QuickSettings)
			{
				if(tbl.name.tolower() == name)
				{
					foreach(s, v in tbl.settings)
					{
						if(s in def)
						{
							def[s] = v;
						}
						else
						{
							if(s.find("Dir") != null)
								s = s.slice(0, s.find("Dir")) + "director_" + s.slice(s.find("Dir")+3, s.len());
							if(s.find("Dis") != null && s.find("Distance") == null)
								s = s.slice(0, s.find("Dis")) + "distance_" + s.slice(s.find("Dis")+3, s.len());
							if(s.find("Tim") != null)
								s = s.slice(0, s.find("Tim")) + "timer_" + s.slice(s.find("Tim")+3, s.len());
							
							if(s in def)
							{
								def[s] = v;
							}
						}
					}
					break;
				}
			}
			
			SISpawner.Settings = def;
			
			name = "";
			
			foreach(n, v in SISpawner.DO)
			{
				name = "director_" + n;
				if(name in SISpawner.Settings)
				{
					SISpawner.DO[n] = SISpawner.Settings[name];
				}
			}
			
			local isfinale = Director.IsFinale();
			
			foreach(n, v in SISpawner.FinaleDO)
			{
				name = "finale_director_" + n;
				if(name in SISpawner.Settings)
				{
					SISpawner.FinaleDO[n] = SISpawner.Settings[name];
					
					if(isfinale)
						SISpawner.DO[n] = SISpawner.FinaleDO[n];
				}
			}
			
			SISpawner.Command.Modify(player, "Enable", 1, true);
			
			PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.Quick);
		}
	}
}

::SISpawnerGeneralEvents <-
{
    OnGameEvent_round_start_post_nav = function (params)
    {
		SISpawnerCache.FinaleType <- HelperLib.GetFinaleType();
		
		SISpawner.LoadSettings();
		SISpawner.LoadAdmins();
		SISpawner.LoadPhrases();
		SISpawner.LoadQuickNames();
		
		SISpawner.UpdateCurrent();
		
		if ("Enable" in SISpawnerCache)
		{
			delete SISpawnerCache.Enable;
			
			if (SISpawner.Settings.Enable)
			{
				SISpawner.ReplaceDirector();
			}
			else
			{
				::SISpawner.CloneEvents <- clone(::SISpawnerEvents);
				delete ::SISpawnerEvents;
				SISpawner.RestoreDirector();
			}
		}
		else
		{
			if (SISpawner.Settings.Enable)
			{
				SISpawner.ReplaceDirector();
			}
			else
			{
				::SISpawner.CloneEvents <- clone(::SISpawnerEvents);
				delete ::SISpawnerEvents;
			}
		}
		
		
		SISpawnerGeneralEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_round_end = function (params)
	{
		TimerLib.KillTimer("SISpawner_DirChangeLimit");
		TimerLib.KillTimer("SISpawner_DirThink");
		
		TimerLib.KillTimer("SISpawner_SpawnCountDown");
		TimerLib.KillTimer("SISpawner_FinaleBlock");
		
		TimerLib.KillTimer("SISpawner_InitDistance");
		TimerLib.KillTimer("SISpawner_DistanceCheck");
		
		if("HaveModified" in ::SISpawner)
		{
			delete ::SISpawner.HaveModified;
			::SISpawner.SaveSettings();
		}
	}
	OnGameEvent_map_transition = function (params)
	{
		this.OnGameEvent_round_end({});
	}
	OnGameEvent_mission_lost = function (params)
	{
		this.OnGameEvent_round_end({});
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		this.OnGameEvent_round_end({});
	}
}

::SISpawnerEvents <-
{	
	OnGameEvent_player_left_safe_area = function (params)
    {
		if(!this.Settings.Enable)
		{
			this.CloneEvents <- clone(::SISpawnerEvents);
			delete ::SISpawnerEvents;
			return;
		}
		
		this.ReplaceDirector();
		this.UpdateCurrent();
		
		if((this.Settings.director_LimitMode == 1 || this.Settings.director_LimitMode == 2) && this.DO.cm_MaxSpecials > 0)
		{
			this.DirChangeLimit();
			local time = this.DO.cm_SpecialRespawnInterval+1.0;
			if(time < 2.0)
				time = 2.0;
			TimerLib.AddTimerByName("SISpawner_DirChangeLimit", time, this.DirChangeLimit.bindenv(this), null, TIMER_REPEAT);
		}
		
		if((this.Settings.director_RelaxMode > 0 || this.Settings.director_LimitMode == 3 || SISpawner.Current.director_TotalSI >= 0) && this.DO.cm_MaxSpecials > 0)
		{
			TimerLib.AddTimerByName("SISpawner_DirThink", 1.0, this.DirThink.bindenv(this), null, TIMER_REPEAT);
		}
		
		if(this.Current.timer_MaxSI > 0)
		{
			this.CountDown = RandomInt(this.Settings.timer_InitialMin, this.Settings.timer_InitialMax);
			if(this.CountDown < 1)
				this.CountDown = 1;
			this.ForceRespawn = this.CountDown + 30;
		
			TimerLib.AddTimerByName("SISpawner_SpawnCountDown", 1.0, this.SpawnCountDown.bindenv(this), null, TIMER_REPEAT);
			
			if (this.Settings.timer_FinaleSpawnBlock && HelperLib.IsFinalMap())
				TimerLib.AddTimerByName("SISpawner_FinaleBlock", 1.0, this.FinaleBlock.bindenv(this), null, TIMER_REPEAT);
		}
		
		if(this.Current.distance_MaxSI > 0)
		{
			this.InitSpawnDist = GetAverageSurvivorFlowDistance() + RandomInt(this.Settings.distance_InitialMin, this.Settings.distance_InitialMax);
			
			TimerLib.AddTimerByName("SISpawner_InitDistance", 1.0, function()
			{
				local curdist = -1.0;
				
				if(this.Settings.distance_TargetMode == 0)
				{
					curdist = GetAverageSurvivorFlowDistance();
				}
				else if(this.Settings.distance_TargetMode == 1)
				{
					local surv = Director.GetHighestFlowSurvivor();
					if(surv)
					{
						curdist = GetCurrentFlowDistanceForPlayer(surv);
					}
				}
				else if(this.Settings.distance_TargetMode == 2)
				{
					local surv = Director.GetLowestFlowSurvivor();
					if(surv)
					{
						curdist = GetCurrentFlowDistanceForPlayer(surv);
					}
				}
				
				if (curdist <= this.InitSpawnDist)
					return true;
				
				this.LastSpawnDist = curdist;
				TimerLib.AddTimerByName("SISpawner_DistanceCheck", 1.0, this.DistanceCheck.bindenv(this), null, TIMER_REPEAT);
				
				return false;
			}.bindenv(this), null, TIMER_REPEAT);
		}
		
		if("HaveModified" in this)
		{
			delete this.HaveModified;
			this.SaveSettings();
		}
    }.bindenv(::SISpawner)
	
	OnGameEvent_player_death = function (params)
    {
		if (!("userid" in params))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (Player.IsSurvivor())
			return;
		
		if(!this.SIPool && this.Settings.KickWhenDead)
		{
			if(IsPlayerABot(Player))
				DoEntFire("!self", "Kill", "", 1.0, null, Player);
		}
		
		if(this.Current.director_TotalSI >= 0 && this.DO.cm_MaxSpecials >= 0)
		{
			local cm_MaxSpecials = "cm_MaxSpecials" in SessionOptions ? SessionOptions.cm_MaxSpecials : this.DO.director_cm_MaxSpecials;
			cm_MaxSpecials--;
			
			local min;
			if(this.Current.director_TotalSI < this.Settings.director_cm_MaxSpecials)
				min = this.Current.director_TotalSI;
			else
				min = this.Settings.director_cm_MaxSpecials;
			
			if(cm_MaxSpecials < min)
				cm_MaxSpecials = min;
			
			SessionOptions.cm_MaxSpecials <- cm_MaxSpecials;
		}
		
		if(this.Current.timer_MaxSI > 0)
		{
			if(this.Settings.timer_KillBonus)
			{
				if (this.CountDown > 0)
				{
					this.CountDown += this.Settings.timer_KillBonus;
					
					if(this.CountDown < 1)
						this.CountDown = 1;
				}
			}
			
			if (this.Settings.timer_ReCountDown == 1)
			{
				if (this.CountDown < 0)
				{
					this.CountDown = this.Current.timer_Interval;
					
					if(this.CountDown < 1)
						this.CountDown = 1;
				}
			}
			else if (this.Settings.timer_ReCountDown == 2)
			{
				if (this.CountDown < 0)
				{
					foreach (SI in ::HelperLib.GetInfectedPlayers())
					{
						if (SI.GetZombieType() == 8)
							continue;
							
						if (::HelperLib.IsPlayerAlive(SI))
							return;
					}
					
					this.CountDown = this.Current.timer_Interval;
					
					if(this.CountDown < 1)
						this.CountDown = 1;
				}
			}
		}
    }.bindenv(::SISpawner)
	
	OnGameEvent_player_hurt = function (params)
    {
		if(this.Current.timer_MaxSI > 0)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if (Player.IsSurvivor() && "attacker" in params && GetPlayerFromUserID(params.attacker))
				return;
			if (Player.GetZombieType() == 8)
				return;
			
			if (this.ForceRespawn < (this.Current.timer_Interval + 30))
				this.ForceRespawn += 5;
		}
	}.bindenv(::SISpawner)
	
	OnGameEvent_player_incapacitated = function (params)
    {
		if(this.Current.timer_MaxSI > 0 && this.Settings.timer_IncapBonus > 0)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if (!Player)
				return;
			if (Player.GetZombieType() == 8)
				return;
			
			if(this.CountDown > 0)
			{
				this.CountDown += this.Settings.timer_IncapBonus;
				
				if(this.CountDown < 1)
					this.CountDown = 1;
			}
			
			if (this.ForceRespawn < (this.Settings.timer_IncapBonus + 30))
				this.ForceRespawn += this.Settings.timer_IncapBonus;
		}
	}.bindenv(::SISpawner)
	
	OnGameEvent_tank_spawn = function (params)
    {
		if(this.Settings.director_TankLower > 0)
		{
			this.IsLowering = this.IsLowering | 1;
			
			if(Director.IsFinale())
			{
				if(this.Settings.finale_director_cm_MaxSpecials > 0)
				{
					this.DO.cm_MaxSpecials = this.Settings.finale_director_cm_MaxSpecials - this.Settings.director_TankLower;
					if(this.DO.cm_MaxSpecials < 0)
						this.DO.cm_MaxSpecials = 0;
					
					SessionOptions.cm_MaxSpecials <- this.DO.cm_MaxSpecials;
				}
				else if(this.Settings.director_cm_MaxSpecials > 0)
				{
					this.DO.cm_MaxSpecials = this.Settings.director_cm_MaxSpecials - this.Settings.director_TankLower;
					if(this.DO.cm_MaxSpecials < 0)
						this.DO.cm_MaxSpecials = 0;
					
					SessionOptions.cm_MaxSpecials <- this.DO.cm_MaxSpecials;
				}
			}
			else
			{
				if(this.Settings.director_cm_MaxSpecials > 0)
				{
					this.DO.cm_MaxSpecials = this.Settings.director_cm_MaxSpecials - this.Settings.director_TankLower;
					if(this.DO.cm_MaxSpecials < 0)
						this.DO.cm_MaxSpecials = 0;
					
					SessionOptions.cm_MaxSpecials <- this.DO.cm_MaxSpecials;
				}
			}
		}
		
		if(this.Current.timer_MaxSI > 0)
		{
			if(this.Settings.timer_TankLower > 0)
			{
				this.IsLowering = this.IsLowering | 2;
				
				if(Director.IsFinale())
				{
					this.Current.timer_MaxSI = this.Settings.finale_timer_MaxSI < 0 ? this.Settings.timer_MaxSI : this.Settings.finale_timer_MaxSI;
					
					this.Current.timer_MaxSI -= this.Settings.timer_TankLower;
					if(this.Current.timer_MaxSI <= 0)
						this.Current.timer_MaxSI = 0;
					
					this.Current.timer_TotalSI = this.Settings.finale_timer_TotalSI < 0 ? this.Settings.timer_TotalSI : this.Settings.finale_timer_TotalSI;
					if (this.Current.timer_TotalSI < 0)
						this.Current.timer_TotalSI = this.Current.timer_MaxSI;
				}
				else
				{
					this.Current.timer_MaxSI = this.Settings.timer_MaxSI - this.Settings.timer_TankLower;
					if(this.Current.timer_MaxSI <= 0)
						this.Current.timer_MaxSI = 0;
					
					this.Current.timer_TotalSI = this.Settings.timer_TotalSI < 0 ? this.Current.timer_MaxSI : this.Settings.timer_TotalSI;
				}
			}
			
			if(this.Settings.timer_WithTank == 1)
			{
				this.TankBlockSpawn = true;
				
				SessionOptions.cm_MaxSpecials <- this.DO.cm_MaxSpecials > 0 ? this.DO.cm_MaxSpecials + this.Current.timer_MaxSI : this.Current.timer_MaxSI;
				SessionOptions.BoomerLimit <- this.Current.timer_BoomerLimit > 5 ? 5 : this.Current.timer_BoomerLimit;
				SessionOptions.ChargerLimit <- this.Current.timer_ChargerLimit > 5 ? 5 : this.Current.timer_ChargerLimit;
				SessionOptions.HunterLimit <- this.Current.timer_HunterLimit > 5 ? 5 : this.Current.timer_HunterLimit;
				SessionOptions.JockeyLimit <- this.Current.timer_JockeyLimit > 5 ? 5 : this.Current.timer_JockeyLimit;
				SessionOptions.SmokerLimit <- this.Current.timer_SmokerLimit > 5 ? 5 : this.Current.timer_SmokerLimit;
				SessionOptions.SpitterLimit <- this.Current.timer_SpitterLimit > 5 ? 5 : this.Current.timer_SpitterLimit;
			}
			else if(this.Settings.timer_WithTank == 2)
			{
				this.TankBlockSpawn = true;
			}
		}
		
		if(this.Settings.director_WithTank == 1)
		{
			SessionOptions.ShouldAllowSpecialsWithTank <- true;
		}
		else if (this.Settings.director_WithTank == 2)
		{
			this.BlockChangeLimit = true;
			
			SessionOptions.BoomerLimit <- 0;
			SessionOptions.ChargerLimit <- 0;
			SessionOptions.HunterLimit <- 0;
			SessionOptions.JockeyLimit <- 0;
			SessionOptions.SmokerLimit <- 0;
			SessionOptions.SpitterLimit <- 0;
		}
		
		if(this.Current.distance_MaxSI > 0)
		{
			if(this.Settings.distance_TankLower > 0)
			{
				this.IsLowering = this.IsLowering | 4;
				
				if(Director.IsFinale())
				{
					this.Current.distance_MaxSI = this.Settings.finale_distance_MaxSI < 0 ? this.Settings.distance_MaxSI : this.Settings.finale_distance_MaxSI;
					
					this.Current.distance_MaxSI -= this.Settings.distance_TankLower;
					if(this.Current.distance_MaxSI <= 0)
						this.Current.distance_MaxSI = 0;
					
					this.Current.distance_TotalSI = this.Settings.finale_distance_TotalSI < 0 ? this.Settings.distance_TotalSI : this.Settings.finale_distance_TotalSI;
					if (this.Current.distance_TotalSI < 0)
						this.Current.distance_TotalSI = this.Current.distance_MaxSI;
				}
				else
				{
					this.Current.distance_MaxSI = this.Settings.distance_MaxSI - this.Settings.distance_TankLower;
					if(this.Current.distance_MaxSI <= 0)
						this.Current.distance_MaxSI = 0;
					
					this.Current.distance_TotalSI = this.Settings.distance_TotalSI < 0 ? this.Current.distance_MaxSI : this.Settings.distance_TotalSI;
				}
			}
		}
	}.bindenv(::SISpawner)
	
	OnGameEvent_tank_killed = function (params)
    {
		if (this.Settings.director_WithTank > 0 || this.IsLowering ||
		(this.Current.timer_MaxSI > 0 && this.Settings.timer_WithTank > 0))
		{
			local userid = params.userid;
			
			foreach (tank in ::HelperLib.GetTanks())
			{
				if (tank.GetPlayerUserId() == userid)
					continue;

				if (!(tank.IsDead() || tank.IsDying()))
					return;
			}
			
			if(this.IsLowering)
			{
				local isfinale = Director.IsFinale();
				
				if(this.IsLowering & 1)
				{
					if(isfinale)
					{
						if(this.Settings.finale_director_cm_MaxSpecials > 0)
						{
							this.DO.cm_MaxSpecials = this.Settings.finale_director_cm_MaxSpecials;
							SessionOptions.cm_MaxSpecials <- this.DO.cm_MaxSpecials;
						}
						else if(this.Settings.director_cm_MaxSpecials > 0)
						{
							this.DO.cm_MaxSpecials = this.Settings.director_cm_MaxSpecials;
							SessionOptions.cm_MaxSpecials <- this.DO.cm_MaxSpecials;
						}
						else if("cm_MaxSpecials" in SessionOptions)
							delete SessionOptions.cm_MaxSpecials;
					}
					else
					{
						if(this.Settings.director_cm_MaxSpecials > 0)
						{
							this.DO.cm_MaxSpecials = this.Settings.director_cm_MaxSpecials;
							SessionOptions.cm_MaxSpecials <- this.DO.cm_MaxSpecials;
						}
						else if("cm_MaxSpecials" in SessionOptions)
							delete SessionOptions.cm_MaxSpecials;
					}
				}
				if(this.IsLowering & 2)
				{
					if(isfinale)
					{
						this.Current.timer_MaxSI = this.Settings.finale_timer_MaxSI < 0 ? this.Settings.timer_MaxSI : this.Settings.finale_timer_MaxSI;
						this.Current.timer_TotalSI = this.Settings.finale_timer_TotalSI < 0 ? this.Settings.timer_TotalSI : this.Settings.finale_timer_TotalSI;
						if (this.Current.timer_TotalSI < 0)
							this.Current.timer_TotalSI = this.Current.timer_MaxSI;
					}
					else
					{
						this.Current.timer_MaxSI = this.Settings.timer_MaxSI;
						this.Current.timer_TotalSI = this.Settings.timer_TotalSI < 0 ? this.Current.timer_MaxSI : this.Settings.timer_TotalSI;
					}
				}
				if(this.IsLowering & 4)
				{
					if(isfinale)
					{
						this.Current.distance_MaxSI = this.Settings.finale_distance_MaxSI < 0 ? this.Settings.distance_MaxSI : this.Settings.finale_distance_MaxSI;
						this.Current.distance_TotalSI = this.Settings.finale_distance_TotalSI < 0 ? this.Settings.distance_TotalSI : this.Settings.finale_distance_TotalSI;
						if (this.Current.distance_TotalSI < 0)
							this.Current.distance_TotalSI = this.Current.distance_MaxSI;
					}
					else
					{
						this.Current.distance_MaxSI = this.Settings.distance_MaxSI;
						this.Current.distance_TotalSI = this.Settings.distance_TotalSI < 0 ? this.Current.distance_MaxSI : this.Settings.distance_TotalSI;
					}
				}
				
				this.IsLowering = 0;
			}
			
			if (this.Current.timer_MaxSI > 0)
			{
				if (this.Settings.timer_WithTank == 1)
				{
					if(this.DO.cm_MaxSpecials < 0)
					{
						if("cm_MaxSpecials" in SessionOptions)
							delete SessionOptions.cm_MaxSpecials;
					}
					
					this.ReplaceDirector();
					this.TankBlockSpawn = false;
				}
				else if (this.Settings.timer_WithTank == 2)
				{
					this.TankBlockSpawn = false;
				}
			}

			if (this.Settings.director_WithTank == 1)
			{
				if ("ShouldAllowSpecialsWithTank" in SessionOptions)
					delete SessionOptions.ShouldAllowSpecialsWithTank;
			}
			else if (this.Settings.director_WithTank == 2)
			{
				this.BlockChangeLimit = false;
				
				this.ReplaceDirector();
			}
		}
	}.bindenv(::SISpawner)
}

__CollectEventCallbacks(::SISpawnerGeneralEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
__CollectEventCallbacks(::SISpawnerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnChatTriggers::Player::SISpawner_CMD (Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "si")
	{
		if (!HelperLib.IsIDInList(Player, SISpawner.AdminList))
			length = 1;
			
		switch (length)
		{
			case 1:
			{
				SISpawner.Command.SI(Player);
				break;
			}
			case 2:
			{
				local arg1 = args[1].tolower();
				
				if (arg1 == "list")
					SISpawner.Command.List(Player);
				else if(SISpawner.QuickNames.find(arg1) != null)
					SISpawner.Command.Quick(Player, arg1);
				else
					SISpawner.Command.LookUp(Player, args[1]);
				break;
			}
			default:
			{
				SISpawner.Command.Modify(Player, args[1], args[2]);
				break;
			}
		}
	}
}

function EventLib::OnConsoleCommand::Player::SISpawner_CMD (Player, PlayerID, args, length, arg)
{
	EventLib.OnChatTriggers.Player.SISpawner_CMD(Player, PlayerID, args, length, arg);
}

::EventLib.OnFinaleStart.Scanner.SISpawner <- function()
{
	if(!this.Settings.Enable)
		return;
	
	foreach(n, v in this.FinaleDO)
	{
		if(v >= 0)
			this.DO[n] = v;
	}
	
	this.ReplaceDirector();
	this.UpdateCurrent();
	
	if((this.Settings.director_LimitMode == 1 || this.Settings.director_LimitMode == 2) && this.DO.cm_MaxSpecials > 0)
	{
		this.DirChangeLimit();
		local time = this.DO.cm_SpecialRespawnInterval+1.0;
		if(time < 2.0)
			time = 2.0;
		TimerLib.AddTimerByName("SISpawner_DirChangeLimit", time, this.DirChangeLimit.bindenv(this), null, TIMER_REPEAT);
	}
	else
	{
		TimerLib.KillTimer("SISpawner_DirChangeLimit");
	}
	
	if((this.Settings.director_RelaxMode > 0 || this.Settings.director_LimitMode == 3 || this.Current.director_TotalSI >= 0) && this.DO.cm_MaxSpecials > 0)
	{
		TimerLib.AddTimerByName("SISpawner_DirThink", 1.0, this.DirThink.bindenv(this), null, TIMER_REPEAT);
	}
	else
	{
		TimerLib.KillTimer("SISpawner_DirThink");
	}
	
	if(this.Current.timer_MaxSI > 0)
	{
		this.CountDown = 5;
		this.ForceRespawn = 35;
		this.BlockSpawn = false;
	
		TimerLib.AddTimerByName("SISpawner_SpawnCountDown", 1.0, this.SpawnCountDown.bindenv(this), null, TIMER_REPEAT);
	}
	else
		TimerLib.KillTimer("SISpawner_SpawnCountDown");
	
	if(this.Current.distance_MaxSI > 0)
		TimerLib.AddTimerByName("SISpawner_DistanceCheck", 1.0, this.DistanceCheck.bindenv(this), null, TIMER_REPEAT);
	else
	{
		TimerLib.KillTimer("SISpawner_InitDistance");
		TimerLib.KillTimer("SISpawner_DistanceCheck");
	}
}.bindenv(::SISpawner)