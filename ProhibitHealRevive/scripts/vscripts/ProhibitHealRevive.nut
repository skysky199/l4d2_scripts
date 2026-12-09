/*
	Prohibit Heal Revive by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::ProhibitHealRevive <-
{
	Settings = 
	{
		EffectiveTarget = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ProhibitHealRevive/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("ProhibitHealRevive/Settings", ProhibitHealRevive.Settings);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in ProhibitHealRevive.Settings)
				{
					ProhibitHealRevive.Settings[setting] <- value;
				}
			}
		}
		
		delete LoadSettings;
	}
}

::ProhibitHealReviveEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ProhibitHealRevive.LoadSettings();
		
		ProhibitHealReviveEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_heal_begin = function (params)
	{
		local User = GetPlayerFromUserID(params.userid);
		if(!User)
			return;
		
		local RevivingTarget = HelperLib.GetReviveTarget(User);
		
		if (RevivingTarget)
		{
			local RevivingOwner = HelperLib.GetReviveOwner(RevivingTarget);
			
			if(!RevivingOwner)
				return;
			if(User != RevivingOwner)//Double check
				return;
			
			switch (ProhibitHealRevive.Settings.EffectiveTarget)
			{
				case 1:
				{
					if (IsPlayerABot(RevivingTarget))
						return;
					break;
				}
				case 2:
				{
					if (RevivingTarget != GetListenServerHost())
						return;
					break;
				}
				default:
				{
					break;
				}
			}
			
			HelperLib.StopReviving(User);
		}
	}
}

__CollectEventCallbacks(::ProhibitHealReviveEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);