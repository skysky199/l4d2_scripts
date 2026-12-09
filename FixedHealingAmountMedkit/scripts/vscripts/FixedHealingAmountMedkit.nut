/*
	Fixed Healing Amount Medkit by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::FixedHealingAmountMedkit <-
{
	Settings = 
	{
		Amount = 80
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("FixedHealingAmountMedkit/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Amount = 80"
			]
			HelperLib.SaveTable("FixedHealingAmountMedkit/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in FixedHealingAmountMedkit.Settings)
				{
					FixedHealingAmountMedkit.Settings[name] = val;
				}
			}
		}
		
		FixedHealingAmountMedkit.Settings.Amount = FixedHealingAmountMedkit.Settings.Amount.tointeger();
		
		delete LoadSettings;
	}
	
	first_aid_kit_max_heal = 100
}

::FixedHealingAmountMedkitEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		FixedHealingAmountMedkit.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		::FixedHealingAmountMedkit.first_aid_kit_max_heal <- Convars.GetFloat(""first_aid_kit_max_heal"").tointeger();
		", 1.0, null, Entities.First());
		
		FixedHealingAmountMedkitEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_heal_success = function (params)
    {
		local Target = GetPlayerFromUserID(params.subject);
		if(!Target)
			return;
		
		local NewHealth = Target.GetHealth() - params.health_restored + this.Settings.Amount;
		if(NewHealth > this.first_aid_kit_max_heal)
			NewHealth = this.first_aid_kit_max_heal;
		
		Target.SetHealth(NewHealth);
    }.bindenv(::FixedHealingAmountMedkit)
}

__CollectEventCallbacks(::FixedHealingAmountMedkitEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);