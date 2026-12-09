/*
	SI Spawner by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnConsoleCommand");
IncludeScript("EventLib/OnJoined");

::SISpawner <-
{
	Phrases = 
	{
		SI =
		{
			english = "{orange}SI Spawner{default}: Current setting is {olive}%d SIs %d Secs{default}."
			tchinese = "{orange}SI Spawner{default}: 目前設定為 {olive}%d 特 %d 秒{default}"
			schinese = "{orange}SI Spawner{default}: 目前设定为 {olive}%d 特 %d 秒{default}"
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
				EventLib.OnJoined.Player.SISpawner <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("SI Spawner/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
							SISpawner.LoadAdmins();
							delete EventLib.OnJoined.Player.SISpawner;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		SISpawner.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	Settings = 
	{
		Enable = true,
		MaxSI = 8,
		FMaxSI = 8,
		DirMaxSI = 0,
		FDirMaxSI = 0,
		TimMaxSI = 8,
		FTimMaxSI = 8,
		DisMaxSI = 0,
		FDisMaxSI = 0,
		BoomerLimit = 5,
		ChargerLimit = 5,
		HunterLimit = 5,
		JockeyLimit = 5,
		SmokerLimit = 5,
		SpitterLimit = 5,
		Interval = 15,
		InitialDelay = 30,
		SIAssault = 2,
		WithTank = 2,
		ReCountDown = 0,
		SpawnSame = false,
		FinaleSpawnBlock = true
		Distance = 1000.0
	}
	
	MaxPlayers = 18
	TankCount = 0
	BlockSpawn = false
	CountDown = -1
	ForceRespawn = -1
	SpawnRetry = 3
	Stack = []
	LastSpawnDist = 0.0
	
	path = ""
	
	function LoadSettings()
	{
		SISpawner.path = "SI Spawner/maps/" + Director.GetMapName() + ".tbl";
		local Table = HelperLib.LoadTable(SISpawner.path, SISpawner.Settings.len());
		
		if (Table == null)
		{
			SISpawner.path = "SI Spawner/Settings.tbl";
			
			Table = HelperLib.LoadTable("SI Spawner/Settings", SISpawner.Settings.len());
			if (Table == null)
			{
				local Array = 
				[
					"Enable = true"
					"MaxSI = 8"
					"FMaxSI = 8"
					"DirMaxSI = 0"
					"FDirMaxSI = 0"
					"TimMaxSI = 8"
					"FTimMaxSI = 8"
					"DisMaxSI = 0"
					"FDisMaxSI = 0"
					"BoomerLimit = 5"
					"ChargerLimit = 5"
					"HunterLimit = 5"
					"JockeyLimit = 5"
					"SmokerLimit = 5"
					"SpitterLimit = 5"
					"Interval = 15"
					"InitialDelay = 30"
					"SIAssault = 2"
					"WithTank = 2"
					"ReCountDown = 0"
					"SpawnSame = false"
					"FinaleSpawnBlock = true"
					"Distance = 1000.0"
				]
				
				HelperLib.SaveTable("SI Spawner/Settings", {}, Array);
			}
			else
			{
				foreach(name, value in Table)
				{
					if (name in Settings)
					{
						SISpawner.Settings[name] = value;
					}
				}
			}
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					SISpawner.Settings[name] = value;
				}
			}
		}
		
		delete LoadSettings;
	}
	
	function ReplaceDirector()
	{
		if (SISpawner.Settings.DirMaxSI > 0)
		{
			local table = 
			{
				SI_Spawner = true,
				cm_MaxSpecials = SISpawner.Settings.DirMaxSI,
				MaxSpecials = SISpawner.Settings.DirMaxSI,
				DominatorLimit = 4,
				BoomerLimit = SISpawner.Settings.BoomerLimit,
				ChargerLimit = SISpawner.Settings.ChargerLimit,
				HunterLimit = SISpawner.Settings.HunterLimit,
				JockeyLimit = SISpawner.Settings.JockeyLimit,
				SmokerLimit = SISpawner.Settings.SmokerLimit,
				SpitterLimit = SISpawner.Settings.SpitterLimit,
				SpecialInitialSpawnDelayMax = SISpawner.Settings.InitialDelay,
				SpecialInitialSpawnDelayMin = SISpawner.Settings.InitialDelay,
				SpecialRespawnInterval = SISpawner.Settings.Interval
				cm_SpecialRespawnInterval = SISpawner.Settings.Interval
			}
			
			//Prevent game from crashing
			if(table.BoomerLimit > 5)
				table.BoomerLimit = 5;
			if(table.ChargerLimit > 5)
				table.ChargerLimit = 5;
			if(table.HunterLimit > 5)
				table.HunterLimit = 5;
			if(table.JockeyLimit > 5)
				table.JockeyLimit = 5;
			if(table.SmokerLimit > 5)
				table.SmokerLimit = 5;
			if(table.SpitterLimit > 5)
				table.SpitterLimit = 5;
			
			foreach(name, value in table)
				SessionOptions[name] <- value;
		}
		else
		{
			local table = 
			{
				SI_Spawner = true,
				DominatorLimit = 4,
				BoomerLimit = 0,
				ChargerLimit = 0,
				HunterLimit = 0,
				JockeyLimit = 0,
				SmokerLimit = 0,
				SpitterLimit = 0
			}
			
			foreach(name, value in table)
				SessionOptions[name] <- table[name];
		}
		
		switch (SISpawner.Settings.SIAssault)
		{
			case 1:
			{
				SessionOptions.SpecialInfectedAssault <- true;
				break;
			}
			case 2:
			{
				SessionOptions.SpecialInfectedAssault <- true;
				SessionOptions.cm_AggressiveSpecials <- true;
				break;
			}
			default:
			{
				SessionOptions.SpecialInfectedAssault <- false;
				SessionOptions.cm_AggressiveSpecials <- false;
				delete SessionOptions.SpecialInfectedAssault;
				delete SessionOptions.cm_AggressiveSpecials;
				break;
			}
		}
	}
	
	function RestoreDirector()
	{
		if (!("SI_Spawner" in SessionOptions))
			return;
		
		//Disable this script when the director is currently OFF will cause a bug - SI will not be spawned when you turn on the director.
		//If you have another script which can disable the director, you should modify this part.
		
		if ("VSLib" in getroottable() && VSLib_DirectorDisabled)//This is what Admin System uses.
		{
			Utils.StartDirector();//Turn on the director.
			
			local table = 
			{
				cm_MaxSpecials = 0,
				MaxSpecials = 0,
				DominatorLimit = 0,
				BoomerLimit = 0,
				ChargerLimit = 0,
				HunterLimit = 0,
				JockeyLimit = 0,
				SmokerLimit = 0,
				SpitterLimit = 0,
				SpecialInitialSpawnDelayMax = 0,
				SpecialInitialSpawnDelayMin = 0,
				SpecialRespawnInterval = 0,
				cm_SpecialRespawnInterval = 0
			}
			
			foreach(name, value in table)
			{
				SessionOptions[name] <- 0;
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
				cm_TankLimit = 0
				cm_CommonLimit = 0
				NoMobSpawns = true
			}
			
			foreach(option, value in tbl)
			{
				if(option in AdminCommands.Cache.DirOpt)
					delete AdminCommands.Cache.DirOpt[option];
				if(option in SessionOptions)
					delete SessionOptions[option];
					
				if(option in AdminCommands.Cache.DirectorSaved)
				{
					DirectorScript.GetDirectorOptions()[option] <- AdminCommands.Cache.DirectorSaved[option];
					delete AdminCommands.Cache.DirectorSaved[option];
				}
			}
			
			local table = 
			{
				cm_MaxSpecials = 0,
				MaxSpecials = 0,
				DominatorLimit = 0,
				BoomerLimit = 0,
				ChargerLimit = 0,
				HunterLimit = 0,
				JockeyLimit = 0,
				SmokerLimit = 0,
				SpitterLimit = 0,
				SpecialInitialSpawnDelayMax = 0,
				SpecialInitialSpawnDelayMin = 0,
				SpecialRespawnInterval = 0,
				cm_SpecialRespawnInterval = 0
			}
			
			foreach(name, value in table)
			{
				SessionOptions[name] <- 0;
				delete SessionOptions[name];
			}
			
			AdminCommands.Cache.DirectorDisabled <- true;
			
			foreach(option, value in tbl)
			{
				if(option in DirectorScript.GetDirectorOptions())
					AdminCommands.Cache.DirectorSaved[option] <- DirectorScript.GetDirectorOptions()[option];
				
				SessionOptions[option] <- value;
				AdminCommands.Cache.DirOpt[option] <- value;
			}
			
			foreach(infected in HelperLib.GetInfectedBots())
				infected.Kill();
			foreach(infected in HelperLib.GetEntities("infected"))
				infected.Kill();
			foreach(infected in HelperLib.GetEntities("witch"))
				infected.Kill();
			
			if(AdminCommands.Settings.PrintMessage & 2048)
			{
				PrintLib.TPrintToChatAllEx(0.1, AdminCommands.Phrases.Director.DirectorDisabled);
			}
		}
		else
		{
			local table = 
			{
				cm_MaxSpecials = 0,
				MaxSpecials = 0,
				DominatorLimit = 0,
				BoomerLimit = 0,
				ChargerLimit = 0,
				HunterLimit = 0,
				JockeyLimit = 0,
				SmokerLimit = 0,
				SpitterLimit = 0,
				SpecialInitialSpawnDelayMax = 0,
				SpecialInitialSpawnDelayMin = 0,
				SpecialRespawnInterval = 0,
				cm_SpecialRespawnInterval = 0
			}
			
			foreach(name, value in table)
			{
				SessionOptions[name] <- 0;
				delete SessionOptions[name];
			}
		}
	}
	
	function GetSeparateAliveSINumber()
	{
		local number = [0,0,0,0,0,0,0];
		
		local ZClass;
		
		foreach (SI in HelperLib.GetInfectedPlayers())
		{
			if (HelperLib.IsAlive(SI))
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
	
	function FillStack(amount, Same = false)
	{
		local spawn = GetSeparateAliveSINumber();
		local limit = 
		[
			SISpawner.Settings.SmokerLimit, SISpawner.Settings.BoomerLimit,
			SISpawner.Settings.HunterLimit, SISpawner.Settings.SpitterLimit,
			SISpawner.Settings.JockeyLimit, SISpawner.Settings.ChargerLimit
		]
		
		local max = SISpawner.Settings.MaxSI - spawn[6];
		if (max <= 0) 
			return;
			
		if (amount > max)
			amount = max;
		
		local players = HelperLib.GetPlayers().len();
		
		if ((amount + players) > SISpawner.MaxPlayers)
		{
			amount = SISpawner.MaxPlayers - players;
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
				
				if (Same)
				{
					i = Available[RandomInt(0, AvailableNum)];
					
					while (spawn[i] < limit[i])
					{
						spawn[i]++;
						count++;
						SISpawner.Stack.append(i + 1);
						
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
						SISpawner.Stack.append(i + 1);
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
		if (!SISpawner.SpawnRetry)
		{
			SISpawner.SpawnRetry = 3;
			SISpawner.Stack.pop();
			
			printl("SI Spawner Warning: Stop Retrying...");
			return true;
		}
			
		if (SISpawner.Stack.len())
		{
			local zclass = SISpawner.Stack.pop();
			if (HelperLib.SpawnZombie(zclass))
			{
				return true;
			}
			else
			{
				printl("SI Spawner Warning: Fail to spawn SI. Retry...");
				
				foreach (SI in HelperLib.GetInfectedBots())
				{
					if (!HelperLib.IsAlive(SI))
						SendToServerConsole("kick " + SI.GetPlayerName());
				}
				
				SISpawner.SpawnRetry--;
				SISpawner.Stack.append(zclass);
				return true;
			}
		}
		else
		{
			SISpawner.SpawnRetry = 3;
			
			if (SISpawner.Settings.ReCountDown == 0)
				SISpawner.CountDown = SISpawner.Settings.Interval;
			
			if(SISpawner.Settings.DirMaxSI > 0)
			{
				if(SISpawner.Settings.SpawnSame)
				{
					DirChangeLimit();
				}
				else
				{
					local table = 
					{
						BoomerLimit = SISpawner.Settings.BoomerLimit,
						ChargerLimit = SISpawner.Settings.ChargerLimit,
						HunterLimit = SISpawner.Settings.HunterLimit,
						JockeyLimit = SISpawner.Settings.JockeyLimit,
						SmokerLimit = SISpawner.Settings.SmokerLimit,
						SpitterLimit = SISpawner.Settings.SpitterLimit,
					}
					
					//Prevent game from crashing
					if(table.BoomerLimit > 5)
						table.BoomerLimit = 5;
					if(table.ChargerLimit > 5)
						table.ChargerLimit = 5;
					if(table.HunterLimit > 5)
						table.HunterLimit = 5;
					if(table.JockeyLimit > 5)
						table.JockeyLimit = 5;
					if(table.SmokerLimit > 5)
						table.SmokerLimit = 5;
					if(table.SpitterLimit > 5)
						table.SpitterLimit = 5;
					
					foreach(name, value in table)
						SessionOptions[name] <- value;
				}
			}
		}
		
		return false;
	}
	
	DirChangeLimit = function()
	{
		if(SISpawner.Stack.len())
			return true;
		
		local arr = 
		[
			""
			"SmokerLimit",
			"BoomerLimit",
			"HunterLimit",
			"SpitterLimit",
			"JockeyLimit",
			"ChargerLimit",
		];
		
		for(local i = 1; i <= 6; i++)
			SessionOptions[arr[i]] <- 0;
				
		local limits = 
		{
			[1] = SISpawner.Settings.SmokerLimit, [2] = SISpawner.Settings.BoomerLimit,
			[3] = SISpawner.Settings.HunterLimit, [4] = SISpawner.Settings.SpitterLimit,
			[5] = SISpawner.Settings.JockeyLimit, [6] = SISpawner.Settings.ChargerLimit
		}
		
		local available = []
		local num = 0;
		
		foreach(zclass, lim in limits)
		{
			if(lim >= 0)
				available.append(zclass);
		}
		
		while(num < SessionOptions.cm_MaxSpecials)
		{
			if(!available.len())
				break;
			
			local ran = RandomInt(0, available.len()-1);
			local amount = limits[available[ran]];
			
			if(num + amount > SessionOptions.cm_MaxSpecials)
				amount = SISpawner.Settings.DirMaxSI - num;
			
			SessionOptions[arr[available[ran]]] <- amount;
			available.remove(ran);
			num += amount;
		}
		
		return true;
	}
	
	SpawnCountDown = function()
	{
		if (SISpawner.BlockSpawn)
			return true;
			
		SISpawner.CountDown--;
		SISpawner.ForceRespawn--;
		
		//ClientPrint(null, HUD_PRINTTALK, SISpawner.CountDown.tostring());
		
		if (!SISpawner.ForceRespawn)
		{
			foreach (SI in HelperLib.GetInfectedBots())
			{
				if (SI.GetZombieType() == 8)
					continue;
				HelperLib.KillPlayer(SI);
				SendToServerConsole("kick " + SI.GetPlayerName());
			}
			
			SISpawner.ForceRespawn = SISpawner.Settings.Interval + 30;
			SISpawner.CountDown = 0;
		}
		
		if (!SISpawner.CountDown)
		{
			if(SISpawner.Stack.len())
			{
				SISpawner.CountDown++;
				return true;
			}
			foreach (SI in HelperLib.GetInfectedBots())
			{
				if (!HelperLib.IsPlayerAlive(SI))
					SendToServerConsole("kick " + SI.GetPlayerName());
			}
			
			if(SISpawner.Settings.DirMaxSI > 0)
			{
				SessionOptions.SmokerLimit <- 0;
				SessionOptions.BoomerLimit <- 0;
				SessionOptions.HunterLimit <- 0;
				SessionOptions.SpitterLimit <- 0;
				SessionOptions.JockeyLimit <- 0;
				SessionOptions.ChargerLimit <- 0;
			}
			
			SISpawner.FillStack(SISpawner.Settings.TimMaxSI, SISpawner.Settings.SpawnSame);
			TimerLib.AddTimer(0.1, SISpawner.Spawn, null, TIMER_REPEAT);
		}
		
		return true;
	}
	
	DistanceCheck = function()
	{
		local curdist = GetAverageSurvivorFlowDistance();
		//ClientPrint(null, HUD_PRINTTALK, curdist.tostring());
		
		if (curdist <= 0.0)
			return true;
			
		if(curdist - SISpawner.LastSpawnDist >= SISpawner.Settings.Distance)
		{
			if(SISpawner.Stack.len())
				return true;
			
			if(SISpawner.Settings.DirMaxSI > 0)
			{
				SessionOptions.SmokerLimit <- 0;
				SessionOptions.BoomerLimit <- 0;
				SessionOptions.HunterLimit <- 0;
				SessionOptions.SpitterLimit <- 0;
				SessionOptions.JockeyLimit <- 0;
				SessionOptions.ChargerLimit <- 0;
			}
			
			SISpawner.FillStack(SISpawner.Settings.DisMaxSI, SISpawner.Settings.SpawnSame);
			TimerLib.AddTimer(0.1, SISpawner.Spawn, null, TIMER_REPEAT);
			
			SISpawner.LastSpawnDist = curdist;
		}
		
		return true;
	}
	
	CheckFinale = function()
	{
		if (Director.IsFinale())
		{
			SISpawner.Settings.MaxSI = SISpawner.Settings.FMaxSI;
			SISpawner.Settings.DirMaxSI = SISpawner.Settings.FDirMaxSI;
			SISpawner.Settings.TimMaxSI = SISpawner.Settings.FTimMaxSI;
			SISpawner.Settings.DisMaxSI = SISpawner.Settings.FDisMaxSI;
			SISpawner.ReplaceDirector();
			
			if(SISpawner.Settings.SpawnSame && SISpawner.Settings.DirMaxSI > 0)
			{
				SISpawner.DirChangeLimit();
				TimerLib.AddTimerByName("SISpawner_DirChangeLimit", SISpawner.Settings.Interval+1.0, SISpawner.DirChangeLimit, null, TIMER_REPEAT);
			}
			else
				TimerLib.KillTimer("SISpawner_DirChangeLimit");
			
			if(SISpawner.Settings.TimMaxSI > 0)
				TimerLib.AddTimerByName("SISpawner_SpawnCountDown", 1.0, SISpawner.SpawnCountDown, null, TIMER_REPEAT);
			else
				TimerLib.KillTimer("SISpawner_SpawnCountDown");
			
			if(SISpawner.Settings.DisMaxSI > 0)
				TimerLib.AddTimerByName("SISpawner_DistanceCheck", 1.0, SISpawner.DistanceCheck, null, TIMER_REPEAT);
			else
				TimerLib.KillTimer("SISpawner_DistanceCheck");
			
			SISpawner.BlockSpawn = false;
			SISpawner.CountDown = 5;
			SISpawner.ForceRespawn = 35;
			return false;
		}
		else if (Director.AreAllSurvivorsInFinaleArea())
		{
			SISpawner.BlockSpawn = true;
		}
		else if (!SISpawner.TankCount)
		{
			SISpawner.BlockSpawn = false;
		}
		
		return true;
	}
	
	Command = 
	{
		SI = function (player)
		{
			if(Director.IsFinale())
				PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.SI, SISpawner.Settings.FMaxSI, SISpawner.Settings.Interval);
			else
				PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.SI, SISpawner.Settings.MaxSI, SISpawner.Settings.Interval);
		}
		
		List = function (player)
		{
			PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.List);
			
			foreach (n, val in SISpawner.Settings)
				PrintLib.PrintToChatEx(0.2, player, format("\"%s\" = \"%s\"", n, val.tostring()));
		}
		
		LookUp = function (player, name)
		{
			if (name.len() >= 4)
			{
				foreach (n, val in SISpawner.Settings)
				{
					if (name.tolower().slice(0, 4) == n.tolower().slice(0, 4))
					{
						PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.LookUp, n, val.tostring());
						return;
					}
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.NotFound, name);
		}
		
		Modify = function (player, name, value)
		{
			if (name.len() >= 4)
			{
				foreach (n, val in SISpawner.Settings)
				{
					if (name.tolower().slice(0, 4) == n.tolower().slice(0, 4))
					{
						local temp = value;
						
						if (temp == "true")
							temp = true;
						else if (temp == "false")
							temp = false;
						else
							temp = temp.tointeger();
							
						SISpawner.Settings[n] = temp;
						
						local FileText = FileToString(SISpawner.path);
						local NewText = FileText.slice(0, FileText.find(n)) + n + " = " + value + FileText.slice(FileText.find("\n", FileText.find(n)), FileText.len());
						StringToFile(SISpawner.path, NewText);
						
						if (SISpawner.Settings.Enable)
						{
							SISpawner.ReplaceDirector();
							
							if ("CloneEvents" in SISpawner)
							{
								::SISpawnerEvents <- ::SISpawner.CloneEvents;
								delete ::SISpawner.CloneEvents;
								__CollectEventCallbacks(::SISpawnerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
								
								if (Director.HasAnySurvivorLeftSafeArea())
								{
									if(SISpawner.Settings.SpawnSame && SISpawner.Settings.DirMaxSI > 0)
									{
										SISpawner.DirChangeLimit();
										TimerLib.AddTimerByName("SISpawner_DirChangeLimit", SISpawner.Settings.Interval+1.0, SISpawner.DirChangeLimit, null, TIMER_REPEAT);
									}
									
									if(SISpawner.Settings.TimMaxSI > 0)
										TimerLib.AddTimerByName("SISpawner_SpawnCountDown", 1.0, SISpawner.SpawnCountDown, null, TIMER_REPEAT);
										
									if(SISpawner.Settings.DisMaxSI > 0)
										TimerLib.AddTimerByName("SISpawner_DistanceCheck", 1.0, SISpawner.DistanceCheck, null, TIMER_REPEAT);
									
									if (SISpawner.Settings.FinaleSpawnBlock && HelperLib.IsFinalMap())
										TimerLib.AddTimerByName("SISpawner_CheckFinale", 1.0, SISpawner.CheckFinale, null, TIMER_REPEAT);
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
								
								TimerLib.KillTimer("SISpawner_DirChangeLimit");
								TimerLib.KillTimer("SISpawner_SpawnCountDown");
								TimerLib.KillTimer("SISpawner_CheckFinale");
								TimerLib.KillTimer("SISpawner_DistanceCheck");
							}
						}
						
						PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.Modify, n, value);
						return;
					}
				}
			}
			
			PrintLib.TPrintToChatEx(0.1, player, SISpawner.Phrases.NotFound, name);
		}
	}
}

::SISpawnerGeneralEvents <-
{
    OnGameEvent_round_start_post_nav = function (params)
    {
		local maxplayers = Convars.GetFloat("sv_maxplayers");
		if (maxplayers != null)
			SISpawner.MaxPlayers = maxplayers.tointeger();
		
		SISpawner.LoadSettings();
		SISpawner.LoadAdmins();
		SISpawner.LoadPhrases();
		
		if (!SISpawner.Settings.Enable)
		{
			::SISpawner.CloneEvents <- clone(::SISpawnerEvents);
			delete ::SISpawnerEvents;
			SISpawner.RestoreDirector();
		}
		
		SISpawnerGeneralEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}
::SISpawnerEvents <-
{	
	OnGameEvent_player_left_safe_area = function (params)
    {
		SISpawner.ReplaceDirector();
		
        SISpawner.CountDown = SISpawner.Settings.InitialDelay;
		SISpawner.ForceRespawn = SISpawner.CountDown + 30;
		
		if(SISpawner.Settings.SpawnSame && SISpawner.Settings.DirMaxSI > 0)
		{
			SISpawner.DirChangeLimit();
			TimerLib.AddTimerByName("SISpawner_DirChangeLimit", SISpawner.Settings.Interval+1.0, SISpawner.DirChangeLimit, null, TIMER_REPEAT);
		}
		
		if(SISpawner.Settings.TimMaxSI > 0)
			TimerLib.AddTimerByName("SISpawner_SpawnCountDown", 1.0, SISpawner.SpawnCountDown, null, TIMER_REPEAT);
			
		if(SISpawner.Settings.DisMaxSI > 0)
			TimerLib.AddTimerByName("SISpawner_DistanceCheck", 1.0, SISpawner.DistanceCheck, null, TIMER_REPEAT);
		
		if (SISpawner.Settings.FinaleSpawnBlock && HelperLib.IsFinalMap())
			TimerLib.AddTimerByName("SISpawner_CheckFinale", 1.0, SISpawner.CheckFinale, null, TIMER_REPEAT);
    }
	
	OnGameEvent_player_hurt = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if ((Player.IsSurvivor() && "attackerentid" in params) || Player.GetZombieType() == 8)
			return;
		
		if (SISpawner.ForceRespawn < (SISpawner.Settings.Interval + 30))
			SISpawner.ForceRespawn += 5;
	}
	
	OnGameEvent_player_death = function (params)
    {
		if (!("userid" in params))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (Player.IsSurvivor())
			return;
		
		if (SISpawner.Settings.ReCountDown == 1)
		{
			if (SISpawner.CountDown < 0)
			{
				SISpawner.CountDown = SISpawner.Settings.Interval;
			}
		}
		else if (SISpawner.Settings.ReCountDown == 2)
		{
			if (SISpawner.CountDown < 0)
			{
				foreach (SI in HelperLib.GetInfectedPlayers())
				{
					if (SI.GetZombieType() == 8)
						continue;
						
					if (HelperLib.IsPlayerAlive(SI))
						return;
				}
				
				SISpawner.CountDown = SISpawner.Settings.Interval;
			}
		}
    }
	
	OnGameEvent_tank_spawn = function (params)
    {
		SISpawner.TankCount++;
		
		if (SISpawner.TankCount != 1)
			return;
			
		switch(SISpawner.Settings.WithTank)
		{
			case 0:
			{
				SISpawner.BlockSpawn = true;
				break;
			}
			case 1:
			{
				SISpawner.BlockSpawn = true;
				
				local lim = 
				{
					BoomerLimit = SISpawner.Settings.BoomerLimit,
					ChargerLimit = SISpawner.Settings.ChargerLimit,
					HunterLimit = SISpawner.Settings.HunterLimit,
					JockeyLimit = SISpawner.Settings.JockeyLimit,
					SmokerLimit = SISpawner.Settings.SmokerLimit,
					SpitterLimit = SISpawner.Settings.SpitterLimit
				}
				
				//Prevent game from crashing
				foreach(name, val in lim)
				{
					if (val > 5)
						lim[name] = 5;
				}
				
				local max = SISpawner.Settings.DirMaxSI + SISpawner.Settings.TimMaxSI;
				if(max > SISpawner.Settings.MaxSI)
					max = SISpawner.Settings.MaxSI;
					
				if(SISpawner.Settings.SpawnSame)
				{
					local table = 
					{
						cm_SpecialRespawnInterval = SISpawner.Settings.Interval,
						SpecialRespawnInterval = SISpawner.Settings.Interval,
						cm_MaxSpecials = max,
						MaxSpecials = max,
					}
					
					foreach(name, value in table)
					{
						SessionOptions[name] <- value;
					}
					
					DirChangeLimit();
				}
				else
				{
					local table = 
					{
						cm_SpecialRespawnInterval = SISpawner.Settings.Interval,
						SpecialRespawnInterval = SISpawner.Settings.Interval,
						cm_MaxSpecials = max,
						MaxSpecials = max,
						BoomerLimit = lim.BoomerLimit,
						ChargerLimit = lim.ChargerLimit,
						HunterLimit = lim.HunterLimit,
						JockeyLimit = lim.JockeyLimit,
						SmokerLimit = lim.SmokerLimit,
						SpitterLimit = lim.SpitterLimit
					}
					
					foreach(name, value in table)
					{
						SessionOptions[name] <- value;
					}
				}
				
				break;
			}
			default:
				break;
		}
	}
	
	OnGameEvent_tank_killed = function (params)
    {
		SISpawner.TankCount--;
		
		if (SISpawner.TankCount <= 0)
		{
			switch(SISpawner.Settings.WithTank)
			{
				case 0:
				{
					SISpawner.BlockSpawn = false;
					SISpawner.CountDown = RandomInt(1, 5);
					SISpawner.ForceRespawn = 35;
					break;
				}
				case 1:
				{
					SISpawner.BlockSpawn = false;
					SISpawner.CountDown = RandomInt(1, 5);
					SISpawner.ForceRespawn = 35;
					SISpawner.ReplaceDirector();
					break;
				}
				default:
				{
					break;
				}
			}
		}
	}
	
	OnGameEvent_round_end = function (params)
	{
		TimerLib.KillTimer("SISpawner_DirChangeLimit");
		TimerLib.KillTimer("SISpawner_SpawnCountDown");
		TimerLib.KillTimer("SISpawner_CheckFinale");
		TimerLib.KillTimer("SISpawner_DistanceCheck");
	}
	OnGameEvent_map_transition = function (params)
	{
		TimerLib.KillTimer("SISpawner_DirChangeLimit");
		TimerLib.KillTimer("SISpawner_SpawnCountDown");
		TimerLib.KillTimer("SISpawner_CheckFinale");
		TimerLib.KillTimer("SISpawner_DistanceCheck");
	}
	OnGameEvent_mission_lost = function (params)
	{
		TimerLib.KillTimer("SISpawner_DirChangeLimit");
		TimerLib.KillTimer("SISpawner_SpawnCountDown");
		TimerLib.KillTimer("SISpawner_CheckFinale");
		TimerLib.KillTimer("SISpawner_DistanceCheck");
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		TimerLib.KillTimer("SISpawner_DirChangeLimit");
		TimerLib.KillTimer("SISpawner_SpawnCountDown");
		TimerLib.KillTimer("SISpawner_CheckFinale");
		TimerLib.KillTimer("SISpawner_DistanceCheck");
	}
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