/*
	Advanced Grenades by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::AdvancedGrenades <-
{
	Settings = 
	{
		weapon_pipe_bomb = 
		{
			Targets = 511
			StartleWitch = 1
			ForceInfectedRunAway = 0
			AllowThrowAttach = 0
		}
		weapon_molotov = 
		{
			Targets = 511
			IgniteTimes = 5
			IgniteDuration = 5.0
			IgniteDurationStr = "5.0"
		}
		weapon_vomitjar = 
		{
			Targets = 511
			VomitTimes = 5
			VomitDuration = 5.0
		}
		
		ShoveOnly = 1
		Button = 524288
		HoldButton = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("AdvancedGrenades/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"weapon_pipe_bomb ="
				"{"
				"	Targets = 511"
				"	StartleWitch = 1"
				"	ForceInfectedRunAway = 0"
				"	AllowThrowAttach = 0"
				"}"
				"weapon_molotov ="
				"{"
				"	Targets = 511"
				"	IgniteTimes = 5"
				"	IgniteDuration = 5.0"
				"}"
				"weapon_vomitjar ="
				"{"
				"	Targets = 511"
				"	VomitTimes = 5"
				"	VomitDuration = 5.0"
				"}"
				""
				"ShoveOnly = 1"
				"Button = 524288"
				"HoldButton = 0"
			]
			HelperLib.SaveTable("AdvancedGrenades/Settings", {}, Array);
		}
		else 
		{
			foreach(wep, val in Table)
			{
				if (wep in AdvancedGrenades.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(s, v in val)
						{
							if(s in AdvancedGrenades.Settings[wep])
							{
								AdvancedGrenades.Settings[wep][s] = v;
							}
						}
					}
					else
					{
						AdvancedGrenades.Settings[wep] = val;
					}
				}
			}
		}
		
		AdvancedGrenades.Settings.weapon_pipe_bomb.Targets = AdvancedGrenades.Settings.weapon_pipe_bomb.Targets.tointeger();
		AdvancedGrenades.Settings.weapon_pipe_bomb.StartleWitch = !!AdvancedGrenades.Settings.weapon_pipe_bomb.StartleWitch;
		AdvancedGrenades.Settings.weapon_pipe_bomb.ForceInfectedRunAway = !!AdvancedGrenades.Settings.weapon_pipe_bomb.ForceInfectedRunAway;
		AdvancedGrenades.Settings.weapon_pipe_bomb.AllowThrowAttach = !!AdvancedGrenades.Settings.weapon_pipe_bomb.AllowThrowAttach;
		
		AdvancedGrenades.Settings.weapon_molotov.Targets = AdvancedGrenades.Settings.weapon_molotov.Targets.tointeger();
		AdvancedGrenades.Settings.weapon_molotov.IgniteTimes = AdvancedGrenades.Settings.weapon_molotov.IgniteTimes.tointeger();
		AdvancedGrenades.Settings.weapon_molotov.IgniteDuration = AdvancedGrenades.Settings.weapon_molotov.IgniteDuration.tofloat();
		AdvancedGrenades.Settings.weapon_molotov.IgniteDurationStr <- AdvancedGrenades.Settings.weapon_molotov.IgniteDuration.tostring();
		
		AdvancedGrenades.Settings.weapon_vomitjar.Targets = AdvancedGrenades.Settings.weapon_vomitjar.Targets.tointeger();
		AdvancedGrenades.Settings.weapon_vomitjar.VomitTimes = AdvancedGrenades.Settings.weapon_vomitjar.VomitTimes.tointeger();
		AdvancedGrenades.Settings.weapon_vomitjar.VomitDuration = AdvancedGrenades.Settings.weapon_vomitjar.VomitDuration.tofloat();
		
		AdvancedGrenades.Settings.ShoveOnly = AdvancedGrenades.Settings.ShoveOnly.tointeger();
		AdvancedGrenades.Settings.Button = AdvancedGrenades.Settings.Button.tointeger();
		AdvancedGrenades.Settings.HoldButton = AdvancedGrenades.Settings.HoldButton.tointeger();
		
		if(AdvancedGrenades.Settings.ShoveOnly)
			IncludeScript("EventLib/OnShoved");
		else
			IncludeScript("EventLib/OnPlayerRunCmd");
		
		if("OnShoved" in ::EventLib)
		{
			local OnShoved = ::EventLib.OnShoved;
			if("AdvancedGrenades" in OnShoved.Smoker)
				delete OnShoved.Smoker.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Hunter)
				delete OnShoved.Hunter.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Boomer)
				delete OnShoved.Boomer.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Spitter)
				delete OnShoved.Spitter.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Jockey)
				delete OnShoved.Jockey.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Charger)
				delete OnShoved.Charger.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Witch)
				delete OnShoved.Witch.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Tank)
				delete OnShoved.Tank.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Common)
				delete OnShoved.Common.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.Survivor)
				delete OnShoved.Survivor.AdvancedGrenades;
			if("AdvancedGrenades" in OnShoved.L4D1Survivor)
				delete OnShoved.L4D1Survivor.AdvancedGrenades;
		}
		if("OnPlayerRunCmd" in ::EventLib)
		{
			if("AdvancedGrenades" in ::EventLib.OnPlayerRunCmd.Scanner)
				delete ::EventLib.OnPlayerRunCmd.Scanner.AdvancedGrenades;
		}
		
		if(AdvancedGrenades.Settings.ShoveOnly)
		{
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 1 || AdvancedGrenades.Settings.weapon_molotov.Targets & 1 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 1)
			{
				::EventLib.OnShoved.Smoker.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 1, 1);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 2 || AdvancedGrenades.Settings.weapon_molotov.Targets & 2 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 2)
			{
				::EventLib.OnShoved.Boomer.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 2, 2);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 4 || AdvancedGrenades.Settings.weapon_molotov.Targets & 4 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 4)
			{
				::EventLib.OnShoved.Hunter.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 3, 4);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 8 || AdvancedGrenades.Settings.weapon_molotov.Targets & 8 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 8)
			{
				::EventLib.OnShoved.Spitter.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 4, 8);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 16 || AdvancedGrenades.Settings.weapon_molotov.Targets & 16 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 16)
			{
				::EventLib.OnShoved.Jockey.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 5, 16);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 32 || AdvancedGrenades.Settings.weapon_molotov.Targets & 32 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 32)
			{
				::EventLib.OnShoved.Charger.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 6, 32);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 64 || AdvancedGrenades.Settings.weapon_molotov.Targets & 64 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 64)
			{
				::EventLib.OnShoved.Witch.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 7, 64);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 128 || AdvancedGrenades.Settings.weapon_molotov.Targets & 128 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 128)
			{
				::EventLib.OnShoved.Tank.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 8, 128);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 256 || AdvancedGrenades.Settings.weapon_molotov.Targets & 256 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 256)
			{
				::EventLib.OnShoved.Common.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 0, 256);
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 512 || AdvancedGrenades.Settings.weapon_molotov.Targets & 512 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 512)
			{
				::EventLib.OnShoved.Survivor.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(this.Settings.HoldButton && !(this.Settings.HoldButton & Shover.GetButtonMask()))
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					this.OnTrigger(Victim, Shover, ActiveWeapon, this.GetWeaponType(ActiveWeapon), 9, 512);
				}.bindenv(::AdvancedGrenades);
				
				::EventLib.OnShoved.L4D1Survivor.AdvancedGrenades <- ::EventLib.OnShoved.Survivor.AdvancedGrenades;
			}
		}
		else
		{
			::EventLib.OnPlayerRunCmd.Scanner.AdvancedGrenades <- function (Player, PlayerID, Button)
			{
				if(!(this.Settings.Button & Button))
					return;
				if(this.Settings.HoldButton && !(this.Settings.HoldButton & Player.GetButtonMask()))
					return;
				
				if(Player.IsImmobilized() || Player.IsStaggering() || !Player.IsSurvivor() || Player.IsDead() || Player.IsDying())
					return;
				
				local ActiveWeapon = Player.GetActiveWeapon();
				if(!ActiveWeapon)
					return;
				
				local WeaponType = this.GetWeaponType(ActiveWeapon);
				if(WeaponType <= 0)
					return;
				
				local Target = ::HelperLib.GetLookingEntityEx(Player, ["player", "infected", "witch"], 100.0, 0.8);
				if(!Target)
					return;
				
				switch(Target.GetClassname())
				{
					case "witch":
					{
						if(NetProps.GetPropInt(Target, "m_lifeState") == 0)
						{
							this.OnTrigger(Target, Player, ActiveWeapon, WeaponType, 7, 64);
						}
						
						break;
					}
					case "infected":
					{
						if(NetProps.GetPropInt(Target, "m_lifeState") == 0)
						{
							this.OnTrigger(Target, Player, ActiveWeapon, WeaponType, 0, 256);
						}
						
						break;
					}
					case "player":
					{
						if(!Target.IsDead() && !Target.IsDying())
						{
							local type = Target.GetZombieType();
							this.OnTrigger(Target, Player, ActiveWeapon, WeaponType, type, (type == 9) ? 512 : (1 << (type-1)));
						}
						
						break;
					}
				}
			}.bindenv(::AdvancedGrenades);
		}
		
		if(AdvancedGrenades.Settings.weapon_pipe_bomb.AllowThrowAttach)
		{
			IncludeScript("EventLib/OnGrenadeThrown");
			
			AdvancedGrenades.SearchNames <- [];
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 256)
				AdvancedGrenades.SearchNames.append("infected");
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 64)
				AdvancedGrenades.SearchNames.append("witch");
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 703)
				AdvancedGrenades.SearchNames.append("player");
			
			::EventLib.OnGrenadeThrown.PipeBomb.AdvancedGrenades <- function(Player, PlayerID, Projectile, ProjectileIndex)
			{
				if(!Projectile)
					return;
				
				::TimerLib.AddTimer(0.1, function()
				{
					if(!Projectile.IsValid())
						return false;
					
					local vel = Projectile.GetVelocity();
					if(vel.LengthSqr() <= 40000.0)
						return true;
					
					Player = Projectile.GetOwnerEntity();
					
					local pos = Projectile.GetOrigin();
					local best = null;
					local best_dist;
					local dist;
					local ent;
					foreach(i, name in this.SearchNames)
					{
						ent = null;
						while(ent = Entities.FindByClassnameWithin(ent, name, pos, 25.0))
						{
							if(Player == ent)
								continue;
							
							if(best == null)
							{
								best = ent;
								best_dist = (ent.GetOrigin() - pos).LengthSqr();
							}
							else
							{
								dist = (ent.GetOrigin() - pos).LengthSqr();
								if(dist < best_dist)
								{
									best = ent;
									best_dist = dist;
								}
							}
						}
					}
					
					if(best)
					{
						local type;
						local bit;
						switch(best.GetClassname())
						{
							case "infected":
							{
								type = 0;
								bit = 256;
								break;
							}
							case "witch":
							{
								type = 7;
								bit = 64;
								break;
							}
							case "player":
							{
								type = best.GetZombieType();
								bit = (type == 9) ? 512 : (1 << (type-1));
								break;
							}
						}
						
						if(this.Settings.weapon_pipe_bomb.Targets & bit)
						{
							if(Player && Player.IsPlayer() && Player.IsSurvivor())
								this.AttachPipeBomb(best, Player, null, type);
							else
								this.AttachPipeBomb(best, null, null, type);
							
							if(this.Settings.weapon_pipe_bomb.ForceInfectedRunAway)
							{
								this.CommandInfected(best);
							}
							
							Projectile.Kill();
							
							return false;
						}
					}
					
					return true;
				}.bindenv(this), null, TIMER_REPEAT);
			}.bindenv(::AdvancedGrenades)
		}
		else
		{
			if("OnGrenadeThrown" in ::EventLib)
			{
				if("AdvancedGrenades" in ::EventLib.OnGrenadeThrown.PipeBomb)
					delete ::EventLib.OnGrenadeThrown.PipeBomb.AdvancedGrenades;
			}
		}
		
		delete LoadSettings;
	}
	
	pipe_bomb_beep_interval_delta = 0.025
	pipe_bomb_beep_min_interval	= 0.1
	pipe_bomb_initial_beep_interval	= 0.5
	pipe_bomb_timer_duration = 6.0
	
	sv_disable_glow_survivors = 0
	
	GetWeaponType = function(weapon)
	{
		switch(weapon.GetClassname())
		{
			case "weapon_pipe_bomb":
				return 1;
			case "weapon_molotov":
				return 2;
			case "weapon_vomitjar":
				return 3;
			default:
				return 0;
		}
	}
	/*
	GetAttachmentPoint = function(zombietype)
	{
		switch(zombietype)
		{
			case 0: case 2: case 4: case 8:
				return "mouth";
			case 1:
				return "smoker_mouth";
			case 3: case 5: case 6:
				return RandomInt(0, 1) ? "rhand" : "lhand";
			case 7:
				return RandomInt(0, 1) ? "reye" : "leye";
			default:
				return "forward";
		}
	}
	*/
	
	OnTrigger = function(Victim, Attacker, ActiveWeapon, WeaponType, VictimType, VictimBit)
	{
		switch(WeaponType)
		{
			case 1://pipe_bomb
			{
				if(this.Settings.weapon_pipe_bomb.Targets & VictimBit)
				{
					this.AttachPipeBomb(Victim, Attacker, ActiveWeapon, VictimType);
					if(this.Settings.weapon_pipe_bomb.ForceInfectedRunAway)
					{
						this.CommandInfected(Victim);
					}
				}
				break;
			}
			case 2://molotov
			{
				if(this.Settings.weapon_molotov.Targets & VictimBit)
				{
					this.BurnVictim(Victim, Attacker, ActiveWeapon, VictimType);
				}
				break;
			}
			case 3://vomit juice
			{
				if(this.Settings.weapon_vomitjar.Targets & VictimBit)
				{
					this.VomitVictim(Victim, Attacker, ActiveWeapon, VictimType);
				}
				break;
			}
		}
	}
	
	VomitVictim = function(Victim, Attacker, ActiveWeapon, VictimType)
	{
		local Ammo = ::HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
		if(Ammo <= 0)
			return;
		
		local Scope = ActiveWeapon.ValidateScriptScope() ? ActiveWeapon.GetScriptScope() : {};
		if(!("AG_VomitRemains" in Scope))
			Scope.AG_VomitRemains <- this.Settings.weapon_vomitjar.VomitTimes;
		
		if(Scope.AG_VomitRemains > 0)
		{
			switch(VictimType)
			{
				//Player class
				case 1: case 2: case 3: case 4: case 5: case 6: case 8: case 9:
				{
					if(Victim.IsIT())
						return;
					
					Victim.HitWithVomit();
					NetProps.SetPropFloat(Victim, "m_itTimer.m_timestamp", Time() + this.Settings.weapon_vomitjar.VomitDuration);
					NetProps.SetPropFloat(Victim, "m_itTimer.m_duration", this.Settings.weapon_vomitjar.VomitDuration);
					
					break;
				}
				//Witch
				case 7:
				{
					local ScopeIT = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
					if("AG_IsIT" in ScopeIT)
						return;
					
					::HelperLib.FakeVomitHit(Victim, this.sv_disable_glow_survivors == 0);
					::HelperLib.ForceWitchAttack(Victim, Attacker);
					
					ScopeIT.AG_IsIT <- true;
					
					break;
				}
				//Common
				case 0:
				{
					local ScopeIT = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
					if("AG_IsIT" in ScopeIT)
						return;
					
					::HelperLib.FakeVomitHit(Victim, this.sv_disable_glow_survivors == 0);
					
					ScopeIT.AG_IsIT <- true;
					
					break;
				}
			}
			
			NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
			Attacker.SwitchToItem("weapon_vomitjar");
			
			Scope.AG_VomitRemains--;
			if(Scope.AG_VomitRemains <= 0)
			{
				if(Ammo == 1)
				{
					::HelperLib.DropItemNoFireEvents(Attacker, "weapon_vomitjar");
					ActiveWeapon.Kill();
				}
				else
				{
					::HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
					Scope.AG_VomitRemains <- this.Settings.weapon_vomitjar.VomitTimes;
				}
			}
		}
	}
	
	BurnVictim = function(Victim, Attacker, ActiveWeapon, VictimType)
	{
		local Ammo = ::HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
		if(Ammo <= 0)
			return;
			
		local Scope = ActiveWeapon.ValidateScriptScope() ? ActiveWeapon.GetScriptScope() : {};
		if(!("AG_IgniteRemains" in Scope))
			Scope.AG_IgniteRemains <- this.Settings.weapon_molotov.IgniteTimes;
		
		if(Scope.AG_IgniteRemains > 0)
		{
			switch(VictimType)
			{
				//Player class
				case 1: case 2: case 3: case 4: case 5: case 6: case 8: case 9:
				{
					if(Victim.IsOnFire())
						return;
					
					Victim.TakeDamage(1.0, DMG_BURN, Attacker);
					DoEntFire("!self", "IgniteLifetime", this.Settings.weapon_molotov.IgniteDurationStr, 0.0, null, Victim);
					
					break;
				}
				//Witch
				case 7:
				{
					if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						return;
					
					Victim.TakeDamage(0.00001, DMG_BURN, Attacker);
					NetProps.SetPropInt(Victim, "m_bIsBurning", 1);
					DoEntFire("!self", "IgniteLifetime", this.Settings.weapon_molotov.IgniteDurationStr, 0.0, null, Victim);
					DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_bIsBurning\", 0)", this.Settings.weapon_molotov.IgniteDuration, null, Victim);
					
					break;
				}
				//Common
				case 0:
				{
					if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
						return;
					
					local Gender = NetProps.GetPropInt(Victim, "m_Gender");
					if(Gender == GENDER_CEDA || Gender == GENDER_JIMMY || Gender == GENDER_FALLENSURVIVOR)
						return;
					
					Victim.TakeDamage(0.00001, DMG_BURN, Attacker);
					NetProps.SetPropInt(Victim, "m_bIsBurning", 1);
					DoEntFire("!self", "IgniteLifetime", this.Settings.weapon_molotov.IgniteDurationStr, 0.0, null, Victim);
					DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_bIsBurning\", 0)", this.Settings.weapon_molotov.IgniteDuration, null, Victim);
					
					break;
				}
			}
			
			NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
			Attacker.SwitchToItem("weapon_molotov");
			
			Scope.AG_IgniteRemains--;
			if(Scope.AG_IgniteRemains <= 0)
			{
				if(Ammo == 1)
				{
					::HelperLib.DropItemNoFireEvents(Attacker, "weapon_molotov");
					ActiveWeapon.Kill();
				}
				else
				{
					::HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
					Scope.AG_IgniteRemains <- this.Settings.weapon_molotov.IgniteTimes;
				}
			}
		}
	}
	
	SpawnFakePipeBomb = function(pos = null, ang = null)
	{
		local ent = SpawnEntityFromTable("pipe_bomb_projectile", {solid = 6});
		if(!ent)
			return null;
		
		if(pos)
			ent.SetOrigin(pos);
		if(ang)
			ent.SetAngles(ang);
		
		local Particle_Light = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_blinking_light", start_active = 1});
		local Particle_Fuse = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_fuse", start_active = 1});
		
		if(Particle_Light)
		{
			DoEntFire("!self", "SetParent", "!activator", 0.0, ent, Particle_Light);
			DoEntFire("!self", "SetParentAttachment", "pipebomb_light", 0.0, ent, Particle_Light);
		}
		if(Particle_Fuse)
		{
			DoEntFire("!self", "SetParent", "!activator", 0.0, ent, Particle_Fuse);
			DoEntFire("!self", "SetParentAttachment", "fuse", 0.0, ent, Particle_Fuse);
		}
		
		return ent;
	}
	
	AttachPipeBomb = function(Victim, Attacker, ActiveWeapon, VictimType)
	{
		local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
		if("AG_PipeBombUsed" in Scope)
			return;
		
		if(Attacker && ActiveWeapon)
		{
			local Ammo = ::HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
		}
			
		local FakeBomb = this.SpawnFakePipeBomb();
		if(!FakeBomb)
			return;
			
		NetProps.SetPropInt(FakeBomb, "m_Collision.m_nSolidType", 0);
		
		switch(VictimType)
		{
			//Smoker
			case 1:
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
				DoEntFire("!self", "SetParentAttachment", "smoker_mouth", 0.0, Victim, FakeBomb);
				DoEntFire("!self", "RunScriptCode", "self.SetForwardVector(Vector(0.0, 0.0, -1.0))", 0.0, null, FakeBomb);
				
				break;
			}
			//Boomer, Spitter, Tank, Survivor, Common
			case 2: case 4: case 8: case 9: case 0:
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
				DoEntFire("!self", "SetParentAttachment", "mouth", 0.0, Victim, FakeBomb);
				DoEntFire("!self", "RunScriptCode", "self.SetForwardVector(Vector(0.0, 0.0, -1.0))", 0.0, null, FakeBomb);
				
				break;
			}
			//Hunter, Jockey, Charger
			case 3: case 5: case 6:
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
				DoEntFire("!self", "SetParentAttachment", (RandomInt(0, 1) ? "rhand" : "lhand"), 0.0, Victim, FakeBomb);
				DoEntFire("!self", "RunScriptCode", "self.SetAngles(QAngle(180.0, 0.0, 0.0))", 0.0, null, FakeBomb);
				
				break;
			}
			//Witch
			case 7:
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
				DoEntFire("!self", "SetParentAttachment", (RandomInt(0, 1) ? "reye" : "leye"), 0.0, Victim, FakeBomb);
				DoEntFire("!self", "RunScriptCode", "self.SetForwardVector(Vector(0, 0, -1))", 0.0, null, FakeBomb);
				
				if(this.Settings.weapon_pipe_bomb.StartleWitch)
				{
					::HelperLib.ForceWitchAttack(Victim, Attacker);
				}
				break;
			}
		}
		
		EmitSoundOn("PipeBomb.TimerBeep", FakeBomb);
		this.ActivatePipeBomb(Attacker, Victim, FakeBomb);
		
		Scope.AG_PipeBombUsed <- true;
		
		if(Attacker && ActiveWeapon)
		{
			if(Ammo == 1)
			{
				::HelperLib.DropItemNoFireEvents(Attacker, "weapon_pipe_bomb");
				ActiveWeapon.Kill();
			}
			else
			{
				::HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_pipe_bomb");
			}
		}
	}
	
	ActivatePipeBomb = function(attacker, infected, pipebomb)
	{
		local start = Time();
		local nextsound = this.pipe_bomb_initial_beep_interval;
		local lastsoundtime = start;
		
		::TimerLib.AddTimer(0.01, function()
		{
			local time = Time();
			
			if(!pipebomb.IsValid()) //for Jimmy
			{
				if(!infected)
					return false;
				
				if(infected.IsValid())
				{
					local Scope = infected.ValidateScriptScope() ? infected.GetScriptScope() : {};
					if("AG_PipeBombUsed" in Scope)
						delete Scope.AG_PipeBombUsed;
					
					local pos = infected.GetOrigin();
					pos.z += 50.0
					
					local new = this.SpawnFakePipeBomb(pos, QAngle(90.0,0.0,0.0));
					if(!new)
						return false;
					
					NetProps.SetPropInt(new, "movetype", MOVETYPE_STEP);
					//NetProps.SetPropInt(new, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
					
					pipebomb = new;
					infected = null;
				}
				else
					return false;
			}
			
			if(time >= start + this.pipe_bomb_timer_duration)
			{
				if(!attacker.IsValid())
					attacker = null;
				/*
				Alternative:
				local bomb = SpawnEntityFromTable("prop_physics", {solid = 0, model = "models/props_junk/PropaneCanister001a.mdl", origin = pipebomb.GetOrigin(), spawnflags = 2097164, effects = 32});
				if(bomb)
				{
					bomb.ValidateScriptScope();
					DoEntFire("!self", "RunScriptCode", "self.TakeDamage(999999.9, 0, activator)", 0.01, attacker, bomb);
					DoEntFire("!self", "Break", "", 0.01, null, bomb);
					pipebomb.Kill();
				}
				*/
				
				NetProps.SetPropEntity(pipebomb, "m_hThrower", attacker);
				NetProps.SetPropFloat(pipebomb, "m_flDamage", 25.0);
				NetProps.SetPropFloat(pipebomb, "m_DmgRadius", 400.0);
				NetProps.SetPropInt(pipebomb, "m_takedamage", 2);
				pipebomb.TakeDamage(9999.0, 0, attacker);
				
				if(infected)
				{
					local Scope = infected.ValidateScriptScope() ? infected.GetScriptScope() : {};
					if("AG_PipeBombUsed" in Scope)
						delete Scope.AG_PipeBombUsed;
				}
				
				return false;
			}
			else if(time >= lastsoundtime + nextsound)
			{
				EmitSoundOn("PipeBomb.TimerBeep", infected ? infected : pipebomb);
				nextsound -= this.pipe_bomb_beep_interval_delta;
				if(nextsound < this.pipe_bomb_beep_min_interval)
					nextsound = this.pipe_bomb_beep_min_interval;
				lastsoundtime = time;
			}
			
			if(!infected)
				return true;
			
			if(infected.IsValid())
			{
				if(NetProps.GetPropInt(infected, "m_lifeState") != 0)
				{
					local Scope = infected.ValidateScriptScope() ? infected.GetScriptScope() : {};
					if("AG_PipeBombUsed" in Scope)
						delete Scope.AG_PipeBombUsed;
						
					local new = this.SpawnFakePipeBomb(pipebomb.GetOrigin(), pipebomb.GetAngles());
					if(!new)
						return true;
					
					NetProps.SetPropInt(new, "movetype", MOVETYPE_STEP);
					//NetProps.SetPropInt(new, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
					
					pipebomb.Kill();
					
					pipebomb = new;
					infected = null;
				}
			}
			
			return true;
		}.bindenv(this), null, TIMER_REPEAT);
	}
	
	CommandInfected = function(infected)
	{
		local pos = infected.GetOrigin();
		local ent = null;
		local doors = [];
		local index = -1;
		while(ent = Entities.FindByClassname(ent, "prop_door_rotating_checkpoint"))
		{
			if((pos - ent.GetOrigin()).Length() >= 2000.0)
			{
				doors.append(ent);
				index++;
			}
		}
		
		local target = index >= 0 ? doors[RandomInt(0, index)] : Entities.First();
		local Scope = infected.ValidateScriptScope() ? infected.GetScriptScope() : {};
		
		::TimerLib.TriggerTimer(::TimerLib.AddTimer(1.0, function()
		{
			if(!infected.IsValid())
				return false;
			if(NetProps.GetPropInt(infected, "m_lifeState") != 0)
				return false;
			
			if(!("AG_PipeBombUsed" in Scope))
			{
				CommandABot({bot = infected, cmd = BOT_CMD_RESET});
				NetProps.SetPropInt(infected, "m_mobRush", 1);
				return false;
			}
			
			CommandABot({bot = infected, cmd = BOT_CMD_ATTACK, target = target});
			
			return true;
		}, null, TIMER_REPEAT));
	}
}

::AdvancedGrenadesEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoEntFire("!self", "RunScriptCode", @"
		AdvancedGrenades.pipe_bomb_beep_interval_delta <- Convars.GetFloat(""pipe_bomb_beep_interval_delta"");
		AdvancedGrenades.pipe_bomb_beep_min_interval <- Convars.GetFloat(""pipe_bomb_beep_min_interval"");
		AdvancedGrenades.pipe_bomb_initial_beep_interval <- Convars.GetFloat(""pipe_bomb_initial_beep_interval"");
		AdvancedGrenades.pipe_bomb_timer_duration <- Convars.GetFloat(""pipe_bomb_timer_duration"");
		AdvancedGrenades.sv_disable_glow_survivors <- Convars.GetFloat(""sv_disable_glow_survivors"").tointeger();", 1.0, null, Entities.First());
		
		foreach(player in HelperLib.GetPlayers())
		{
			local scope = player.ValidateScriptScope() ? player.GetScriptScope() : {};
			if("AG_PipeBombUsed" in scope)
				delete scope.AG_PipeBombUsed;
		}
		
		AdvancedGrenades.LoadSettings();
		
		AdvancedGrenadesEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::AdvancedGrenadesEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);