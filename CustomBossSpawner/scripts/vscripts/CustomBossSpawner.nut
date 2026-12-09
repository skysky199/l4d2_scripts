/*
	Custom Boss Spawner by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnFinaleStart");
IncludeScript("EventLib/OnSpawn");

::CustomBossSpawner <-
{
	Settings = 
	{
		DisableScript = false
		DisableOnFinale = 3
		DisableDirector = 3 //1 = disable witch, 2 = disable tank, 4 = prohibit witch, 8 = prohibit tank
		Synchronous = 0
		TankSuicideRespawn = 0
		TankReinforcement = 0
		EndIsRescueCloset = false
		OnEscapeRoute =
		{
			Witch = false
			Tank = false
		}
		ManualSearch = 
		{
			Witch =
			{
				Sitting = false
				Wandering = false
			}
			Tank =
			{
				Normal = false
				Ambush = false
			}
		}
		SearchDistance = 
		{
			Witch =
			{
				Sitting = [1500 3500]
				Wandering = [1500 3500]
			}
			Tank = 
			{
				Normal = [1500 3500]
				Ambush = [1500 3500]
				Surprising = [0 7000]
			}
		}
		RoundLimit = 
		{
			Witch =
			{
				Total = 99
				Sitting = 99
				Wandering = 99
			}
			Tank = 
			{
				Total = 99
				Normal = 99
				Ambush = 99
				Surprising = 99
			}
		}
		WaveLimit = 
		{
			Witch =
			{
				Total = 99
				Sitting = 99
				Wandering = 99
			}
			Tank = 
			{
				Total = 99
				Normal = 99
				Ambush = 99
				Surprising = 99
			}
		}
		Times = 
		{
			Witch = [0 1]
			Tank = [0 1]
		}
		Amount = 
		{
			Witch = [1 2]
			Tank = [1 2]
		}
		Threshold = 
		{
			Witch = [10 90]
			Tank = [10 90]
		}
		MinInterval = 
		{
			Witch = 40
			Tank = 40
		}
		MercyLevel =
		{
			Witch = 0
			Tank = 0
		}
	}
	
	Distance = 
	{
		Witch = []
		Tank = []
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("CustomBossSpawner/Maps/" + Director.GetMapName());
		if (Table == null)
			Table = HelperLib.LoadTable("CustomBossSpawner/Settings", CustomBossSpawner.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"DisableScript = false"
				"DisableOnFinale = 3"
				"DisableDirector = 3"
				"Synchronous = 0"
				"TankSuicideRespawn = 0"
				"TankReinforcement = 0"
				"EndIsRescueCloset = false"
				"OnEscapeRoute =" 
				"{"
				"	Witch = false"
				"	Tank = false"
				"}"
				"ManualSearch ="
				"{"
				"	Witch ="
				"	{"
				"		Sitting = false"
				"		Wandering = false"
				"	}"
				"	Tank ="
				"	{"
				"		Normal = false"
				"		Ambush = false"
				"	}"
				"}"
				"SearchDistance ="
				"{"
				"	Witch ="
				"	{"
				"		Sitting = [1500 3500]"
				"		Wandering = [1500 3500]"
				"	}"
				"	Tank ="
				"	{"
				"		Normal = [1500 3500]"
				"		Ambush = [1500 3500]"
				"		Surprising = [0 7000]"
				"	}"
				"}"
				"RoundLimit ="
				"{"
				"	Witch ="
				"	{"
				"		Total = 99"
				"		Sitting = 99"
				"		Wandering = 99"
				"	}"
				"	Tank ="
				"	{"
				"		Total = 99"
				"		Normal = 99"
				"		Ambush = 99"
				"		Surprising = 99"
				"	}"
				"}"
				"WaveLimit ="
				"{"
				"	Witch ="
				"	{"
				"		Total = 99"
				"		Sitting = 99"
				"		Wandering = 99"
				"	}"
				"	Tank ="
				"	{"
				"		Total = 99"
				"		Normal = 99"
				"		Ambush = 99"
				"		Surprising = 99"
				"	}"
				"}"
				"Times ="
				"{"
				"	Witch = [0 1]"
				"	Tank = [0 1]"
				"}"
				"Amount =" 
				"{"
				"	Witch = [1 2]"
				"	Tank = [1 2]"
				"}"
				"Threshold ="
				"{"
				"	Witch = [10 90]"
				"	Tank = [10 90]"
				"}"
				"MinInterval ="
				"{"
				"	Witch = 40"
				"	Tank = 40"
				"}"
				"MercyLevel ="
				"{"
				"	Witch = 0"
				"	Tank = 0"
				"}"
			]
			HelperLib.SaveTable("CustomBossSpawner/Settings", {}, Array);
		}
		else if ("DisableScript" in Table)
		{
			foreach(setting, val in Table)
			{
				if (setting in CustomBossSpawner.Settings)
				{
					CustomBossSpawner.Settings[setting] = val;
				}
			}
		}
		else//Compatible with older versions
		{
			if(Table.ByDirector)
			{
				CustomBossSpawner.Settings.DisableScript = true;
				return;
			}
			
			if("ByDirector" in Table)
				CustomBossSpawner.Settings.DisableScript = Table.ByDirector;
			if("DisableDirector" in Table)
				CustomBossSpawner.Settings.DisableDirector = Table.DisableDirector;
			if("Synchronous" in Table)
				CustomBossSpawner.Settings.Synchronous = Table.Synchronous;
			if("TankMaxDistance" in Table)
			{
				if(Table.TankMaxDistance > 0.0)
				{
					CustomBossSpawner.Settings.ManualSearch.Tank.Normal = true;
					CustomBossSpawner.Settings.SearchDistance.Tank.Normal = [Table.TankMaxDistance*0.75 Table.TankMaxDistance];
				}
			}
			
			CustomBossSpawner.Settings.RoundLimit.Tank.Surprising = 0;
			
			if("TotalSpawnLimit" in Table)
			{
				CustomBossSpawner.Settings.RoundLimit.Witch.Total = Table.TotalSpawnLimit[0] + Table.TotalSpawnLimit[1];
				CustomBossSpawner.Settings.RoundLimit.Witch.Sitting = Table.TotalSpawnLimit[0];
				CustomBossSpawner.Settings.RoundLimit.Witch.Wandering = Table.TotalSpawnLimit[1];
				CustomBossSpawner.Settings.RoundLimit.Tank.Total = Table.TotalSpawnLimit[2] + Table.TotalSpawnLimit[3];
				CustomBossSpawner.Settings.RoundLimit.Tank.Normal = Table.TotalSpawnLimit[2];
				CustomBossSpawner.Settings.RoundLimit.Tank.Ambush = Table.TotalSpawnLimit[3];
			}
			
			CustomBossSpawner.Settings.WaveLimit.Tank.Surprising = 0;
			
			if("SpawnLimit" in Table)
			{
				CustomBossSpawner.Settings.WaveLimit.Witch.Total = Table.SpawnLimit[0] + Table.SpawnLimit[1];
				CustomBossSpawner.Settings.WaveLimit.Witch.Sitting = Table.SpawnLimit[0];
				CustomBossSpawner.Settings.WaveLimit.Witch.Wandering = Table.SpawnLimit[1];
				CustomBossSpawner.Settings.WaveLimit.Tank.Total = Table.SpawnLimit[2] + Table.SpawnLimit[3];
				CustomBossSpawner.Settings.WaveLimit.Tank.Normal = Table.SpawnLimit[2];
				CustomBossSpawner.Settings.WaveLimit.Tank.Ambush = Table.SpawnLimit[3];
				
				if(CustomBossSpawner.Settings.WaveLimit.Witch.Sitting == 0)
					CustomBossSpawner.Settings.WaveLimit.Witch.Sitting = -1;
				if(CustomBossSpawner.Settings.WaveLimit.Witch.Wandering == 0)
					CustomBossSpawner.Settings.WaveLimit.Witch.Wandering = -1;
				if(CustomBossSpawner.Settings.WaveLimit.Tank.Normal == 0)
					CustomBossSpawner.Settings.WaveLimit.Tank.Normal = -1;
				if(CustomBossSpawner.Settings.WaveLimit.Tank.Ambush == 0)
					CustomBossSpawner.Settings.WaveLimit.Tank.Ambush = -1;
			}
			
			if("WitchTimes" in Table)
				CustomBossSpawner.Settings.Times.Witch = Table.WitchTimes;
			if("TankTimes" in Table)
				CustomBossSpawner.Settings.Times.Tank = Table.TankTimes;
			
			if("WitchAmount" in Table)
				CustomBossSpawner.Settings.Amount.Witch = Table.WitchAmount;
			if("TankAmount" in Table)
				CustomBossSpawner.Settings.Amount.Tank = Table.TankAmount;
				
			if("WitchThreshold" in Table)
				CustomBossSpawner.Settings.Threshold.Witch = Table.WitchThreshold;
			if("TankThreshold" in Table)
				CustomBossSpawner.Settings.Threshold.Tank = Table.TankThreshold;
				
			if("WitchMinInterval" in Table)
				CustomBossSpawner.Settings.MinInterval.Witch = Table.WitchMinInterval;
			if("TankMinInterval" in Table)
				CustomBossSpawner.Settings.MinInterval.Tank = Table.TankMinInterval;
			if("MercyLevel" in Table)
			{
				CustomBossSpawner.Settings.MercyLevel.Witch = Table.MercyLevel;
				CustomBossSpawner.Settings.MercyLevel.Tank = Table.MercyLevel;
			}
		}
		
		local temp;
		
		foreach(setting, v in CustomBossSpawner.Settings)
		{
			if (typeof(v) == "table" || typeof(v) == "array")
			{
				foreach(n, va in v)
				{
					if(typeof(va) == "array" || typeof(va) == "table")
					{
						foreach(na, val in va)
						{
							if(typeof(val) == "array" || typeof(val) == "table")
							{
								foreach(nam, valu in val)
								{
									
									CustomBossSpawner.Settings[setting][n][na][nam] = valu.tointeger();
								}
							}
							else
								CustomBossSpawner.Settings[setting][n][na] = val.tointeger();
						}
					}
					else
						CustomBossSpawner.Settings[setting][n] = va.tointeger();
				}
			}
			else
				CustomBossSpawner.Settings[setting] = v.tointeger();
		}
		
		if(CustomBossSpawner.Settings.TankSuicideRespawn == 1)
		{
			CustomBossSpawnerEvents.OnGameEvent_tank_killed = function (params)
			{
				if("attacker" in params)
				{
					if(params.attacker == params.userid)
					{
						local Player = GetPlayerFromUserID(params.userid);
						if(!Player)
							return;
						if(!IsPlayerABot(Player))
							return;
						
						local temp = "PreferredSpecialDirection" in SessionOptions ? SessionOptions.PreferredSpecialDirection : null;
						
						if(CustomBossSpawner.Settings.ManualSearch.Tank.Ambush)
						{
							CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0], CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank, true));
						}
						else
						{
							SessionOptions.PreferredSpecialDirection <- SPAWN_BEHIND_SURVIVORS;
							if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
							{
								EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
								HelperLib.SpawnZombie(8);
								delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
							}
							else
								HelperLib.SpawnZombie(8);
						}
						
						if(temp != null)
							SessionOptions.PreferredSpecialDirection <- temp;
						else if ("PreferredSpecialDirection" in SessionOptions)
							delete SessionOptions.PreferredSpecialDirection;
					}
				}
			}
		}
		else if (CustomBossSpawner.Settings.TankSuicideRespawn == 2)
		{
			CustomBossSpawnerEvents.OnGameEvent_tank_killed = function (params)
			{
				if("attacker" in params)
				{
					if(params.attacker == params.userid)
					{
						local Player = GetPlayerFromUserID(params.userid);
						if(!Player)
							return;
						if(!IsPlayerABot(Player))
							return;
						
						local temp = "PreferredSpecialDirection" in SessionOptions ? SessionOptions.PreferredSpecialDirection : null;
						
						if(CustomBossSpawner.Settings.ManualSearch.Tank.Normal)
						{
							CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0], CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank));
						}
						else
						{
							SessionOptions.PreferredSpecialDirection <- SPAWN_SPECIALS_IN_FRONT_OF_SURVIVORS;
							if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
							{
								EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
								HelperLib.SpawnZombie(8);
								delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
							}
							else
								HelperLib.SpawnZombie(8);
						}
						
						if(temp != null)
							SessionOptions.PreferredSpecialDirection <- temp;
						else if ("PreferredSpecialDirection" in SessionOptions)
							delete SessionOptions.PreferredSpecialDirection;
					}
				}
			}
		}
		else if (CustomBossSpawner.Settings.TankSuicideRespawn == 3)
		{
			CustomBossSpawnerEvents.OnGameEvent_tank_killed = function (params)
			{
				if("attacker" in params)
				{
					if(params.attacker == params.userid)
					{
						local Player = GetPlayerFromUserID(params.userid);
						if(!Player)
							return;
						if(!IsPlayerABot(Player))
							return;
						
						local temp = "PreferredSpecialDirection" in SessionOptions ? SessionOptions.PreferredSpecialDirection : null;
						
						if(RandomInt(0,1))
						{
							if(CustomBossSpawner.Settings.ManualSearch.Tank.Normal)
							{
								CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0], CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank));
							}
							else
							{
								SessionOptions.PreferredSpecialDirection <- SPAWN_SPECIALS_IN_FRONT_OF_SURVIVORS;
								if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
								{
									EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
									HelperLib.SpawnZombie(8);
									delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
								}
								else
									HelperLib.SpawnZombie(8);
							}
						}
						else
						{
							if(CustomBossSpawner.Settings.ManualSearch.Tank.Ambush)
							{
								CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0], CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank, true));
							}
							else
							{
								SessionOptions.PreferredSpecialDirection <- SPAWN_BEHIND_SURVIVORS;
								if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
								{
									EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
									HelperLib.SpawnZombie(8);
									delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
								}
								else
									HelperLib.SpawnZombie(8);
							}
						}
						
						if(temp != null)
							SessionOptions.PreferredSpecialDirection <- temp;
						else if ("PreferredSpecialDirection" in SessionOptions)
							delete SessionOptions.PreferredSpecialDirection;
					}
				}
			}
		}
		
		CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[0] = CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[0].tofloat();
		CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[1] = CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[1].tofloat();
		
		if(CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[0] > CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[1])
		{
			temp = CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[1];
			CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[1] = CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[0];
			CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[0] = temp;
		}
		
		CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[0] = CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[0].tofloat();
		CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[1] = CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[1].tofloat();
		
		if(CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[0] > CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[1])
		{
			temp = CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[1];
			CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[1] = CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[0];
			CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[0] = temp;
		}
		
		CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0] = CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0].tofloat();
		CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1] = CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1].tofloat();
		
		if(CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0] > CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1])
		{
			temp = CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1];
			CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1] = CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0];
			CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0] = temp;
		}
		
		CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0] = CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0].tofloat();
		CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1] = CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1].tofloat();
		
		if(CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0] > CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1])
		{
			temp = CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1];
			CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1] = CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0];
			CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0] = temp;
		}
		
		CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[0] = CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[0].tofloat();
		CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[1] = CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[1].tofloat();
		
		if(CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[0] > CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[1])
		{
			temp = CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[1];
			CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[1] = CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[0];
			CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[0] = temp;
		}
		
		if(CustomBossSpawner.Settings.Times.Tank[0] > CustomBossSpawner.Settings.Times.Tank[1])
		{
			temp = CustomBossSpawner.Settings.Times.Tank[1];
			CustomBossSpawner.Settings.Times.Tank[1] = CustomBossSpawner.Settings.Times.Tank[0];
			CustomBossSpawner.Settings.Times.Tank[0] = temp;
		}
		
		if(CustomBossSpawner.Settings.Amount.Tank[0] > CustomBossSpawner.Settings.Amount.Tank[1])
		{
			temp = CustomBossSpawner.Settings.Amount.Tank[1];
			CustomBossSpawner.Settings.Amount.Tank[1] = CustomBossSpawner.Settings.Amount.Tank[0];
			CustomBossSpawner.Settings.Amount.Tank[0] = temp;
		}
		
		if(CustomBossSpawner.Settings.Threshold.Tank[0] > CustomBossSpawner.Settings.Threshold.Tank[1])
		{
			temp = CustomBossSpawner.Settings.Threshold.Tank[1];
			CustomBossSpawner.Settings.Threshold.Tank[1] = CustomBossSpawner.Settings.Threshold.Tank[0];
			CustomBossSpawner.Settings.Threshold.Tank[0] = temp;
		}
		
		if(CustomBossSpawner.Settings.Times.Witch[0] > CustomBossSpawner.Settings.Times.Witch[1])
		{
			temp = CustomBossSpawner.Settings.Times.Witch[1];
			CustomBossSpawner.Settings.Times.Witch[1] = CustomBossSpawner.Settings.Times.Witch[0];
			CustomBossSpawner.Settings.Times.Witch[0] = temp;
		}
		
		if(CustomBossSpawner.Settings.Amount.Witch[0] > CustomBossSpawner.Settings.Amount.Witch[1])
		{
			temp = CustomBossSpawner.Settings.Amount.Witch[1];
			CustomBossSpawner.Settings.Amount.Witch[1] = CustomBossSpawner.Settings.Amount.Witch[0];
			CustomBossSpawner.Settings.Amount.Witch[0] = temp;
		}
		
		if(CustomBossSpawner.Settings.Threshold.Witch[0] > CustomBossSpawner.Settings.Threshold.Witch[1])
		{
			temp = CustomBossSpawner.Settings.Threshold.Witch[1];
			CustomBossSpawner.Settings.Threshold.Witch[1] = CustomBossSpawner.Settings.Threshold.Witch[0];
			CustomBossSpawner.Settings.Threshold.Witch[0] = temp;
		}
		
		//Select threshold
		
		local Threshold_Witch = [];
		local Threshold_Tank = [];
		
		switch(CustomBossSpawner.Settings.Synchronous)
		{
			case 1:
			{
				local times = RandomInt(CustomBossSpawner.Settings.Times.Witch[0], CustomBossSpawner.Settings.Times.Witch[1]);
		
				for(local i = 0; i < times; i++)
					Threshold_Witch.append(RandomInt(CustomBossSpawner.Settings.Threshold.Witch[0], CustomBossSpawner.Settings.Threshold.Witch[1]));
					
				Threshold_Witch.sort();
				Threshold_Tank = clone(Threshold_Witch);
				
				break;
			}
			case 2:
			{
				local times = RandomInt(CustomBossSpawner.Settings.Times.Tank[0], CustomBossSpawner.Settings.Times.Tank[1]);
		
				for(local i = 0; i < times; i++)
					Threshold_Tank.append(RandomInt(CustomBossSpawner.Settings.Threshold.Tank[0], CustomBossSpawner.Settings.Threshold.Tank[1]));
				
				Threshold_Tank.sort();
				Threshold_Witch = clone(Threshold_Tank);
				
				break;
			}
			default:
			{
				local times = RandomInt(CustomBossSpawner.Settings.Times.Witch[0], CustomBossSpawner.Settings.Times.Witch[1]);
		
				for(local i = 0; i < times; i++)
					Threshold_Witch.append(RandomInt(CustomBossSpawner.Settings.Threshold.Witch[0], CustomBossSpawner.Settings.Threshold.Witch[1]));
					
				Threshold_Witch.sort();
				
				times = RandomInt(CustomBossSpawner.Settings.Times.Tank[0], CustomBossSpawner.Settings.Times.Tank[1]);
		
				for(local i = 0; i < times; i++)
					Threshold_Tank.append(RandomInt(CustomBossSpawner.Settings.Threshold.Tank[0], CustomBossSpawner.Settings.Threshold.Tank[1]));
				
				Threshold_Tank.sort();
				break;
			}
		}
		
		local pos = -1;
		
		foreach(idx, thr in Threshold_Witch)
		{
			if(thr >= CustomBossSpawner.Settings.Threshold.Witch[0] && thr <= CustomBossSpawner.Settings.Threshold.Witch[1])
			{
				if(pos >= 0)
				{
					if(thr != CustomBossSpawner.Distance.Witch[pos] && (thr - CustomBossSpawner.Distance.Witch[pos]) >= CustomBossSpawner.Settings.MinInterval.Witch)
					{
						CustomBossSpawner.Distance.Witch.append(thr);
						pos++;
					}
				}
				else
				{
					CustomBossSpawner.Distance.Witch.append(thr);
					pos++;
				}
			}
		}
		
		pos = -1;
		
		foreach(idx, thr in Threshold_Tank)
		{
			if(thr >= CustomBossSpawner.Settings.Threshold.Tank[0] && thr <= CustomBossSpawner.Settings.Threshold.Tank[1])
			{
				if(pos >= 0)
				{
					if(thr != CustomBossSpawner.Distance.Tank[pos] && (thr - CustomBossSpawner.Distance.Tank[pos]) >= CustomBossSpawner.Settings.MinInterval.Tank)
					{
						CustomBossSpawner.Distance.Tank.append(thr);
						pos++;
					}
				}
				else
				{
					CustomBossSpawner.Distance.Tank.append(thr);
					pos++;
				}
			}
		}
		
		delete LoadSettings;
	}
	
	GetSpawningArray = function(who)
	{
		if(CustomBossSpawner.Settings.RoundLimit[who].Total <= 0)
			return [];
		
		local limit = clone(CustomBossSpawner.Settings.WaveLimit[who]);
		if(limit.Total <= 0)
			return [];
		
		local amount = RandomInt(CustomBossSpawner.Settings.Amount[who][0], CustomBossSpawner.Settings.Amount[who][1]);
		if(amount <= 0)
			return [];
		local level = CustomBossSpawner.GetSurvivorsLevel();
		if(level < CustomBossSpawner.Settings.MercyLevel[who])
			return [];
			
		foreach(n, v in limit)
		{
			if(CustomBossSpawner.Settings.RoundLimit[who][n] < limit[n])
				limit[n] = CustomBossSpawner.Settings.RoundLimit[who][n];
		}
		
		local ret = [];
		local count = amount;
		
		if(who[0] == 'T')
		{
			while(count > 0)
			{
				count--;
				
				if (limit.Normal > 0)
				{
					ret.append(0);
					limit.Normal--;
				}
				
				if (limit.Ambush > 0)
				{
					limit.Ambush--;
					ret.append(1);
				}
				
				if (limit.Surprising > 0)
				{
					limit.Surprising--;
					ret.append(2);
				}
			}
		}
		else
		{
			while(count > 0)
			{
				count--;
				
				if (limit.Sitting > 0)
				{
					ret.append(0);
					limit.Sitting--;
				}
				
				if (limit.Wandering > 0)
				{
					limit.Wandering--;
					ret.append(1);
				}
			}
		}
		
		local length;
			
		while((length = ret.len()) > limit.Total)
		{
			ret.remove(RandomInt(0, length-1));
		}
		while((length = ret.len()) > amount)
		{
			ret.remove(RandomInt(0, length-1));
		}
		
		return ret;
	}
	
	SpawnZombie = function(typ, pos = null)
	{
		//local maxsi = "cm_MaxSpecials" in SessionOptions ? SessionOptions.cm_MaxSpecials : null;
		//SessionOptions.cm_MaxSpecials <- 111;
		
		local tanklimit = "cm_TankLimit" in SessionOptions ? SessionOptions.cm_TankLimit : null;
		SessionOptions.cm_TankLimit <- 111;
		
		//local witchlimit = "cm_WitchLimit" in SessionOptions ? SessionOptions.cm_WitchLimit : null;
		//SessionOptions.cm_WitchLimit <- 111;
		
		local tbl = {type = typ};
		local ret;
		
		if(pos == null)
		{
			ret = ZSpawn(tbl);
		}
		else
		{
			tbl.pos <- pos;
			
			EventLib.OnSpawn.Tank.CustomBossSpawner_ForcePosition <- function(Player, PlayerID)
			{
				Player.SetOrigin(pos);
			}
			
			ret = ZSpawn(tbl);
			
			delete EventLib.OnSpawn.Tank.CustomBossSpawner_ForcePosition;
		}
		
		/*
		if (maxsi == null)
			delete SessionOptions.cm_MaxSpecials;
		else
			SessionOptions.cm_MaxSpecials = maxsi;
		*/
		
		if (tanklimit == null)
			delete SessionOptions.cm_TankLimit;
		else
			SessionOptions.cm_TankLimit = tanklimit;
		
		/*
		if (witchlimit == null)
			delete SessionOptions.cm_MaxSpecials;
		else
			SessionOptions.cm_MaxSpecials = witchlimit;
		*/
	}
	
	CheckFlowDistance = function()
	{
		local flowdist = GetCurrentFlowDistanceForPlayer(Director.GetRandomSurvivor()).tointeger()*100/CustomBossSpawner.MaxFlowDistance;
		local empty = true;
		local level = -1;
		
		if(CustomBossSpawner.Distance.Tank.len())
		{
			empty = false;
			
			if(flowdist >= CustomBossSpawner.Distance.Tank[0])
			{
				local SpawningArray = CustomBossSpawner.GetSpawningArray("Tank");
				
				local temp = "PreferredSpecialDirection" in SessionOptions ? SessionOptions.PreferredSpecialDirection : null;
				
				if(SpawningArray.len() >= 1)
				{
					if(CustomBossSpawner.Settings.TankReinforcement == 1)
					{
						CustomBossSpawner.Settings.RoundLimit.Tank.Total--;
						
						local InitTank = SpawningArray.pop();
						switch(InitTank)
						{
							case 0:
							{
								if(CustomBossSpawner.Settings.ManualSearch.Tank.Normal)
								{
									CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0], CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank));
								}
								else
								{
									SessionOptions.PreferredSpecialDirection <- SPAWN_SPECIALS_IN_FRONT_OF_SURVIVORS;
									if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
									{
										EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
										HelperLib.SpawnZombie(8);
										delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
									}
									else
										HelperLib.SpawnZombie(8);
								}
								
								CustomBossSpawner.Settings.RoundLimit.Tank.Normal--;
								
								break;
							}
							case 1:
							{
								if(CustomBossSpawner.Settings.ManualSearch.Tank.Ambush)
								{
									CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0], CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank, true));
								}
								else
								{
									SessionOptions.PreferredSpecialDirection <- SPAWN_BEHIND_SURVIVORS;
									if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
									{
										EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
										HelperLib.SpawnZombie(8);
										delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
									}
									else
										HelperLib.SpawnZombie(8);
								}
								
								CustomBossSpawner.Settings.RoundLimit.Tank.Ambush--;
								break;
							}
							case 2:
							{
								local pos = CustomBossSpawner.GetRandomRescueClosetPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[0], CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[1]);
								if(pos)
								{
									EventLib.OnSpawn.Tank.CustomBossSpawner_SurprisingTank <- CustomBossSpawner.SurprisingTank;
									HelperLib.SpawnZombie(8, pos);
									delete EventLib.OnSpawn.Tank.CustomBossSpawner_SurprisingTank;
								}
								
								CustomBossSpawner.Settings.RoundLimit.Tank.Surprising--;
								break;
							}
						}
						
						CustomBossSpawner.Reinforcement(clone(SpawningArray), true);
						
						SpawningArray.clear();
						
					}
					else if(CustomBossSpawner.Settings.TankReinforcement == 2)
					{
						local sparr = clone(SpawningArray);
						local Tank = null;
						
						foreach(tank in HelperLib.GetTanks())
						{
							if(IsPlayerABot(tank) && !tank.IsDead() && !tank.IsDying())
							{
								Tank = tank;
								break;
							}
						}
						
						if(Tank)
						{
							local CheckVisible = function(spawningarray)
							{
								if(!Tank.IsValid())
								{
									CustomBossSpawner.Reinforcement(spawningarray);
									return false;
								}
								if (Tank.IsDead() || Tank.IsDying() || Tank.IsIncapacitated() || NetProps.GetPropInt(Tank, "m_hasVisibleThreats"))
								{
									CustomBossSpawner.Reinforcement(spawningarray);
									return false;
								}
								
								return true;
							}
							
							TimerLib.AddTimer(2.0, CheckVisible, sparr, TIMER_REPEAT);
						}
						else
						{
							EventLib.OnSpawn.Tank.CustomBossSpawner_InitTank <- function(Tank, TankID)
							{
								local CheckVisible = function(spawningarray)
								{
									if(!Tank.IsValid())
									{
										CustomBossSpawner.Reinforcement(spawningarray);
										return false;
									}
									if (Tank.IsDead() || Tank.IsDying() || Tank.IsIncapacitated() || NetProps.GetPropInt(Tank, "m_hasVisibleThreats"))
									{
										CustomBossSpawner.Reinforcement(spawningarray);
										return false;
									}
									
									return true;
								}
								
								TimerLib.AddTimer(2.0, CheckVisible, sparr, TIMER_REPEAT);
								
								delete EventLib.OnSpawn.Tank.CustomBossSpawner_InitTank;
							}
						}
						
						SpawningArray.clear();
					}
				}
				
				foreach(idx, typ in SpawningArray)
				{
					CustomBossSpawner.Settings.RoundLimit.Tank.Total--;
					
					switch(typ)
					{
						case 0:
						{
							if(CustomBossSpawner.Settings.ManualSearch.Tank.Normal)
							{
								CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0], CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank));
							}
							else
							{
								SessionOptions.PreferredSpecialDirection <- SPAWN_SPECIALS_IN_FRONT_OF_SURVIVORS;
								if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
								{
									EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
									HelperLib.SpawnZombie(8);
									delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
								}
								else
									HelperLib.SpawnZombie(8);
							}
							
							CustomBossSpawner.Settings.RoundLimit.Tank.Normal--;
							
							break;
						}
						case 1:
						{
							if(CustomBossSpawner.Settings.ManualSearch.Tank.Ambush)
							{
								CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0], CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank, true));
							}
							else
							{
								SessionOptions.PreferredSpecialDirection <- SPAWN_BEHIND_SURVIVORS;
								if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
								{
									EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
									HelperLib.SpawnZombie(8);
									delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
								}
								else
									HelperLib.SpawnZombie(8);
							}
							
							CustomBossSpawner.Settings.RoundLimit.Tank.Ambush--;
							break;
						}
						case 2:
						{
							local pos = CustomBossSpawner.GetRandomRescueClosetPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[0], CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[1]);
							if(pos)
							{
								EventLib.OnSpawn.Tank.CustomBossSpawner_SurprisingTank <- CustomBossSpawner.SurprisingTank;
								HelperLib.SpawnZombie(8, pos);
								delete EventLib.OnSpawn.Tank.CustomBossSpawner_SurprisingTank;
							}
							
							CustomBossSpawner.Settings.RoundLimit.Tank.Surprising--;
							break;
						}
					}
				}
				
				if(temp != null)
					SessionOptions.PreferredSpecialDirection <- temp;
				else if ("PreferredSpecialDirection" in SessionOptions)
					delete SessionOptions.PreferredSpecialDirection;
				
				CustomBossSpawner.Distance.Tank.remove(0);
			}
		}
		
		if(CustomBossSpawner.Distance.Witch.len())
		{
			empty = false;
			
			if(flowdist >= CustomBossSpawner.Distance.Witch[0])
			{
				local SpawningArray = CustomBossSpawner.GetSpawningArray("Witch");
				
				local DelaySpawn = function(Type)
				{
					local temp = "PreferredSpecialDirection" in SessionOptions ? SessionOptions.PreferredSpecialDirection : null;
					SessionOptions.PreferredSpecialDirection <- SPAWN_IN_FRONT_OF_SURVIVORS;
					
					switch(Type)
					{
						case 0:
						{
							HelperLib.SetTimeOfDay(0);
							if(CustomBossSpawner.Settings.ManualSearch.Witch.Sitting)
								HelperLib.SpawnZombie(7, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[0], CustomBossSpawner.Settings.SearchDistance.Witch.Sitting[1], CustomBossSpawner.Settings.OnEscapeRoute.Witch));
							else
							{
								if(CustomBossSpawner.Settings.OnEscapeRoute.Witch)
								{
									EventLib.OnSpawn.Witch.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
									HelperLib.SpawnZombie(7);
									delete EventLib.OnSpawn.Witch.CustomBossSpawner_CheckEscapeRoute;
								}
								else
									HelperLib.SpawnZombie(7);
							}
							CustomBossSpawner.Settings.RoundLimit.Witch.Sitting--;
							break;
						}
						case 1:
						{
							HelperLib.SetTimeOfDay(3);
							EventLib.OnSpawn.Witch.CustomBossSpawner_CheckWandering <- CustomBossSpawner.CheckWandering;
							if(CustomBossSpawner.Settings.ManualSearch.Witch.Wandering)
								HelperLib.SpawnZombie(7, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[0], CustomBossSpawner.Settings.SearchDistance.Witch.Wandering[1], CustomBossSpawner.Settings.OnEscapeRoute.Witch));
							else
							{
								if(CustomBossSpawner.Settings.OnEscapeRoute.Witch)
								{
									EventLib.OnSpawn.Witch.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
									HelperLib.SpawnZombie(7);
									delete EventLib.OnSpawn.Witch.CustomBossSpawner_CheckEscapeRoute;
								}
								else
									HelperLib.SpawnZombie(7);
							}
							delete EventLib.OnSpawn.Witch.CustomBossSpawner_CheckWandering;
							CustomBossSpawner.Settings.RoundLimit.Witch.Wandering--;
							break;
						}
					}
					
					if(temp != null)
						SessionOptions.PreferredSpecialDirection <- temp;
					else if ("PreferredSpecialDirection" in SessionOptions)
						delete SessionOptions.PreferredSpecialDirection;
					
					return false;
				}
				
				SpawningArray.sort();
				
				foreach(idx, typ in SpawningArray)
				{
					CustomBossSpawner.Settings.RoundLimit.Witch.Total--;
					
					TimerLib.AddTimer(delay, DelaySpawn, typ);
					delay += 0.2;
				}
				
				if(TimerLib.IsTimerExist("CBS_RestoreTime"))
				{
					TimerLib.TriggerTimer("CBS_RestoreTime", true);
				}
				else
				{
					local RestoreTime = function(time)
					{
						HelperLib.SetTimeOfDay(time);
						
						return false;
					}
					
					TimerLib.AddTimerByName("CBS_RestoreTime", delay + 0.1, RestoreTime, HelperLib.GetTimeOfDay());
				}
				CustomBossSpawner.Distance.Witch.remove(0);
			}
		}
		
		if(empty)
			return false;
		return true;
	}
	
	GetSurvivorsLevel = function()
	{
		local Players = 0;
		local MaxHealth = 0;
		local Helath = 0;
		local TempHealth = 0;
		local ItemAmount = 0; //Kit = 1, Defib = 0.5, Pills = 0.5, Adren = 0.25
		local inv = {}
		
		foreach(player in HelperLib.GetSurvivors())
		{	
			Players++;
			MaxHealth += player.GetMaxHealth();
			
			if(player.IsDead() || player.IsDying())
				continue;
			if(!(player.IsIncapacitated() || player.IsHangingFromLedge()))
			{
				Helath += player.GetHealth();
				TempHealth += player.GetHealthBuffer();
			}
			
			GetInvTable(player, inv);
			if("slot3" in inv)
			{
				switch(inv.slot3.GetClassname()[7])
				{
					case 'f':
					{
						ItemAmount += 1.0;
						break;
					}
					case 'd':
					{
						ItemAmount += 0.5;
						break;
					}
				}
			}
			if("slot4" in inv)
			{
				switch(inv.slot4.GetClassname()[7])
				{
					case 'p':
					{
						ItemAmount += 0.5;
						break;
					}
					case 'a':
					{
						ItemAmount += 0.25;
						break;
					}
				}
			}
		}
		
		if(MaxHealth > 0 && Players > 0)
			return (5.0*(Helath+0.5*TempHealth)/MaxHealth + 5.0*ItemAmount/(Players*1.5)).tointeger();
		return 0;
	}
	
	CheckWandering = function(Witch, WitchID)
	{
		local Delay = function()
		{
			if(Witch.IsValid())
			{
				local furthestflow = Director.GetFurthestSurvivorFlow();
				local navAreas = {};
				NavMesh.GetNavAreasInRadius(Witch.GetOrigin(), 250.0, navAreas);
				local pos;
				local pos_saved = null;
				
				foreach(name, nav in navAreas)
				{
					if(nav.IsValidForWanderingPopulation())
					{
						pos = nav.FindRandomSpot();
						if(pos)
						{
							if(pos_saved == null)
							{
								if(GetFlowDistanceForPosition(pos) >= furthestflow)
									pos_saved = pos;
							}
							else if(pos_saved.z >= pos.z && GetFlowDistanceForPosition(pos) >= furthestflow)
								pos_saved = pos;
						}
					}
				}
				
				if(pos_saved != null)
					Witch.SetOrigin(pos_saved);
			}
		}
		
		HelperLib.RequestFrame(Delay);//Wait for CheckEscapeRoute
	}
	
	SurprisingTank = function(Player, PlayerID)
	{
		if(!IsPlayerABot(Player))
			return;
		
		HelperLib.SetRenderMode(Player, RENDER_NONE);
		
		local pos = Player.GetOrigin();
		
		local CheckVisible = function()
		{
			if(!Player.IsValid())
				return false;
			if(Player.IsDead() || Player.IsDying())
				return false;
			
			if (NetProps.GetPropInt(Player, "m_hasVisibleThreats") || (pos - Player.GetOrigin()).LengthSqr() >= 10000.0)
			{
				HelperLib.SetRenderMode(Player, RENDER_NORMAL);
				return false;
			}
			
			return true;
		}
		
		TimerLib.CreateTimer(0.01, CheckVisible, null, TIMER_REPEAT);
		
		local door = null;
		
		while((door = Entities.FindByClassnameWithin(door, "prop_door_rotating*", pos, 500.0)))
		{
			if(door.GetClassname().len() > 20)
			{
				local CheckMove = function(checkpoint_door)
				{
					if(Player.IsValid() && checkpoint_door.IsValid())
					{
						if((pos - Player.GetOrigin()).LengthSqr() >= 2500.0)
						{
							DoEntFire("!self", "SetSpeed ", "200.0", 0.0, null, checkpoint_door);
							DoEntFire("!self", "OpenAwayFrom", "!activator", 0.0, Player, checkpoint_door);
							DoEntFire("!self", "OpenAwayFrom", "!activator", 1.0, Player, checkpoint_door);
							DoEntFire("!self", "OpenAwayFrom", "!activator", 2.0, Player, checkpoint_door);
						}
						else
							return true;
					}
					
					return false;
				}
				
				TimerLib.AddTimer(1.0, CheckMove, door, TIMER_REPEAT);
			}
			else
			{
				if(!door.ValidateScriptScope())
					continue;
				
				local scope = door.GetScriptScope();
				
				scope.CBS_OnTakeDamage <- function()
				{
					if(activator && activator.IsPlayer() && activator.GetZombieType() == 8)
					{
						DoEntFire("!self", "OpenAwayFrom", "!activator", 0.0, activator, caller);
						caller.DisconnectOutput("OnTakeDamage", "CBS_OnTakeDamage");
					}
				}
				
				door.ConnectOutput("OnTakeDamage", "CBS_OnTakeDamage");
			}
		}
	}
	
	CheckEscapeRoute = function(Player, PlayerID, IsWitch = false)
	{
		if(!IsWitch && !IsPlayerABot(Player))
			return;
		
		local pos = Player.GetOrigin();
		local n = NavMesh.GetNearestNavArea(pos, 100.0, true, true);
		local ret = false;
		if(n)
		{
			foreach(name, nav in CustomBossSpawner.EscapeRouteAreas)
			{
				if(n == nav)
				{
					ret = true;
					break;
				}
			}
		}
		
		if(ret)
			return;
		
		local playerflow = GetFlowDistanceForPosition(pos);
		local navAreas = {};
		local survivor = Director.GetHighestFlowSurvivor();
		local IsBehind = false;
		local sur_pos = survivor.GetOrigin();
		local DistBetween = (pos - sur_pos).LengthSqr();
		if(!IsWitch && survivor)
			IsBehind = (playerflow > GetCurrentFlowDistanceForPlayer(Director.GetHighestFlowSurvivor()));
		
		NavMesh.GetNavAreasInRadius(pos, 2000.0, navAreas);
		
		local pos_saved = null;
		local flow;
		local diff;
		local diff_saved = 100000.0;
		
		local survivors = HelperLib.GetAliveSurvivors();
		local min_pos = 250000.0;
		
		foreach(name, nav in navAreas)
		{
			if(nav.IsSpawningAllowed() && nav.IsValidForWanderingPopulation() && !nav.IsPotentiallyVisibleToTeam(2) && (name in CustomBossSpawner.EscapeRouteAreas))
			{
				pos = nav.FindRandomSpot();
				if(pos)
				{
					local IsDistanceValid = true;
					foreach(sur in survivors)
					{
						if((sur.GetOrigin() - pos).LengthSqr() < min_pos)
						{
							IsDistanceValid = false;
							break;
						}
					}
					
					if(IsDistanceValid && CustomBossSpawner.IsPositionValid(pos))
					{
						flow = GetFlowDistanceForPosition(pos);
						diff = fabs((pos - sur_pos).LengthSqr() - DistBetween);
						if(IsBehind)
						{
							if(flow > 0.0 && flow < playerflow && diff <= diff_saved);
							{
								pos_saved = pos;
								diff_saved = diff;
							}
						}
						else
						{
							if(flow > 0.0 && flow > playerflow && diff <= diff_saved);
							{
								pos_saved = pos;
								diff_saved = diff;
							}
						}
					}
				}
			}
		}
		
		if(pos_saved)
			Player.SetOrigin(pos_saved);
	}
	
	IsPositionValid = function(pos)
	{
		local TraceTable = 
		{
			start = pos + Vector(0.0, 0.0, 100.0)
			end = pos
			mask = 33636363 //TRACE_MASK_PLAYER_SOLID
		}
		
		if (!TraceLine(TraceTable))
			return true;
		
		if(TraceTable.fraction < 0.99)
			return false;
		
		TraceTable = 
		{
			start = pos + Vector(40.0, 40.0, 40.0)
			end = pos + Vector(-40.0, -40.0, 40.0)
			mask = 33636363 //TRACE_MASK_PLAYER_SOLID
		}
		
		if (!TraceLine(TraceTable))
			return true;
		
		if(TraceTable.fraction < 0.99)
			return false;
		
		TraceTable = 
		{
			start = pos + Vector(-40.0, 40.0, 40.0)
			end = pos + Vector(40.0, -40.0, 40.0)
			mask = 33636363 //TRACE_MASK_PLAYER_SOLID
		}
		
		if (!TraceLine(TraceTable))
			return true;
		
		if(TraceTable.fraction < 0.99)
			return false;
			
		return true;
	}
	
	GetRandomPosition = function(min, max, OnEscapeRoute = false, IsBehind = false)
	{
		local player = Director.GetHighestFlowSurvivor();
		
		if(player)
		{
			local player_pos = player.GetOrigin();
			local player_nav = NavMesh.GetNearestNavArea(player_pos, 100.0, true, true);
			local nav_dist_max = max;
			local playerflow = GetFlowDistanceForPosition(player_pos);
			local navAreas = {};
			NavMesh.GetNavAreasInRadius(player_pos, max, navAreas);
			
			local pos;
			local pos_saved = [];
			local flow;
			
			local survivors = HelperLib.GetAliveSurvivors();
			local min_pos = 250000.0;
			
			if(IsBehind)
			{
				local temp = playerflow - min;
				min = playerflow - max;
				max = temp;
				
				foreach(name, nav in navAreas)
				{
					if(OnEscapeRoute)
					{
						if(!(name in CustomBossSpawner.EscapeRouteAreas))
							continue;
					}
					
					if(nav.IsSpawningAllowed() && nav.IsValidForWanderingPopulation() && !nav.IsPotentiallyVisibleToTeam(2))
					{
						if(player_nav)
						{
							local nav_dist = NavMesh.NavAreaTravelDistance(player_nav, nav, 9999.0)
							if(nav_dist < 0.0 || nav_dist > (nav_dist_max + 500.0))
								continue;
						}
						
						pos = nav.FindRandomSpot();
						if(pos)
						{
							local IsDistanceValid = true;
							foreach(sur in survivors)
							{
								if((sur.GetOrigin() - pos).LengthSqr() < min_pos)
								{
									IsDistanceValid = false;
									break;
								}
							}
							
							if(IsDistanceValid && CustomBossSpawner.IsPositionValid(pos))
							{
								flow = GetFlowDistanceForPosition(pos);
								
								if(flow >= min && flow <= max)
								{
									pos_saved.append(pos);
								}
							}
						}
					}
				}
			}
			else
			{
				min += playerflow;
				max += playerflow;
				
				foreach(name, nav in navAreas)
				{
					if(OnEscapeRoute)
					{
						if(!(name in CustomBossSpawner.EscapeRouteAreas))
							continue;
					}
					
					if(nav.IsSpawningAllowed() && nav.IsValidForWanderingPopulation() && !nav.IsPotentiallyVisibleToTeam(2))
					{
						if(player_nav)
						{
							local nav_dist = NavMesh.NavAreaTravelDistance(player_nav, nav, 9999.0)
							if(nav_dist < 0.0 || nav_dist > (nav_dist_max + 500.0))
								continue;
						}
						
						pos = nav.FindRandomSpot();
						if(pos)
						{
							local IsDistanceValid = true;
							foreach(sur in survivors)
							{
								if((sur.GetOrigin() - pos).LengthSqr() < min_pos)
								{
									IsDistanceValid = false;
									break;
								}
							}
							
							if(IsDistanceValid && CustomBossSpawner.IsPositionValid(pos))
							{
								flow = GetFlowDistanceForPosition(pos);
								
								if(flow >= min && flow <= max)
								{
									pos_saved.append(pos);
								}
							}
						}
					}
				}
			}
			
			local length = pos_saved.len();
			if(length > 0)
				return pos_saved[RandomInt(0, length-1)];
		}
		return null;
	}
	
	IsEndCheckPoint = function(nav)
	{
		if(nav.HasSpawnAttributes(NAV_SPAWN_FINALE))
			return false;
		if(!nav.HasSpawnAttributes(NAV_SPAWN_CHECKPOINT))
			return false;
		
		local pos = nav.GetCenter();
		if(GetFlowPercentForPosition(pos, false) >= 80.0)
			return true;
		
		return false;
	}
	
	GetRandomRescueClosetPosition = function(min, max)
	{
		local player = Director.GetHighestFlowSurvivor();
		
		if(player)
		{
			local player_pos = player.GetOrigin();
			local player_nav = NavMesh.GetNearestNavArea(player_pos, 100.0, true, true);
			
			//GetCurrentFlowDistanceForPlayer() != GetFlowDistanceForPosition()
			local min_flow = GetFlowDistanceForPosition(player_pos) - 500.0;
			
			local navAreas = {};
			NavMesh.GetNavAreasInRadius(player.GetOrigin(), max, navAreas);
			
			local pos;
			local pos_saved = [];
			local flow;
			
			local survivors = HelperLib.GetAliveSurvivors();
			local min_pos = 250000.0;
			
			foreach(name, nav in navAreas)
			{
				if(!nav.IsPotentiallyVisibleToTeam(2))
				{
					if((nav.IsSpawningAllowed() && nav.HasSpawnAttributes(NAV_SPAWN_RESCUE_CLOSET)) || (CustomBossSpawner.Settings.EndIsRescueCloset && CustomBossSpawner.IsEndCheckPoint(nav)))
					{
						if(player_nav)
						{
							local nav_dist = NavMesh.NavAreaTravelDistance(player_nav, nav, 9999.0)
							if(nav_dist < 0.0 || nav_dist > (max + 500.0))
								continue;
						}
						
						pos = nav.FindRandomSpot();
						if(pos)
						{
							local IsDistanceValid = true;
							foreach(sur in survivors)
							{
								if((sur.GetOrigin() - pos).LengthSqr() < min_pos)
								{
									IsDistanceValid = false;
									break;
								}
							}
							
							if(IsDistanceValid && CustomBossSpawner.IsPositionValid(pos))
							{
								flow = GetFlowDistanceForPosition(pos);
								
								if(flow >= min_flow)
									pos_saved.append(pos);
							}
						}
					}
				}
			}
			
			local length = pos_saved.len();
			
			if(length > 0)
				return pos_saved[RandomInt(0, length-1)];
		}
		return null;
	}
	
	GetNewTank = function()
	{
		foreach(tank in HelperLib.GetTanks())
		{
			if(IsPlayerABot(tank) && "GetAliveDuration" in tank)
			{
				if(tank.GetAliveDuration() <= 0.1)
				{
					return tank;
				}
			}
		}
		return null;
	}
	
	CommandTankAttack = function(Tank)
	{
		if(!Tank)
			return false;
		if(!Tank.IsValid())
			return false;
		if(!IsPlayerABot(Tank) || Tank.IsDead() || Tank.IsDying() || Tank.IsIncapacitated())
			return false;
		
		if (NetProps.GetPropInt(Tank, "m_hasVisibleThreats"))
		{
			local commands =
			{
				bot = Tank,
				cmd = BOT_CMD_RESET
			}
			CommandABot(commands);
			
			return false;
		}
		else
		{
			local dist = 0.0;
			local dist_temp = 0.0;
			local survivor = null;
			local pos;
			local pos_temp;
			local pos_tank = Tank.GetOrigin();
			
			foreach(player in HelperLib.GetAliveSurvivors())
			{
				pos_temp = player.GetOrigin();
				dist_temp = (pos_temp - pos_tank).LengthSqr();
				if(!dist || dist_temp < dist)
				{
					dist = dist_temp;
					survivor = player;
					pos = pos_temp;
				}
			}
			
			if (!survivor)
				return false;
			
			local commands =
			{
				bot = Tank,
				cmd = BOT_CMD_MOVE,
				pos = pos
			}
			CommandABot(commands);
		}
		
		return true;
	}
	
	Reinforcement = function(SpawningArray, HasInitTank = false)
	{
		if(!SpawningArray.len())
			return false;
		
		if(HasInitTank)
		{
			local Tank = CustomBossSpawner.GetNewTank();
			if(!Tank)
			{
				CustomBossSpawner.Reinforcement(SpawningArray);
				return false;
			}
			
			local CheckVisible = function()
			{
				if(!Tank.IsValid())
				{
					CustomBossSpawner.Reinforcement(SpawningArray);
					return false;
				}
				if (Tank.IsDead() || Tank.IsDying() || Tank.IsIncapacitated() || NetProps.GetPropInt(Tank, "m_hasVisibleThreats"))
				{
					CustomBossSpawner.Reinforcement(SpawningArray);
					return false;
				}
				
				return true;
			}
			TimerLib.AddTimer(2.0, CheckVisible, null, TIMER_REPEAT);
		}
		else
		{
			local temp = "PreferredSpecialDirection" in SessionOptions ? SessionOptions.PreferredSpecialDirection : null;
			
			switch(SpawningArray.pop())
			{
				case 0:
				{
					if(CustomBossSpawner.Settings.ManualSearch.Tank.Normal)
					{
						CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Normal[0], CustomBossSpawner.Settings.SearchDistance.Tank.Normal[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank));
					}
					else
					{
						SessionOptions.PreferredSpecialDirection <- SPAWN_SPECIALS_IN_FRONT_OF_SURVIVORS;
						if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
						{
							EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
							HelperLib.SpawnZombie(8);
							delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
						}
						else
							HelperLib.SpawnZombie(8);
					}
					
					CustomBossSpawner.Settings.RoundLimit.Tank.Normal--;
					
					TimerLib.AddTimer(2.0, CustomBossSpawner.CommandTankAttack, CustomBossSpawner.GetNewTank(), TIMER_REPEAT);
					
					break;
				}
				case 1:
				{
					if(CustomBossSpawner.Settings.ManualSearch.Tank.Ambush)
					{
						CustomBossSpawner.SpawnZombie(8, CustomBossSpawner.GetRandomPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[0], CustomBossSpawner.Settings.SearchDistance.Tank.Ambush[1], CustomBossSpawner.Settings.OnEscapeRoute.Tank, true));
					}
					else
					{
						SessionOptions.PreferredSpecialDirection <- SPAWN_BEHIND_SURVIVORS;
						if(CustomBossSpawner.Settings.OnEscapeRoute.Tank)
						{
							EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute <- CustomBossSpawner.CheckEscapeRoute;
							HelperLib.SpawnZombie(8);
							delete EventLib.OnSpawn.Tank.CustomBossSpawner_CheckEscapeRoute;
						}
						else
							HelperLib.SpawnZombie(8);
					}
					
					CustomBossSpawner.Settings.RoundLimit.Tank.Ambush--;
					break;
				}
				case 2:
				{
					local pos = CustomBossSpawner.GetRandomRescueClosetPosition(CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[0], CustomBossSpawner.Settings.SearchDistance.Tank.Surprising[1]);
					if(pos)
					{
						EventLib.OnSpawn.Tank.CustomBossSpawner_SurprisingTank <- CustomBossSpawner.SurprisingTank;
						HelperLib.SpawnZombie(8, pos);
						delete EventLib.OnSpawn.Tank.CustomBossSpawner_SurprisingTank;
					}
					
					CustomBossSpawner.Settings.RoundLimit.Tank.Surprising--;
					break;
				}
			}
			
			if(temp != null)
				SessionOptions.PreferredSpecialDirection <- temp;
			else if ("PreferredSpecialDirection" in SessionOptions)
				delete SessionOptions.PreferredSpecialDirection;
			
			TimerLib.AddTimer(5.0, CustomBossSpawner.Reinforcement, SpawningArray);
		}
	}
}

::CustomBossSpawnerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		CustomBossSpawner.LoadSettings();
		
		if(CustomBossSpawner.Settings.DisableScript)
		{
			delete ::CustomBossSpawnerEvents;
			delete ::CustomBossSpawner;
			return;
		}
		
		if(CustomBossSpawner.Settings.DisableDirector & 1)
		{
			SessionOptions.cm_WitchLimit <- 0;
			foreach(witch in HelperLib.GetEntities("witch"))
			{
				if(NetProps.GetPropInt(witch, "m_Gender") != 19)
					witch.Kill();
			}
		}
		if(CustomBossSpawner.Settings.DisableDirector & 2)
		{
			SessionOptions.cm_TankLimit <- 0;
			foreach(tank in HelperLib.GetTanks())
				tank.Kill();
		}
		if(CustomBossSpawner.Settings.DisableDirector & 12)
		{
			if(CustomBossSpawner.Settings.DisableDirector >= 12)
				SessionOptions.cm_ProhibitBosses <- 1;
			else if (CustomBossSpawner.Settings.DisableDirector & 4)
				SessionOptions.DisallowThreatType <- 7;
			else
				SessionOptions.DisallowThreatType <- 8;
		}
		
		TimerLib.AddTimer(1.0, CustomBossSpawner.CheckFlowDistance);
		TimerLib.AddTimer(5.0, CustomBossSpawner.CheckFlowDistance, null, TIMER_REPEAT);
		
		CustomBossSpawner.MaxFlowDistance <- GetMaxFlowDistance().tointeger();
		if(CustomBossSpawner.MaxFlowDistance <= 0)
			CustomBossSpawner.MaxFlowDistance = 1;
		
		local navAreas = {}
		CustomBossSpawner.EscapeRouteAreas <- {};
		NavMesh.GetAllAreas(navAreas);
		
		foreach(name, nav in navAreas)
		{
			if(nav.HasSpawnAttributes(NAV_SPAWN_THREAT|NAV_SPAWN_ESCAPE_ROUTE))
			{
				CustomBossSpawner.EscapeRouteAreas[name] <- nav;
			}
		}
		
		if("DO_Cache" in CustomBossSpawner)
		{
			if(CustomBossSpawner.DO_Cache == null)
			{
				SessionOptions.cm_AllowSurvivorRescue <- 0;
				delete SessionOptions.cm_AllowSurvivorRescue;
			}
			else
			{
				SessionOptions.cm_AllowSurvivorRescue <- CustomBossSpawner.DO_Cache;
			}
			
			delete CustomBossSpawner.DO_Cache;
		}
		
		CustomBossSpawnerEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	/*
	OnGameEvent_witch_spawn = function (params)
	{
		//CustomBossSpawner.CheckWandering(params);
	}
	*/
	/*
	OnGameEvent_tank_spawn = function (params)
	{
		//CustomBossSpawner.CheckEscapeRoute(GetPlayerFromUserID(params.userid), params.userid);
		//CustomBossSpawner.SurprisingTank(GetPlayerFromUserID(params.userid), params.userid);
	}
	*/
	OnGameEvent_tank_killed = function (params)
	{
		//
	}
}

__CollectEventCallbacks(::CustomBossSpawnerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnFinaleStart::Scanner::CustomBossSpawner ()
{
	if(CustomBossSpawner.Settings.DisableDirector & 1)
	{
		SessionOptions.cm_WitchLimit <- 0;
		delete SessionOptions.cm_WitchLimit;
	}
	if(CustomBossSpawner.Settings.DisableDirector & 2)
	{
		SessionOptions.cm_TankLimit <- 0;
		delete SessionOptions.cm_TankLimit;
	}
	if(CustomBossSpawner.Settings.DisableDirector & 12)
	{
		SessionOptions.DisallowThreatType <- 0;
		delete SessionOptions.DisallowThreatType;
		if(CustomBossSpawner.Settings.DisableDirector >= 12)
		{
			SessionOptions.cm_ProhibitBosses <- 0;
			delete SessionOptions.cm_ProhibitBosses;
		}
	}
	
	if(CustomBossSpawner.Settings.DisableOnFinale & 1)
	{
		delete ::CustomBossSpawnerEvents;
	}
	else if (CustomBossSpawner.Settings.DisableOnFinale & 2)
	{
		CustomBossSpawner.Distance.Tank.clear();
		CustomBossSpawner.Distance.Witch.clear();
	}
}