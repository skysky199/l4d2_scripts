/*
	No Temp Health Decay by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

if(!("NoTempHealthDecayCache" in getroottable()))
	::NoTempHealthDecayCache <- {};

::NoTempHealthDecay <-
{
	Settings = 
	{
		Situation = 0
		UseConVar = true
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("NoTempHealthDecay/Settings", NoTempHealthDecay.Settings.len());
		
		if(table == null)
			HelperLib.SaveTable("NoTempHealthDecay/Settings", NoTempHealthDecay.Settings);
		else
		{
			foreach(setting, val in table)
			{
				if (setting in NoTempHealthDecay.Settings)
				{
					NoTempHealthDecay.Settings[setting] = val;
				}
			}
		}
		
		NoTempHealthDecay.Settings.Situation = NoTempHealthDecay.Settings.Situation.tointeger();
		
		delete LoadSettings;
	}
}

::NoTempHealthDecayEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		NoTempHealthDecay.LoadSettings();
		
		if(NoTempHealthDecay.Settings.UseConVar)
		{
			if(!NoTempHealthDecayCache.len())
			{
				if(!("pain_pills_decay_rate" in NoTempHealthDecayCache))
					NoTempHealthDecayCache.pain_pills_decay_rate <- Convars.GetFloat("pain_pills_decay_rate"); //Default value is 0.27
				if(!("survivor_incap_decay_rate" in NoTempHealthDecayCache))
					NoTempHealthDecayCache.survivor_incap_decay_rate <- Convars.GetFloat("survivor_incap_decay_rate");//Default value is 3.0
			}
			
			if (Director.HasAnySurvivorLeftSafeArea())
				return;
			
			Convars.SetValue("pain_pills_decay_rate", 0.0);
			Convars.SetValue("survivor_incap_decay_rate", 0.0);
			
			NoTempHealthDecayEvents.OnGameEvent_player_hurt = function (params) {}
		}
		else
		{
			TimerLib.AddTimerByName("NoTempHealthDecay_LockTemp", 0.01, function()
			{
				local time = Time();
				foreach(player in HelperLib.GetAliveSurvivors())
				{
					NetProps.SetPropFloat(player, "m_healthBufferTime", time);
				}
					
				return true;
			}, null, TIMER_REPEAT);
		}
		
		NoTempHealthDecayEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_hurt = function (params)
	{
		local type = "type" in params ? params.type : 0;
		if(type == 131072)//DMG_POISON
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			if(Player.IsSurvivor() && Player.IsIncapacitated())
			{
				Player.SetHealth(Player.GetHealth() + params.dmg_health);
			}
		}
	}
	
	OnGameEvent_door_open = function (params)
	{
		if (Director.HasAnySurvivorLeftSafeArea())
			return;
		
		if (NoTempHealthDecay.Settings.Situation == 2)
		{
			if ("checkpoint" in params)
			{
				if (params.checkpoint)
				{
					if(NoTempHealthDecay.Settings.UseConVar)
					{
						foreach(player in HelperLib.GetAliveSurvivors())
							player.SetHealthBuffer(player.GetHealthBuffer());
						
						Convars.SetValue("pain_pills_decay_rate", NoTempHealthDecayCache.pain_pills_decay_rate);
						Convars.SetValue("survivor_incap_decay_rate", NoTempHealthDecayCache.survivor_incap_decay_rate);
					}
					else
					{
						TimerLib.KillTimer("NoTempHealthDecay_LockTemp");
					}
					
					delete ::NoTempHealthDecay;
					delete ::NoTempHealthDecayEvents;
				}
			}
		}
	}
	
	OnGameEvent_door_unlocked = function (params)
	{
		if (Director.HasAnySurvivorLeftSafeArea())
			return;
		
		if (NoTempHealthDecay.Settings.Situation == 1)
		{
			if ("checkpoint" in params)
			{
				if (params.checkpoint)
				{
					if(NoTempHealthDecay.Settings.UseConVar)
					{
						foreach(player in HelperLib.GetAliveSurvivors())
							player.SetHealthBuffer(player.GetHealthBuffer());
						
						Convars.SetValue("pain_pills_decay_rate", NoTempHealthDecayCache.pain_pills_decay_rate);
						Convars.SetValue("survivor_incap_decay_rate", NoTempHealthDecayCache.survivor_incap_decay_rate);
					}
					else
					{
						TimerLib.KillTimer("NoTempHealthDecay_LockTemp");
					}
					
					delete ::NoTempHealthDecay;
					delete ::NoTempHealthDecayEvents;
				}
			}
		}
	}
	
	OnGameEvent_player_left_safe_area = function (params)
    {
		if(NoTempHealthDecay.Settings.UseConVar)
		{
			foreach(player in HelperLib.GetAliveSurvivors())
				player.SetHealthBuffer(player.GetHealthBuffer());
			
			Convars.SetValue("pain_pills_decay_rate", NoTempHealthDecayCache.pain_pills_decay_rate);
			Convars.SetValue("survivor_incap_decay_rate", NoTempHealthDecayCache.survivor_incap_decay_rate);
		}
		else
		{
			TimerLib.KillTimer("NoTempHealthDecay_LockTemp");
		}
		
		delete ::NoTempHealthDecay;
		delete ::NoTempHealthDecayEvents;
    }
}

__CollectEventCallbacks(::NoTempHealthDecayEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);