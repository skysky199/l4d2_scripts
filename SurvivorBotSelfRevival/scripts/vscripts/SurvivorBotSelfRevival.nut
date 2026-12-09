/*
	Survivor Self-Revival by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::SurvivorBotSelfRevival <-
{
	Settings =
	{
		Times = 
		{
			Total = -1
			Attack = -1
			Ledge = -1
			Ground = -1
		}
		StaggerDuration = 
		{
			Hunter = 3.0
			Smoker = 1.2
			Charger = 3.5
			Jockey = 1.2
		}
		Requires =
		[
			//{item = "weapon_pain_pills", temp = 80, remove = true}
			//{item = "weapon_adrenaline", temp = 55, remove = true}
			//{item = "weapon_first_aid_kit", raw = 80, temp = 0, reset = true}
			//{item = "weapon_defibrillator", raw = 50, temp = 0, reset = true}
		]
		ReviveChance = 100
		ReviveDuration = 10.0
		Cooldown = 10.0
		ReviveCount = 2
		MinHealth = 0
		KillChance = 0
		StayDown = 0
		HealthLoss = 1
		Animation = 1
		AnimationSync = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("SurvivorBotSelfRevival/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"Times ="
				"{"
				"	Total = -1"
				"	Attack = -1"
				"	Ledge = -1"
				"	Ground = -1"
				"}"
				"StaggerDuration =" 
				"{"
				"	Hunter = 3.0"
				"	Smoker = 1.2"
				"	Charger = 3.5"
				"	Jockey = 1.2"
				"}"
				"Requires ="
				"["
				"	//{item = \"weapon_pain_pills\", temp = 80, remove = true}"
				"	//{item = \"weapon_adrenaline\", temp = 55, remove = true}"
				"	//{item = \"weapon_first_aid_kit\", raw = 80, temp = 0, reset = true}"
				"	//{item = \"weapon_defibrillator\", raw = 50, temp = 0, reset = true}"
				"]"
				"ReviveChance = 100"
				"ReviveDuration = 10.0"
				"Cooldown = 10.0"
				"ReviveCount = 2"
				"MinHealth = 0"
				"KillChance = 0"
				"StayDown = 0"
				"HealthLoss = 1"
				"Animation = 1"
				"AnimationSync = 0"
			]
			
			HelperLib.SaveTable("SurvivorBotSelfRevival/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in SurvivorBotSelfRevival.Settings)
				{
					SurvivorBotSelfRevival.Settings[name] = value;
				}
			}
		}
		
		SurvivorBotSelfRevival.Settings.Times.Total = SurvivorBotSelfRevival.Settings.Times.Total.tointeger();
		SurvivorBotSelfRevival.Settings.Times.Attack = SurvivorBotSelfRevival.Settings.Times.Attack.tointeger();
		SurvivorBotSelfRevival.Settings.Times.Ledge = SurvivorBotSelfRevival.Settings.Times.Ledge.tointeger();
		SurvivorBotSelfRevival.Settings.Times.Ground = SurvivorBotSelfRevival.Settings.Times.Ground.tointeger();
		
		SurvivorBotSelfRevival.Settings.StaggerDuration.Hunter = SurvivorBotSelfRevival.Settings.StaggerDuration.Hunter.tofloat();
		SurvivorBotSelfRevival.Settings.StaggerDuration.Smoker = SurvivorBotSelfRevival.Settings.StaggerDuration.Smoker.tofloat();
		SurvivorBotSelfRevival.Settings.StaggerDuration.Charger = SurvivorBotSelfRevival.Settings.StaggerDuration.Charger.tofloat();
		SurvivorBotSelfRevival.Settings.StaggerDuration.Jockey = SurvivorBotSelfRevival.Settings.StaggerDuration.Jockey.tofloat();
		
		SurvivorBotSelfRevival.Settings.ReviveChance = SurvivorBotSelfRevival.Settings.ReviveChance.tointeger();
		if(SurvivorBotSelfRevival.Settings.ReviveChance < 0)
			SurvivorBotSelfRevival.Settings.ReviveChance = 0;
		else if (SurvivorBotSelfRevival.Settings.ReviveChance > 100)
			SurvivorBotSelfRevival.Settings.ReviveChance = 100;
		
		SurvivorBotSelfRevival.Settings.ReviveDuration = SurvivorBotSelfRevival.Settings.ReviveDuration.tofloat();
		
		SurvivorBotSelfRevival.Settings.Cooldown = SurvivorBotSelfRevival.Settings.Cooldown.tofloat();
		if(SurvivorBotSelfRevival.Settings.Cooldown < 0.1)
			SurvivorBotSelfRevival.Settings.Cooldown = 0.1;
		
		SurvivorBotSelfRevival.Settings.ReviveCount = SurvivorBotSelfRevival.Settings.ReviveCount.tointeger();
		SurvivorBotSelfRevival.Settings.MinHealth = SurvivorBotSelfRevival.Settings.MinHealth.tointeger();
		
		SurvivorBotSelfRevival.Settings.KillChance = SurvivorBotSelfRevival.Settings.KillChance.tointeger();
		if(SurvivorBotSelfRevival.Settings.KillChance < 0)
			SurvivorBotSelfRevival.Settings.KillChance = 0;
		else if (SurvivorBotSelfRevival.Settings.KillChance > 100)
			SurvivorBotSelfRevival.Settings.KillChance = 100;
		
		SurvivorBotSelfRevival.Settings.StayDown = SurvivorBotSelfRevival.Settings.StayDown.tointeger();
		SurvivorBotSelfRevival.Settings.HealthLoss = SurvivorBotSelfRevival.Settings.HealthLoss.tointeger();
		
		SurvivorBotSelfRevival.Settings.Animation = SurvivorBotSelfRevival.Settings.Animation.tointeger();
		
		SurvivorBotSelfRevival.Settings.AnimationSync = SurvivorBotSelfRevival.Settings.AnimationSync.tointeger();
		
		delete LoadSettings;
	}
	
	Remain = {}
	CooldownStartTime = {}
	ReviveWithItem = {}
	HangingStartTime = {}
	IsReviving = {}
	
	DoesPlayerHaveReqItem = function(Player, PlayerID)
	{
		local reqs = SurvivorBotSelfRevival.Settings.Requires;
		if(0 in reqs)
		{
			local Inv = {};
			GetInvTable(Player, Inv);
			
			foreach(slot, weapon in Inv)
			{
				local name = weapon.GetClassname();
				local melee = null;
				if(name == "weapon_melee")
				{
					melee = WeaponLib.GetMeleeName(weapon);
					if(melee)
					{
						foreach(idx, tbl in reqs)
						{
							if(melee == tbl.item)
							{
								SurvivorBotSelfRevival.ReviveWithItem[PlayerID] <- 
								{
									index = idx
									item = weapon
									slot = slot
									name = name
								}
								return true;
							}
						}
					}
				}
				
				foreach(idx, tbl in reqs)
				{
					if(name == tbl.item)
					{
						SurvivorBotSelfRevival.ReviveWithItem[PlayerID] <- 
						{
							index = idx
							item = weapon
							slot = slot
							name = name
						}
						return true;
					}
				}
			}
			return false;
		}
		
		return true;
	}
	
	SetHealthByItem = function(Player, PlayerID, IsFromIncap = true)
	{
		if(PlayerID in SurvivorBotSelfRevival.ReviveWithItem)
		{
			local Item = SurvivorBotSelfRevival.ReviveWithItem[PlayerID].item;
			if(Item && Item.IsValid() && Item.GetOwnerEntity() == Player)
			{
				local arr_index = SurvivorBotSelfRevival.ReviveWithItem[PlayerID].index;
				local settings = SurvivorBotSelfRevival.Settings.Requires[arr_index];
				if(IsFromIncap)
				{
					local Health = "raw" in settings ? settings.raw : -1;
					local TempHealth = "temp" in settings ? settings.temp+0.1 : -1.0;
					local Reset = "reset" in settings ? settings.reset : false;
					
					if(Health > 0)
					{
						NetProps.SetPropInt(Player, "m_isGoingToDie", 0);
						Player.SetHealth(Health);
					}
					
					if(Reset)
						Player.SetReviveCount(0);
					
					if(TempHealth >= 0.0)
					{
						Player.SetHealthBuffer(TempHealth);
					}
				}
				
				if(!("remove" in settings) || settings.remove)
				{
					HelperLib.DropItemNoFireEvents(Player, Item.GetClassname());
					Item.Kill();
				}
			}
			else
			{
				local Slot = SurvivorBotSelfRevival.ReviveWithItem[PlayerID].slot;
				local Name = SurvivorBotSelfRevival.ReviveWithItem[PlayerID].name;
				local Inv = {};
				GetInvTable(Player, Inv);
				
				if(Slot in Inv)
				{
					if(Inv[Slot].GetClassname() == Name)
					{
						Item = Inv[Slot];
						local arr_index = SurvivorBotSelfRevival.ReviveWithItem[PlayerID].index;
						local settings = SurvivorBotSelfRevival.Settings.Requires[arr_index];
						if(IsFromIncap)
						{
							local Health = "raw" in settings ? settings.raw : -1;
							local TempHealth = "temp" in settings ? settings.temp+0.1 : -1.0;
							local Reset = "reset" in settings ? settings.reset : false;
							
							if(Health > 0)
							{
								NetProps.SetPropInt(Player, "m_isGoingToDie", 0);
								Player.SetHealth(Health);
							}
							
							if(Reset)
								Player.SetReviveCount(0);
							
							if(TempHealth >= 0.0)
							{
								Player.SetHealthBuffer(TempHealth);
							}
						}
						
						if(!("remove" in settings) || settings.remove)
						{
							HelperLib.DropItemNoFireEvents(Player, Item.GetClassname());
							Item.Kill();
						}
					}
				}
			}
			
			delete SurvivorBotSelfRevival.ReviveWithItem[PlayerID];
		}
	}
	
	ReviveBot = function(args)
	{
		if(RandomInt(1,100) > SurvivorBotSelfRevival.Settings.ReviveChance)
			return false;
		
		local Player = args.player;
		local PlayerID = args.id;
		local flag = args.flag;
		
		if(Player.IsValid())
		{
			if(IsPlayerABot(Player))
			{
				if(SurvivorBotSelfRevival.Settings.Animation)
				{
					HelperLib.PlayAnimation(Player, "CLEAR");
				}
				
				if(Player.GetHealth() + Player.GetHealthBuffer() < SurvivorBotSelfRevival.Settings.MinHealth)
					return false;
				
				SurvivorBotSelfRevival.CooldownStartTime[PlayerID] <- Time();
				
				if(flag == 0)
				{
					local Special = Player.GetSpecialInfectedDominatingMe();
					if(Special)
					{
						if(SurvivorBotSelfRevival.Remain[PlayerID].Total != -1)
							SurvivorBotSelfRevival.Remain[PlayerID].Total--;
						if(SurvivorBotSelfRevival.Remain[PlayerID].Attack != -1)
							SurvivorBotSelfRevival.Remain[PlayerID].Attack--;
							
						local ischarging = 0;
						local ability = null;
						if(Special.GetZombieType() == 6)
						{
							ability = NetProps.GetPropEntity(Special, "m_customAbility");
							if(ability)
							{
								ischarging = NetProps.GetPropInt(ability, "m_isCharging");
								if(ischarging)
									NetProps.SetPropInt(ability, "m_isCharging", 0);
							}
						}
						
						if(ischarging || RandomInt(1, 100) <= SurvivorBotSelfRevival.Settings.KillChance)
						{
							Special.Stagger(Vector(0,0,0));
							SurvivorBotSelfRevival.SetHealthByItem(Player, PlayerID, false);
							if(!SurvivorBotSelfRevival.Settings.StayDown)
								DoEntFire("!self", "RunScriptCode", "self.ReviveFromIncap()", 0.01, null, Player);
							
							HelperLib.KillPlayer(Special);

							if(!(Special.IsDead() || Special.IsDying()))
							{
								NetProps.SetPropInt(Special, "m_afButtonDisabled", NetProps.GetPropInt(Special, "m_afButtonDisabled") | IN_ATTACK2);
								local KillSpecial = function()
								{
									if(Special.IsValid())
									{
										HelperLib.KillPlayer(Special);
										if(Special.IsDead() || Special.IsDying())
										{
											NetProps.SetPropInt(Special, "m_afButtonDisabled", NetProps.GetPropInt(Special, "m_afButtonDisabled") & ~IN_ATTACK2);
											return false;
										}
										else
											return true;
									}
									else
										return false;
								}
								
								TimerLib.AddTimer(0.1, KillSpecial, null, TIMER_REPEAT);
							}
						}
						else
						{
							NetProps.SetPropInt(Special, "m_afButtonDisabled", NetProps.GetPropInt(Special, "m_afButtonDisabled") | IN_ATTACK2);
							Special.Stagger(Vector(0,0,0));
							SurvivorBotSelfRevival.SetHealthByItem(Player, PlayerID, false);
							if(!SurvivorBotSelfRevival.Settings.StayDown)
								DoEntFire("!self", "RunScriptCode", "self.ReviveFromIncap()", 0.01, null, Player);
							
							local ZClass = Special.GetZombieType();
							local ZClassToDuration = 
							{
								[1] = SurvivorBotSelfRevival.Settings.StaggerDuration.Smoker,
								[2] = 0,
								[3] = SurvivorBotSelfRevival.Settings.StaggerDuration.Hunter,
								[4] = 0,
								[5] = SurvivorBotSelfRevival.Settings.StaggerDuration.Jockey,
								[6] = SurvivorBotSelfRevival.Settings.StaggerDuration.Charger
							}
							
							local Retain = Time() + ZClassToDuration[ZClass];
							local StaggerTime = function()
							{
								if(Special.IsValid())
								{
									if(Special.IsDead() || Special.IsDying())
										return false;
									else
									{
										if(Time() >= Retain)
										{
											NetProps.SetPropFloat(Special, "m_flCycle", 1.0);
											NetProps.SetPropInt(Special, "m_afButtonDisabled", NetProps.GetPropInt(Special, "m_afButtonDisabled") & ~IN_ATTACK2);
											return false;
										}
										else
										{
											if(NetProps.GetPropInt(Special, "m_fFlags") & FL_ONGROUND && !Special.IsStaggering())
											{
												Special.Stagger(Vector(0,0,0));
											}
											return true;
										}
									}
								}
								else
									return false;
							}
							
							TimerLib.AddTimer(0.1, StaggerTime, null, TIMER_REPEAT);
						}
					}
				}
				else if (flag == 1)
				{
					if(PlayerID in SurvivorBotSelfRevival.HangingStartTime && Player.IsHangingFromLedge())//Double check
					{
						if(SurvivorBotSelfRevival.Remain[PlayerID].Total != -1)
							SurvivorBotSelfRevival.Remain[PlayerID].Total--;
						if(SurvivorBotSelfRevival.Remain[PlayerID].Ledge != -1)
							SurvivorBotSelfRevival.Remain[PlayerID].Ledge--;
						
						local Damage = ((Time() - SurvivorBotSelfRevival.HangingStartTime[PlayerID]) * SurvivorBotSelfRevival.Settings.HealthLoss).tointeger();
						
						Player.ReviveFromIncap();
						
						local Health = Player.GetHealth();
						local NewHealth = Health - Damage;
						
						if(NewHealth <= 0)
						{
							Damage = abs(NewHealth);
							NetProps.SetPropInt(Player, "m_isGoingToDie", 1);
							
							Health = Player.GetHealthBuffer();
							NewHealth = Health - Damage;
							if(NewHealth < 0.0)
								NewHealth = 0.0;
							
							Player.SetHealth(1);
							Player.SetHealthBuffer(NewHealth);
						}
						else
						{
							Player.SetHealth(NewHealth);
						}
						
						SurvivorBotSelfRevival.SetHealthByItem(Player, PlayerID, false);
					}
				}
				else if(Player.IsIncapacitated())//Double check
				{
					Player.ReviveFromIncap();
								
					if(SurvivorBotSelfRevival.Remain[PlayerID].Total != -1)
						SurvivorBotSelfRevival.Remain[PlayerID].Total--;
					if(SurvivorBotSelfRevival.Remain[PlayerID].Ground != -1)
						SurvivorBotSelfRevival.Remain[PlayerID].Ground--;
					
					SurvivorBotSelfRevival.SetHealthByItem(Player, PlayerID, true);
				}
			}
		}
		return false;
	}
}

::SurvivorBotSelfRevivalEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SurvivorBotSelfRevival.LoadSettings();
		
		SurvivorBotSelfRevivalEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_lunge_pounce = function (params)
	{
		local Player = GetPlayerFromUserID(params.victim);
		if(!Player)
			return;
		if(!IsPlayerABot(Player))
			return;
		
		if(SurvivorBotSelfRevival.Settings.ReviveCount >= 0 && HelperLib.GetReviveCount(Player) > SurvivorBotSelfRevival.Settings.ReviveCount)
		{
			return;
		}
		
		if(!(params.victim in SurvivorBotSelfRevival.Remain))
		{
			SurvivorBotSelfRevival.Remain[params.victim] <- 
			{
				Total = SurvivorBotSelfRevival.Settings.Times.Total
				Attack = SurvivorBotSelfRevival.Settings.Times.Attack
				Ledge = SurvivorBotSelfRevival.Settings.Times.Ledge
				Ground = SurvivorBotSelfRevival.Settings.Times.Ground
			}
		}
		
		if((SurvivorBotSelfRevival.Remain[params.victim].Total != -1 && SurvivorBotSelfRevival.Remain[params.victim].Total <= 0) 
		|| (SurvivorBotSelfRevival.Remain[params.victim].Attack != -1 && SurvivorBotSelfRevival.Remain[params.victim].Attack <= 0))
		{
			return;
		}
		
		if(Player.GetHealth() + Player.GetHealthBuffer() < SurvivorBotSelfRevival.Settings.MinHealth)
		{
			return;
		}
		
		if(!(SurvivorBotSelfRevival.DoesPlayerHaveReqItem(Player, params.victim)))
		{
			return;
		}
		
		local Duration;
			
		if(params.victim in SurvivorBotSelfRevival.CooldownStartTime)
		{
			Duration = SurvivorBotSelfRevival.Settings.Cooldown - Time() + SurvivorBotSelfRevival.CooldownStartTime[params.victim];
			if(Duration <= 0.0)
				Duration = SurvivorBotSelfRevival.Settings.ReviveDuration;
			else
				Duration += SurvivorBotSelfRevival.Settings.ReviveDuration;
		}
		else
			Duration = SurvivorBotSelfRevival.Settings.ReviveDuration;
		
		TimerLib.AddTimerByName("SBSR_Revive" + params.victim.tostring(), Duration, SurvivorBotSelfRevival.ReviveBot, {player = Player, id = params.victim, flag = 0});
	}
	OnGameEvent_jockey_ride = function (params)
	{
		SurvivorBotSelfRevivalEvents.OnGameEvent_lunge_pounce({victim = params.victim});
	}
	OnGameEvent_choke_start = function (params)
	{
		SurvivorBotSelfRevivalEvents.OnGameEvent_lunge_pounce({victim = params.victim});
	}
	OnGameEvent_charger_pummel_start = function (params)
	{
		SurvivorBotSelfRevivalEvents.OnGameEvent_lunge_pounce({victim = params.victim});
	}
	
	OnGameEvent_player_ledge_grab = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!IsPlayerABot(Player))
			return;
		
		if(SurvivorBotSelfRevival.Settings.ReviveCount >= 0 && HelperLib.GetReviveCount(Player) > SurvivorBotSelfRevival.Settings.ReviveCount)
		{
			return;
		}
		
		if(!(params.userid in SurvivorBotSelfRevival.Remain))
		{
			SurvivorBotSelfRevival.Remain[params.userid] <- 
			{
				Total = SurvivorBotSelfRevival.Settings.Times.Total
				Attack = SurvivorBotSelfRevival.Settings.Times.Attack
				Ledge = SurvivorBotSelfRevival.Settings.Times.Ledge
				Ground = SurvivorBotSelfRevival.Settings.Times.Ground
			}
		}
		
		if((SurvivorBotSelfRevival.Remain[params.userid].Total != -1 && SurvivorBotSelfRevival.Remain[params.userid].Total <= 0) 
		|| (SurvivorBotSelfRevival.Remain[params.userid].Ledge != -1 && SurvivorBotSelfRevival.Remain[params.userid].Ledge <= 0))
		{
			return;
		}
		
		if(Player.GetHealth() + Player.GetHealthBuffer() < SurvivorBotSelfRevival.Settings.MinHealth)
		{
			return;
		}
		
		if(!(SurvivorBotSelfRevival.DoesPlayerHaveReqItem(Player, params.userid)))
		{
			return;
		}
		
		local GameTime = Time();
		SurvivorBotSelfRevival.HangingStartTime[params.userid] <- GameTime;
		
		local Duration;
		
		if(params.userid in SurvivorBotSelfRevival.CooldownStartTime)
		{
			Duration = SurvivorBotSelfRevival.Settings.Cooldown - GameTime + SurvivorBotSelfRevival.CooldownStartTime[params.userid];
			if(Duration <= 0.0)
				Duration = SurvivorBotSelfRevival.Settings.ReviveDuration;
			else
				Duration += SurvivorBotSelfRevival.Settings.ReviveDuration;
		}
		else
			Duration = SurvivorBotSelfRevival.Settings.ReviveDuration;
		
		local TimerName = "SBSR_Revive" + params.userid.tostring();
		TimerLib.AddTimerByName(TimerName, Duration, SurvivorBotSelfRevival.ReviveBot, {player = Player, id = params.userid, flag = 1});
		
		if(SurvivorBotSelfRevival.Settings.Animation)
		{
			local UpdateAnim = function()
			{
				if(Player.IsValid() && TimerLib.IsTimerExist(TimerName))
				{
					if(Player.IsHangingFromLedge())
					{
						HelperLib.PlayAnimation(Player, "ACT_TERROR_LEDGE_CLIMB", false, false, true, true, true, false, false, false, true, -1, 0.0);
						return true;
					}
				}
				
				HelperLib.PlayAnimation(Player, "CLEAR");
				return false;
			}
			
			if(SurvivorBotSelfRevival.Settings.AnimationSync)
			{
				HelperLib.PlayAnimation(Player, "CLEAR");
				
				local seq_duration = Player.GetSequenceDuration(Player.LookupSequence("ACT_TERROR_LEDGE_CLIMB")) * 0.9;
				if(seq_duration > 0.0)
				{
					TimerLib.AddTimerByName("SBSR_AnimationSync" + params.userid.tostring(), Duration - seq_duration, function()
					{
						TimerLib.AddTimer(1.0, UpdateAnim, null, TIMER_REPEAT);
					});
				}
			}
			else
			{
				TimerLib.AddTimer(1.0, UpdateAnim, null, TIMER_REPEAT);
			}
		}
	}
	
	OnGameEvent_player_incapacitated = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		if(!IsPlayerABot(Player))
			return;
		if(Player.IsDominatedBySpecialInfected())
		{
			SurvivorBotSelfRevivalEvents.OnGameEvent_lunge_pounce({victim = params.userid});
			return;
		}
		
		if(SurvivorBotSelfRevival.Settings.ReviveCount >= 0 && HelperLib.GetReviveCount(Player) > SurvivorBotSelfRevival.Settings.ReviveCount)
		{
			return;
		}
		
		if(!(params.userid in SurvivorBotSelfRevival.Remain))
		{
			SurvivorBotSelfRevival.Remain[params.userid] <- 
			{
				Total = SurvivorBotSelfRevival.Settings.Times.Total
				Attack = SurvivorBotSelfRevival.Settings.Times.Attack
				Ledge = SurvivorBotSelfRevival.Settings.Times.Ledge
				Ground = SurvivorBotSelfRevival.Settings.Times.Ground
			}
		}
		
		if((SurvivorBotSelfRevival.Remain[params.userid].Total != -1 && SurvivorBotSelfRevival.Remain[params.userid].Total <= 0) 
		|| (SurvivorBotSelfRevival.Remain[params.userid].Ground != -1 && SurvivorBotSelfRevival.Remain[params.userid].Ground <= 0))
		{
			return;
		}
		
		if(Player.GetHealth() + Player.GetHealthBuffer() < SurvivorBotSelfRevival.Settings.MinHealth)
		{
			return;
		}
		
		if(!(SurvivorBotSelfRevival.DoesPlayerHaveReqItem(Player, params.userid)))
		{
			return;
		}
		
		local Duration;
			
		if(params.userid in SurvivorBotSelfRevival.CooldownStartTime)
		{
			Duration = SurvivorBotSelfRevival.Settings.Cooldown - Time() + SurvivorBotSelfRevival.CooldownStartTime[params.userid];
			if(Duration <= 0.0)
				Duration = SurvivorBotSelfRevival.Settings.ReviveDuration;
			else
				Duration += SurvivorBotSelfRevival.Settings.ReviveDuration;
		}
		else
			Duration = SurvivorBotSelfRevival.Settings.ReviveDuration;
		
		local TimerName = "SBSR_Revive" + params.userid.tostring()
		TimerLib.AddTimerByName(TimerName, Duration, SurvivorBotSelfRevival.ReviveBot, {player = Player, id = params.userid, flag = 2});
		
		if(SurvivorBotSelfRevival.Settings.Animation)
		{
			local UpdateAnim = function()
			{
				if(Player.IsValid() && TimerLib.IsTimerExist(TimerName))
				{
					if(Player.IsIncapacitated())
					{
						HelperLib.PlayAnimation(Player, "ACT_TERROR_INCAP_TO_STAND", false, false, true, true, true, false, false, false, false, -1, 0.0);
						return true;
					}
				}
				
				HelperLib.PlayAnimation(Player, "CLEAR");
				return false;
			}
			
			if(SurvivorBotSelfRevival.Settings.AnimationSync)
			{
				HelperLib.PlayAnimation(Player, "CLEAR");
				
				local seq_duration = Player.GetSequenceDuration(Player.LookupSequence("ACT_TERROR_INCAP_TO_STAND")) * 0.9;
				if(seq_duration > 0.0)
				{
					TimerLib.AddTimerByName("SBSR_AnimationSync" + params.userid.tostring(), Duration - seq_duration, function()
					{
						TimerLib.AddTimer(1.0, UpdateAnim, null, TIMER_REPEAT);
					});
				}
			}
			else
			{
				TimerLib.AddTimer(1.0, UpdateAnim, null, TIMER_REPEAT);
			}
		}
	}
	
	OnGameEvent_revive_success = function (params)
	{
		if("userid" in params)
		{
			if (params.subject != params.userid)
				TimerLib.RemoveTimer("SBSR_Revive" + params.subject.tostring());
		}
		
		if(params.subject in SurvivorBotSelfRevival.HangingStartTime)
			delete SurvivorBotSelfRevival.HangingStartTime[params.subject];
	}
	OnGameEvent_player_ledge_release = function (params)
	{
		SurvivorBotSelfRevivalEvents.OnGameEvent_revive_success({subject = params.userid});
		
		if(params.userid in SurvivorBotSelfRevival.HangingStartTime)
			delete SurvivorBotSelfRevival.HangingStartTime[params.userid];
	}
	OnGameEvent_player_death = function (params)
	{
		if("userid" in params)
			SurvivorBotSelfRevivalEvents.OnGameEvent_revive_success({subject = params.userid});
	}
	OnGameEvent_pounce_end = function (params)
	{
		if("victim" in params)
		{
			local Player = GetPlayerFromUserID(params.victim);
			if(Player)
			{
				if(Player.IsIncapacitated())
				{
					if(SurvivorBotSelfRevival.Settings.StayDown)
					{
						local delay = function(id)
						{
							SurvivorBotSelfRevivalEvents.OnGameEvent_player_incapacitated({userid = id})
						}
						HelperLib.RequestFrame(delay, params.victim);
					}
					else if(params.victim in SurvivorBotSelfRevival.CooldownStartTime)
					{
						if (SurvivorBotSelfRevival.Settings.Cooldown - Time() + SurvivorBotSelfRevival.CooldownStartTime[params.victim] >= 0.0)
							SurvivorBotSelfRevivalEvents.OnGameEvent_player_incapacitated({userid = params.victim});
					}
				}
				else if (Player.IsHangingFromLedge())
				{
					SurvivorBotSelfRevivalEvents.OnGameEvent_player_ledge_grab({userid = params.victim});
				}
				else
					SurvivorBotSelfRevivalEvents.OnGameEvent_revive_success({subject = params.victim});
			}
		}
	}
	OnGameEvent_jockey_ride_end = function (params)
	{
		SurvivorBotSelfRevivalEvents.OnGameEvent_pounce_end(params);
	}
	OnGameEvent_tongue_release = function (params)
	{
		SurvivorBotSelfRevivalEvents.OnGameEvent_pounce_end(params);
	}
	OnGameEvent_charger_pummel_end = function (params)
	{
		SurvivorBotSelfRevivalEvents.OnGameEvent_pounce_end(params);
	}
	OnGameEvent_charger_carry_end = function (params)
	{
		local Charger = GetPlayerFromUserID(params.userid);
		if(Charger)
		{
			if(Charger.GetHealth() <= 0)
				SurvivorBotSelfRevivalEvents.OnGameEvent_pounce_end(params);
		}
	}
}

__CollectEventCallbacks(::SurvivorBotSelfRevivalEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);