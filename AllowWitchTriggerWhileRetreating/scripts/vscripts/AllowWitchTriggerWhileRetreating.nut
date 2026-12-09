/*
	Allow Witch Trigger While Retreating by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");

::AllowWitchTriggerWhileRetreating <-
{
	Settings = 
	{
		Threshold = 150
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("AllowWitchTriggerWhileRetreating/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Threshold = 150"
			]
			HelperLib.SaveTable("AllowWitchTriggerWhileRetreating/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in AllowWitchTriggerWhileRetreating.Settings)
				{
					AllowWitchTriggerWhileRetreating.Settings[setting] = val.tointeger();
				}
			}
		}
		
		delete LoadSettings;
	}
	
	DamageCache = {}
}


::AllowWitchTriggerWhileRetreatingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowWitchTriggerWhileRetreating.LoadSettings();
		
		AllowWitchTriggerWhileRetreatingEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_witch_spawn = function (params)
	{
		local witchid = params.witchid;
		local Witch = EntIndexToHScript(witchid);
		if(Witch)
			this.DamageCache[witchid] <- {dmg = 0, witch = Witch};
	}.bindenv(::AllowWitchTriggerWhileRetreating)
	
	OnGameEvent_witch_killed = function (params)
	{
		local witchid = params.witchid;
		if(this.DamageCache.rawin(witchid))
			delete this.DamageCache[witchid];
	}.bindenv(::AllowWitchTriggerWhileRetreating)
	
	OnGameEvent_infected_hurt = function (params)
	{
		local damage = "amount" in params ? params.amount : 0;
		if(damage <= 0)
			return;
		
		local witchid = params.entityid;
		if(!this.DamageCache.rawin(witchid))
			return;
		
		local Cache = this.DamageCache[witchid];
		local Witch = EntIndexToHScript(witchid);
		if(!Witch)
			return;
		if(Witch != Cache.witch)
			return;
		
		local anim = Witch.GetSequence();
		if(anim == 5 || anim == 8 || anim == 39 || Cache.dmg > 0)
		{
			local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
			if(!Attacker)
				return;
			if(!Attacker.IsSurvivor())
				return;
			
			Cache.dmg += damage;
			if(Cache.dmg >= this.Settings.Threshold)
			{
				HelperLib.RequestFrame(function()
				{
					if(!Witch.IsValid())
						return;
					if(NetProps.GetPropInt(Witch, "m_lifeState") != 0)
						return;
					
					HelperLib.ForceWitchAttack(Witch, Attacker);
					Cache.dmg = 0;
				})
				
				Cache.dmg = -9999999;
			}
		}
	}.bindenv(::AllowWitchTriggerWhileRetreating)
}

__CollectEventCallbacks(::AllowWitchTriggerWhileRetreatingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);