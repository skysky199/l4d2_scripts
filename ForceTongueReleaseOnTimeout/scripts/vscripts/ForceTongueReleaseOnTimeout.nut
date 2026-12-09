/*
	Force Tongue Release on Timeout by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::ForceTongueReleaseOnTimeout <-
{
	tongue_victim_max_speed_ratio = 2.0 / 175.0
	
	Settings = 
	{
		TimeMul = 2.0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ForceTongueReleaseOnTimeout/Settings", ForceTongueReleaseOnTimeout.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"TimeMul = 2.0"
			]
			
			HelperLib.SaveTable("ForceTongueReleaseOnTimeout/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in ForceTongueReleaseOnTimeout.Settings)
				{
					ForceTongueReleaseOnTimeout.Settings[setting] = val;
				}
			}
		}
		
		ForceTongueReleaseOnTimeout.Settings.TimeMul = ForceTongueReleaseOnTimeout.Settings.TimeMul.tofloat();
		
		delete LoadSettings;
	}
}

::ForceTongueReleaseOnTimeoutEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ForceTongueReleaseOnTimeout.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		local tongue_victim_max_speed = Convars.GetFloat(""tongue_victim_max_speed"");
		if(tongue_victim_max_speed <= 0.0)
			tongue_victim_max_speed = 0.01
		
		::ForceTongueReleaseOnTimeout.tongue_victim_max_speed_ratio <- ForceTongueReleaseOnTimeout.Settings.TimeMul / tongue_victim_max_speed;
		", 1.0, null, Entities.First());
		
		ForceTongueReleaseOnTimeoutEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_tongue_grab = function (params)
    {
		local Smoker = GetPlayerFromUserID(params.userid);
		local Victim = GetPlayerFromUserID(params.victim);
		if(!Smoker || !Victim)
			return;
		
		local dist = (Smoker.GetOrigin() - Victim.GetOrigin()).Length();
		local duration = dist * ForceTongueReleaseOnTimeout.tongue_victim_max_speed_ratio;
		
		TimerLib.AddTimerByName("FTROT_ForceRelease" + params.userid.tostring(), duration, function()
		{
			if(Smoker.IsValid() && Victim.IsValid())
			{
				if(Victim.GetSpecialInfectedDominatingMe() == Smoker)
				{
					Smoker.Stagger(Vector(0.0,0.0,0.0));
					NetProps.SetPropFloat(Smoker, "m_staggerTimer.m_timestamp", Time());
				}
			}
			return false;
		});
	}
	
	OnGameEvent_choke_start = function (params)
    {
		TimerLib.RemoveTimer("FTROT_ForceRelease" + params.userid.tostring());
	}
	
	OnGameEvent_choke_end = function (params)
    {
		local Smoker = GetPlayerFromUserID(params.userid);
		local Victim = "victim" in params ? GetPlayerFromUserID(params.victim) : null;
		if(!Smoker || !Victim)
			return;
		
		if(Victim.GetSpecialInfectedDominatingMe() == Smoker)
			ForceTongueReleaseOnTimeoutEvents.OnGameEvent_tongue_grab(params);
	}
}

__CollectEventCallbacks(::ForceTongueReleaseOnTimeoutEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);