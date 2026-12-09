/*
	Tank Feature Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnGiveDamage");
IncludeScript("EventLib/OnAbilityUse");

::TankFeatureModifier <-
{
	Settings = 
	{
		KnockBackNormal = false
		KnockBackIncap = true
		KnockBackRock = true
		ForceNormal = 800.0
		ForceIncap = 800.0
		ForceRock = 800.0
		BileSpeed = 1.0
		BurnSpeed = 1.0
		MaxBurnTime = 100.0
		ThrowJump = 1
		FriendlyRock = 3
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("TankFeatureModifier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"KnockBackNormal = false"
				"KnockBackIncap = true"
				"KnockBackRock = true"
				"ForceNormal = 800.0"
				"ForceIncap = 800.0"
				"ForceRock = 800.0"
				"BileSpeed = 1.0"
				"BurnSpeed = 1.0"
				"MaxBurnTime = 100.0"
				"ThrowJump = 1"
				"FriendlyRock = 3"
			]
			HelperLib.SaveTable("TankFeatureModifier/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in TankFeatureModifier.Settings)
				{
					TankFeatureModifier.Settings[setting] = val;
				}
			}
		}
		
		TankFeatureModifier.Settings.ForceNormal = TankFeatureModifier.Settings.ForceNormal.tofloat();
		if(TankFeatureModifier.Settings.ForceNormal < 0.0)
			TankFeatureModifier.Settings.ForceNormal = 0.0;
			
		TankFeatureModifier.Settings.ForceIncap = TankFeatureModifier.Settings.ForceIncap.tofloat();
		if(TankFeatureModifier.Settings.ForceIncap < 0.0)
			TankFeatureModifier.Settings.ForceIncap = 0.0;
			
		TankFeatureModifier.Settings.ForceRock = TankFeatureModifier.Settings.ForceRock.tofloat();
		if(TankFeatureModifier.Settings.ForceRock < 0.0)
			TankFeatureModifier.Settings.ForceRock = 0.0;
		
		TankFeatureModifier.Settings.BileSpeed = TankFeatureModifier.Settings.BileSpeed.tofloat();
		if(TankFeatureModifier.Settings.BileSpeed < 0.01)
			TankFeatureModifier.Settings.BileSpeed = 0.01;
		
		TankFeatureModifier.Settings.BurnSpeed = TankFeatureModifier.Settings.BurnSpeed.tofloat();
		if(TankFeatureModifier.Settings.BurnSpeed < 0.01)
			TankFeatureModifier.Settings.BurnSpeed = 0.01;
			
		TankFeatureModifier.Settings.MaxBurnTime = TankFeatureModifier.Settings.MaxBurnTime.tofloat();
		if(TankFeatureModifier.Settings.MaxBurnTime < 0.0)
			TankFeatureModifier.Settings.MaxBurnTime = 0.0;
		
		TankFeatureModifier.Settings.ThrowJump = TankFeatureModifier.Settings.ThrowJump.tointeger();
		if(TankFeatureModifier.Settings.ThrowJump < 0)
			TankFeatureModifier.Settings.ThrowJump = 0;
		else if (TankFeatureModifier.Settings.ThrowJump > 2)
			TankFeatureModifier.Settings.ThrowJump = 2
		
		if(TankFeatureModifier.Settings.BileSpeed == 1.0)
		{
			TankFeatureModifierEvents.OnGameEvent_player_now_it = function(params){};
			TankFeatureModifierEvents.OnGameEvent_player_no_longer_it = function(params){};
		}
		
		if(TankFeatureModifier.Settings.BurnSpeed == 1.0)
		{
			if(TankFeatureModifier.Settings.MaxBurnTime)
			{
				TankFeatureModifierEvents.OnGameEvent_player_hurt = function(params)
				{
					local Player = GetPlayerFromUserID(params.userid);
					
					if(!Player)
						return;
						
					local PlayerID = params.userid;
					
					if(Player.GetZombieType() == 8)
					{
						if("type" in params)
						{
							if(params.type & DMG_BURN)
							{
								if(!(PlayerID in TankFeatureModifier.IsTankExtinguishing))
								{
									TankFeatureModifier.IsTankExtinguishing[PlayerID] <- true;
									
									local ExtinguishTime = function()
									{
										if(!Player.IsValid())
											return false;
										else if(Player.IsIncapacitated() || Player.IsDead() || Player.IsDying() || Player.GetZombieType() != 8)
											return false;
										else
										{
											Player.Extinguish();
											if(PlayerID in TankFeatureModifier.IsTankExtinguishing)
												delete TankFeatureModifier.IsTankExtinguishing[PlayerID];
										}
										
										return false;
									}
									
									TimerLib.CreateTimer(TankFeatureModifier.Settings.MaxBurnTime, ExtinguishTime);
								}
							}
						}
					}
				}
			}
			else
			{
				TankFeatureModifierEvents.OnGameEvent_player_hurt = function(params)
				{
					local Player = GetPlayerFromUserID(params.userid);
					
					if(!Player)
						return;
						
					local PlayerID = params.userid;
					
					if(Player.GetZombieType() == 8)
					{
						if("type" in params)
						{
							if(params.type & DMG_BURN)
							{
								Player.Extinguish();
							}
						}
					}
				}
			}
		}
		
		if(!TankFeatureModifier.Settings.ThrowJump)
		{
			EventLib.OnAbilityUse.Tank.TankFeatureModifier <- function (a,b) {};
			delete EventLib.OnAbilityUse.Tank.TankFeatureModifier;
		}
		
		if(!TankFeatureModifier.Settings.KnockBackRock && !TankFeatureModifier.Settings.KnockBackIncap)
		{
			TankFeatureModifierEvents.OnGameEvent_player_incapacitated = function(params){};
		}
			
		if(!TankFeatureModifier.Settings.FriendlyRock && !TankFeatureModifier.Settings.KnockBackRock && !TankFeatureModifier.Settings.KnockBackIncap && !TankFeatureModifier.Settings.KnockBackNormal)
		{
			EventLib.OnGiveDamage.Tank.TankFeatureModifier <- function (a,b,c,d,e,f,h,i,j,k) {};
			delete EventLib.OnGiveDamage.Tank.TankFeatureModifier;
		}
		else if ((TankFeatureModifier.Settings.FriendlyRock || TankFeatureModifier.Settings.KnockBackRock) && !TankFeatureModifier.Settings.KnockBackIncap && !TankFeatureModifier.Settings.KnockBackNormal)
		{
			EventLib.OnGiveDamage.Tank.TankFeatureModifier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				if(!Inflictor)
					return;
				
				if (Inflictor.GetClassname()[0] == 't')
				{
					local IsVictimPlayer = Victim.IsPlayer();
					if(TankFeatureModifier.Settings.FriendlyRock & 1 && IsVictimPlayer)
					{
						if(!Victim.IsSurvivor())
						{
							Inflictor.TakeDamage(100.0, 0, null);
							damagetable.DamageDone = 0.0;
						}
					}
					else if (TankFeatureModifier.Settings.FriendlyRock & 2)
					{
						Inflictor.TakeDamage(100.0, 0, null);
						damagetable.DamageDone = 0.0;
					}
					
					if(TankFeatureModifier.Settings.KnockBackRock && IsVictimPlayer)
					{
						if(Victim.IsSurvivor())
						{
							//Need to wait for the rock to be destroyed
							local WaitRock = function()
							{
								if(!Victim.IsValid())
									return;
								else if(Victim.IsDead() || Victim.IsDying())
									return;
								else
									HelperLib.KnockBackEntity(Victim, 0, (Victim.GetOrigin() - Attacker.GetOrigin()), TankFeatureModifier.Settings.ForceRock);
							}
							
							HelperLib.RequestFrame(WaitRock);
						}
					}
				}
			}
		}
		else if (!TankFeatureModifier.Settings.FriendlyRock && !TankFeatureModifier.Settings.KnockBackRock && (TankFeatureModifier.Settings.KnockBackIncap || TankFeatureModifier.Settings.KnockBackNormal))
		{
			EventLib.OnGiveDamage.Tank.TankFeatureModifier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				if(!Inflictor)
					return;
				
				if (Inflictor.GetClassname()[0] == 'w')
				{
					if(Victim.IsPlayer())
					{
						if(TankFeatureModifier.Settings.KnockBackNormal)
						{
							if(Victim.IsSurvivor() && !Victim.IsIncapacitated())
								HelperLib.KnockBackEntity(Victim, Attacker.EyeAngles(), null, TankFeatureModifier.Settings.ForceNormal);
						}
						if(TankFeatureModifier.Settings.KnockBackIncap)
						{
							if(Victim.IsSurvivor() && Victim.IsIncapacitated())
							{
								HelperLib.KnockBackEntity(Victim, Attacker.EyeAngles(), null, TankFeatureModifier.Settings.ForceIncap);
							}
						}
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	IsTankOnFire = {}
	IsTankExtinguishing = {}
}

::TankFeatureModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		TankFeatureModifier.LoadSettings();
		
		TankFeatureModifierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_tank_spawn = function (params)
	{
		if(params.userid in TankFeatureModifier.IsTankOnFire)
			delete TankFeatureModifier.IsTankOnFire[params.userid];
		if(params.userid in TankFeatureModifier.IsTankExtinguishing)
			delete TankFeatureModifier.IsTankExtinguishing[params.userid];
	}
	
	OnGameEvent_player_hurt = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		
		if(!Player)
			return;
			
		local PlayerID = params.userid;
		
		if(Player.GetZombieType() == 8)
		{
			if("type" in params)
			{
				if(params.type & DMG_BURN)
				{
					if(TankFeatureModifier.Settings.BurnSpeed != 1.0)
					{
						if(!(PlayerID in TankFeatureModifier.IsTankOnFire))
						{
							TankFeatureModifier.IsTankOnFire[PlayerID] <- true;
							
							NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*TankFeatureModifier.Settings.BurnSpeed);
							
							local OnFireCheck = function()
							{
								if(!Player.IsValid())
									return false;
								else if(Player.IsIncapacitated() || Player.IsDead() || Player.IsDying() || Player.GetZombieType() != 8)
									return false;
								else if(!Player.IsOnFire())
								{
									NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")/TankFeatureModifier.Settings.BurnSpeed);
									
									if(PlayerID in TankFeatureModifier.IsTankOnFire)
										delete TankFeatureModifier.IsTankOnFire[PlayerID];
									return false;
								}
								else
									return true;
							}
							
							TimerLib.CreateTimer(0.01, OnFireCheck, null, TIMER_REPEAT);
						}
					}
					
					if(TankFeatureModifier.Settings.MaxBurnTime)
					{
						if(!(PlayerID in TankFeatureModifier.IsTankExtinguishing))
						{
							TankFeatureModifier.IsTankExtinguishing[PlayerID] <- true;
							
							local ExtinguishTime = function()
							{
								if(!Player.IsValid())
									return false;
								else if(Player.IsIncapacitated() || Player.IsDead() || Player.IsDying() || Player.GetZombieType() != 8)
									return false;
								else
								{
									Player.Extinguish();
									if(PlayerID in TankFeatureModifier.IsTankExtinguishing)
										delete TankFeatureModifier.IsTankExtinguishing[PlayerID];
								}
								
								return false;
							}
							
							TimerLib.CreateTimer(TankFeatureModifier.Settings.MaxBurnTime, ExtinguishTime);
						}
					}
					else
					{
						Player.Extinguish();
					}
				}
			}
		}
	}
	
	OnGameEvent_player_incapacitated = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		
		if(Player)
		{
			if(Player.GetZombieType() == 8)
				return;
		}
		
		if (!("attacker" in params))
			return;
		
		local Attacker = GetPlayerFromUserID(params.attacker);
	
		if (!Attacker)
			return;
		if (Attacker.GetZombieType() != 8)
			return;
		if(params.weapon.len() < 5)
			return;
			
		if(TankFeatureModifier.Settings.KnockBackIncap)
		{
			if(params.weapon[5] == 'c')
			{
				HelperLib.KnockBackEntity(Player, Attacker.EyeAngles(), null, TankFeatureModifier.Settings.ForceIncap);
			}
		}
		if(TankFeatureModifier.Settings.KnockBackRock)
		{
			if(params.weapon[5] == 'r')
			{
				HelperLib.KnockBackEntity(Player, Attacker.EyeAngles(), null, TankFeatureModifier.Settings.ForceIncap);
			}
		}
	}
	
	OnGameEvent_player_now_it = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(Player.GetZombieType() != 8)
			return;
		
		NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")*TankFeatureModifier.Settings.BileSpeed);
	}
	
	OnGameEvent_player_no_longer_it = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(Player.GetZombieType() != 8)
			return;
		
		NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue")/TankFeatureModifier.Settings.BileSpeed);
	}
}

__CollectEventCallbacks(::TankFeatureModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnGiveDamage::Tank::TankFeatureModifier (Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Inflictor)
		return;
	
	switch (Inflictor.GetClassname()[0])
	{
		case 't'://tank_rock
		{
			local IsVictimPlayer = Victim.IsPlayer();
			
			if(TankFeatureModifier.Settings.FriendlyRock & 1 && IsVictimPlayer)
			{
				if(!Victim.IsSurvivor())
				{
					Inflictor.TakeDamage(100.0, 0, null);
					damagetable.DamageDone = 0.0;
				}
			}
			else if (TankFeatureModifier.Settings.FriendlyRock & 2)
			{
				Inflictor.TakeDamage(100.0, 0, null);
				damagetable.DamageDone = 0.0;
			}
			
			if(TankFeatureModifier.Settings.KnockBackRock && IsVictimPlayer)
			{
				if(Victim.IsSurvivor())
				{
					//Need to wait for the rock to be destroyed
					local WaitRock = function()
					{
						if(!Victim.IsValid())
							return;
						else if(Victim.IsDead() || Victim.IsDying())
							return;
						else
							HelperLib.KnockBackEntity(Victim, 0, (Victim.GetOrigin() - Attacker.GetOrigin()), TankFeatureModifier.Settings.ForceRock);
					}
					
					HelperLib.RequestFrame(WaitRock);
				}
			}
			break;
		}
		case 'w'://weapon_tank_claw
		{
			if(Victim.IsPlayer())
			{
				if(TankFeatureModifier.Settings.KnockBackNormal)
				{
					if(Victim.IsSurvivor() && !Victim.IsIncapacitated())
						HelperLib.KnockBackEntity(Victim, Attacker.EyeAngles(), null, TankFeatureModifier.Settings.ForceNormal);
				}
				if(TankFeatureModifier.Settings.KnockBackIncap)
				{
					if(Victim.IsSurvivor() && Victim.IsIncapacitated())
					{
						HelperLib.KnockBackEntity(Victim, Attacker.EyeAngles(), null, TankFeatureModifier.Settings.ForceIncap);
					}
				}
			}
			break;
		}
	}
}

function EventLib::OnAbilityUse::Tank::TankFeatureModifier (Tank, TankID)
{
	local KillTime = Time() + 2.5;
	
	local ForceJump = function(args)
	{
		if(!Tank.IsValid() || Time() >= KillTime)
			return false;
		else if(Tank.IsIncapacitated() || Tank.IsDead() || Tank.IsDying() || Tank.GetZombieType() != 8)
			return false;
		else
		{
			local Button = Tank.GetButtonMask();
			
			if((TankFeatureModifier.Settings.ThrowJump == 1 && HelperLib.GetFlags(Tank) & FL_ONGROUND))
			{
				if(args.HasReleasedJump && Button & BUTTON_JUMP)
				{
					args.HasReleasedJump = false;
					local velocity = Tank.GetVelocity();
					if(velocity.z < 270.0)
					{
						velocity.z = 270.0;
						Tank.SetVelocity(velocity);
					}
				}
			}
			else if (TankFeatureModifier.Settings.ThrowJump == 2)
			{
				if(Button & BUTTON_JUMP)
				{
					local velocity = Tank.GetVelocity();
					if(velocity.z < 270.0)
					{
						velocity.z = 270.0;
						Tank.SetVelocity(velocity);
					}
				}
			}
			
			args.HasReleasedJump = !(Button & BUTTON_JUMP);
			return true;
		}
	}
	
	TimerLib.CreateTimer(0.01, ForceJump, {HasReleasedJump = !(Tank.GetButtonMask() & BUTTON_JUMP)}, TIMER_REPEAT)
}