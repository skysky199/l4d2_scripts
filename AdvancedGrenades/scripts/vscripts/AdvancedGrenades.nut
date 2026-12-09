/*
	AdvancedGrenades by skysky199 (STEAM_1:0:56199937)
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
		
		AdvancedGrenades.Settings.weapon_molotov.Targets = AdvancedGrenades.Settings.weapon_molotov.Targets.tointeger();
		AdvancedGrenades.Settings.weapon_molotov.IgniteTimes = AdvancedGrenades.Settings.weapon_molotov.IgniteTimes.tointeger();
		AdvancedGrenades.Settings.weapon_molotov.IgniteDuration = AdvancedGrenades.Settings.weapon_molotov.IgniteDuration.tofloat();
		AdvancedGrenades.Settings.weapon_molotov.IgniteDurationStr = AdvancedGrenades.Settings.weapon_molotov.IgniteDuration.tostring();
		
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
		
		if("OnShoved" in EventLib)
		{
			if("AdvancedGrenades" in EventLib.OnShoved.Smoker)
				delete EventLib.OnShoved.Smoker.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Hunter)
				delete EventLib.OnShoved.Hunter.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Boomer)
				delete EventLib.OnShoved.Boomer.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Spitter)
				delete EventLib.OnShoved.Spitter.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Jockey)
				delete EventLib.OnShoved.Jockey.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Charger)
				delete EventLib.OnShoved.Charger.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Witch)
				delete EventLib.OnShoved.Witch.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Tank)
				delete EventLib.OnShoved.Tank.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Common)
				delete EventLib.OnShoved.Common.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.Survivor)
				delete EventLib.OnShoved.Survivor.AdvancedGrenades;
			if("AdvancedGrenades" in EventLib.OnShoved.L4D1Survivor)
				delete EventLib.OnShoved.L4D1Survivor.AdvancedGrenades;
		}
		if("OnPlayerRunCmd" in EventLib)
		{
			if("AdvancedGrenades" in EventLib.OnPlayerRunCmd.Scanner)
				delete EventLib.OnPlayerRunCmd.Scanner.AdvancedGrenades;
		}
		
		local allowed = ((AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 1023) > 0 ? 1 : 0) | ((AdvancedGrenades.Settings.weapon_molotov.Targets & 1023) > 0 ? 2 : 0) | ((AdvancedGrenades.Settings.weapon_vomitjar.Targets & 1023) > 0 ? 4 : 0);
		
		switch(allowed & 7)
		{
			case 1:
			{
				AdvancedGrenades.GetWeaponType = function(weapon)
				{
					switch(weapon.GetClassname())
					{
						case "weapon_pipe_bomb":
							return 1;
						default:
							return 0;
					}
				}
				break;
			}
			case 2:
			{
				AdvancedGrenades.GetWeaponType = function(weapon)
				{
					switch(weapon.GetClassname())
					{
						case "weapon_molotov":
							return 2;
						default:
							return 0;
					}
				}
				break;
			}
			case 3:
			{
				AdvancedGrenades.GetWeaponType = function(weapon)
				{
					switch(weapon.GetClassname())
					{
						case "weapon_pipe_bomb":
							return 1;
						case "weapon_molotov":
							return 2;
						default:
							return 0;
					}
				}
				break;
			}
			case 4:
			{
				AdvancedGrenades.GetWeaponType = function(weapon)
				{
					switch(weapon.GetClassname())
					{
						case "weapon_vomitjar":
							return 3;
						default:
							return 0;
					}
				}
				break;
			}
			case 5:
			{
				AdvancedGrenades.GetWeaponType = function(weapon)
				{
					switch(weapon.GetClassname())
					{
						case "weapon_pipe_bomb":
							return 1;
						case "weapon_vomitjar":
							return 3;
						default:
							return 0;
					}
				}
				break;
			}
			case 6:
			{
				AdvancedGrenades.GetWeaponType = function(weapon)
				{
					switch(weapon.GetClassname())
					{
						case "weapon_molotov":
							return 2;
						case "weapon_vomitjar":
							return 3;
						default:
							return 0;
					}
				}
				break;
			}
			case 7:
			{
				break;
			}
			default:
			{
				AdvancedGrenades.GetWeaponType = function(weapon)
				{
					return 0;
				}
			}
		}
		
		local pipebomb_func1 = function(Victim, Attacker, ActiveWeapon)//Smoker
		{
			local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
			if("AG_PipeBombUsed" in Scope)
				return;
			
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local FakeBomb = SpawnEntityFromTable("pipe_bomb_projectile", {});
			if(!FakeBomb)
				return;
			
			NetProps.SetPropInt(FakeBomb, "m_Collision.m_nSolidType", 0);
			
			local Particle_Light = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_blinking_light", start_active = 1});
			local Particle_Fuse = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_fuse", start_active = 1});
			
			if(Particle_Light)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Light);
				DoEntFire("!self", "SetParentAttachment", "pipebomb_light", 0.0, FakeBomb, Particle_Light);
			}
			if(Particle_Fuse)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Fuse);
				DoEntFire("!self", "SetParentAttachment", "fuse", 0.0, FakeBomb, Particle_Fuse);
			}
			
			DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
			DoEntFire("!self", "SetParentAttachment", "smoker_mouth", 0.0, Victim, FakeBomb);
			DoEntFire("!self", "RunScriptCode", "self.SetForwardVector(Vector(0.0, 0.0, -1.0))", 0.0, null, FakeBomb);
			
			local time = Time();
			EmitSoundOn("PipeBomb.TimerBeep", FakeBomb);
			
			TimerLib.AddTimer(0.01, this.ActivatePipeBomb, {attacker = Attacker, infected = Victim, pipebomb = FakeBomb, 
			start = time, 
			duration = this.pipe_bomb_timer_duration, 
			nextsound = this.pipe_bomb_initial_beep_interval, 
			lastsoundtime = time,
			soundintervaldelta = this.pipe_bomb_beep_interval_delta, 
			soundmininterval = this.pipe_bomb_beep_min_interval}, TIMER_REPEAT);
			
			Scope.AG_PipeBombUsed <- true;
			
			if(Ammo == 1)
			{
				HelperLib.DropItemNoFireEvents(Attacker, "weapon_pipe_bomb");
				ActiveWeapon.Kill();
			}
			else
			{
				HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_pipe_bomb");
			}
		}.bindenv(::AdvancedGrenades);
		
		local pipebomb_func2 = function(Victim, Attacker, ActiveWeapon)//Boomer, Spitter, Tank, Survivor, Common
		{
			local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
			if("AG_PipeBombUsed" in Scope)
				return;
			
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local FakeBomb = SpawnEntityFromTable("pipe_bomb_projectile", {});
			if(!FakeBomb)
				return;
			
			NetProps.SetPropInt(FakeBomb, "m_Collision.m_nSolidType", 0);
			
			local Particle_Light = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_blinking_light", start_active = 1});
			local Particle_Fuse = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_fuse", start_active = 1});
			
			if(Particle_Light)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Light);
				DoEntFire("!self", "SetParentAttachment", "pipebomb_light", 0.0, FakeBomb, Particle_Light);
			}
			if(Particle_Fuse)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Fuse);
				DoEntFire("!self", "SetParentAttachment", "fuse", 0.0, FakeBomb, Particle_Fuse);
			}
			
			DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
			DoEntFire("!self", "SetParentAttachment", "mouth", 0.0, Victim, FakeBomb);
			DoEntFire("!self", "RunScriptCode", "self.SetForwardVector(Vector(0.0, 0.0, -1.0))", 0.0, null, FakeBomb);
			
			local time = Time();
			EmitSoundOn("PipeBomb.TimerBeep", FakeBomb);
			
			TimerLib.AddTimer(0.01, this.ActivatePipeBomb, {attacker = Attacker, infected = Victim, pipebomb = FakeBomb, 
			start = time, 
			duration = this.pipe_bomb_timer_duration, 
			nextsound = this.pipe_bomb_initial_beep_interval, 
			lastsoundtime = time,
			soundintervaldelta = this.pipe_bomb_beep_interval_delta, 
			soundmininterval = this.pipe_bomb_beep_min_interval}, TIMER_REPEAT);
			
			Scope.AG_PipeBombUsed <- true;
			
			if(Ammo == 1)
			{
				HelperLib.DropItemNoFireEvents(Attacker, "weapon_pipe_bomb");
				ActiveWeapon.Kill();
			}
			else
			{
				HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_pipe_bomb");
			}
		}.bindenv(::AdvancedGrenades);
		
		local pipebomb_func3 = function(Victim, Attacker, ActiveWeapon)//Hunter, Jockey, Charger
		{
			local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
			if("AG_PipeBombUsed" in Scope)
				return;
			
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local FakeBomb = SpawnEntityFromTable("pipe_bomb_projectile", {});
			if(!FakeBomb)
				return;
			
			NetProps.SetPropInt(FakeBomb, "m_Collision.m_nSolidType", 0);
			
			local Particle_Light = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_blinking_light", start_active = 1});
			local Particle_Fuse = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_fuse", start_active = 1});
			
			if(Particle_Light)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Light);
				DoEntFire("!self", "SetParentAttachment", "pipebomb_light", 0.0, FakeBomb, Particle_Light);
			}
			if(Particle_Fuse)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Fuse);
				DoEntFire("!self", "SetParentAttachment", "fuse", 0.0, FakeBomb, Particle_Fuse);
			}
			
			DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
			DoEntFire("!self", "SetParentAttachment", (RandomInt(0, 1) ? "rhand" : "lhand"), 0.0, Victim, FakeBomb);
			DoEntFire("!self", "RunScriptCode", "self.SetAngles(QAngle(180.0, 0.0, 0.0))", 0.0, null, FakeBomb);
			
			local time = Time();
			EmitSoundOn("PipeBomb.TimerBeep", FakeBomb);
			
			TimerLib.AddTimer(0.01, this.ActivatePipeBomb, {attacker = Attacker, infected = Victim, pipebomb = FakeBomb, 
			start = time, 
			duration = this.pipe_bomb_timer_duration, 
			nextsound = this.pipe_bomb_initial_beep_interval, 
			lastsoundtime = time,
			soundintervaldelta = this.pipe_bomb_beep_interval_delta, 
			soundmininterval = this.pipe_bomb_beep_min_interval}, TIMER_REPEAT);
			
			Scope.AG_PipeBombUsed <- true;
			
			if(Ammo == 1)
			{
				HelperLib.DropItemNoFireEvents(Attacker, "weapon_pipe_bomb");
				ActiveWeapon.Kill();
			}
			else
			{
				HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_pipe_bomb");
			}
		}.bindenv(::AdvancedGrenades);
		
		local pipebomb_func4 = function(Victim, Attacker, ActiveWeapon)//Witch
		{
			local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
			if("AG_PipeBombUsed" in Scope)
				return;
			
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local FakeBomb = SpawnEntityFromTable("pipe_bomb_projectile", {});
			if(!FakeBomb)
				return;
			
			NetProps.SetPropInt(FakeBomb, "m_Collision.m_nSolidType", 0);
			
			local Particle_Light = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_blinking_light", start_active = 1});
			local Particle_Fuse = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_fuse", start_active = 1});
			
			if(Particle_Light)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Light);
				DoEntFire("!self", "SetParentAttachment", "pipebomb_light", 0.0, FakeBomb, Particle_Light);
			}
			if(Particle_Fuse)
			{
				DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Fuse);
				DoEntFire("!self", "SetParentAttachment", "fuse", 0.0, FakeBomb, Particle_Fuse);
			}
			
			DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
			DoEntFire("!self", "SetParentAttachment", (RandomInt(0, 1) ? "reye" : "leye"), 0.0, Victim, FakeBomb);
			DoEntFire("!self", "RunScriptCode", "self.SetForwardVector(Vector(0, 0, -1))", 0.0, null, FakeBomb);
			
			local time = Time();
			EmitSoundOn("PipeBomb.TimerBeep", FakeBomb);
			
			TimerLib.AddTimer(0.01, this.ActivatePipeBomb, {attacker = Attacker, infected = Victim, pipebomb = FakeBomb, 
			start = time, 
			duration = this.pipe_bomb_timer_duration, 
			nextsound = this.pipe_bomb_initial_beep_interval, 
			lastsoundtime = time,
			soundintervaldelta = this.pipe_bomb_beep_interval_delta, 
			soundmininterval = this.pipe_bomb_beep_min_interval}, TIMER_REPEAT);
			
			Scope.AG_PipeBombUsed <- true;
			
			if(Ammo == 1)
			{
				HelperLib.DropItemNoFireEvents(Attacker, "weapon_pipe_bomb");
				ActiveWeapon.Kill();
			}
			else
			{
				HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_pipe_bomb");
			}
		}.bindenv(::AdvancedGrenades);
		
		if(AdvancedGrenades.Settings.weapon_pipe_bomb.StartleWitch)
		{
			pipebomb_func4 = function(Victim, Attacker, ActiveWeapon)//Witch
			{
				local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
				if("AG_PipeBombUsed" in Scope)
					return;
				
				local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
				if(Ammo <= 0)
					return;
				
				local FakeBomb = SpawnEntityFromTable("pipe_bomb_projectile", {});
				if(!FakeBomb)
					return;
				
				NetProps.SetPropInt(FakeBomb, "m_Collision.m_nSolidType", 0);
				
				local Particle_Light = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_blinking_light", start_active = 1});
				local Particle_Fuse = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_fuse", start_active = 1});
				
				if(Particle_Light)
				{
					DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Light);
					DoEntFire("!self", "SetParentAttachment", "pipebomb_light", 0.0, FakeBomb, Particle_Light);
				}
				if(Particle_Fuse)
				{
					DoEntFire("!self", "SetParent", "!activator", 0.0, FakeBomb, Particle_Fuse);
					DoEntFire("!self", "SetParentAttachment", "fuse", 0.0, FakeBomb, Particle_Fuse);
				}
				
				DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, FakeBomb);
				DoEntFire("!self", "SetParentAttachment", (RandomInt(0, 1) ? "reye" : "leye"), 0.0, Victim, FakeBomb);
				DoEntFire("!self", "RunScriptCode", "self.SetForwardVector(Vector(0, 0, -1))", 0.0, null, FakeBomb);
				
				local time = Time();
				EmitSoundOn("PipeBomb.TimerBeep", FakeBomb);
				
				TimerLib.AddTimer(0.01, this.ActivatePipeBomb, {attacker = Attacker, infected = Victim, pipebomb = FakeBomb, 
				start = time, 
				duration = this.pipe_bomb_timer_duration, 
				nextsound = this.pipe_bomb_initial_beep_interval, 
				lastsoundtime = time,
				soundintervaldelta = this.pipe_bomb_beep_interval_delta, 
				soundmininterval = this.pipe_bomb_beep_min_interval}, TIMER_REPEAT);
				
				HelperLib.ForceWitchAttack(Victim, Attacker);
				
				Scope.AG_PipeBombUsed <- true;
				
				if(Ammo == 1)
				{
					HelperLib.DropItemNoFireEvents(Attacker, "weapon_pipe_bomb");
					ActiveWeapon.Kill();
				}
				else
				{
					HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
					
					NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
					Attacker.SwitchToItem("weapon_pipe_bomb");
				}
			}.bindenv(::AdvancedGrenades);
		}
		
		local molotov_func1 = function(Victim, Attacker, ActiveWeapon)//Player class
		{
			if(Victim.IsOnFire())
				return;
			
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local Scope = ActiveWeapon.ValidateScriptScope() ? ActiveWeapon.GetScriptScope() : {};
			if(!("AG_IgniteRemains" in Scope))
				Scope.AG_IgniteRemains <- this.Settings.weapon_molotov.IgniteTimes;
			
			if(Scope.AG_IgniteRemains > 0)
			{
				Victim.TakeDamage(1.0, DMG_BURN, Attacker);
				DoEntFire("!self", "IgniteLifetime", this.Settings.weapon_molotov.IgniteDurationStr, 0.0, null, Victim);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_molotov");
				
				Scope.AG_IgniteRemains--;
				if(Scope.AG_IgniteRemains <= 0)
				{
					if(Ammo == 1)
					{
						HelperLib.DropItemNoFireEvents(Attacker, "weapon_molotov");
						ActiveWeapon.Kill();
					}
					else
					{
						HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
						Scope.AG_IgniteRemains <- this.Settings.weapon_molotov.IgniteTimes;
					}
				}
			}
		}.bindenv(::AdvancedGrenades);
		
		local molotov_func2 = function(Victim, Attacker, ActiveWeapon)//Witch
		{
			if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
				return;
			
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local Scope = ActiveWeapon.ValidateScriptScope() ? ActiveWeapon.GetScriptScope() : {};
			if(!("AG_IgniteRemains" in Scope))
				Scope.AG_IgniteRemains <- this.Settings.weapon_molotov.IgniteTimes;
			
			if(Scope.AG_IgniteRemains > 0)
			{
				NetProps.SetPropInt(Victim, "m_bIsBurning", 1);
				Victim.TakeDamage(0.00001, DMG_BURN, Attacker);
				DoEntFire("!self", "IgniteLifetime", this.Settings.weapon_molotov.IgniteDurationStr, 0.0, null, Victim);
				DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_bIsBurning\", 0)", this.Settings.weapon_molotov.IgniteDuration, null, Victim);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_molotov");
				
				Scope.AG_IgniteRemains--;
				if(Scope.AG_IgniteRemains <= 0)
				{
					if(Ammo == 1)
					{
						HelperLib.DropItemNoFireEvents(Attacker, "weapon_molotov");
						ActiveWeapon.Kill();
					}
					else
					{
						HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
						Scope.AG_IgniteRemains <- this.Settings.weapon_molotov.IgniteTimes;
					}
				}
			}
		}.bindenv(::AdvancedGrenades);
		
		local molotov_func3 = function(Victim, Attacker, ActiveWeapon)//Common
		{
			if(NetProps.GetPropInt(Victim, "m_bIsBurning"))
				return;
			
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local Scope = ActiveWeapon.ValidateScriptScope() ? ActiveWeapon.GetScriptScope() : {};
			if(!("AG_IgniteRemains" in Scope))
				Scope.AG_IgniteRemains <- this.Settings.weapon_molotov.IgniteTimes;
			
			if(Scope.AG_IgniteRemains > 0)
			{
				local Gender = NetProps.GetPropInt(Victim, "m_Gender");
				if(Gender == GENDER_CEDA || Gender == GENDER_JIMMY || Gender == GENDER_FALLENSURVIVOR)
					return;
				
				NetProps.SetPropInt(Victim, "m_bIsBurning", 1);
				Victim.TakeDamage(0.00001, DMG_BURN, Attacker);
				DoEntFire("!self", "IgniteLifetime", this.Settings.weapon_molotov.IgniteDurationStr, 0.0, null, Victim);
				DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_bIsBurning\", 0)", this.Settings.weapon_molotov.IgniteDuration, null, Victim);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_molotov");
				
				Scope.AG_IgniteRemains--;
				if(Scope.AG_IgniteRemains <= 0)
				{
					if(Ammo == 1)
					{
						HelperLib.DropItemNoFireEvents(Attacker, "weapon_molotov");
						ActiveWeapon.Kill();
					}
					else
					{
						HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
						Scope.AG_IgniteRemains <- this.Settings.weapon_molotov.IgniteTimes;
					}
				}
			}
		}.bindenv(::AdvancedGrenades);
		
		local vomitjuice_func1 = function(Victim, Attacker, ActiveWeapon) //Player class
		{
			if(Victim.IsIT())
				return;
			
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local Scope = ActiveWeapon.ValidateScriptScope() ? ActiveWeapon.GetScriptScope() : {};
			if(!("AG_VomitRemains" in Scope))
				Scope.AG_VomitRemains <- this.Settings.weapon_vomitjar.VomitTimes;
			
			if(Scope.AG_VomitRemains > 0)
			{
				Victim.HitWithVomit();
				NetProps.SetPropFloat(Victim, "m_itTimer.m_timestamp", Time() + this.Settings.weapon_vomitjar.VomitDuration);
				NetProps.SetPropFloat(Victim, "m_itTimer.m_duration", this.Settings.weapon_vomitjar.VomitDuration);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_vomitjar");
				
				Scope.AG_VomitRemains--;
				if(Scope.AG_VomitRemains <= 0)
				{
					if(Ammo == 1)
					{
						HelperLib.DropItemNoFireEvents(Attacker, "weapon_vomitjar");
						ActiveWeapon.Kill();
					}
					else
					{
						HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
						Scope.AG_VomitRemains <- this.Settings.weapon_vomitjar.VomitTimes;
					}
				}
			}
		}.bindenv(::AdvancedGrenades);
		
		local vomitjuice_func2 = function(Victim, Attacker, ActiveWeapon) //Witch
		{
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
			
			local Scope = ActiveWeapon.ValidateScriptScope() ? ActiveWeapon.GetScriptScope() : {};
			if(!("AG_VomitRemains" in Scope))
				Scope.AG_VomitRemains <- this.Settings.weapon_vomitjar.VomitTimes;
			
			if(Scope.AG_VomitRemains > 0)
			{
				local ScopeIT = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
				if("AG_IsIT" in ScopeIT)
					return;
				
				/*local info_chase = SpawnEntityFromTable("info_goal_infected_chase", {origin = Victim.GetOrigin()});
				if(!info_chase)
					return;
					
				DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, info_chase);
				DoEntFire("!self", "Enable", "", 0.0, null, info_chase);
				DoEntFire("!self", "Kill", "", this.Settings.weapon_vomitjar.VomitDuration, null, info_chase);
				DoEntFire("!self", "RunScriptCode", "if(\"AG_IsIT\" in this){delete this.AG_IsIT}", this.Settings.weapon_vomitjar.VomitDuration, null, Victim);
				
				HelperLib.ForceWitchAttackSurvivor(Victim, Attacker);
				
				if(this.sv_disable_glow_survivors == 0)
				{
					HelperLib.SetEntityGlow(Victim, 3, 9999.9, 9999.9, -4713783);
					DoEntFire("!self", "RunScriptCode", "HelperLib.SetEntityGlow(self)", this.Settings.weapon_vomitjar.VomitDuration, null, Victim);
				}
				*/
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_vomitjar");
				
				HelperLib.FakeVomitHit(Victim, this.sv_disable_glow_survivors == 0);
				HelperLib.ForceWitchAttack(Victim, Attacker);
				
				ScopeIT.AG_IsIT <- true;
				
				Scope.AG_VomitRemains--;
				if(Scope.AG_VomitRemains <= 0)
				{
					if(Ammo == 1)
					{
						HelperLib.DropItemNoFireEvents(Attacker, "weapon_vomitjar");
						ActiveWeapon.Kill();
					}
					else
					{
						HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
						Scope.AG_VomitRemains <- this.Settings.weapon_vomitjar.VomitTimes;
					}
				}
			}
		}.bindenv(::AdvancedGrenades);
		
		local vomitjuice_func3 = function(Victim, Attacker, ActiveWeapon) //Common
		{
			local Ammo = HelperLib.GetReserveAmmo(ActiveWeapon, Attacker);
			if(Ammo <= 0)
				return;
				
			local Scope = ActiveWeapon.ValidateScriptScope() ? ActiveWeapon.GetScriptScope() : {};
			if(!("AG_VomitRemains" in Scope))
				Scope.AG_VomitRemains <- this.Settings.weapon_vomitjar.VomitTimes;
			
			if(Scope.AG_VomitRemains > 0)
			{
				local ScopeIT = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : {};
				if("AG_IsIT" in ScopeIT)
					return;
				
				/*
				local info_chase = SpawnEntityFromTable("info_goal_infected_chase", {origin = Victim.GetOrigin()});
				if(!info_chase)
					return;
					
				DoEntFire("!self", "SetParent", "!activator", 0.0, Victim, info_chase);
				DoEntFire("!self", "Enable", "", 0.0, null, info_chase);
				DoEntFire("!self", "Kill", "", this.Settings.weapon_vomitjar.VomitDuration, null, info_chase);
				DoEntFire("!self", "RunScriptCode", "if(\"AG_IsIT\" in this){delete this.AG_IsIT}", this.Settings.weapon_vomitjar.VomitDuration, null, Victim);
				
				if(this.sv_disable_glow_survivors == 0)
				{
					HelperLib.SetEntityGlow(Victim, 3, 9999.9, 9999.9, -4713783);
					DoEntFire("!self", "RunScriptCode", "HelperLib.SetEntityGlow(self)", this.Settings.weapon_vomitjar.VomitDuration, null, Victim);
				}
				*/
				
				HelperLib.FakeVomitHit(Victim, this.sv_disable_glow_survivors == 0);
				
				NetProps.SetPropEntity(Attacker, "m_hActiveWeapon", null);
				Attacker.SwitchToItem("weapon_vomitjar");
				
				ScopeIT.AG_IsIT <- true;
				
				Scope.AG_VomitRemains--;
				if(Scope.AG_VomitRemains <= 0)
				{
					if(Ammo == 1)
					{
						HelperLib.DropItemNoFireEvents(Attacker, "weapon_vomitjar");
						ActiveWeapon.Kill();
					}
					else
					{
						HelperLib.SetReserveAmmo(ActiveWeapon, Ammo-1, Attacker);
						Scope.AG_VomitRemains <- this.Settings.weapon_vomitjar.VomitTimes;
					}
				}
			}
		}.bindenv(::AdvancedGrenades);
		
		local button = AdvancedGrenades.Settings.Button;
		local hold = AdvancedGrenades.Settings.HoldButton;
		
		if(AdvancedGrenades.Settings.ShoveOnly)
		{
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 1 || AdvancedGrenades.Settings.weapon_molotov.Targets & 1 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 1)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 1);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 1);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 1);
				
				::EventLib.OnShoved.Smoker.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 2 || AdvancedGrenades.Settings.weapon_molotov.Targets & 2 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 2)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 2);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 2);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 2);
				
				::EventLib.OnShoved.Boomer.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func2(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 4 || AdvancedGrenades.Settings.weapon_molotov.Targets & 4 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 4)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 4);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 4);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 4);
				
				::EventLib.OnShoved.Hunter.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func3(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 8 || AdvancedGrenades.Settings.weapon_molotov.Targets & 8 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 8)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 8);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 8);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 8);
				
				::EventLib.OnShoved.Spitter.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func2(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 16 || AdvancedGrenades.Settings.weapon_molotov.Targets & 16 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 16)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 16);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 16);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 16);
				
				::EventLib.OnShoved.Jockey.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func3(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 32 || AdvancedGrenades.Settings.weapon_molotov.Targets & 32 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 32)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 32);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 32);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 32);
				
				::EventLib.OnShoved.Charger.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func3(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 64 || AdvancedGrenades.Settings.weapon_molotov.Targets & 64 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 64)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 64);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 64);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 64);
				
				::EventLib.OnShoved.Witch.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func4(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func2(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func2(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 128 || AdvancedGrenades.Settings.weapon_molotov.Targets & 128 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 128)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 128);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 128);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 128);
				
				::EventLib.OnShoved.Tank.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor() || Victim.IsIncapacitated())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func2(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 256 || AdvancedGrenades.Settings.weapon_molotov.Targets & 256 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 256)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 256);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 256);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 256);
				
				::EventLib.OnShoved.Common.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor() || NetProps.GetPropInt(Victim, "m_lifeState") != 0)
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func2(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func3(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func3(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
			}
			
			if(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 512 || AdvancedGrenades.Settings.weapon_molotov.Targets & 512 || AdvancedGrenades.Settings.weapon_vomitjar.Targets & 512)
			{
				local pipebomb_allowed = !!(AdvancedGrenades.Settings.weapon_pipe_bomb.Targets & 512);
				local molotov_allowed = !!(AdvancedGrenades.Settings.weapon_molotov.Targets & 512);
				local vomitjuice_allowed = !!(AdvancedGrenades.Settings.weapon_vomitjar.Targets & 512);
				
				::EventLib.OnShoved.Survivor.AdvancedGrenades <- function(Victim, VictimID, Shover, ShoverID)
				{
					if(hold && !(hold & Shover.GetButtonMask()))
						return;
					
					if(!Shover.IsSurvivor())
						return;
					
					local ActiveWeapon = Shover.GetActiveWeapon();
					if(!ActiveWeapon)
						return;
					
					switch(this.GetWeaponType(ActiveWeapon))
					{
						case 1://pipe_bomb
						{
							if(pipebomb_allowed)
								pipebomb_func2(Victim, Shover, ActiveWeapon);
							break;
						}
						case 2://molotov
						{
							if(molotov_allowed)
								molotov_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						case 3://vomit juice
						{
							if(vomitjuice_allowed)
								vomitjuice_func1(Victim, Shover, ActiveWeapon);
							break;
						}
						default:
							return;
					}
				}.bindenv(::AdvancedGrenades);
				
				EventLib.OnShoved.L4D1Survivor.AdvancedGrenades <- EventLib.OnShoved.Survivor.AdvancedGrenades;
			}
		}
		else
		{
			::EventLib.OnPlayerRunCmd.Scanner.AdvancedGrenades <- function (Player, PlayerID, Button)
			{
				if(!(button & Button) || (hold && !(hold & Player.GetButtonMask())))
					return;
				
				if(Player.IsImmobilized() || Player.IsStaggering() || !Player.IsSurvivor() || Player.IsDead() || Player.IsDying())
					return;
				
				local ActiveWeapon = Player.GetActiveWeapon();
				if(!ActiveWeapon)
					return;
				
				local WeaponType = this.GetWeaponType(ActiveWeapon);
				if(WeaponType <= 0)
					return;
				
				local pos = Player.GetOrigin();
				local entities = [];
				local ent = null;
				while(ent = Entities.FindInSphere(ent, pos, 100.0))
				{
					switch(ent.GetClassname())
					{
						case "witch":
						{
							if(NetProps.GetPropInt(ent, "m_lifeState") == 0)
								entities.append({entity = ent, type = 7});
							break;
						}
						case "infected":
						{
							if(NetProps.GetPropInt(ent, "m_lifeState") == 0)
								entities.append({entity = ent, type = 0});
							break;
						}
						case "player":
						{
							if(ent != Player && !ent.IsIncapacitated() && !ent.IsDead() && !ent.IsDying() && !ent.IsGhost())
								entities.append({entity = ent, type = ent.GetZombieType()});
							break;
						}
					}
				}
				
				pos = Player.EyePosition();
				local vec = Player.GetForwardVector();
				local dot_saved = 0.0;
				vec.z = 0.0;
				local result = {who = null, type = -1};
				
				foreach(idx, tbl in entities)
				{
					local vec2 = tbl.entity.GetOrigin() - pos;
					vec2.z = 0.0;
					local dot = vec.x*vec2.x + vec.y*vec2.y;
					if(dot < 0.0)
						continue;
					
					local vec_len = (vec.LengthSqr())*(vec2.LengthSqr());
					if(vec_len == 0.0)
						continue;
						
					dot = dot*dot/vec_len;
					
					if(dot > 0.8 && dot > dot_saved)
					{
						dot_saved = dot;
						result.who = tbl.entity;
						result.type = tbl.type;
					}
				}
				
				switch(result.type)
				{
					case 0:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 256)
									pipebomb_func2(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 256)
									molotov_func3(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 256)
									vomitjuice_func3(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 1:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 1)
									pipebomb_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 1)
									molotov_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 1)
									vomitjuice_func1(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 2:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 2)
									pipebomb_func2(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 2)
									molotov_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 2)
									vomitjuice_func1(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 3:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 4)
									pipebomb_func3(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 4)
									molotov_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 4)
									vomitjuice_func1(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 4:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 8)
									pipebomb_func2(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 8)
									molotov_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 8)
									vomitjuice_func1(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 5:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 16)
									pipebomb_func3(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 16)
									molotov_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 16)
									vomitjuice_func1(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 6:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 32)
									pipebomb_func3(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 32)
									molotov_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 32)
									vomitjuice_func1(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 7:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 64)
									pipebomb_func4(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 64)
									molotov_func2(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 64)
									vomitjuice_func2(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 8:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 128)
									pipebomb_func2(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 128)
									molotov_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 128)
									vomitjuice_func1(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
					case 9:
					{
						switch(WeaponType)
						{
							case 1://pipe_bomb
							{
								if(this.Settings.weapon_pipe_bomb.Targets & 512)
									pipebomb_func2(result.who, Player, ActiveWeapon);
								break;
							}
							case 2://molotov
							{
								if(this.Settings.weapon_molotov.Targets & 512)
									molotov_func1(result.who, Player, ActiveWeapon);
								break;
							}
							case 3://vomit juice
							{
								if(this.Settings.weapon_vomitjar.Targets & 512)
									vomitjuice_func1(result.who, Player, ActiveWeapon);
								break;
							}
							default:
								break;
						}
						
						break;
					}
				}
			}.bindenv(::AdvancedGrenades);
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
	ActivatePipeBomb = function(args)
	{
		local infected = args.infected;
		local pipebomb = args.pipebomb;
		local time = Time();
		local start = args.start;
		local nextsound = args.nextsound;
		local lastsoundtime = args.lastsoundtime;
		local soundintervaldelta = args.soundintervaldelta;
		local soundmininterval = args.soundmininterval;
		local duration = args.duration;
		
		if(!pipebomb.IsValid()) //for Jimmy
		{
			if(!infected)
				return false;
			
			if(infected.IsValid())
			{
				local Scope = infected.ValidateScriptScope() ? infected.GetScriptScope() : {};
				if("AG_PipeBombUsed" in Scope)
					delete Scope.AG_PipeBombUsed;
					
				local new = SpawnEntityFromTable("pipe_bomb_projectile", {solid = 6});
				if(!new)
					return false;
				
				NetProps.SetPropInt(new, "movetype", MOVETYPE_STEP);
				NetProps.SetPropInt(new, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
				
				local Particle_Light = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_blinking_light", start_active = 1});
				local Particle_Fuse = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_fuse", start_active = 1});
				
				if(Particle_Light)
				{
					DoEntFire("!self", "SetParent", "!activator", 0.0, new, Particle_Light);
					DoEntFire("!self", "SetParentAttachment", "pipebomb_light", 0.0, new, Particle_Light);
				}
				if(Particle_Fuse)
				{
					DoEntFire("!self", "SetParent", "!activator", 0.0, new, Particle_Fuse);
					DoEntFire("!self", "SetParentAttachment", "fuse", 0.0, new, Particle_Fuse);
				}
				
				local attacker = args.attacker;
				NetProps.SetPropEntity(new, "m_hThrower", attacker.IsValid() ? attacker : null);
				NetProps.SetPropFloat(new, "m_flDamage", 25.0);
				NetProps.SetPropFloat(new, "m_DmgRadius", 400.0);
				
				local pos = infected.GetOrigin();
				pos.z += 50.0
				new.SetOrigin(pos);
				new.SetForwardVector(Vector(0, 0, -1));
				
				pipebomb = new;
				infected = null;
				
				args.pipebomb = pipebomb;
				args.infected = infected;
			}
			else
				return false;
		}
		
		if(time >= start + duration)
		{
			local attacker = args.attacker;
			if(!attacker.IsValid())
				attacker = null;
			/*
			Alternative:
			local bomb = SpawnEntityFromTable("prop_physics", {solid = 0, model = "models/props_junk/PropaneCanister001a.mdl", origin = pipebomb.GetOrigin(), spawnflags = 2097164});
			if(bomb)
			{
				NetProps.SetPropInt(bomb, "m_fEffects", 32);
				
				HelperLib.RequestFrame(function(){self.TakeDamage(9999.0, 0, attacker);}, null, bomb);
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
			nextsound -= soundintervaldelta;
			args.nextsound = nextsound > soundmininterval ? nextsound : soundmininterval;
			args.lastsoundtime = time;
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
					
				local new = SpawnEntityFromTable("pipe_bomb_projectile", {solid = 6});
				if(!new)
					return true;
				
				NetProps.SetPropInt(new, "movetype", MOVETYPE_STEP);
				//NetProps.SetPropInt(new, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
				
				local Particle_Light = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_blinking_light", start_active = 1});
				local Particle_Fuse = SpawnEntityFromTable("info_particle_system", {effect_name = "weapon_pipebomb_fuse", start_active = 1});
				
				if(Particle_Light)
				{
					DoEntFire("!self", "SetParent", "!activator", 0.0, new, Particle_Light);
					DoEntFire("!self", "SetParentAttachment", "pipebomb_light", 0.0, new, Particle_Light);
				}
				if(Particle_Fuse)
				{
					DoEntFire("!self", "SetParent", "!activator", 0.0, new, Particle_Fuse);
					DoEntFire("!self", "SetParentAttachment", "fuse", 0.0, new, Particle_Fuse);
				}
				
				local attacker = args.attacker;
				
				new.SetOrigin(pipebomb.GetOrigin());
				new.SetAngles(pipebomb.GetAngles());
				
				args.pipebomb = new;
				args.infected = null;
				
				pipebomb.Kill();
			}
		}
		
		return true;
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