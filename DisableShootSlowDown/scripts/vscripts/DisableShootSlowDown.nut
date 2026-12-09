/*
	Disable Shoot Slow Down by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage_Post_Player");

::ShootSlowDown <-
{
	Settings = 
	{
		IsTankOnly = true
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("DisableShootSlowDown/Settings");
		
		if (table == null)
		{
			HelperLib.SaveTable("DisableShootSlowDown/Settings", ShootSlowDown.Settings);
		}
		else
		{
			foreach(setting, val in table)
			{
				if (setting in ShootSlowDown.Settings)
					ShootSlowDown.Settings[setting] = val;
			}
		}
		
		if(ShootSlowDown.Settings.IsTankOnly)
		{
			if ("ShootSlowDown" in EventLib.OnTakeDamage_Post.Specials_Tank)
				delete EventLib.OnTakeDamage_Post.Specials_Tank.ShootSlowDown;
			
			EventLib.OnTakeDamage_Post.Tank.ShootSlowDown <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
			{
				NetProps.SetPropFloat(Victim, "m_flVelocityModifier", 1.0);
			}
		}
		else
		{
			if ("ShootSlowDown" in EventLib.OnTakeDamage_Post.Tank)
				delete EventLib.OnTakeDamage_Post.Tank.ShootSlowDown;
			
			EventLib.OnTakeDamage_Post.Specials_Tank.ShootSlowDown <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
			{
				NetProps.SetPropFloat(Victim, "m_flVelocityModifier", 1.0);
			}
		}
		
		delete LoadSettings;
	}
}

::ShootSlowDownEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ShootSlowDown.LoadSettings();
		
		delete ::ShootSlowDownEvents;
		delete ::ShootSlowDown;
	}
}

__CollectEventCallbacks(::ShootSlowDownEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);