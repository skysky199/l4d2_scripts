/*
	Safe Finale Before Starting by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::SaferFinale <-
{
	HasSet = false
	
	TempOptions = {}
	
	Buffer = 5
	
	CheckFinale = function ()
	{
		if (Director.IsFinale())
		{
			if (SaferFinale.HasSet)
			{
				SaferFinale.HasSet = false;
				
				local table =
				{
					BoomerLimit = 0,
					ChargerLimit = 0,
					HunterLimit = 0,
					JockeyLimit = 0,
					SmokerLimit = 0,
					SpitterLimit = 0,
					NoMobSpawns = true
				}
					
				foreach(name, val in table)
				{
					if (name in SaferFinale.TempOptions)
					{
						SessionOptions[name] <- SaferFinale.TempOptions[name];
					}
					else
					{
						SessionOptions[name] <- 0;
						delete SessionOptions[name];
					}
				}
			}
			
			return false;
			delete::SaferFinale;
			delete::SaferFinaleEvents;
		}
		else if (Director.AreAllSurvivorsInFinaleArea())
		{
			SaferFinale.Buffer = 5;
			
			if (!SaferFinale.HasSet)
			{
				SaferFinale.HasSet = true;
				
				local table =
				{
					BoomerLimit = 0,
					ChargerLimit = 0,
					HunterLimit = 0,
					JockeyLimit = 0,
					SmokerLimit = 0,
					SpitterLimit = 0,
					NoMobSpawns = true
				}
				
				foreach(name, val in table)
				{
					if (name in SessionOptions)
					{
						SaferFinale.TempOptions[name] <- SessionOptions[name];
					}
					SessionOptions[name] <- val;
				}
			}
		}
		else if (SaferFinale.HasSet)
		{
			if (SaferFinale.Buffer)
			{
				SaferFinale.Buffer--;
				return true;
			}
			
			SaferFinale.HasSet = false;
			SaferFinale.Buffer = 5;
			
			local table =
			{
				BoomerLimit = 0,
				ChargerLimit = 0,
				HunterLimit = 0,
				JockeyLimit = 0,
				SmokerLimit = 0,
				SpitterLimit = 0,
				NoMobSpawns = true
			}
				
			foreach(name, val in table)
			{
				if (name in SaferFinale.TempOptions)
				{
					SessionOptions[name] <- SaferFinale.TempOptions[name];
				}
				else
				{
					SessionOptions[name] <- 0;
					delete SessionOptions[name];
				}
			}
			
			SaferFinale.TempOptions.clear();
		}
		
		return true;
	}
}

::SaferFinaleEvents <-
{
	OnGameEvent_player_left_safe_area = function (params)
    {
		if (HelperLib.IsFinalMap())
		{
			TimerLib.AddTimerByName("SF_CheckFinale", 1.0, SaferFinale.CheckFinale, null, TIMER_REPEAT);
			SaferFinaleEvents.OnGameEvent_player_left_safe_area = function (params) {}
		}
		else
		{
			delete::SaferFinale;
			delete::SaferFinaleEvents;
		}
    }
	OnGameEvent_finale_start = function (params)
    {
		TimerLib.KillTimer("SF_CheckFinale");
		SaferFinale.CheckFinale();
	}
	OnGameEvent_finale_radio_start = function (params)
    {
		TimerLib.KillTimer("SF_CheckFinale");
		SaferFinale.CheckFinale();
	}
}

__CollectEventCallbacks(::SaferFinaleEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);