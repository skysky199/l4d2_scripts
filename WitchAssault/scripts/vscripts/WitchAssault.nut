/*
	Witch Assault by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::WitchAssault <-
{
	Settings =
	{
		WitchBride = false
		Chance = 100
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("WitchAssault/Settings", WitchAssault.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"WitchBride = false"
				"Chance = 100"
			]
			HelperLib.SaveTable("WitchAssault/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					switch(value)
					{
						case true: case false:
						{
							Settings[name] = value;
							break;
						}
						default:
						{
							Settings[name] = value.tointeger();
							break;
						}
					}
				}
			}
			
			if (WitchAssault.Settings.Chance > 100)
				WitchAssault.Settings.Chance = 100;
			else if (WitchAssault.Settings.Chance < 0)
				WitchAssault.Settings.Chance = 0;
		}
		
		delete LoadSettings;
	}
}

::WitchAssaultEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		WitchAssault.LoadSettings();
		
		WitchAssault.TimeOfDay <- 0;
		WitchAssault.TimeOfDay = HelperLib.GetTimeOfDay();
		
		switch(WitchAssault.Settings.Chance)
		{
			case 0:
			{
				delete ::WitchAssault;
				delete ::WitchAssaultEvents;
				return;
			}
			case 100:
			{
				WitchAssaultEvents.OnGameEvent_witch_spawn = function (params)
				{
					local Witch = EntIndexToHScript(params.witchid);
					if(!Witch)
						return;
					if(NetProps.GetPropInt(Witch, "m_Gender") == 19 && !WitchAssault.Settings.WitchBride)
						return;
					
					local ForceAttack = function ()
					{
						if(Witch.IsValid())
						{
							local Player = Director.GetRandomSurvivor();
							if(!Player)
								return false;
							
							HelperLib.ForceWitchAttackSurvivor(Witch, Player);
						}
						return false;
					}
					
					TimerLib.AddTimer(0.2, ForceAttack);
				}
				
				break;
			}
			default:
				break;
		}
		
		WitchAssaultEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_witch_spawn = function (params)
	{
		local Witch = EntIndexToHScript(params.witchid);
		if(!Witch)
			return;
		if(NetProps.GetPropInt(Witch, "m_Gender") == 19 && !WitchAssault.Settings.WitchBride)
			return;
		if (RandomInt(0, 99) >= WitchAssault.Settings.Chance)
			return;
		
		local ForceAttack = function ()
		{
			if(Witch.IsValid())
			{
				local Player = Director.GetRandomSurvivor();
				if(!Player)
					return false;
				
				HelperLib.ForceWitchAttackSurvivor(Witch, Player);
			}
			return false;
		}
		
		TimerLib.AddTimer(0.2, ForceAttack);
	}
}

__CollectEventCallbacks(::WitchAssaultEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);