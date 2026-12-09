/*
	Stop Bot on Round Start by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/IsFirstRound");

if(Convars.GetFloat("sb_stop") == 0.0)
	Convars.SetValue("sb_stop", 123);

::StopBotOnRoundStart <-
{
	Settings = 
	{
		FirstRoundOnly = 1
		Duration = 10.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("StopBotOnRoundStart/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"FirstRoundOnly = 1"
				"Duration = 10.0"
			]
			HelperLib.SaveTable("StopBotOnRoundStart/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in StopBotOnRoundStart.Settings)
				{
					StopBotOnRoundStart.Settings[name] = val;
				}
			}
		}
		
		StopBotOnRoundStart.Settings.FirstRoundOnly = !!StopBotOnRoundStart.Settings.FirstRoundOnly;
		
		StopBotOnRoundStart.Settings.Duration = StopBotOnRoundStart.Settings.Duration.tofloat();
		if(StopBotOnRoundStart.Settings.Duration < 0.01)
			StopBotOnRoundStart.Settings.Duration = 0.01;
		
		
		delete LoadSettings;
	}
	
	CheckHuman = function(world)
	{
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(IsPlayerABot(player))
				continue;
			
			DoEntFire("!self", "RunScriptCode", "::StopBotOnRoundStart.Release()", ::StopBotOnRoundStart.Settings.Duration, null, world);
			return;
		}
		
		DoEntFire("!self", "RunScriptCode", "::StopBotOnRoundStart.CheckHuman(self)", 0.1, null, world);
	}
	
	Release = function()
	{
		if(Convars.GetFloat("sb_stop").tointeger() == 123)
			Convars.SetValue("sb_stop", 0);
		
		delete ::StopBotOnRoundStart;
		delete ::StopBotOnRoundStartEvents;
	}
}

::StopBotOnRoundStartEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		StopBotOnRoundStart.LoadSettings();
		
		if(StopBotOnRoundStart.Settings.FirstRoundOnly && !CacheLib.IsFirstRound)
		{
			StopBotOnRoundStart.Release();
			return;
		}
		
		StopBotOnRoundStart.CheckHuman(Entities.First());
		
		StopBotOnRoundStartEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::StopBotOnRoundStartEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);