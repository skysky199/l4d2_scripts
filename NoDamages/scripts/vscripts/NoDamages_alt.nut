/*
	No Damages - Alternative by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::NoDamages <-
{
	Settings = 
	{
		Situation = 0
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("NoDamages/Settings");
		
		if(table == null)
			HelperLib.SaveTable("NoDamages/Settings", NoDamages.Settings);
		else
			NoDamages.Settings = table;
		
		NoDamages.Settings.Situation = NoDamages.Settings.Situation.tointeger();
		
		delete LoadSettings;
	}
}

::NoDamagesEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		NoDamages.LoadSettings();
		
		NoDamagesEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_door_open = function (params)
	{
		if (Director.HasAnySurvivorLeftSafeArea())
			return;
		
		if (NoDamages.Settings.Situation == 2)
		{
			if ("checkpoint" in params && params.checkpoint)
			{
				delete ::NoDamages;
				delete ::NoDamagesEvents;
				delete ::EventLib.OnTakeDamage.Survivor.NoDamages;
			}
		}
	}
	
	OnGameEvent_door_unlocked = function (params)
	{
		if (Director.HasAnySurvivorLeftSafeArea()) return;
		
		if (NoDamages.Settings.Situation == 1)
		{
			if ("checkpoint" in params && params.checkpoint)
			{
				delete ::NoDamages;
				delete ::NoDamagesEvents;
				delete ::EventLib.OnTakeDamage.Survivor.NoDamages;
			}
		}
	}
	
	OnGameEvent_player_left_safe_area = function (params)
    {
		delete ::NoDamages;
		delete ::NoDamagesEvents;
		delete ::EventLib.OnTakeDamage.Survivor.NoDamages;
    }
}

__CollectEventCallbacks(::NoDamagesEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage::Survivor::NoDamages (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType == 0)
		return;
	if((DamageType & DMG_FALL) || (DamageType & DMG_DROWN))
		return;
	
	damagetable.DamageDone = 0.0;
}