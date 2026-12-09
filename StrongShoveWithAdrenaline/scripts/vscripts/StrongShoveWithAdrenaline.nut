/*
	Strong Shove with Adrenaline by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::StrongShoveWithAdrenaline <-
{
	Settings = 
	{
		Smoker =
		{
			Type = 0
			Force = 400.0
		}
		Boomer =
		{
			Type = 0
			Force = 400.0
		}
		Hunter =
		{
			Type = 0
			Force = 400.0
		}
		Spitter =
		{
			Type = 0
			Force = 400.0
		}
		Jockey =
		{
			Type = 0
			Force = 400.0
		}
		Charger =
		{
			Type = 1
			Force = 400.0
		}
		Tank =
		{
			Type = 1
			Force = 400.0
		}
		Survivor =
		{
			Type = 0
			Force = 400.0
		}
		Witch =
		{
			Type = 1
			Force = 1600.0
		}
		Common =
		{
			Type = 0
			Force = 1600.0
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("StrongShoveWithAdrenaline/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Smoker ="
				"{"
				"	Type = 0"
				"	Force = 400.0"
				"}"
				"Boomer ="
				"{"
				"	Type = 0"
				"	Force = 400.0"
				"}"
				"Hunter ="
				"{"
				"	Type = 0"
				"	Force = 400.0"
				"}"
				"Spitter ="
				"{"
				"	Type = 0"
				"	Force = 400.0"
				"}"
				"Jockey ="
				"{"
				"	Type = 0"
				"	Force = 400.0"
				"}"
				"Charger ="
				"{"
				"	Type = 1"
				"	Force = 400.0"
				"}"
				"Tank ="
				"{"
				"	Type = 1"
				"	Force = 400.0"
				"}"
				"Survivor ="
				"{"
				"	Type = 0"
				"	Force = 400.0"
				"}"
				"Witch ="
				"{"
				"	Type = 1"
				"	Force = 1600.0"
				"}"
				"Common ="
				"{"
				"	Type = 0"
				"	Force = 1600.0"
				"}"
			]
			
			HelperLib.SaveTable("StrongShoveWithAdrenaline/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in StrongShoveWithAdrenaline.Settings)
				{
					StrongShoveWithAdrenaline.Settings[name] = val;
				}
			}
		}
		
		foreach(a, b in StrongShoveWithAdrenaline.Settings)
		{
			if(!("Type" in b))
			{
				b.Type <- 0;
			}
			if(!("Force" in b))
			{
				b.Force <- 0.0;
			}
			
			b.Type = b.Type.tointeger();
			b.Force = b.Force.tofloat();
		}
		
		delete LoadSettings;
	}
}

::StrongShoveWithAdrenalineEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		StrongShoveWithAdrenaline.LoadSettings();
		
		StrongShoveWithAdrenalineEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_shoved = function (params)
	{
		local Attacker = GetPlayerFromUserID(params.attacker);
		if(!Attacker)
			return;
		if(!Attacker.IsAdrenalineActive())
			return;
		
		local Victim = GetPlayerFromUserID(params.userid);
		if(!Victim)
			return;
		
		local type = 0;
		local force;
		
		switch(Victim.GetZombieType())
		{
			case 1:
			{
				type = this.Settings.Smoker.Type;
				force = this.Settings.Smoker.Force;
				
				break;
			}
			case 2:
			{
				type = this.Settings.Boomer.Type;
				force = this.Settings.Boomer.Force;
				
				break;
			}
			case 3:
			{
				type = this.Settings.Hunter.Type;
				force = this.Settings.Hunter.Force;
				
				break;
			}
			case 4:
			{
				type = this.Settings.Spitter.Type;
				force = this.Settings.Spitter.Force;
				
				break;
			}
			case 5:
			{
				type = this.Settings.Jockey.Type;
				force = this.Settings.Jockey.Force;
				
				break;
			}
			case 6:
			{
				type = this.Settings.Charger.Type;
				force = this.Settings.Charger.Force;
				
				break;
			}
			case 8:
			{
				type = this.Settings.Tank.Type;
				force = this.Settings.Tank.Force;
				break;
			}
			case 9:
			{
				type = this.Settings.Survivor.Type;
				force = this.Settings.Survivor.Force;
				break;
			}
		}
		
		switch(type)
		{
			case 1:
			{
				Victim.Stagger(Victim.GetOrigin() - Attacker.GetForwardVector());
				NetProps.SetPropFloat(Victim, "m_flNextAttack", Time() + 10.0);
				
				::TimerLib.AddTimerByName("StrongShoveWithAdrenaline_CheckStagger" + params.userid.tostring(), 0.1, function()
				{
					if(!Victim.IsValid())
						return false;
					
					if(!Victim.IsStaggering())
					{
						NetProps.SetPropFloat(Victim, "m_flNextAttack", Time() + 0.1);
						return false;
					}
					
					return true;
				}, null, TIMER_REPEAT);
				
				break;
			}
			case 2:
			{
				if(force <= 0.0)
					break;
				
				local vel = Attacker.GetForwardVector().Scale(force);
				vel.z = force*0.5;
				if(vel.z < 270.0)
					vel.z = 270.0;
				
				::TimerLib.AddTimer(0.0, function()
				{
					if(!Victim.IsValid())
						return false;
					
					if(Victim.IsStaggering())
					{
						NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", 0.0);
						
						::TimerLib.AddTimer(0.01, function()
						{
							if(!Victim.IsValid())
								return false;
							
							Victim.SetVelocity(vel);
							
							return false;
						});
					}
					else
					{
						Victim.SetVelocity(vel);
					}
					
					return false;
				});
				
				break;
			}
			case 3:
			{
				if(force <= 0.0)
				{
					Victim.Stagger(Victim.GetOrigin() - Attacker.GetForwardVector());
					NetProps.SetPropFloat(Victim, "m_flNextAttack", Time() + 10.0);
					
					::TimerLib.AddTimerByName("StrongShoveWithAdrenaline_CheckStagger" + params.userid.tostring(), 0.1, function()
					{
						if(!Victim.IsValid())
							return false;
						
						if(!Victim.IsStaggering())
						{
							NetProps.SetPropFloat(Victim, "m_flNextAttack", Time() + 0.1);
							return false;
						}
						
						return true;
					}, null, TIMER_REPEAT);
					
					break;
				}
				
				local vec = Attacker.GetForwardVector();
				local vel = vec.Scale(force);
				vel.z = force*0.5;
				if(vel.z < 270.0)
					vel.z = 270.0;
				
				::TimerLib.AddTimer(0.0, function()
				{
					if(!Victim.IsValid())
						return false;
					
					if(Victim.IsStaggering())
					{
						NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", 0.0);
						
						::TimerLib.AddTimer(0.01, function()
						{
							if(!Victim.IsValid())
								return false;
							
							Victim.SetVelocity(vel);
							
							return false;
						});
					}
					else
					{
						Victim.SetVelocity(vel);
					}
					
					return false;
				});
				
				::TimerLib.AddTimerByName("StrongShoveWithAdrenaline_CheckGround" + params.userid.tostring(), 0.1, function()
				{
					if(!Victim.IsValid())
						return false;
					
					if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
					{
						Victim.Stagger(Victim.GetOrigin() - vec);
						NetProps.SetPropFloat(Victim, "m_flNextAttack", Time() + 10.0);
						
						::TimerLib.AddTimerByName("StrongShoveWithAdrenaline_CheckStagger" + params.userid.tostring(), 0.1, function()
						{
							if(!Victim.IsValid())
								return false;
							
							if(!Victim.IsStaggering())
							{
								NetProps.SetPropFloat(Victim, "m_flNextAttack", Time() + 0.1);
								return false;
							}
							
							return true;
						}, null, TIMER_REPEAT);
						return false;
					}
					
					return true;
				}, null, TIMER_REPEAT);
				
				break;
			}
		}
		
	}.bindenv(::StrongShoveWithAdrenaline)
	
	OnGameEvent_entity_shoved = function (params)
	{
		local Attacker = GetPlayerFromUserID(params.attacker);
		if(!Attacker)
			return;
		if(!Attacker.IsAdrenalineActive())
			return;
		
		local Victim = EntIndexToHScript(params.entityid);
		if(!Victim)
			return;
		if(Victim.GetHealth() <= 0)
			return;
		
		switch(Victim.GetClassname())
		{
			case "witch":
			{
				switch(this.Settings.Witch.Type)
				{
					case 1:
					{
						Victim.TakeDamage(0.01, DMG_BLAST|DMG_HEADSHOT, Attacker);
						
						break;
					}
					case 2:
					{
						Victim.TakeDamage(0.01, DMG_BLAST|DMG_HEADSHOT, Attacker);
						
						if(this.Settings.Witch.Force <= 0.0)
							break;
						
						NetProps.SetPropInt(Victim, "movetype", MOVETYPE_STEP);
						
						local vel = Attacker.GetForwardVector().Scale(this.Settings.Witch.Force);
						vel.z = this.Settings.Witch.Force;
						Victim.SetVelocity(vel);
						
						DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"movetype\", 11);", 0.0, null, Victim);
						
						::TimerLib.AddTimer(0.1, function()
						{
							if(!Victim.IsValid())
								return false;
							if(NetProps.GetPropInt(Victim, "m_lifeState") != 0)
								return false;
							
							if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
							{
								NetProps.SetPropInt(Victim, "movetype", MOVETYPE_STEP);
								
								::TimerLib.AddTimer(1.0, function()
								{
									NetProps.SetPropInt(Victim, "movetype", 11);
									
									NetProps.SetPropFloat(Victim, "m_flCycle", 1.0);
									return false;
								});
								
								return false;
							}
							
							return true;
						}, null, TIMER_REPEAT);
						
						break;
					}
				}
				
				break;
			}
			case "infected":
			{
				switch(this.Settings.Common.Type)
				{
					case 2:
					{
						if(this.Settings.Common.Force <= 0.0)
							break;
						
						//Victim.TakeDamage(0.01, DMG_STUMBLE, Attacker);
						
						NetProps.SetPropInt(Victim, "movetype", MOVETYPE_STEP);
						
						local vel = Attacker.GetForwardVector().Scale(this.Settings.Common.Force);
						vel.z = this.Settings.Common.Force;
						Victim.SetVelocity(vel);
						
						DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"movetype\", 11);", 0.01, null, Victim);
						
						break;
					}
				}
				
				break;
			}
		}
	}.bindenv(::StrongShoveWithAdrenaline)
}

__CollectEventCallbacks(::StrongShoveWithAdrenalineEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);