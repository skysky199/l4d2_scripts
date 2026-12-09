/*
	Infected Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnGiveDamage");

::InfectedDamageMultiplier <-
{
	Settings =
	{
		DifficultyOnly = -1
		Option = 1
	}
	
	Multiplier 	=
	{
		Smoker = {Claw = 1.0, Tongue = 1.0},
		Boomer = 1.0,
		Hunter = {Claw = 1.0, Pounce = 1.0},
		Spitter = {Claw = 1.0, Acid = 1.0},
		Jockey = {Claw = 1.0, Ride = 1.0},
		Charger = {Claw = 1.0, Impact = 1.0, Stumble = 1.0, Fly = 1.0, Pummel = 1.0},
		Witch = 1.0,
		Tank = {Claw = 1.0, Rock = 1.0, Prop = 1.0},
		CI = 1.0
	}
	
	function LoadSettings()
	{
		local Settings = HelperLib.LoadTable("InfectedDamageMultiplier/Settings", InfectedDamageMultiplier.Settings.len());
		if (Settings == null)
			HelperLib.SaveTable("InfectedDamageMultiplier/Settings.tbl", InfectedDamageMultiplier.Settings);
		else
		{
			foreach(setting, val in Settings)
			{
				if (setting in InfectedDamageMultiplier.Settings)
				{
					InfectedDamageMultiplier.Settings[setting] = val;
				}
			}
		}
		
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Smoker)
			delete EventLib.OnGiveDamage.Smoker.InfectedDamageMultiplier;
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Boomer)
			delete EventLib.OnGiveDamage.Boomer.InfectedDamageMultiplier;
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Hunter)
			delete EventLib.OnGiveDamage.Hunter.InfectedDamageMultiplier;
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Spitter)
			delete EventLib.OnGiveDamage.Spitter.InfectedDamageMultiplier;
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Jockey)
			delete EventLib.OnGiveDamage.Jockey.InfectedDamageMultiplier;
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Charger)
			delete EventLib.OnGiveDamage.Charger.InfectedDamageMultiplier;
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Witch)
			delete EventLib.OnGiveDamage.Witch.InfectedDamageMultiplier;
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Tank)
			delete EventLib.OnGiveDamage.Tank.InfectedDamageMultiplier;
		if("InfectedDamageMultiplier" in EventLib.OnGiveDamage.Common)
			delete EventLib.OnGiveDamage.Common.InfectedDamageMultiplier;
		
		if(InfectedDamageMultiplier.Settings.Option == 1)
			IncludeScript("InfectedDamageMultiplier/Normal");
		else if (InfectedDamageMultiplier.Settings.Option == 2)
			IncludeScript("InfectedDamageMultiplier/Advanced");
		else
			IncludeScript("InfectedDamageMultiplier/Simple");
		
		delete LoadSettings;
	}
	
	CloneFuncs = {}
}

::InfectedDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		InfectedDamageMultiplier.LoadSettings();
		InfectedDamageMultiplier.LoadMultipliers();
		
		InfectedDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_difficulty_changed = function (params)
	{
		if(InfectedDamageMultiplier.Settings.DifficultyOnly < 0)
			return;
		
		if(InfectedDamageMultiplier.Settings.DifficultyOnly == params.newDifficulty)
		{
			foreach(name, func in InfectedDamageMultiplier.CloneFuncs)
			{
				EventLib.OnGiveDamage[name].InfectedDamageMultiplier <- func;
			}
			
			InfectedDamageMultiplier.CloneFuncs = {};
		}
		else
		{
			local list =
			[
				"Smoker",
				"Boomer",
				"Hunter",
				"Spitter",
				"Jockey",
				"Charger",
				"Witch",
				"Tank",
				"Common"
			];	
			foreach(idx, name in list)
			{
				if("InfectedDamageMultiplier" in EventLib.OnGiveDamage[name])
				{
					InfectedDamageMultiplier.CloneFuncs[name] <- EventLib.OnGiveDamage[name].InfectedDamageMultiplier;
					delete EventLib.OnGiveDamage[name].InfectedDamageMultiplier;
				}
			}
		}
	}
}

__CollectEventCallbacks(::InfectedDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);