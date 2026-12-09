/*
	Keep Temp Health on Heal Success by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::KeepTempHealthOnHealSuccess <-
{
	Settings = 
	{
		Overflow = 1
		TotalMax = 0.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("KeepTempHealthOnHealSuccess/Settings", KeepTempHealthOnHealSuccess.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"Overflow = 1"
				"TotalMax = 0.0"
			]
			HelperLib.SaveTable("KeepTempHealthOnHealSuccess/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in KeepTempHealthOnHealSuccess.Settings)
				{
					KeepTempHealthOnHealSuccess.Settings[name] = val;
				}
			}
		}
		
		KeepTempHealthOnHealSuccess.Settings.Overflow = !!KeepTempHealthOnHealSuccess.Settings.Overflow;
		
		KeepTempHealthOnHealSuccess.Settings.TotalMax = KeepTempHealthOnHealSuccess.Settings.TotalMax.tofloat();
		
		delete LoadSettings;
	}
	
	HealthRecords = {}
}

::KeepTempHealthOnHealSuccessEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		KeepTempHealthOnHealSuccess.LoadSettings();
		
		KeepTempHealthOnHealSuccessEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_weapon_drop = function (params)
	{
		if("item" in params	&& params.item == "first_aid_kit" && params.userid in KeepTempHealthOnHealSuccess.HealthRecords)
		{
			local Target = GetPlayerFromUserID(KeepTempHealthOnHealSuccess.HealthRecords[params.userid].TargetID);
			if(!Target)
				return;
			
			KeepTempHealthOnHealSuccess.HealthRecords[params.userid].TempHealth = Target.GetHealthBuffer();
			KeepTempHealthOnHealSuccess.HealthRecords[params.userid].GameTime = Time();
		}
	}
	
	OnGameEvent_heal_begin = function (params)
	{
		KeepTempHealthOnHealSuccess.HealthRecords[params.userid] <- 
		{
			GameTime = 0.0
			TargetID = params.subject
			TempHealth = 0.0
		}
	}
	
	OnGameEvent_heal_success = function (params)
	{
		if(params.userid in KeepTempHealthOnHealSuccess.HealthRecords)
		{
			//double check
			if(params.subject == KeepTempHealthOnHealSuccess.HealthRecords[params.userid].TargetID && 
			(Time() - KeepTempHealthOnHealSuccess.HealthRecords[params.userid].GameTime) < 0.01)
			{
				local Target = GetPlayerFromUserID(params.subject);
				if(!Target)
					return;
				
				local temp_health = KeepTempHealthOnHealSuccess.HealthRecords[params.userid].TempHealth;
				
				local max = KeepTempHealthOnHealSuccess.Settings.Overflow ? 200.0 : (Target.GetMaxHealth() - Target.GetHealth()).tofloat();
				
				if(temp_health < 0.0)
					temp_health = 0.0;
				else if (temp_health > max)
					temp_health = max;
				
				if(KeepTempHealthOnHealSuccess.Settings.TotalMax > 0.0)
				{
					local over = KeepTempHealthOnHealSuccess.Settings.TotalMax - Target.GetHealth().tofloat() - temp_health;
					if(over < 0.0)
						temp_health += over;
				}
				
				Target.SetHealthBuffer(temp_health);
			}
		}
	}
}

__CollectEventCallbacks(::KeepTempHealthOnHealSuccessEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);