/*
	SI Spawner - Director Only by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnConsoleCommand");
IncludeScript("EventLib/OnFinaleStart");

local SessionOptions = DirectorScript.GetDirectorOptions();

if(!("SISpawnerCache" in getroottable()))
{
	::SISpawnerCache <- {};
}

::SISpawner <-
{
	Selection = 1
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
		director_WithTank = 0 //0 = none, 1 = ShouldAllowSpecialsWithTank = true, 2 = disable director
		director_TankLower = 0
		director_RelaxMode = 0 //0 = none, 1 = map script takes priority, 2 = min(map, this)
		
		director_TotalSI = -1
		director_cm_MaxSpecials = 8
		director_DominatorLimit = 4
		director_BoomerLimit = 2
		director_ChargerLimit = 2
		director_HunterLimit = 2
		director_JockeyLimit = 2
		director_SmokerLimit = 2
		director_SpitterLimit = 2
		director_cm_SpecialRespawnInterval = 15
		director_SpecialInitialSpawnDelayMin = 30
		director_SpecialInitialSpawnDelayMax = 30
		director_cm_AggressiveSpecials = -1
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
		local Table = HelperLib.LoadTable("SI Spawner/Settings", SISpawner.Settings.len());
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
				"director_TotalSI = -1"
				"director_cm_MaxSpecials = 8"
				"director_DominatorLimit = 4"
				"director_BoomerLimit = 2"
				"director_ChargerLimit = 2"
				"director_HunterLimit = 2"
				"director_JockeyLimit = 2"
				"director_SmokerLimit = 2"
				"director_SpitterLimit = 2"
				"director_cm_SpecialRespawnInterval = 15"
				"director_SpecialInitialSpawnDelayMin = 30"
				"director_SpecialInitialSpawnDelayMax = 30"
				"director_cm_AggressiveSpecials = -1"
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
				"finale_director_cm_AggressiveSpecials = -1"
				"finale_director_SpecialInfectedAssault = -1"
				"finale_director_RelaxMaxFlowTravel = -1"
				"finale_director_RelaxMinInterval = -1"
				"finale_director_RelaxMaxInterval = -1"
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
			SISpawner.Settings.director_LimitMode <- SISpawner.Settings.LimitMode;
			if("WithTank" in SISpawner.Settings)
				SISpawner.Settings.director_WithTank <- SISpawner.Settings.WithTank;
			if("TankLower" in SISpawner.Settings)
				SISpawner.Settings.director_TankLower <- SISpawner.Settings.TankLower;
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
		director_TotalSI = -1
	}
	
	Cache = ::SISpawnerCache
	
	function UpdateCurrent()
	{
		if(Director.IsFinale())
		{
			this.Current.director_TotalSI = this.Settings.finale_director_TotalSI >= 0 ? this.Settings.finale_director_TotalSI : this.Settings.director_TotalSI;
		}
		else
		{
			this.Current.director_TotalSI = this.Settings.director_TotalSI;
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
		if (!("Enable" in SISpawnerCache))
			return;
		
		//Disable this script when the director is currently OFF will cause a bug - SI will not be spawned when you turn on the director.
		//If you have another script which can disable the director, you should modify this part.
		
		if ("VSLib" in getroottable() && VSLib_DirectorDisabled)//This is what Admin System uses.
		{
			Utils.StartDirector();//Turn on the director.
			
			foreach(name, value in SISpawner.DO)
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
			
			foreach(name, value in SISpawner.DO)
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
			foreach(name, value in SISpawner.DO)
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
	
	BlockChangeLimit = false
	LastAliveSINum = 0
	MaxSIChangeCounter = -1
	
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
		
		HelperLib.SaveTable("SI Spawner/Settings", {}, Array);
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
				
				director_TotalSI = -1
				director_cm_MaxSpecials = 8
				director_DominatorLimit = 4
				director_BoomerLimit = 2
				director_ChargerLimit = 2
				director_HunterLimit = 2
				director_JockeyLimit = 2
				director_SmokerLimit = 2
				director_SpitterLimit = 2
				director_cm_SpecialRespawnInterval = 15
				director_SpecialInitialSpawnDelayMin = 30
				director_SpecialInitialSpawnDelayMax = 30
				director_cm_AggressiveSpecials = -1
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
							def[s] = v;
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
		
		if((this.Settings.director_RelaxMode > 0 || this.Settings.director_LimitMode == 3 || this.Current.director_TotalSI >= 0) && this.DO.cm_MaxSpecials > 0)
		{
			TimerLib.AddTimerByName("SISpawner_DirThink", 1.0, this.DirThink.bindenv(this), null, TIMER_REPEAT);
		}
		
		if("HaveModified" in this)
		{
			delete this.HaveModified;
			this.SaveSettings();
		}
    }.bindenv(::SISpawner)
	
	OnGameEvent_player_death = function (params)
    {
		if(!SISpawner.SIPool && this.Settings.KickWhenDead)
		{
			local Player = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
			if (Player && !Player.IsSurvivor() && IsPlayerABot(Player))
			{
				DoEntFire("!self", "Kill", "", 1.0, null, Player);
			}
		}
		
		if(this.Current.director_TotalSI >= 0 && this.DO.cm_MaxSpecials >= 0)
		{
			local Player = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
			if (Player && !Player.IsSurvivor())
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
		}
    }.bindenv(::SISpawner)
	
	OnGameEvent_tank_spawn = function (params)
    {
		if(this.Settings.director_TankLower > 0)
		{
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
	}.bindenv(::SISpawner)
	
	OnGameEvent_tank_killed = function (params)
    {
		if(this.Settings.director_TankLower > 0)
		{
			if(Director.IsFinale())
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
		
		if(this.Settings.director_WithTank == 1)
		{
			foreach(tank in ::HelperLib.GetTanks())
			{
				if(tank.GetPlayerUserId() == params.userid)
					continue;
				
				if(!(tank.IsDead() || tank.IsDying()))
					return;
			}
			
			if("ShouldAllowSpecialsWithTank" in SessionOptions)
				delete SessionOptions.ShouldAllowSpecialsWithTank;
		}
		else if (this.Settings.director_WithTank == 2)
		{
			foreach(tank in ::HelperLib.GetTanks())
			{
				if(tank.GetPlayerUserId() == params.userid)
					continue;
				
				if(!(tank.IsDead() || tank.IsDying()))
					return;
			}
			
			this.BlockChangeLimit = false;
			
			this.ReplaceDirector();
			this.UpdateCurrent();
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
}.bindenv(::SISpawner)