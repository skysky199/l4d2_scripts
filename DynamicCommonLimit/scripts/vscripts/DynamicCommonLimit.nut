/*
	Dynamic Common Limit by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");

::DynamicCommonLimit <-
{
	Settings = 
	{
		Enable = 1
		Concern = 3
		CommonLimit = [30 15 20 25 30]
		MobMaxSize = [30 15 20 25 30]
		MobMinSize = [10 10 10 10 10]
		MegaMobSize = [50 35 40 45 50]
		BileMobSize = [-1]
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("DynamicCommonLimit/maps/" + Director.GetMapName());
		if (Table == null)
			Table = HelperLib.LoadTable("DynamicCommonLimit/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Enable = 1"
				"Concern = 3"
				"//surv count: def  1  2  3  4"
				"CommonLimit = [30 15 20 25 30]"
				"MobMaxSize  = [30 15 20 25 30]"
				"MobMinSize  = [10 10 10 10 10]"
				"MegaMobSize = [50 35 40 45 50]"
				"BileMobSize = [-1]"
			]
			
			HelperLib.SaveTable("DynamicCommonLimit/Settings", {}, Array);
		}
		else
		{
			if("Enable" in Table && Table.Enable)
			{
				foreach(setting, val in Table)
				{
					if (setting in DynamicCommonLimit.Settings)
					{
						if(typeof(val) == "array")
						{
							DynamicCommonLimit.Settings[setting].clear()
							foreach(s, v in val)
							{
								DynamicCommonLimit.Settings[setting].append(v.tointeger());
							}
						}
						else
						{
							DynamicCommonLimit.Settings[setting] = val;
						}
					}
				}
			}
			else
				DynamicCommonLimit.Settings.Enable = 0;
		}
		
		if(DynamicCommonLimit.Settings.Enable)
		{
			DynamicCommonLimit.Settings.Concern = DynamicCommonLimit.Settings.Concern.tointeger();
			
			if(!(DynamicCommonLimit.Settings.Concern & 2))
			{
				DynamicCommonLimitEvents.OnGameEvent_player_death = function(params){};
				DynamicCommonLimitEvents.OnGameEvent_survivor_rescued = function(params){};
				DynamicCommonLimitEvents.OnGameEvent_defibrillator_used = function(params){};
			}
		}
		
		delete LoadSettings;
	}
	
	UpdateLimit = function()
	{
		local count = 0;
		local Concern = DynamicCommonLimit.Settings.Concern;
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(!player.IsSurvivor())
				continue;
			if(Concern & 1 && IsPlayerABot(player))
				continue;
			if(Concern & 2 && (player.IsDead() || player.IsDying()))
				continue;
			
			count++;
		}
		if(count < 1)
			count = 1;
		
		local DOTable = "SessionOptions" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();
		
		local CommonLimit = count in DynamicCommonLimit.Settings.CommonLimit ? DynamicCommonLimit.Settings.CommonLimit[count] : DynamicCommonLimit.Settings.CommonLimit[0];
		local MobMaxSize  = count in DynamicCommonLimit.Settings.MobMaxSize  ? DynamicCommonLimit.Settings.MobMaxSize[count]  : DynamicCommonLimit.Settings.MobMaxSize[0];
		local MobMinSize  = count in DynamicCommonLimit.Settings.MobMinSize  ? DynamicCommonLimit.Settings.MobMinSize[count]  : DynamicCommonLimit.Settings.MobMinSize[0];
		local MegaMobSize = count in DynamicCommonLimit.Settings.MegaMobSize ? DynamicCommonLimit.Settings.MegaMobSize[count] : DynamicCommonLimit.Settings.MegaMobSize[0];
		local BileMobSize = count in DynamicCommonLimit.Settings.BileMobSize ? DynamicCommonLimit.Settings.BileMobSize[count] : DynamicCommonLimit.Settings.BileMobSize[0];
		
		if(CommonLimit < 0)
		{
			DOTable.CommonLimit <- 0;
			delete DOTable.CommonLimit;
		}
		else
		{
			DOTable.CommonLimit <- CommonLimit;
		}
		
		if(MobMaxSize < 0)
		{
			DOTable.MobMaxSize <- 0;
			delete DOTable.MobMaxSize;
		}
		else
		{
			DOTable.MobMaxSize <- MobMaxSize;
		}
		
		if(MobMinSize < 0)
		{
			DOTable.MobMinSize <- 0;
			delete DOTable.MobMinSize;
		}
		else
		{
			DOTable.MobMinSize <- MobMinSize;
		}
		
		if(MegaMobSize < 0)
		{
			DOTable.MegaMobSize <- 0;
			delete DOTable.MegaMobSize;
		}
		else
		{
			DOTable.MegaMobSize <- MegaMobSize;
		}
		
		if(BileMobSize < 0)
		{
			DOTable.BileMobSize <- 0;
			delete DOTable.BileMobSize;
		}
		else
		{
			DOTable.BileMobSize <- BileMobSize;
		}
		
		if("DirectorOptions" in DirectorScript.MapScript.ChallengeScript && "MobSpawnSize" in DirectorScript.MapScript.ChallengeScript.DirectorOptions)
			delete DirectorScript.MapScript.ChallengeScript.DirectorOptions.MobSpawnSize;
		if("DirectorOptions" in DirectorScript.MapScript.LocalScript && "MobSpawnSize" in DirectorScript.MapScript.LocalScript.DirectorOptions)
			delete DirectorScript.MapScript.LocalScript.DirectorOptions.MobSpawnSize;
		if("DirectorOptions" in DirectorScript.MapScript && "MobSpawnSize" in DirectorScript.MapScript.DirectorOptions)
			delete DirectorScript.MapScript.DirectorOptions.MobSpawnSize;
		if("DirectorOptions" in DirectorScript && "MobSpawnSize" in DirectorScript.DirectorOptions)
			delete DirectorScript.DirectorOptions.MobSpawnSize;
	}
}

::DynamicCommonLimitEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DynamicCommonLimit.LoadSettings();
		
		if(DynamicCommonLimit.Settings.Enable)
		{
			DoEntFire("!self", "RunScriptCode", "::DynamicCommonLimit.UpdateLimit()", 1.0, null, Entities.First());
		}
		else
		{
			delete ::DynamicCommonLimitEvents;
			delete ::DynamicCommonLimit;
			
			return;
		}
		
		DynamicCommonLimitEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team == 2)
		{
			DoEntFire("!self", "RunScriptCode", "::DynamicCommonLimit.UpdateLimit()", 0.1, null, Entities.First());
		}
	}
	
	OnGameEvent_player_death = function (params)
	{
		local Player = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		if(Player)
		{
			if(Player.IsSurvivor())
			{
				DoEntFire("!self", "RunScriptCode", "::DynamicCommonLimit.UpdateLimit()", 0.1, null, Entities.First());
			}
		}
	}
	
	OnGameEvent_survivor_rescued = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "::DynamicCommonLimit.UpdateLimit()", 0.1, null, Entities.First());
	}
	
	OnGameEvent_defibrillator_used = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "::DynamicCommonLimit.UpdateLimit()", 0.1, null, Entities.First());
	}
}

__CollectEventCallbacks(::DynamicCommonLimitEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);