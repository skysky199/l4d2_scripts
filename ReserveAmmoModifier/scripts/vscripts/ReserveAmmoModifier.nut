/*
	Reserve Ammo Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::ReserveAmmoModifier <-
{
	Settings = 
	{
		Weapons = 
		{
			//weapon_smg				= 650
			//weapon_smg_silenced		= 650
			//weapon_smg_mp5			= 650
			//weapon_shotgun_chrome	= 72
			//weapon_pumpshotgun		= 72
			//weapon_shotgun_spas		= 90
			//weapon_autoshotgun		= 90
			//weapon_rifle			= 360
			//weapon_rifle_ak47		= 360
			//weapon_rifle_desert		= 360
			//weapon_rifle_sg552		= 360
			//weapon_hunting_rifle	= 150
			//weapon_sniper_military	= 180
			//weapon_sniper_scout		= 180
			//weapon_sniper_awp		= 180
			//weapon_rifle_m60		= 150
			//weapon_grenade_launcher	= 30
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ReserveAmmoModifier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Weapons ="
				"{"
				"	//weapon_smg				= 650",
				"	//weapon_smg_silenced		= 650",
				"	//weapon_smg_mp5			= 650",
				"	//weapon_shotgun_chrome	= 72",
				"	//weapon_pumpshotgun		= 72",
				"	//weapon_shotgun_spas		= 90",
				"	//weapon_autoshotgun		= 90",
				"	//weapon_rifle			= 360",
				"	//weapon_rifle_ak47		= 360",
				"	//weapon_rifle_desert		= 360",
				"	//weapon_rifle_sg552		= 360",
				"	//weapon_hunting_rifle	= 150",
				"	//weapon_sniper_military	= 180",
				"	//weapon_sniper_scout		= 180",
				"	//weapon_sniper_awp		= 180",
				"	//weapon_rifle_m60		= 150",
				"	//weapon_grenade_launcher	= 30"
				"}"
			]
			HelperLib.SaveTable("ReserveAmmoModifier/Settings", {}, Array);
		}
		else
		{
			foreach(name, weapons in Table)
			{
				if(name in ReserveAmmoModifier.Settings)
				{
					if(typeof(weapons) == "table")
					{
						ReserveAmmoModifier.Settings[name] = {};
						foreach(weapon, amount in weapons)
						{
							amount = amount.tointeger();
							if(amount >= 0)
								ReserveAmmoModifier.Settings[name][weapon] <- amount;
						}
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	AllowRefill = function(Weapon)
	{
		switch(Weapon.GetClassname())
		{
			case "weapon_rifle_m60": case "weapon_grenade_launcher":
				return false;
			default:
				return true;
		}
	}
}

::ReserveAmmoModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ReserveAmmoModifier.LoadSettings();
		
		local IsM60AmmoPatchEnable = "M60AmmoPatchEvents" in getroottable();
		local IsGLAmmoPatchEnable = "GrenadeLauncherAmmoPatchEvents" in getroottable();
		if(IsM60AmmoPatchEnable && IsGLAmmoPatchEnable)
		{
			ReserveAmmoModifier.AllowRefill = function(Weapon)
			{
				return true;
			}
			
			if("weapon_rifle_m60" in ReserveAmmoModifier.Settings.Weapons)
				M60AmmoPatchEvents.OnGameEvent_ammo_pile_weapon_cant_use_ammo = function(params){};
			if("weapon_grenade_launcher" in ReserveAmmoModifier.Settings.Weapons)
				GrenadeLauncherAmmoPatchEvents.OnGameEvent_ammo_pile_weapon_cant_use_ammo = function(params){};
		}
		else if(IsM60AmmoPatchEnable)
		{
			ReserveAmmoModifier.AllowRefill = function(Weapon)
			{
				return (Weapon.GetClassname() != "weapon_grenade_launcher");
			}
			
			if("weapon_rifle_m60" in ReserveAmmoModifier.Settings.Weapons)
				M60AmmoPatchEvents.OnGameEvent_ammo_pile_weapon_cant_use_ammo = function(params){};
		}
		else if(IsGLAmmoPatchEnable)
		{
			ReserveAmmoModifier.AllowRefill = function(Weapon)
			{
				return (Weapon.GetClassname() != "weapon_rifle_m60");
			}
			
			if("weapon_grenade_launcher" in ReserveAmmoModifier.Settings.Weapons)
				GrenadeLauncherAmmoPatchEvents.OnGameEvent_ammo_pile_weapon_cant_use_ammo = function(params){};
		}
		else
		{
			ReserveAmmoModifierEvents.OnGameEvent_ammo_pile_weapon_cant_use_ammo = function(params){};
		}
		
		foreach(player in HelperLib.GetAliveSurvivors())
		{
			local Inv = {}
			GetInvTable(player, Inv);
			foreach(slot, weapon in Inv)
			{
				local Weapon = weapon;
				if(!Weapon.ValidateScriptScope())
					continue;
				
				local Scope = Weapon.GetScriptScope();
				Scope.RAM_IsOld <- true;
				local Name = Weapon.GetClassname();
				if(!(Name in ReserveAmmoModifier.Settings.Weapons))
					continue;
				
				Scope.RAM_MaxAmmo <- ReserveAmmoModifier.Settings.Weapons[Name];
			}
		}
		
		ReserveAmmoModifierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_item_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(Player.GetAliveDuration() <= 2.0)
		{
			local Inv = {}
			GetInvTable(Player, Inv);
			foreach(slot, weapon in Inv)
			{
				local Weapon = weapon;
				if(!Weapon.ValidateScriptScope())
					continue;
				
				local Scope = Weapon.GetScriptScope();
				Scope.RAM_IsOld <- true;
				local Name = Weapon.GetClassname();
				if(!(Name in ReserveAmmoModifier.Settings.Weapons))
					continue;
				
				Scope.RAM_MaxAmmo <- ReserveAmmoModifier.Settings.Weapons[Name];
			}
			return;
		}
			
		local Inv = {}
		GetInvTable(Player, Inv);
		
		foreach(slot, weapon in Inv)
		{
			local Weapon = weapon;
			if(!Weapon.ValidateScriptScope())
				continue;
			
			local Scope = Weapon.GetScriptScope();
			if("RAM_Ammo" in Scope)
			{
				local SetAmmoDelay = function(ammo)
				{
					if(Weapon.IsValid())
					{
						local Owner = Weapon.GetOwnerEntity();
						if(Owner)
							HelperLib.SetReserveAmmo(Weapon, ammo, Owner);
					}
				}
				
				HelperLib.RequestFrame(SetAmmoDelay, Scope.RAM_Ammo);
				delete Scope.RAM_Ammo;
				continue;
			}
			
			if("RAM_IsOld" in Scope)
				continue;
			
			Scope.RAM_IsOld <- true;
			
			local Name = Weapon.GetClassname();
			if(!(Name in ReserveAmmoModifier.Settings.Weapons))
				continue;
			
			Scope.RAM_MaxAmmo <- ReserveAmmoModifier.Settings.Weapons[Name];
			
			local SetAmmoDelay = function()
			{
				if(Weapon.IsValid())
				{
					local Owner = Weapon.GetOwnerEntity();
					if(Owner)
						HelperLib.SetReserveAmmo(Weapon, ReserveAmmoModifier.Settings.Weapons[Name], Owner);
				}
			}
			
			HelperLib.RequestFrame(SetAmmoDelay);
		}
	}
	
	OnGameEvent_ammo_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		local Weapon = HelperLib.GetPlayerWeaponSlot(Player, 0);
		if(!Weapon)
			return;
		if(NetProps.HasProp(Weapon, "m_reloadState"))
		{
			if(!NetProps.GetPropInt(Weapon, "m_reloadState"))
				return;
		}
		else if(!NetProps.GetPropInt(Weapon, "m_bInReload"))
			return;
		if(!ReserveAmmoModifier.AllowRefill(Weapon))
			return;
		if(!Weapon.ValidateScriptScope())
			return;
			
		local Scope = Weapon.GetScriptScope();
		if(!("RAM_MaxAmmo" in Scope))
			return;
		
		local Ammo = Scope.RAM_MaxAmmo + Weapon.GetMaxClip1() - Weapon.Clip1();
		if(NetProps.GetPropInt(Weapon, "m_upgradeBitVec") & 3)
			Ammo += NetProps.GetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded");
			
		HelperLib.SetReserveAmmo(Weapon, Ammo, Player);
		
		StopSoundOn("BaseCombatCharacter.AmmoPickup", Player);
		EmitAmbientSoundOn("BaseCombatCharacter.AmmoPickup", 7.0, 1250, 100, Player);
	}
	
	OnGameEvent_ammo_pile_weapon_cant_use_ammo = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		local Weapon = HelperLib.GetPlayerWeaponSlot(Player, 0);
		if(!Weapon)
			return;
		if(NetProps.HasProp(Weapon, "m_reloadState"))
		{
			if(!NetProps.GetPropInt(Weapon, "m_reloadState"))
				return;
		}
		else if(!NetProps.GetPropInt(Weapon, "m_bInReload"))
			return;
		if(!ReserveAmmoModifier.AllowRefill(Weapon))
			return;
		if(!Weapon.ValidateScriptScope())
			return;
			
		local Scope = Weapon.GetScriptScope();
		if(!("RAM_MaxAmmo" in Scope))
			return;
		
		local Ammo = Scope.RAM_MaxAmmo + Weapon.GetMaxClip1() - Weapon.Clip1();
		if(NetProps.GetPropInt(Weapon, "m_upgradeBitVec") & 3)
			Ammo += NetProps.GetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded");
			
		HelperLib.SetReserveAmmo(Weapon, Ammo, Player);
		
		StopSoundOn("BaseCombatCharacter.AmmoPickup", Player);
		EmitAmbientSoundOn("BaseCombatCharacter.AmmoPickup", 7.0, 1250, 100, Player);
	}
	
	OnGameEvent_player_use = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = HelperLib.GetPlayerWeaponSlot(Player, 0);
		if(!Weapon)
			return;
		
		local Target = EntIndexToHScript(params.targetid);
		if(!Target)
			return;
		if(Target.GetClassname()[0] != 'w')
			return;
		
		local WeaponID = NetProps.HasProp(Target, "m_weaponID") ? NetProps.GetPropInt(Target, "m_weaponID") : 0;
		if(WeaponID == 54) //Ammo pile
		{
			local Weapon = HelperLib.GetPlayerWeaponSlot(Player, 0);
			if(!Weapon)
				return;
			if(!ReserveAmmoModifier.AllowRefill(Weapon))
				return;
			if(!Weapon.ValidateScriptScope())
				return;
			
			local Scope = Weapon.GetScriptScope();
			if(!("RAM_MaxAmmo" in Scope))
				return;
			
			local Ammo = Scope.RAM_MaxAmmo + Weapon.GetMaxClip1() - Weapon.Clip1();
			if(NetProps.GetPropInt(Weapon, "m_upgradeBitVec") & 3)
				Ammo += NetProps.GetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded");
				
			HelperLib.SetReserveAmmo(Weapon, Ammo, Player);
			
			StopSoundOn("BaseCombatCharacter.AmmoPickup", Player);
			EmitAmbientSoundOn("BaseCombatCharacter.AmmoPickup", 7.0, 1250, 100, Player);
			return;
		}
		
		local Inv = {}
		GetInvTable(Player, Inv);
		
		foreach(slot, weapon in Inv)
		{
			local Weapon = weapon;
			if(!Weapon.ValidateScriptScope())
				continue;
				
			local Scope = Weapon.GetScriptScope();
			
			if("RAM_Ammo" in Scope)
			{
				HelperLib.SetReserveAmmo(Weapon, Scope.RAM_Ammo, Player);
				delete Scope.RAM_Ammo;
				continue;
			}
			
			if("RAM_IsOld" in Scope)
				continue;
			
			Scope.RAM_IsOld <- true;
			
			local Name = Weapon.GetClassname();
			if(!(Name in ReserveAmmoModifier.Settings.Weapons))
				continue;
			
			Scope.RAM_MaxAmmo <- ReserveAmmoModifier.Settings.Weapons[Name];
			
			if("RGAOP_ReserveAmmo" in Scope) //Randomize Gun Ammo On Pickup
				HelperLib.SetReserveAmmo(Weapon, Scope.RGAOP_ReserveAmmo, Player);
			else
				HelperLib.SetReserveAmmo(Weapon, Scope.RAM_MaxAmmo, Player);
		}
	}
	
	OnGameEvent_weapon_drop = function (params)
	{
		if("propid" in params)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local Weapon = EntIndexToHScript(params.propid);
			if(!Weapon)
				return;
			if(!Weapon.ValidateScriptScope())
				return;
			
			local Scope = Weapon.GetScriptScope();
			if("RAM_MaxAmmo" in Scope)
			{
				local Ammo = HelperLib.GetReserveAmmo(Weapon, Player);
				local MaxAmmo = Scope.RAM_MaxAmmo + Weapon.GetDefaultClip1() - Weapon.Clip1();
				
				if(Ammo > MaxAmmo)
					Scope.RAM_Ammo <- MaxAmmo;
				else
					Scope.RAM_Ammo <- Ammo;
			}
		}
	}

	OnGameEvent_upgrade_pack_used = function (params)
	{
		local Upgrade = EntIndexToHScript(params.upgradeid);
		if(!Upgrade)
			return;
		
		HelperLib.AddInputHook(Upgrade, "Use", function()
		{
			local Weapon = HelperLib.GetPlayerWeaponSlot(activator, 0);
			if(!Weapon)
				return true;
			local Ammo = HelperLib.GetReserveAmmo(Weapon, activator) + Weapon.GetMaxClip1();
			DoEntFire("!self", "RunScriptCode", format("::HelperLib.SetReserveAmmo(self, %d);", Ammo), 0.0, null, Weapon);
			return true;
		});
	}
}

__CollectEventCallbacks(::ReserveAmmoModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);