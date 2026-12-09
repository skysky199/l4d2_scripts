/*
	SI Spawner - Timer Only by skysky199 (STEAM_1:0:56199937)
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
	Selection = 2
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
		NoDirector = 1 //valid in this script only
		
		timer_LimitMode = 2 // 0 = average, 1 = same, 2 = random
		timer_WithTank = 0 // 0 = none, 1 = director, 2 = stop
		timer_ReCountDown = 0 // 0 = after finishing, 1 = 1 SI got killed, 2 = all SI got killed.
		timer_IncapBonus = 0
		timer_KillBonus = 0
		timer_FinaleSpawnBlock = 1
		timer_TankLower = 0
		
		timer_ManualSearch = 0
		timer_SearchRangeMin = 2000
		timer_SearchRangeMax = 3000
		timer_AllowVisible = 0 //0 = not allow, 1 = allow, 2 = force spawning in visible pos
		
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
		
		director_cm_AggressiveSpecials = 1
		director_SpecialInfectedAssault = -1
		
		finale_timer_TotalSI = -1
		finale_timer_MaxSI = -1
		finale_timer_BoomerLimit = -1
		finale_timer_ChargerLimit = -1
		finale_timer_HunterLimit = -1
		finale_timer_JockeyLimit = -1
		finale_timer_SmokerLimit = -1
		finale_timer_SpitterLimit = -1
		finale_timer_Interval = -1
		
		finale_director_cm_AggressiveSpecials = -1
		finale_director_SpecialInfectedAssault = -1
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("SI Spawner/Settings", SISpawner.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"Enable = 1"
				"KickWhenDead = 0"
				"NoDirector = 1"
				""
				"timer_LimitMode = 2"
				"timer_WithTank = 0"
				"timer_ReCountDown = 0"
				"timer_IncapBonus = 0"
				"timer_KillBonus = 0"
				"timer_FinaleSpawnBlock = 1"
				"timer_TankLower = 0"
				""
				"timer_ManualSearch = 0"
				"timer_SearchRangeMin = 2000"
				"timer_SearchRangeMax = 3000"
				"timer_AllowVisible = 0"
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
				"director_cm_AggressiveSpecials = 1"
				"director_SpecialInfectedAssault = -1"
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
				
				"finale_director_cm_AggressiveSpecials = -1"
				"finale_director_SpecialInfectedAssault = -1"
			]
			
			HelperLib.SaveTable("SI Spawner/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					SISpawner.Settings[name] = value.tointeger();
				}
			}
		}
		
		if ("LimitMode" in SISpawner.Settings)
		{
			SISpawner.Settings.timer_LimitMode <- SISpawner.Settings.LimitMode;
			if ("WithTank" in SISpawner.Settings)
				SISpawner.Settings.timer_WithTank <- SISpawner.Settings.WithTank;
			if ("ReCountDown" in SISpawner.Settings)
				SISpawner.Settings.timer_ReCountDown <- SISpawner.Settings.ReCountDown;
			if ("IncapBonus" in SISpawner.Settings)
				SISpawner.Settings.timer_IncapBonus <- SISpawner.Settings.IncapBonus;
			if ("KillBonus" in SISpawner.Settings)
				SISpawner.Settings.timer_KillBonus <- SISpawner.Settings.KillBonus;
			if ("FinaleSpawnBlock" in SISpawner.Settings)
				SISpawner.Settings.timer_FinaleSpawnBlock <- SISpawner.Settings.FinaleSpawnBlock;
			if ("TankLower" in SISpawner.Settings)
				SISpawner.Settings.timer_TankLower <- SISpawner.Settings.TankLower;
			if ("ManualSearch" in SISpawner.Settings)
				SISpawner.Settings.timer_ManualSearch <- SISpawner.Settings.ManualSearch;
			if ("SearchRangeMin" in SISpawner.Settings)
				SISpawner.Settings.timer_SearchRangeMin <- SISpawner.Settings.SearchRangeMin;
			if ("SearchRangeMax" in SISpawner.Settings)
				SISpawner.Settings.timer_SearchRangeMax <- SISpawner.Settings.SearchRangeMax;
			if ("AllowVisible" in SISpawner.Settings)
				SISpawner.Settings.timer_AllowVisible <- SISpawner.Settings.AllowVisible;
			if ("TotalSI" in SISpawner.Settings)
				SISpawner.Settings.timer_TotalSI <- SISpawner.Settings.TotalSI;
			if ("MaxSI" in SISpawner.Settings)
				SISpawner.Settings.timer_MaxSI <- SISpawner.Settings.MaxSI;
			if ("BoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_BoomerLimit <- SISpawner.Settings.BoomerLimit;
			if ("ChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_ChargerLimit <- SISpawner.Settings.ChargerLimit;
			if ("HunterLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_HunterLimit <- SISpawner.Settings.HunterLimit;
			if ("JockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_JockeyLimit <- SISpawner.Settings.JockeyLimit;
			if ("SmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_SmokerLimit <- SISpawner.Settings.SmokerLimit;
			if ("SpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.timer_SpitterLimit <- SISpawner.Settings.SpitterLimit;
			if ("Interval" in SISpawner.Settings)
				SISpawner.Settings.timer_Interval <- SISpawner.Settings.Interval;
			if ("InitialMin" in SISpawner.Settings)
				SISpawner.Settings.timer_InitialMin <- SISpawner.Settings.InitialMin;
			if ("InitialMax" in SISpawner.Settings)
				SISpawner.Settings.timer_InitialMax <- SISpawner.Settings.InitialMax;
		}
		
		if ("finale_TotalSI" in SISpawner.Settings)
		{
			SISpawner.Settings.finale_timer_TotalSI <- SISpawner.Settings.finale_TotalSI;
			if ("finale_MaxSI" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_MaxSI <- SISpawner.Settings.finale_MaxSI;
			if ("finale_BoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_BoomerLimit <- SISpawner.Settings.finale_BoomerLimit;
			if ("finale_ChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_ChargerLimit <- SISpawner.Settings.finale_ChargerLimit;
			if ("finale_HunterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_HunterLimit <- SISpawner.Settings.finale_HunterLimit;
			if ("finale_JockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_JockeyLimit <- SISpawner.Settings.finale_JockeyLimit;
			if ("finale_SmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_SmokerLimit <- SISpawner.Settings.finale_SmokerLimit;
			if ("finale_SpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_SpitterLimit <- SISpawner.Settings.finale_SpitterLimit;
			if ("finale_Interval" in SISpawner.Settings)
				SISpawner.Settings.finale_timer_Interval <- SISpawner.Settings.finale_Interval;
			if ("finale_cm_AggressiveSpecials" in SISpawner.Settings)
				SISpawner.Settings.finale_director_cm_AggressiveSpecials <- SISpawner.Settings.finale_cm_AggressiveSpecials;
			if ("finale_SpecialInfectedAssault" in SISpawner.Settings)
				SISpawner.Settings.finale_director_SpecialInfectedAssault <- SISpawner.Settings.finale_SpecialInfectedAssault;
		}
		
		SISpawner.DO.cm_AggressiveSpecials = SISpawner.Settings.director_cm_AggressiveSpecials;
		SISpawner.DO.SpecialInfectedAssault = SISpawner.Settings.director_SpecialInfectedAssault;
		
		SISpawner.FinaleDO.cm_AggressiveSpecials = SISpawner.Settings.finale_director_cm_AggressiveSpecials;
		SISpawner.FinaleDO.SpecialInfectedAssault = SISpawner.Settings.finale_director_SpecialInfectedAssault;
		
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
		BoomerLimit = 0
		ChargerLimit = 0
		HunterLimit = 0
		JockeyLimit = 0
		SmokerLimit = 0
		SpitterLimit = 0
		cm_AggressiveSpecials = 1
		SpecialInfectedAssault = -1
	}
	FinaleDO = 
	{
		cm_AggressiveSpecials = -1
		SpecialInfectedAssault = -1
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
	}
	
	BlockSpawn = false
	TankBlockSpawn = false
	CountDown = -1
	ForceRespawn = -1
	SpawnRetry = 3
	Stack = []
	StackLen = 0
	SearchResult = []
	
	Cache = ::SISpawnerCache
	
	function UpdateCurrent()
	{
		local current = ::SISpawner.Current;
		local settings = ::SISpawner.Settings;
		
		if(Director.IsFinale())
		{
			current.timer_MaxSI			= settings.finale_timer_MaxSI < 0			? settings.timer_MaxSI			: settings.finale_timer_MaxSI;
			current.timer_BoomerLimit	= settings.finale_timer_BoomerLimit < 0		? settings.timer_BoomerLimit	: settings.finale_timer_BoomerLimit;
			current.timer_ChargerLimit	= settings.finale_timer_ChargerLimit < 0	? settings.timer_ChargerLimit	: settings.finale_timer_ChargerLimit;
			current.timer_HunterLimit	= settings.finale_timer_HunterLimit < 0		? settings.timer_HunterLimit	: settings.finale_timer_HunterLimit;
			current.timer_JockeyLimit	= settings.finale_timer_JockeyLimit < 0		? settings.timer_JockeyLimit	: settings.finale_timer_JockeyLimit;
			current.timer_SmokerLimit 	= settings.finale_timer_SmokerLimit < 0		? settings.timer_SmokerLimit	: settings.finale_timer_SmokerLimit;
			current.timer_SpitterLimit	= settings.finale_timer_SpitterLimit < 0	? settings.timer_SpitterLimit	: settings.finale_timer_SpitterLimit;
			current.timer_Interval		= settings.finale_timer_Interval < 0		? settings.timer_Interval		: settings.finale_timer_Interval;
			current.timer_TotalSI		= settings.finale_timer_TotalSI < 0			? settings.timer_TotalSI		: settings.finale_timer_TotalSI;
			if (current.timer_TotalSI < 0)
				current.timer_TotalSI = current.timer_MaxSI;
		}
		else
		{
			current.timer_MaxSI			= settings.timer_MaxSI;
			current.timer_TotalSI		= settings.timer_TotalSI < 0				? current.timer_MaxSI			: settings.timer_TotalSI;
			current.timer_BoomerLimit	= settings.timer_BoomerLimit;
			current.timer_ChargerLimit	= settings.timer_ChargerLimit;
			current.timer_HunterLimit	= settings.timer_HunterLimit;
			current.timer_JockeyLimit	= settings.timer_JockeyLimit;
			current.timer_SmokerLimit	= settings.timer_SmokerLimit;
			current.timer_SpitterLimit	= settings.timer_SpitterLimit;
			current.timer_Interval		= settings.timer_Interval;
		}
		
		::SISpawner.DO.cm_MaxSpecials = current.timer_TotalSI;
	}
	
	function ReplaceDirector()
	{
		this.Cache.Enable <- true;
		
		if(this.Settings.NoDirector)
		{
			foreach(name, value in this.DO)
			{
				if(value >= 0)
					SessionOptions[name] <- value;
			}
		}
		else
		{
			if(this.DO.cm_AggressiveSpecials >= 0)
				SessionOptions.cm_AggressiveSpecials <- this.DO.cm_AggressiveSpecials;
			if(this.DO.SpecialInfectedAssault >= 0)
				SessionOptions.SpecialInfectedAssault <- this.DO.SpecialInfectedAssault;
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
	
	SaveSettings = function()
	{
		local settings = ::SISpawner.Settings;
		
		local Array = 
		[
			format("Enable = %d", settings.Enable),
			format("KickWhenDead = %d", settings.KickWhenDead),
			format("NoDirector = %d", settings.NoDirector),
			""
			format("timer_LimitMode = %d", settings.timer_LimitMode),
			format("timer_WithTank = %d", settings.timer_WithTank),
			format("timer_ReCountDown = %d", settings.timer_ReCountDown),
			format("timer_IncapBonus = %d", settings.timer_IncapBonus),
			format("timer_KillBonus = %d", settings.timer_KillBonus),
			format("timer_FinaleSpawnBlock = %d", settings.timer_FinaleSpawnBlock),
			format("timer_TankLower = %d", settings.timer_TankLower),
			""
			format("timer_ManualSearch = %d", settings.timer_ManualSearch),
			format("timer_SearchRangeMin = %d", settings.timer_SearchRangeMin),
			format("timer_SearchRangeMax = %d", settings.timer_SearchRangeMax),
			format("timer_AllowVisible = %d", settings.timer_AllowVisible),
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
			format("director_cm_AggressiveSpecials = %d", settings.director_cm_AggressiveSpecials),
			format("director_SpecialInfectedAssault = %d", settings.director_SpecialInfectedAssault),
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
			format("finale_director_cm_AggressiveSpecials = %d", settings.finale_director_cm_AggressiveSpecials),
			format("finale_director_SpecialInfectedAssault = %d", settings.finale_director_SpecialInfectedAssault)
		]
		
		HelperLib.SaveTable("SI Spawner/Settings", {}, Array);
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
				foreach (SI in HelperLib.GetInfectedBots())
				{
					if (SI.GetZombieType() == 8)
						continue;
					HelperLib.KillPlayer(SI);
				}
			}
			else
			{
				foreach (SI in HelperLib.GetInfectedBots())
				{
					if (SI.GetZombieType() == 8)
						continue;
					HelperLib.KillPlayer(SI);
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
			
			this.FillStack(this.Current.timer_MaxSI, this.Settings.timer_LimitMode);
			TimerLib.AddTimer(0.1, this.Spawn.bindenv(this), null, TIMER_REPEAT);
			
			if(this.Settings.timer_ManualSearch && this.StackLen > 0)
				this.FillPosition(this.Settings.timer_SearchRangeMin, this.Settings.timer_SearchRangeMax, this.Settings.timer_AllowVisible);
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
	
	function FillStack(amount, limit_mode)
	{
		local spawn = this.GetSeparateAliveSINumber();
		local limit = 
		[
			this.Current.timer_SmokerLimit, this.Current.timer_BoomerLimit,
			this.Current.timer_HunterLimit, this.Current.timer_SpitterLimit,
			this.Current.timer_JockeyLimit, this.Current.timer_ChargerLimit
		]
		
		local max = this.Current.timer_TotalSI - spawn[6];
		if (max <= 0)
			return;
			
		if (amount > max)
			amount = max;
		
		local players = ::HelperLib.GetPlayers().len();
		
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
		
		local len, start;
		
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
							local idx = (start + offset) % len;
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
	
	Spawn = function()
	{
		if (!this.SpawnRetry)
		{
			this.SpawnRetry = 3;
			this.Stack.pop();
			this.StackLen--;
			
			printl("SI Spawner Warning: Stop Retrying...");
			return true;
		}
			
		if (this.Stack.len())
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
				local IsDistanceValid = true;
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
	
	Command = 
	{
		SI = function (player)
		{
			local SISpawner = ::SISpawner;

			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			
			if(SISpawner.Settings.Enable)
			{
				local text = PrintLib.FormatPhrase(UserLan, SISpawner.Phrases.SI);
				if(text && text != "")
					PrintLib.PrintToChatEx(0.1, player, text);
				
				text = PrintLib.FormatPhraseEx(UserLan, SISpawner.Phrases.SI_Timer, SISpawner.Current.timer_MaxSI.tostring(), SISpawner.Current.timer_TotalSI.tostring(), SISpawner.Current.timer_Interval.tostring());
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
				format("NoDirector = %d", settings.NoDirector),
				" "
				format("timer_LimitMode = %d", settings.timer_LimitMode),
				format("timer_WithTank = %d", settings.timer_WithTank),
				format("timer_ReCountDown = %d", settings.timer_ReCountDown),
				format("timer_IncapBonus = %d", settings.timer_IncapBonus),
				format("timer_KillBonus = %d", settings.timer_KillBonus),
				format("timer_FinaleSpawnBlock = %d", settings.timer_FinaleSpawnBlock),
				format("timer_TankLower = %d", settings.timer_TankLower),
				" "
				format("timer_ManualSearch = %d", settings.timer_ManualSearch),
				format("timer_SearchRangeMin = %d", settings.timer_SearchRangeMin),
				format("timer_SearchRangeMax = %d", settings.timer_SearchRangeMax),
				format("timer_AllowVisible = %d", settings.timer_AllowVisible),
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
				format("director_cm_AggressiveSpecials = %d", settings.director_cm_AggressiveSpecials),
				format("director_SpecialInfectedAssault = %d", settings.director_SpecialInfectedAssault),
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
				format("finale_director_cm_AggressiveSpecials = %d", settings.finale_director_cm_AggressiveSpecials),
				format("finale_director_SpecialInfectedAssault = %d", settings.finale_director_SpecialInfectedAssault)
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
						if(Director.IsFinale())
						{
							SISpawner.DO.cm_AggressiveSpecials = SISpawner.Settings.finale_director_cm_AggressiveSpecials;
							SISpawner.DO.SpecialInfectedAssault = SISpawner.Settings.finale_director_SpecialInfectedAssault;
						}
						
						SISpawner.FinaleDO.cm_AggressiveSpecials = SISpawner.Settings.finale_director_cm_AggressiveSpecials;
						SISpawner.FinaleDO.SpecialInfectedAssault = SISpawner.Settings.finale_director_SpecialInfectedAssault;
					}
					else if(name.find("director_") != null)
					{
						SISpawner.DO.cm_AggressiveSpecials = SISpawner.Settings.director_cm_AggressiveSpecials;
						SISpawner.DO.SpecialInfectedAssault = SISpawner.Settings.director_SpecialInfectedAssault;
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
							SISpawner.ReplaceDirector();
							SISpawner.UpdateCurrent();
							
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
						
						TimerLib.KillTimer("SISpawner_SpawnCountDown");
						TimerLib.KillTimer("SISpawner_FinaleBlock");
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
				timer_LimitMode = 2 // 0 = average, 1 = same, 2 = random
				timer_WithTank = 0 // 0 = none, 1 = director, 2 = stop
				KickWhenDead = 0
				timer_ReCountDown = 0 // 0 = after finishing, 1 = 1 SI got killed, 2 = all SI got killed.
				timer_IncapBonus = 0
				timer_KillBonus = 0
				timer_FinaleSpawnBlock = 1
				timer_TankLower = 0
				
				timer_ManualSearch = 0
				timer_SearchRangeMin = 2000
				timer_SearchRangeMax = 3000
				timer_AllowVisible = 0 //0 = not allow, 1 = allow, 2 = force spawning in visible pos
				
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
				
				director_cm_AggressiveSpecials = 1
				director_SpecialInfectedAssault = -1
				
				finale_timer_TotalSI = -1
				finale_timer_MaxSI = -1
				finale_timer_BoomerLimit = -1
				finale_timer_ChargerLimit = -1
				finale_timer_HunterLimit = -1
				finale_timer_JockeyLimit = -1
				finale_timer_SmokerLimit = -1
				finale_timer_SpitterLimit = -1
				finale_timer_Interval = -1
				
				finale_director_cm_AggressiveSpecials = -1
				finale_director_SpecialInfectedAssault = -1
			}
			
			foreach(idx, tbl in Table.QuickSettings)
			{
				if(tbl.name.tolower() == name)
				{
					foreach(s, v in tbl.settings)
					{
						if(s in def)
							def[s] = v;
					}
					break;
				}
			}
			
			SISpawner.Settings = def;
			
			SISpawner.DO.cm_AggressiveSpecials = SISpawner.Settings.director_cm_AggressiveSpecials;
			SISpawner.DO.SpecialInfectedAssault = SISpawner.Settings.director_SpecialInfectedAssault;
			
			SISpawner.FinaleDO.cm_AggressiveSpecials = SISpawner.Settings.finale_director_cm_AggressiveSpecials;
			SISpawner.FinaleDO.SpecialInfectedAssault = SISpawner.Settings.finale_director_SpecialInfectedAssault;
			
			if(Director.IsFinale())
			{
				SISpawner.DO.cm_AggressiveSpecials = SISpawner.FinaleDO.cm_AggressiveSpecials;
				SISpawner.DO.SpecialInfectedAssault = SISpawner.FinaleDO.SpecialInfectedAssault;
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
		TimerLib.KillTimer("SISpawner_SpawnCountDown");
		TimerLib.KillTimer("SISpawner_FinaleBlock");
		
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
		
		this.CountDown = RandomInt(this.Settings.timer_InitialMin, this.Settings.timer_InitialMax);
		if(this.CountDown < 1)
			this.CountDown = 1;
		this.ForceRespawn = this.CountDown + 30;
		
		if(this.Current.timer_MaxSI > 0)
			TimerLib.AddTimerByName("SISpawner_SpawnCountDown", 1.0, this.SpawnCountDown.bindenv(this), null, TIMER_REPEAT);
		
		if (this.Settings.timer_FinaleSpawnBlock && HelperLib.IsFinalMap())
			TimerLib.AddTimerByName("SISpawner_FinaleBlock", 1.0, this.FinaleBlock.bindenv(this), null, TIMER_REPEAT);
		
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
    }.bindenv(::SISpawner)
	
	OnGameEvent_player_hurt = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (Player.IsSurvivor() && "attacker" in params && GetPlayerFromUserID(params.attacker))
			return;
		if (Player.GetZombieType() == 8)
			return;
		
		if (this.ForceRespawn < (this.Current.timer_Interval + 30))
			this.ForceRespawn += 5;
	}.bindenv(::SISpawner)
	
	OnGameEvent_player_incapacitated = function (params)
    {
		if(this.Settings.timer_IncapBonus > 0)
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
		if(this.Current.timer_MaxSI > 0 && this.Settings.timer_TankLower > 0)
		{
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
			
			SessionOptions.cm_MaxSpecials <- this.Current.timer_MaxSI;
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
	}.bindenv(::SISpawner)
	
	OnGameEvent_tank_killed = function (params)
    {
		if(this.Settings.timer_WithTank == 1 || (this.Current.timer_MaxSI > 0 && this.Settings.timer_TankLower > 0))
		{
			foreach(tank in ::HelperLib.GetTanks())
			{
				if(tank.GetPlayerUserId() == params.userid)
					continue;
				
				if(!(tank.IsDead() || tank.IsDying()))
					return;
			}
			
			if(this.Current.timer_MaxSI > 0 && this.Settings.timer_TankLower > 0)
			{
				if(Director.IsFinale())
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
			
			if(this.Settings.timer_WithTank == 1)
			{
				if(this.Settings.NoDirector)
				{
					SessionOptions.cm_MaxSpecials <- this.Current.timer_TotalSI;
					SessionOptions.BoomerLimit <- 0;
					SessionOptions.ChargerLimit <- 0;
					SessionOptions.HunterLimit <- 0;
					SessionOptions.JockeyLimit <- 0;
					SessionOptions.SmokerLimit <- 0;
					SessionOptions.SpitterLimit <- 0;
				}
				else
				{
					if("cm_MaxSpecials" in SessionOptions)
						delete SessionOptions.cm_MaxSpecials;
					if ("BoomerLimit" in SessionOptions)
						delete SessionOptions.BoomerLimit;
					if ("ChargerLimit" in SessionOptions)
						delete SessionOptions.ChargerLimit;
					if ("HunterLimit" in SessionOptions)
						delete SessionOptions.HunterLimit;
					if ("JockeyLimit" in SessionOptions)
						delete SessionOptions.JockeyLimit;
					if ("SmokerLimit" in SessionOptions)
						delete SessionOptions.SmokerLimit;
					if ("SpitterLimit" in SessionOptions)
						delete SessionOptions.SpitterLimit;
				}
				
				this.TankBlockSpawn = false;
			}
			else if (this.Settings.timer_WithTank == 2)
			{
				this.TankBlockSpawn = false;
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
	
	this.CountDown = 5;
	this.ForceRespawn = 35;
	this.BlockSpawn = false;
	
	if(this.Current.timer_MaxSI > 0)
		TimerLib.AddTimerByName("SISpawner_SpawnCountDown", 1.0, this.SpawnCountDown.bindenv(this), null, TIMER_REPEAT);
	else
		TimerLib.KillTimer("SISpawner_SpawnCountDown");
}.bindenv(::SISpawner)