/*
	Headshot Sound Adder by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("SoundLib/SoundLib");
IncludeScript("EventLib/OnDeath");

::HeadshotSoundAdder <-
{
	Settings =
	{
		IsKillerOnly = true
		SI = "npc/infected/gore/bullets/bullet_impact_01.wav"
		Tank = ""
		Witch = "npc/infected/gore/bullets/bullet_impact_01.wav"
		CI = "npc/infected/gore/bullets/bullet_impact_01.wav"
		
		SkeetHunter = "player/hunter/hit/tackled_1.wav"
		HeadshotSkeetHunter = ""
		SkeetJockey = "player/hunter/hit/tackled_1.wav"
		HeadshotSkeetJockey = ""
		DragingSmoker = "player/hunter/hit/tackled_1.wav"
		ChargingCharger = "player/hunter/hit/tackled_1.wav"
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("HeadshotSoundAdder/Settings", HeadshotSoundAdder.Settings.len());
		
		if (Table == null)
		{
			local Array =
			[
				"IsKillerOnly = true"
				"SI = \"npc/infected/gore/bullets/bullet_impact_01.wav\""
				"Tank = \"\""
				"Witch = \"npc/infected/gore/bullets/bullet_impact_01.wav\""
				"CI = \"npc/infected/gore/bullets/bullet_impact_01.wav\""
				""
				"SkeetHunter = \"player/hunter/hit/tackled_1.wav\""
				"HeadshotSkeetHunter = \"\""
				"SkeetJockey = \"player/hunter/hit/tackled_1.wav\""
				"HeadshotSkeetJockey = \"\""
				"DragingSmoker = \"player/hunter/hit/tackled_1.wav\""
				"ChargingCharger = \"player/hunter/hit/tackled_1.wav\""
			]
			
			HelperLib.SaveTable("HeadshotSoundAdder/Settings", {}, Array);
			
			HeadshotSoundAdder.Settings.HeadshotSkeetHunter = null;
			HeadshotSoundAdder.Settings.HeadshotSkeetJockey = null;
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in HeadshotSoundAdder.Settings)
				{
					if(name == "IsKillerOnly")
						HeadshotSoundAdder.Settings[name] = value;
					else if(!value || value == "")
						HeadshotSoundAdder.Settings[name] = null;
					else
						HeadshotSoundAdder.Settings[name] = SoundLib.RegSoundFromPath(value.tostring());
				}
			}
			
			local set = HeadshotSoundAdder.Settings;
			if(!set.SI)
			{
				::EventLib.OnDeath.Specials.HeadshotSoundAdder <- function(a,b,c,d,e,f,g,h);
				delete ::EventLib.OnDeath.Specials.HeadshotSoundAdder;
			}
			if(!set.Tank)
			{
				::EventLib.OnDeath.Tank.HeadshotSoundAdder <- function(a,b,c,d,e,f,g,h);
				delete ::EventLib.OnDeath.Tank.HeadshotSoundAdder;
			}
			if(!set.Witch)
			{
				::EventLib.OnDeath.Witch.HeadshotSoundAdder <- function(a,b,c,d,e,f,g,h);
				delete ::EventLib.OnDeath.Witch.HeadshotSoundAdder;
			}
			if(!set.CI)
			{
				::EventLib.OnDeath.Common.HeadshotSoundAdder <- function(a,b,c,d,e,f,g,h);
				delete ::EventLib.OnDeath.Common.HeadshotSoundAdder;
			}
			if(!set.ChargingCharger)
			{
				::EventLib.OnDeath.Charger.HeadshotSoundAdder <- function(a,b,c,d,e,f,g,h);
				delete ::EventLib.OnDeath.Charger.HeadshotSoundAdder;
				::HeadshotSoundAdderEvents.OnGameEvent_charger_killed = function (params) {}
			}
			if(!set.DragingSmoker)
			{
				::HeadshotSoundAdderEvents.OnGameEvent_tongue_pull_stopped = function (params) {}
			}
		}
		
		if(!Director.IsSinglePlayerGame())
		{
			HeadshotSoundAdder.Settings.IsKillerOnly = false;
		}
		else
		{
			HeadshotSoundAdder.Settings.IsKillerOnly = !!HeadshotSoundAdder.Settings.IsKillerOnly;
		}
		
		try
		{
			::EventLib.OnSkeet.Hunter.HeadshotSoundAdder <- function(a,b,c,d,e,f,g,h,i,j){}
			delete ::EventLib.OnSkeet.Hunter.HeadshotSoundAdder;
			::EventLib.OnSkeet.Jockey.HeadshotSoundAdder <- function(a,b,c,d,e,f,g,h,i,j){}
			delete ::EventLib.OnSkeet.Jockey.HeadshotSoundAdder;
		}
		catch(a)
		{
		}
		
		if(HeadshotSoundAdder.Settings.SkeetHunter || HeadshotSoundAdder.Settings.HeadshotSkeetHunter || HeadshotSoundAdder.Settings.SkeetJockey || HeadshotSoundAdder.Settings.HeadshotSkeetJockey)
		{
			IncludeScript("EventLib/OnSkeet", getroottable());
			
			if(HeadshotSoundAdder.Settings.SkeetHunter)
			{
				::EventLib.OnSkeet.Hunter.HeadshotSoundAdder <- function(Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
				{
					if(Attacker && DamageType & DMG_BULLET)
					{
						if(this.Settings.IsKillerOnly)
						{
							if(!IsPlayerABot(Attacker))
							{
								EmitSoundOnClient(this.Settings.SkeetHunter, Attacker);
							}
						}
						else
						{
							EmitAmbientSoundOn(this.Settings.SkeetHunter, 0.75, 1250, 100, Attacker);
						}
					}
				}.bindenv(::HeadshotSoundAdder)
			}
			else if(HeadshotSoundAdder.Settings.HeadshotSkeetHunter)
			{
				::EventLib.OnSkeet.Hunter.HeadshotSoundAdder <- function(Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
				{
					if(Attacker && (((DamageType & DMG_BULLET) && (DamageType & DMG_HEADSHOT)) || ((DamageType & DMG_BUCKSHOT) && (HitGroup == 1))))
					{
						if(this.Settings.IsKillerOnly)
						{
							if(!IsPlayerABot(Attacker))
							{
								EmitSoundOnClient(this.Settings.HeadshotSkeetHunter, Attacker);
							}
						}
						else
						{
							EmitAmbientSoundOn(this.Settings.HeadshotSkeetHunter, 0.75, 1250, 100, Attacker);
						}
					}
				}.bindenv(::HeadshotSoundAdder)
			}
			
			if(HeadshotSoundAdder.Settings.SkeetJockey)
			{
				::EventLib.OnSkeet.Jockey.HeadshotSoundAdder <- function(Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
				{
					if(Attacker && DamageType & DMG_BULLET)
					{
						if(this.Settings.IsKillerOnly)
						{
							if(!IsPlayerABot(Attacker))
							{
								EmitSoundOnClient(this.Settings.SkeetJockey, Attacker);
							}
						}
						else
						{
							EmitAmbientSoundOn(this.Settings.SkeetJockey, 0.75, 1250, 100, Attacker);
						}
					}
				}.bindenv(::HeadshotSoundAdder)
			}
			else if(HeadshotSoundAdder.Settings.HeadshotSkeetJockey)
			{
				::EventLib.OnSkeet.Jockey.HeadshotSoundAdder <- function(Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
				{
					if(Attacker && (((DamageType & DMG_BULLET) && (DamageType & DMG_HEADSHOT)) || ((DamageType & DMG_BUCKSHOT) && (HitGroup == 1))))
					{
						if(this.Settings.IsKillerOnly)
						{
							if(!IsPlayerABot(Attacker))
							{
								EmitSoundOnClient(this.Settings.HeadshotSkeetJockey, Attacker);
							}
						}
						else
						{
							EmitAmbientSoundOn(this.Settings.HeadshotSkeetJockey, 0.75, 1250, 100, Attacker);
						}
					}
				}.bindenv(::HeadshotSoundAdder)
			}
		}
		
		delete LoadSettings;
	}
	
	EmitTime = {}
}

::HeadshotSoundAdderEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		HeadshotSoundAdder.LoadSettings();
		
		HeadshotSoundAdderEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_tongue_pull_stopped = function (params)
	{
		if(params.release_type != 3)
			return;
		
		local ID = "userid" in params ? params.userid : 0;
		local Stopper = GetPlayerFromUserID(ID);
		if(!Stopper)
			return;
		
		if(this.Settings.IsKillerOnly)
		{
			if(!IsPlayerABot(Stopper))
			{
				EmitSoundOnClient(this.Settings.DragingSmoker, Stopper);
			}
		}
		else
		{
			EmitAmbientSoundOn(this.Settings.DragingSmoker, 0.75, 1250, 100, Stopper);
		}
	}.bindenv(::HeadshotSoundAdder)
	
	OnGameEvent_charger_killed = function (params)
	{
		if(params.charging)
		{
			local Charger = GetPlayerFromUserID(params.userid);
			if(Charger && Charger.ValidateScriptScope())
			{
				Charger.GetScriptScope().HeadshotSoundAdder_IsCharging <- true;
			}
		}
	}
}

__CollectEventCallbacks(::HeadshotSoundAdderEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnDeath.Specials.HeadshotSoundAdder <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(AttackerPlayer && (((DamageType & DMG_BULLET) && (DamageType & DMG_HEADSHOT)) || ((DamageType & DMG_BUCKSHOT) && (HitGroup == 1))))
	{
		if(this.Settings.IsKillerOnly)
		{
			if(!IsPlayerABot(AttackerPlayer))
			{
				DoEntFire("!self", "RunScriptCode", "EmitSoundOnClient(::HeadshotSoundAdder.Settings.SI, self)", 0.15, null, AttackerPlayer);
			}
		}
		else
		{
			local t = Time();
			if(AttackerID in this.EmitTime)
			{
				if((t - this.EmitTime[AttackerID]) <= 0.01)
				{
					return;
				}
			}
			this.EmitTime[AttackerID] <- t;
			
			EmitAmbientSoundOn(this.Settings.SI, 0.75, 1250, 100, AttackerPlayer);
		}
	}
}.bindenv(::HeadshotSoundAdder)

::EventLib.OnDeath.Charger.HeadshotSoundAdder <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(DamageType & DMG_BULLET && AttackerPlayer)
	{
		local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
		::HelperLib.RequestFrame(function(s)
		{
			if(!AttackerPlayer.IsValid())
				return;
			if (!Scope.rawin("HeadshotSoundAdder_IsCharging"))
				return;
			
			if(s.Settings.IsKillerOnly)
			{
				if(!IsPlayerABot(AttackerPlayer))
				{
					EmitSoundOnClient(s.Settings.ChargingCharger, AttackerPlayer);
				}
			}
			else
			{
				EmitAmbientSoundOn(s.Settings.ChargingCharger, 0.75, 1250, 100, AttackerPlayer);
			}
		}, this);
	}
}.bindenv(::HeadshotSoundAdder)

::EventLib.OnDeath.Common.HeadshotSoundAdder <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(AttackerPlayer && (DamageType & DMG_BULLET) && (DamageType & DMG_HEADSHOT))
	{
		if(this.Settings.IsKillerOnly)
		{
			if(!IsPlayerABot(AttackerPlayer))
			{
				DoEntFire("!self", "RunScriptCode", "EmitSoundOnClient(::HeadshotSoundAdder.Settings.CI, self)", 0.15, null, AttackerPlayer);
			}
		}
		else
		{
			local t = Time();
			if(AttackerID in this.EmitTime)
			{
				if((t - this.EmitTime[AttackerID]) <= 0.01)
				{
					return;
				}
			}
			this.EmitTime[AttackerID] <- t;
			
			EmitAmbientSoundOn(this.Settings.CI, 0.75, 1250, 100, AttackerPlayer);
		}
	}
}.bindenv(::HeadshotSoundAdder)

::EventLib.OnDeath.Tank.HeadshotSoundAdder <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(AttackerPlayer && (((DamageType & DMG_BULLET) && (DamageType & DMG_HEADSHOT)) || ((DamageType & DMG_BUCKSHOT) && (HitGroup == 1))))
	{
		if(this.Settings.IsKillerOnly)
		{
			if(!IsPlayerABot(AttackerPlayer))
			{
				DoEntFire("!self", "RunScriptCode", "EmitSoundOnClient(::HeadshotSoundAdder.Settings.Tank, self)", 0.15, null, AttackerPlayer);
			}
		}
		else
		{
			local t = Time();
			if(AttackerID in this.EmitTime)
			{
				if((t - this.EmitTime[AttackerID]) <= 0.01)
				{
					return;
				}
			}
			this.EmitTime[AttackerID] <- t;
			
			EmitAmbientSoundOn(this.Settings.Tank, 0.75, 1250, 100, AttackerPlayer);
		}
	}
}.bindenv(::HeadshotSoundAdder)

::EventLib.OnDeath.Witch.HeadshotSoundAdder <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(AttackerPlayer && (DamageType & DMG_BULLET) && (DamageType & DMG_HEADSHOT))
	{
		if(this.Settings.IsKillerOnly)
		{
			if(!IsPlayerABot(AttackerPlayer))
			{
				DoEntFire("!self", "RunScriptCode", "EmitSoundOnClient(::HeadshotSoundAdder.Settings.Witch, self)", 0.15, null, AttackerPlayer);
			}
		}
		else
		{
			local t = Time();
			if(AttackerID in this.EmitTime)
			{
				if((t - this.EmitTime[AttackerID]) <= 0.01)
				{
					return;
				}
			}
			this.EmitTime[AttackerID] <- t;
			
			EmitAmbientSoundOn(this.Settings.Witch, 0.75, 1250, 100, AttackerPlayer);
		}
	}
}.bindenv(::HeadshotSoundAdder)