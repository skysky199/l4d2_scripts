/*
	Spitter Death Acid Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::SpitterDeathAcidModifier <-
{
	Settings = 
	{
		AcidMode = 1
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("SpitterDeathAcidModifier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"AcidMode = 1"
			]
			HelperLib.SaveTable("SpitterDeathAcidModifier/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in SpitterDeathAcidModifier.Settings)
				{
					SpitterDeathAcidModifier.Settings[name] = val;
				}
			}
		}
		
		SpitterDeathAcidModifier.Settings.AcidMode = SpitterDeathAcidModifier.Settings.AcidMode.tointeger();
		
		delete LoadSettings;
	}
}

::SpitterDeathAcidModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		SpitterDeathAcidModifier.LoadSettings();
		
		SpitterDeathAcidModifierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_spit_burst = function (params)
	{
		local Entity = EntIndexToHScript(params.subject);
		if(!Entity)
			return;
		
		if(Entity.ValidateScriptScope())
			Entity.GetScriptScope().SpitterDeathAcidModifier_FromPrj <- true;
	}
	
	OnGameEvent_spitter_killed = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local pos = Player.GetOrigin();
		
		TimerLib.AddTimer(0.0, function(mode)
		{
			if(!Player.IsValid())
				Player = null;
			
			switch(mode)
			{
				case 0:
				{
					local pos_ent;
					local ent = Player;
					while(ent = Entities.FindByClassname(ent, "insect_swarm"))
					{
						if(Player && Player != ent.GetOwnerEntity())
							continue;
						if(ent.ValidateScriptScope() && "SpitterDeathAcidModifier_FromPrj" in ent.GetScriptScope())
							continue;
						
						NetProps.SetPropInt(ent, "m_fireCount", 0);
						ent.Kill();
					}
					
					break;
				}
				case 1:
				{
					local IsAny = false;
					local pos_ent;
					local ent = Player;
					while(ent = Entities.FindByClassname(ent, "insect_swarm"))
					{
						if(Player && Player != ent.GetOwnerEntity())
							continue;
						if(ent.ValidateScriptScope() && "SpitterDeathAcidModifier_FromPrj" in ent.GetScriptScope())
							continue;
						
						NetProps.SetPropInt(ent, "m_fireCount", 0);
						ent.Kill();
						
						pos = ent.GetOrigin();
						IsAny = true;
					}
					
					if(IsAny)
					{
						DropSpit(pos);
						if(Player)
						{
							ent = Entities.FindByClassnameNearest("spitter_projectile", pos, 10.0);
							if(ent)
								NetProps.SetPropEntity(ent, "m_hThrower", Player);
						}
					}
					
					break;
				}
			}
			
			return false;
		}, this.AcidMode);
	}.bindenv(::SpitterDeathAcidModifier.Settings)
}

__CollectEventCallbacks(::SpitterDeathAcidModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);