/*
	Stagger Survivors On Overdamage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage_Post_Player");

::StaggerSurvivorsOnOverdamage <-
{
	Settings = 
	{
		Duration = 1.0
		Cooldown = 10.0
		Threshold = 20
		StaggerTypes = 255
		/*
		1 = normal stagger (1.5s)
		2 = "ACT_DIESIMPLE" (2s)
		4 = "ACT_TERROR_REVIVE_FROM_DEATH" (3s)
		8 = "ACT_TERROR_INCAP_TO_STAND" (5.333s)
		16 = "ACT_TERROR_CHARGERHIT_LAND_SLOW" (2.83333s)
		32 = "ACT_TERROR_TANKPUNCH_LAND" (1.5s)
		64 = "ACT_TERROR_TANKROCK_TO_STAND" (1.5s)
		128 = "ACT_TERROR_POUNCED_TO_STAND" (2.13333s)
		*/
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("StaggerSurvivorsOnOverdamage/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Duration = 1.0"
				"Cooldown = 10.0"
				"Threshold = 20"
				"StaggerTypes = 255"
			]
			HelperLib.SaveTable("StaggerSurvivorsOnOverdamage/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					StaggerSurvivorsOnOverdamage.Settings[name] = value;
				}
			}
		}
		
		StaggerSurvivorsOnOverdamage.Settings.Duration = StaggerSurvivorsOnOverdamage.Settings.Duration.tofloat();
		StaggerSurvivorsOnOverdamage.Settings.Cooldown = StaggerSurvivorsOnOverdamage.Settings.Cooldown.tofloat();
		StaggerSurvivorsOnOverdamage.Settings.Threshold = StaggerSurvivorsOnOverdamage.Settings.Threshold.tointeger();
		StaggerSurvivorsOnOverdamage.Settings.StaggerTypes = StaggerSurvivorsOnOverdamage.Settings.StaggerTypes.tointeger();
		
		for (local i = 0; i < 8; i++)
		{
			if (StaggerSurvivorsOnOverdamage.Settings.StaggerTypes & (1 << i))
				StaggerSurvivorsOnOverdamage.Staggers.append(i + 1);
		}
		
		if(StaggerSurvivorsOnOverdamage.Staggers.len() > 1)
			StaggerSurvivorsOnOverdamage.Staggers.remove(0);
		
		delete LoadSettings;
	}
	
	Staggers = [0]
	DamageCache = {}
	InCooldown = {}
	StaggerEndTime = {}
}

::StaggerSurvivorsOnOverdamageEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		StaggerSurvivorsOnOverdamage.LoadSettings();
		
		StaggerSurvivorsOnOverdamageEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_incapacitated_start = function (params)
	{
		local PlayerID = params.userid;
		if(this.StaggerEndTime.rawin(PlayerID))
		{
			if(this.StaggerEndTime[PlayerID] >= Time())
			{
				local Player = GetPlayerFromUserID(params.userid);
				HelperLib.PlayAnimation(Player, "CLEAR");
			}
		}
	}.bindenv(::StaggerSurvivorsOnOverdamage)
}

