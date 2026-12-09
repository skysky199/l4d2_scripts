/*
	SI Spawner - Distance Only by skysky199 (STEAM_1:0:56199937)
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
	Selection = 3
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
		
		distance_LimitMode = 2 // 0 = average, 1 = same, 2 = random
		distance_TankLower = 0
		distance_TargetMode = 0 //0 = average, 1 = highest, 2 = lowest distance flow survivor
		distance_SpanSpawn = 0
		distance_SpanSpawnInterval = 15
		
		distance_ManualSearch = 0
		distance_SearchRangeMin = 2000
		distance_SearchRangeMax = 3000
		distance_AllowVisible = 0 //0 = not allow, 1 = allow, 2 = force spawning in visible pos
		
		distance_TotalSI = -1
		distance_MaxSI = 8
		distance_BoomerLimit = 5
		distance_ChargerLimit = 5
		distance_HunterLimit = 5
		distance_JockeyLimit = 5
		distance_SmokerLimit = 5
		distance_SpitterLimit = 5
		distance_Distance = 1000
		distance_InitialMin = 0
		distance_InitialMax = 0
		
		director_cm_AggressiveSpecials = 1
		director_SpecialInfectedAssault = -1
		
		finale_distance_TotalSI = -1
		finale_distance_MaxSI = -1
		finale_distance_BoomerLimit = -1
		finale_distance_ChargerLimit = -1
		finale_distance_HunterLimit = -1
		finale_distance_JockeyLimit = -1
		finale_distance_SmokerLimit = -1
		finale_distance_SpitterLimit = -1
		finale_distance_Distance = -1
		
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
				"distance_LimitMode = 2"
				"distance_TankLower = 0"
				"distance_TargetMode = 0"
				"distance_SpanSpawn = 0"
				"distance_SpanSpawnInterval = 15"
				""
				"distance_ManualSearch = 0"
				"distance_SearchRangeMin = 2000"
				"distance_SearchRangeMax = 3000"
				"distance_AllowVisible = 0"
				""
				"distance_TotalSI = -1"
				"distance_MaxSI = 8"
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
				"director_cm_AggressiveSpecials = 1"
				"director_SpecialInfectedAssault = -1"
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
			SISpawner.Settings.distance_LimitMode <- SISpawner.Settings.LimitMode;
			if ("TankLower" in SISpawner.Settings)
				SISpawner.Settings.distance_TankLower <- SISpawner.Settings.TankLower;
			if ("ManualSearch" in SISpawner.Settings)
				SISpawner.Settings.distance_ManualSearch <- SISpawner.Settings.ManualSearch;
			if ("SearchRangeMin" in SISpawner.Settings)
				SISpawner.Settings.distance_SearchRangeMin <- SISpawner.Settings.SearchRangeMin;
			if ("SearchRangeMax" in SISpawner.Settings)
				SISpawner.Settings.distance_SearchRangeMax <- SISpawner.Settings.SearchRangeMax;
			if ("AllowVisible" in SISpawner.Settings)
				SISpawner.Settings.distance_AllowVisible <- SISpawner.Settings.AllowVisible;
			if ("TotalSI" in SISpawner.Settings)
				SISpawner.Settings.distance_TotalSI <- SISpawner.Settings.TotalSI;
			if ("MaxSI" in SISpawner.Settings)
				SISpawner.Settings.distance_MaxSI <- SISpawner.Settings.MaxSI;
			if ("BoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_BoomerLimit <- SISpawner.Settings.BoomerLimit;
			if ("ChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_ChargerLimit <- SISpawner.Settings.ChargerLimit;
			if ("HunterLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_HunterLimit <- SISpawner.Settings.HunterLimit;
			if ("JockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_JockeyLimit <- SISpawner.Settings.JockeyLimit;
			if ("SmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_SmokerLimit <- SISpawner.Settings.SmokerLimit;
			if ("SpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.distance_SpitterLimit <- SISpawner.Settings.SpitterLimit;
			if ("Distance" in SISpawner.Settings)
				SISpawner.Settings.distance_Distance <- SISpawner.Settings.Distance;
			if ("InitialMin" in SISpawner.Settings)
				SISpawner.Settings.distance_InitialMin <- SISpawner.Settings.InitialMin;
			if ("InitialMax" in SISpawner.Settings)
				SISpawner.Settings.distance_InitialMax <- SISpawner.Settings.InitialMax;
		}
		
		if ("finale_TotalSI" in SISpawner.Settings)
		{
			SISpawner.Settings.finale_distance_TotalSI <- SISpawner.Settings.finale_TotalSI;
			if ("finale_MaxSI" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_MaxSI <- SISpawner.Settings.finale_MaxSI;
			if ("finale_BoomerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_BoomerLimit <- SISpawner.Settings.finale_BoomerLimit;
			if ("finale_ChargerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_ChargerLimit <- SISpawner.Settings.finale_ChargerLimit;
			if ("finale_HunterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_HunterLimit <- SISpawner.Settings.finale_HunterLimit;
			if ("finale_JockeyLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_JockeyLimit <- SISpawner.Settings.finale_JockeyLimit;
			if ("finale_SmokerLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_SmokerLimit <- SISpawner.Settings.finale_SmokerLimit;
			if ("finale_SpitterLimit" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_SpitterLimit <- SISpawner.Settings.finale_SpitterLimit;
			if ("finale_Distance" in SISpawner.Settings)
				SISpawner.Settings.finale_distance_Distance <- SISpawner.Settings.finale_Distance;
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
		distance_TotalSI = 8
		distance_MaxSI = 8
		distance_BoomerLimit = 5
		distance_ChargerLimit = 5
		distance_HunterLimit = 5
		distance_JockeyLimit = 5
		distance_SmokerLimit = 5
		distance_SpitterLimit = 5
		distance_Distance = 1000
	}
	
	SpawnRetry = 3
	Stack = []
	StackLen = 0
	LastSpawnDist = 0.0
	InitSpawnDist = 0.0
	SpanSpawnCounter = -1
	SearchResult = []
	
	Cache = ::SISpawnerCache
	
	function UpdateCurrent()
	{
		local current = ::SISpawner.Current;
		local settings = ::SISpawner.Settings;
		
		if(Director.IsFinale())
		{
			current.distance_MaxSI			= settings.finale_distance_MaxSI < 0		? settings.distance_MaxSI			: settings.finale_distance_MaxSI;
			current.distance_BoomerLimit	= settings.finale_distance_BoomerLimit < 0	? settings.distance_BoomerLimit		: settings.finale_distance_BoomerLimit;
			current.distance_ChargerLimit	= settings.finale_distance_ChargerLimit < 0	? settings.distance_ChargerLimit 	: settings.finale_distance_ChargerLimit;
			current.distance_HunterLimit	= settings.finale_distance_HunterLimit < 0	? settings.distance_HunterLimit		: settings.finale_distance_HunterLimit;
			current.distance_JockeyLimit	= settings.finale_distance_JockeyLimit < 0	? settings.distance_JockeyLimit		: settings.finale_distance_JockeyLimit;
			current.distance_SmokerLimit	= settings.finale_distance_SmokerLimit < 0	? settings.distance_SmokerLimit		: settings.finale_distance_SmokerLimit;
			current.distance_SpitterLimit	= settings.finale_distance_SpitterLimit < 0	? settings.distance_SpitterLimit	: settings.finale_distance_SpitterLimit;
			current.distance_Distance		= settings.finale_distance_Distance < 0		? settings.distance_Distance		: settings.finale_distance_Distance;
			current.distance_TotalSI		= settings.finale_distance_TotalSI < 0		? settings.distance_TotalSI			: settings.finale_distance_TotalSI;
			if (current.distance_TotalSI < 0)
				current.distance_TotalSI = current.distance_MaxSI;
		}
		else
		{
			current.distance_MaxSI			= settings.distance_MaxSI;
			current.distance_TotalSI		= settings.distance_TotalSI < 0				? current.distance_MaxSI			: settings.distance_TotalSI;
			current.distance_BoomerLimit	= settings.distance_BoomerLimit;
			current.distance_ChargerLimit	= settings.distance_ChargerLimit;
			current.distance_HunterLimit	= settings.distance_HunterLimit;
			current.distance_JockeyLimit	= settings.distance_JockeyLimit;
			current.distance_SmokerLimit	= settings.distance_SmokerLimit;
			current.distance_SpitterLimit	= settings.distance_SpitterLimit;
			current.distance_Distance		= settings.distance_Distance;
		}
		
		::SISpawner.DO.cm_MaxSpecials = current.distance_TotalSI;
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
			format("distance_LimitMode = %d", settings.distance_LimitMode),
			format("distance_TankLower = %d", settings.distance_TankLower),
			format("distance_TargetMode = %d", settings.distance_TargetMode),
			format("distance_SpanSpawn = %d", settings.distance_SpanSpawn),
			format("distance_SpanSpawnInterval = %d", settings.distance_SpanSpawnInterval),
			""
			format("distance_ManualSearch = %d", settings.distance_ManualSearch),
			format("distance_SearchRangeMin = %d", settings.distance_SearchRangeMin),
			format("distance_SearchRangeMax = %d", settings.distance_SearchRangeMax),
			format("distance_AllowVisible = %d", settings.distance_AllowVisible),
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
			format("director_cm_AggressiveSpecials = %d", settings.director_cm_AggressiveSpecials),
			format("director_SpecialInfectedAssault = %d", settings.director_SpecialInfectedAssault),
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
			format("finale_director_cm_AggressiveSpecials = %d", settings.finale_director_cm_AggressiveSpecials),
			format("finale_director_SpecialInfectedAssault = %d", settings.finale_director_SpecialInfectedAssault)
		]
		
		HelperLib.SaveTable("SI Spawner/Settings", {}, Array);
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
					
					this.FillStack(this.Current.distance_MaxSI, this.Settings.distance_LimitMode);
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
			
			this.FillStack(this.Current.distance_MaxSI, this.Settings.distance_LimitMode);
			TimerLib.AddTimer(0.1, this.Spawn.bindenv(this), null, TIMER_REPEAT);
			
			if(this.Settings.distance_ManualSearch && this.StackLen > 0)
				this.FillPosition(this.Settings.distance_SearchRangeMin, this.Settings.distance_SearchRangeMax, this.Settings.distance_AllowVisible);
			
			this.LastSpawnDist = diff > 0.0 ? this.LastSpawnDist + this.Current.distance_Distance : this.LastSpawnDist - this.Current.distance_Distance;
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
			this.Current.distance_SmokerLimit, this.Current.distance_BoomerLimit,
			this.Current.distance_HunterLimit, this.Current.distance_SpitterLimit,
			this.Current.distance_JockeyLimit, this.Current.distance_ChargerLimit
		]
		
		local max = this.Current.distance_TotalSI - spawn[6];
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
					local len = Available.len();
					if (len > 0)
					{
						local start = RandomInt(0, len - 1);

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
		if(isfinale && SISpawnerCache.FinaleType != FINALE_GAUNTLET)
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
				format("NoDirector = %d", settings.NoDirector),
				" "
				format("distance_LimitMode = %d", settings.distance_LimitMode),
				format("distance_TankLower = %d", settings.distance_TankLower),
				format("distance_TargetMode = %d", settings.distance_TargetMode),
				format("distance_SpanSpawn = %d", settings.distance_SpanSpawn),
				format("distance_SpanSpawnInterval = %d", settings.distance_SpanSpawnInterval),
				" "
				format("distance_ManualSearch = %d", settings.distance_ManualSearch),
				format("distance_SearchRangeMin = %d", settings.distance_SearchRangeMin),
				format("distance_SearchRangeMax = %d", settings.distance_SearchRangeMax),
				format("distance_AllowVisible = %d", settings.distance_AllowVisible),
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
				format("director_cm_AggressiveSpecials = %d", settings.director_cm_AggressiveSpecials),
				format("director_SpecialInfectedAssault = %d", settings.director_SpecialInfectedAssault),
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
				NoDirector = 1
				
				distance_LimitMode = 2
				distance_TankLower = 0
				distance_TargetMode = 0
				distance_SpanSpawn = 0
				distance_SpanSpawnInterval = 15
				
				distance_ManualSearch = 0
				distance_SearchRangeMin = 2000
				distance_SearchRangeMax = 3000
				distance_AllowVisible = 0
				
				distance_TotalSI = -1
				distance_MaxSI = 8
				distance_BoomerLimit = 5
				distance_ChargerLimit = 5
				distance_HunterLimit = 5
				distance_JockeyLimit = 5
				distance_SmokerLimit = 5
				distance_SpitterLimit = 5
				distance_Distance = 1000
				distance_InitialMin = 0
				distance_InitialMax = 0
				
				director_cm_AggressiveSpecials = 1
				director_SpecialInfectedAssault = -1
				
				finale_distance_TotalSI = -1
				finale_distance_MaxSI = -1
				finale_distance_BoomerLimit = -1
				finale_distance_ChargerLimit = -1
				finale_distance_HunterLimit = -1
				finale_distance_JockeyLimit = -1
				finale_distance_SmokerLimit = -1
				finale_distance_SpitterLimit = -1
				finale_distance_Distance = -1
				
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
		if(!this.SIPool && this.Settings.KickWhenDead)
		{
			if (!("userid" in params))
				return;
			
			local Player = GetPlayerFromUserID(params.userid);
			if (!Player)
				return;
			if (Player.IsSurvivor() || !IsPlayerABot(Player))
				return;
			
			DoEntFire("!self", "Kill", "", 1.0, null, Player);
		}
    }.bindenv(::SISpawner)
	
	OnGameEvent_tank_spawn = function (params)
    {
		if(this.Current.distance_MaxSI > 0 && this.Settings.distance_TankLower > 0)
		{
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
	}.bindenv(::SISpawner)
	
	OnGameEvent_tank_killed = function (params)
    {
		if(this.Current.distance_MaxSI > 0 && this.Settings.distance_TankLower > 0)
		{
			foreach (tank in ::HelperLib.GetTanks())
			{
				if (tank.GetPlayerUserId() == params.userid)
					continue;

				if (!(tank.IsDead() || tank.IsDying()))
					return;
			}
			
			if(Director.IsFinale())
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
	
	if(this.Current.distance_MaxSI > 0)
		TimerLib.AddTimerByName("SISpawner_DistanceCheck", 1.0, this.DistanceCheck.bindenv(this), null, TIMER_REPEAT);
	else
	{
		TimerLib.KillTimer("SISpawner_InitDistance");
		TimerLib.KillTimer("SISpawner_DistanceCheck");
	}
}.bindenv(::SISpawner)