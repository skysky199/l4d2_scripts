/*
	Infected Gascan Drop in Scavenge Finale by skysky199 (STEAM_1:0:56199937)
*/

if(!(IsMissionFinalMap() || Entities.FindByClassname(null, "env_outtro_stats") || Entities.FindByClassname(null, "trigger_finale")))
	return;

IncludeScript("HelperLib/HelperLib");

::InfectedGascanDropInScavengeFinale <-
{
	Settings = 
	{
		DropMax = -1
		DropChance = 
		{
			Smoker = 100
			Boomer = 100
			Hunter = 100
			Spitter = 100
			Jockey = 100
			Charger = 100
			Witch = 0
			Tank = 100
			CI = 0
		}
		Glow = 0
		GlowDuration = 0.0
		GlowColor = [255, 165, 0]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("InfectedGascanDropInScavengeFinale/Settings", InfectedGascanDropInScavengeFinale.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"DropMax = -1"
				"DropChance ="
				"{"
				"	Smoker = 100"
				"	Boomer = 100"
				"	Hunter = 100"
				"	Spitter = 100"
				"	Jockey = 100"
				"	Charger = 100"
				"	Witch = 0"
				"	Tank = 100"
				"	CI = 0"
				"}"
				"Glow = 0"
				"GlowDuration = 0.0"
				"GlowColor = [255, 165, 0]"
			]
			HelperLib.SaveTable("InfectedGascanDropInScavengeFinale/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in InfectedGascanDropInScavengeFinale.Settings)
				{
					if (typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if (n in InfectedGascanDropInScavengeFinale.Settings[name])
							{
								InfectedGascanDropInScavengeFinale.Settings[name][n] = v;
							}
						}
					}
					else
					{
						InfectedGascanDropInScavengeFinale.Settings[name] = val;
					}
				}
			}
		}
		
		InfectedGascanDropInScavengeFinale.Settings.DropMax = InfectedGascanDropInScavengeFinale.Settings.DropMax.tointeger();
		
		InfectedGascanDropInScavengeFinale.Chance[0] = InfectedGascanDropInScavengeFinale.Settings.DropChance.CI.tointeger();
		InfectedGascanDropInScavengeFinale.Chance[1] = InfectedGascanDropInScavengeFinale.Settings.DropChance.Smoker.tointeger();
		InfectedGascanDropInScavengeFinale.Chance[2] = InfectedGascanDropInScavengeFinale.Settings.DropChance.Boomer.tointeger();
		InfectedGascanDropInScavengeFinale.Chance[3] = InfectedGascanDropInScavengeFinale.Settings.DropChance.Hunter.tointeger();
		InfectedGascanDropInScavengeFinale.Chance[4] = InfectedGascanDropInScavengeFinale.Settings.DropChance.Spitter.tointeger();
		InfectedGascanDropInScavengeFinale.Chance[5] = InfectedGascanDropInScavengeFinale.Settings.DropChance.Jockey.tointeger();
		InfectedGascanDropInScavengeFinale.Chance[6] = InfectedGascanDropInScavengeFinale.Settings.DropChance.Charger.tointeger();
		InfectedGascanDropInScavengeFinale.Chance[7] = InfectedGascanDropInScavengeFinale.Settings.DropChance.Witch.tointeger();
		InfectedGascanDropInScavengeFinale.Chance[8] = InfectedGascanDropInScavengeFinale.Settings.DropChance.Tank.tointeger();
		
		foreach(idx, val in InfectedGascanDropInScavengeFinale.Chance)
		{
			if(val < 0)
				val = 0;
			else if(val > 100)
				val = 100;
		}
		
		InfectedGascanDropInScavengeFinale.Settings.Glow = InfectedGascanDropInScavengeFinale.Settings.Glow.tointeger();
		InfectedGascanDropInScavengeFinale.Settings.GlowDuration = InfectedGascanDropInScavengeFinale.Settings.GlowDuration.tofloat();
		InfectedGascanDropInScavengeFinale.Settings.GlowColor[0] = InfectedGascanDropInScavengeFinale.Settings.GlowColor[0].tointeger() & 255;
		InfectedGascanDropInScavengeFinale.Settings.GlowColor[1] = InfectedGascanDropInScavengeFinale.Settings.GlowColor[1].tointeger() & 255;
		InfectedGascanDropInScavengeFinale.Settings.GlowColor[2] = InfectedGascanDropInScavengeFinale.Settings.GlowColor[2].tointeger() & 255;
		
		delete LoadSettings;
	}
	
	Chance = [0,100,100,100,100,100,100,0,100]
	DropCount = 0
}

::InfectedGascanDropInScavengeFinaleEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", @"
		local trigger_finale = Entities.FindByClassname(null, ""trigger_finale"");
		if(trigger_finale && NetProps.GetPropInt(trigger_finale, ""m_type"") == 4)
		{
			::InfectedGascanDropInScavengeFinale.LoadSettings();
		}
		else
		{
			delete ::InfectedGascanDropInScavengeFinale;
			delete ::InfectedGascanDropInScavengeFinaleEvents;
		}
		", 1.0, null, Entities.First());
		
		InfectedGascanDropInScavengeFinaleEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_death = function (params)
	{
		if(!Director.IsFinale())
			return;
		
		if(this.Settings.DropMax >= 0 && this.DropCount >= this.Settings.DropMax)
			return;
		
		local Victim = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		local ZombieType = -1;
		if(Victim)
		{
			if(Victim.IsSurvivor())
				return;
			
			ZombieType = Victim.GetZombieType();
		}
		else
		{
			Victim = "entityid" in params ? EntIndexToHScript(params.entityid) : null;printl(Victim);
			if(!Victim)
				return;
			
			local Classname = Victim.GetClassname();
			switch(Classname)
			{
				case "infected":
				{
					ZombieType = 0;
					break;
				}
				case "witch":
				{
					local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : null;
					if(Scope && "InfectedGascanDropInScavengeFinale_Checked" in Scope)
					{
						return;
					}
					
					Scope.InfectedGascanDropInScavengeFinale_Checked <- true;
					
					ZombieType = 7;
					break;
				}
			}
		}
		
		if(ZombieType in this.Chance)
		{
			if(RandomInt(1, 100) > this.Chance[ZombieType])
			{
				return;
			}
		}
		else
		{
			return;
		}
		
		local gascan = SpawnEntityFromTable("weapon_gascan", 
		{
			origin = Victim.GetCenter()
			skin = 1
		});
		
		if(gascan)
		{
			gascan.SetHealth(1000);
			NetProps.SetPropInt(gascan, "m_CollisionGroup", 2);
			DoEntFire("!self", "RunScriptCode", "self.SetHealth(1);", 1.0, null, gascan);
			
			this.DropCount++;
			
			switch(this.Settings.Glow)
			{
				case 1:
				{
					NetProps.SetPropInt(gascan, "m_Glow.m_iGlowType", 3);
					NetProps.SetPropInt(gascan, "m_Glow.m_nGlowRange", 0);
					NetProps.SetPropInt(gascan, "m_Glow.m_nGlowRangeMin", 0);
					NetProps.SetPropInt(gascan, "m_Glow.m_glowColorOverride", this.Settings.GlowColor[0] | (this.Settings.GlowColor[1] << 8) | (this.Settings.GlowColor[2] << 16));
					NetProps.SetPropInt(gascan, "m_Glow.m_bFlashing", 0);
					
					if(this.Settings.GlowDuration > 0.0)
					{
						DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_Glow.m_iGlowType\", 0);", this.Settings.GlowDuration, null, gascan);
					}
					
					break;
				}
				case 2:
				{
					NetProps.SetPropInt(gascan, "m_Glow.m_iGlowType", 3);
					NetProps.SetPropInt(gascan, "m_Glow.m_nGlowRange", 0);
					NetProps.SetPropInt(gascan, "m_Glow.m_nGlowRangeMin", 0);
					NetProps.SetPropInt(gascan, "m_Glow.m_glowColorOverride", this.Settings.GlowColor[0] | (this.Settings.GlowColor[1] << 8) | (this.Settings.GlowColor[2] << 16));
					NetProps.SetPropInt(gascan, "m_Glow.m_bFlashing", 1);
					
					if(this.Settings.GlowDuration > 0.0)
					{
						DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_Glow.m_iGlowType\", 0);", this.Settings.GlowDuration, null, gascan);
					}
					
					break;
				}
			}
		}
	}.bindenv(::InfectedGascanDropInScavengeFinale)
}

__CollectEventCallbacks(::InfectedGascanDropInScavengeFinaleEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);