__CollectEventCallbacks(::StaggerSurvivorsOnOverdamageEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage_Post.Survivor.StaggerSurvivorsOnOverdamage <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this.InCooldown || Victim.IsIncapacitated() || Victim.IsStaggering())
		return;
	if(VictimID in this.StaggerEndTime)
	{
		if(this.StaggerEndTime[VictimID] >= Time())
			return;
	}
	
	if(!this.DamageCache.rawin(VictimID))
		this.DamageCache[VictimID] <- {dmg = 0, timers = []};
	
	this.DamageCache[VictimID].dmg += Damage;
	
	if(this.Settings.Duration > 0.0)
	{
		this.DamageCache[VictimID].timers.append(
		TimerLib.AddTimer(this.Settings.Duration, function(cache)
		{
			cache[VictimID].dmg -= Damage;
			return false;
		}, this.DamageCache));
	}
	
	if(this.DamageCache[VictimID].dmg >= this.Settings.Threshold)
	{
		if(this.Settings.Cooldown > 0.0)
		{
			this.InCooldown[VictimID] <- true;
			
			TimerLib.AddTimer(this.Settings.Cooldown, function(cd)
			{
				if(cd.rawin(VictimID))
					delete cd[VictimID];
				return false;
			}, this.InCooldown);
		}
		
		while(this.DamageCache[VictimID].timers.len())
		{
			TimerLib.KillTimer(this.DamageCache[VictimID].timers.pop());
		}
		
		this.DamageCache[VictimID].dmg = 0;
		
		HelperLib.StopAction(Victim);
		
		local dir = AttackerPlayer ? (Victim.GetOrigin() - AttackerPlayer.GetForwardVector()) : Vector(0,0,0);
		
		switch(this.Staggers[RandomInt(0, this.Staggers.len()-1)])
		{
			case 0:
				break;
			case 1:
			{
				if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
				{
					Victim.Stagger(dir);
				}
				else
				{
					local wait = function()
					{
						if(!Victim.IsValid())
							return false;
						if(Victim.IsIncapacitated())
							return false;
						
						if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
						{
							Victim.Stagger(dir);
							return false;
						}
						return true;
					}
					TimerLib.AddTimer(0.1, wait, null, TIMER_REPEAT);
				}
				break;
			}
			case 2:
			{
				if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
				{
					HelperLib.PlayAnimation(Victim, "ACT_DIESIMPLE", false, true, false, true, false, true, false, false, true, -1, -1.0);
					this.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_DIESIMPLE"));
					
					Victim.Stagger(dir);
					NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
				}
				else
				{
					local wait = function()
					{
						if(!Victim.IsValid())
							return false;
						if(Victim.IsIncapacitated())
							return false;
						
						if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
						{
							HelperLib.PlayAnimation(Victim, "ACT_DIESIMPLE", false, true, false, true, false, true, false, false, true, -1, -1.0);
							StaggerSurvivorsOnOverdamage.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_DIESIMPLE"));
							
							Victim.Stagger(dir);
							NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
							return false;
						}
						return true;
					}
					TimerLib.AddTimer(0.1, wait, null, TIMER_REPEAT);
				}
				break;
			}
			case 3:
			{
				if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
				{
					HelperLib.PlayAnimation(Victim, "ACT_TERROR_REVIVE_FROM_DEATH", false, true, false, true, false, true, false, false, true, -1, -1.0);
					this.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_REVIVE_FROM_DEATH"));
					
					Victim.Stagger(dir);
					NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
				}
				else
				{
					local wait = function()
					{
						if(!Victim.IsValid())
							return false;
						if(Victim.IsIncapacitated())
							return false;
						
						if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
						{
							HelperLib.PlayAnimation(Victim, "ACT_TERROR_REVIVE_FROM_DEATH", false, true, false, true, false, true, false, false, true, -1, -1.0);
							StaggerSurvivorsOnOverdamage.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_REVIVE_FROM_DEATH"));
							
							Victim.Stagger(dir);
							NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
							return false;
						}
						return true;
					}
					TimerLib.AddTimer(0.1, wait, null, TIMER_REPEAT);
				}
				break;
			}
			case 4:
			{
				if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
				{
					HelperLib.PlayAnimation(Victim, "ACT_TERROR_INCAP_TO_STAND", false, true, false, true, false, true, false, false, true, -1, -1.0);
					this.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_INCAP_TO_STAND"));
					
					Victim.Stagger(dir);
					NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
				}
				else
				{
					local wait = function()
					{
						if(!Victim.IsValid())
							return false;
						if(Victim.IsIncapacitated())
							return false;
						
						if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
						{
							HelperLib.PlayAnimation(Victim, "ACT_TERROR_INCAP_TO_STAND", false, true, false, true, false, true, false, false, true, -1, -1.0);
							StaggerSurvivorsOnOverdamage.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_INCAP_TO_STAND"));
							
							Victim.Stagger(dir);
							NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
							return false;
						}
						return true;
					}
					TimerLib.AddTimer(0.1, wait, null, TIMER_REPEAT);
				}
				break;
			}
			case 5:
			{
				if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
				{
					HelperLib.PlayAnimation(Victim, "ACT_TERROR_CHARGERHIT_LAND_SLOW", false, true, false, true, false, true, false, false, true, -1, -1.0);
					this.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_CHARGERHIT_LAND_SLOW"));
					
					Victim.Stagger(dir);
					NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
				}
				else
				{
					local wait = function()
					{
						if(!Victim.IsValid())
							return false;
						if(Victim.IsIncapacitated())
							return false;
						
						if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
						{
							HelperLib.PlayAnimation(Victim, "ACT_TERROR_CHARGERHIT_LAND_SLOW", false, true, false, true, false, true, false, false, true, -1, -1.0);
							StaggerSurvivorsOnOverdamage.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_CHARGERHIT_LAND_SLOW"));
							
							Victim.Stagger(dir);
							NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
							return false;
						}
						return true;
					}
					TimerLib.AddTimer(0.1, wait, null, TIMER_REPEAT);
				}
				break;
			}
			case 6:
			{
				if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
				{
					HelperLib.PlayAnimation(Victim, "ACT_TERROR_TANKPUNCH_LAND", false, true, false, true, false, true, false, false, true, -1, -1.0);
					this.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_TANKPUNCH_LAND"));
					
					Victim.Stagger(dir);
					NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
				}
				else
				{
					local wait = function()
					{
						if(!Victim.IsValid())
							return false;
						if(Victim.IsIncapacitated())
							return false;
						
						if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
						{
							HelperLib.PlayAnimation(Victim, "ACT_TERROR_TANKPUNCH_LAND", false, true, false, true, false, true, false, false, true, -1, -1.0);
							StaggerSurvivorsOnOverdamage.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_TANKPUNCH_LAND"));
							
							Victim.Stagger(dir);
							NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
							return false;
						}
						return true;
					}
					TimerLib.AddTimer(0.1, wait, null, TIMER_REPEAT);
				}
				break;
			}
			case 7:
			{
				if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
				{
					HelperLib.PlayAnimation(Victim, "ACT_TERROR_TANKROCK_TO_STAND", false, true, false, true, false, true, false, false, true, -1, -1.0);
					this.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_TANKROCK_TO_STAND"));
					
					Victim.Stagger(dir);
					NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
				}
				else
				{
					local wait = function()
					{
						if(!Victim.IsValid())
							return false;
						if(Victim.IsIncapacitated())
							return false;
						
						if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
						{
							HelperLib.PlayAnimation(Victim, "ACT_TERROR_TANKROCK_TO_STAND", false, true, false, true, false, true, false, false, true, -1, -1.0);
							StaggerSurvivorsOnOverdamage.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_TANKROCK_TO_STAND"));
							
							Victim.Stagger(dir);
							NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
							return false;
						}
						return true;
					}
					TimerLib.AddTimer(0.1, wait, null, TIMER_REPEAT);
				}
				break;
			}
			case 8:
			{
				if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
				{
					HelperLib.PlayAnimation(Victim, "ACT_TERROR_POUNCED_TO_STAND", false, true, false, true, false, true, false, false, true, -1, -1.0);
					this.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_POUNCED_TO_STAND"));
					
					Victim.Stagger(dir);
					NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
				}
				else
				{
					local wait = function()
					{
						if(!Victim.IsValid())
							return false;
						if(Victim.IsIncapacitated())
							return false;
						
						if(NetProps.GetPropInt(Victim, "m_fFlags") & FL_ONGROUND)
						{
							HelperLib.PlayAnimation(Victim, "ACT_TERROR_POUNCED_TO_STAND", false, true, false, true, false, true, false, false, true, -1, -1.0);
							StaggerSurvivorsOnOverdamage.StaggerEndTime[VictimID] <- Time() + Victim.GetSequenceDuration(Victim.LookupSequence("ACT_TERROR_POUNCED_TO_STAND"));
							
							Victim.Stagger(dir);
							NetProps.SetPropFloat(Victim, "m_staggerTimer.m_timestamp", Time() + 0.3);
							return false;
						}
						return true;
					}
					TimerLib.AddTimer(0.1, wait, null, TIMER_REPEAT);
				}
				break;
			}
		}
	}
}.bindenv(::StaggerSurvivorsOnOverdamage)