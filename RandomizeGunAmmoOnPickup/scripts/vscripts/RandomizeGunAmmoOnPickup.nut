/*
	Randomize Gun Ammo On Pickup by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("WeaponLib/WeaponLib");

::RandomizeGunAmmoOnPickup <-
{
	Settings = 
	{
		Reserve =
		{
			weapon_smg = [0 650]
			weapon_smg_silenced  = [0 650]
			weapon_smg_mp5 = [0 650]
			weapon_shotgun_chrome = [0 56]
			weapon_pumpshotgun = [0 56]
			weapon_shotgun_spas = [0 90]
			weapon_autoshotgun = [0 90]
			weapon_rifle = [0 360]
			weapon_rifle_ak47 = [0 360]
			weapon_rifle_desert = [0 360]
			weapon_rifle_sg552 = [0 360]
			weapon_hunting_rifle = [0 150]
			weapon_sniper_military = [0 180]
			weapon_sniper_scout = [0 180]
			weapon_sniper_awp = [0 180]
			weapon_grenade_launcher = [0 30]
			weapon_rifle_m60 = [0 0]
		}
		Clip =
		{
			weapon_smg = [0 50]
			weapon_smg_silenced  = [0 50]
			weapon_smg_mp5 = [0 50]
			weapon_shotgun_chrome = [0 8]
			weapon_pumpshotgun = [0 8]
			weapon_shotgun_spas = [0 10]
			weapon_autoshotgun = [0 10]
			weapon_rifle = [0 50]
			weapon_rifle_ak47 = [0 40]
			weapon_rifle_desert = [0 60]
			weapon_rifle_sg552 = [0 50]
			weapon_hunting_rifle = [0 15]
			weapon_sniper_military = [0 30]
			weapon_sniper_scout = [0 15]
			weapon_sniper_awp = [0 20]
			weapon_grenade_launcher = [0 1]
			weapon_rifle_m60 = [0 150]
			weapon_pistol = [0 15]
			weapon_pistol_magnum = [0 8]
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("RandomizeGunAmmoOnPickup/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"Reserve ="
				"{"
				"	weapon_smg = [0 650]"
				"	weapon_smg_silenced  = [0 650]"
				"	weapon_smg_mp5 = [0 650]"
				"	weapon_shotgun_chrome = [0 56]"
				"	weapon_pumpshotgun = [0 56]"
				"	weapon_shotgun_spas = [0 90]"
				"	weapon_autoshotgun = [0 90]"
				"	weapon_rifle = [0 360]"
				"	weapon_rifle_ak47 = [0 360]"
				"	weapon_rifle_desert = [0 360]"
				"	weapon_rifle_sg552 = [0 360]"
				"	weapon_hunting_rifle = [0 150]"
				"	weapon_sniper_military = [0 180]"
				"	weapon_sniper_scout = [0 180]"
				"	weapon_sniper_awp = [0 180]"
				"	weapon_grenade_launcher = [0 30]"
				"	weapon_rifle_m60 = [0 0]"
				"}"
				"Clip ="
				"{"
				"	weapon_smg = [0 50]"
				"	weapon_smg_silenced  = [0 50]"
				"	weapon_smg_mp5 = [0 50]"
				"	weapon_shotgun_chrome = [0 8]"
				"	weapon_pumpshotgun = [0 8]"
				"	weapon_shotgun_spas = [0 10]"
				"	weapon_autoshotgun = [0 10]"
				"	weapon_rifle = [0 50]"
				"	weapon_rifle_ak47 = [0 40]"
				"	weapon_rifle_desert = [0 60]"
				"	weapon_rifle_sg552 = [0 50]"
				"	weapon_hunting_rifle = [0 15]"
				"	weapon_sniper_military = [0 30]"
				"	weapon_sniper_scout = [0 15]"
				"	weapon_sniper_awp = [0 20]"
				"	weapon_grenade_launcher = [0 1]"
				"	weapon_rifle_m60 = [0 150]"
				"	weapon_pistol = [0 15]"
				"	weapon_pistol_magnum = [0 8]"
				"}"
			]
			
			HelperLib.SaveTable("RandomizeGunAmmoOnPickup/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					RandomizeGunAmmoOnPickup.Settings[name] = {};
					
					if(typeof(value) == "table")
					{
						foreach(wep, arr in value)
						{
							if(typeof(arr) == "array")
							{
								if(arr.len() >= 2)
								{
									arr[0] = arr[0].tointeger();
									arr[1] = arr[1].tointeger();
									if(arr[0] < 0 && arr[1] < 0)
										continue;
									
									if(arr[0] < 0)
										arr[0] = 0;
									if(arr[1] < 0)
										arr[1] = 0;
									
									if(arr[0] > arr[1])
										RandomizeGunAmmoOnPickup.Settings[name][wep] <- [arr[1], arr[0]];
									else
										RandomizeGunAmmoOnPickup.Settings[name][wep] <- [arr[0], arr[1]];
								}
								else
								{
									arr[0] = arr[0].tointeger();
									if(arr[0] < 0)
										continue;
									
									RandomizeGunAmmoOnPickup.Settings[name][wep] <- [arr[0], arr[0]];
								}
							}
							else
							{
								arr = arr.tointeger();
								if(arr < 0)
									continue;
								
								RandomizeGunAmmoOnPickup.Settings[name][wep] <- [arr, arr];
							}
						}
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	PreSet = function()
	{
		local spawner = null;
		
		while(spawner = Entities.FindByClassname(spawner, "weapon_*"))
		{
			local weaponid = WeaponLib.GetWeaponID(spawner, false);
			if(weaponid == WeaponID_None || !spawner.ValidateScriptScope())
				continue;
			
			local Scope = spawner.GetScriptScope();
			local name = WeaponLib.GetWeaponNameFromID(weaponid);
			
			if(!("RGAOP_ReserveAmmo" in Scope) && name in RandomizeGunAmmoOnPickup.Settings.Reserve)
				Scope.RGAOP_ReserveAmmo <- RandomInt(RandomizeGunAmmoOnPickup.Settings.Reserve[name][0], RandomizeGunAmmoOnPickup.Settings.Reserve[name][1]);
			
			if(!("RGAOP_Clip" in Scope) && name in RandomizeGunAmmoOnPickup.Settings.Clip)
				Scope.RGAOP_Clip <- RandomInt(RandomizeGunAmmoOnPickup.Settings.Clip[name][0], RandomizeGunAmmoOnPickup.Settings.Clip[name][1]);
		}
		
		delete RandomizeGunAmmoOnPickup.PreSet;
	}
}


::RandomizeGunAmmoOnPickupEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		RandomizeGunAmmoOnPickup.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "DirectorScript.RandomizeGunAmmoOnPickup.PreSet()", 1.0, null, Entities.First());
		
		RandomizeGunAmmoOnPickupEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_spawner_give_item = function (params)
	{
		local Spawner = "spawner" in params ? EntIndexToHScript(params.spawner) : null;
		if(!Spawner)
			return;
		if(!Spawner.ValidateScriptScope())
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Scope = Spawner.GetScriptScope();
		local weaponid = WeaponLib.GetWeaponID(Spawner, false);
		local Name = WeaponLib.GetWeaponNameFromID(weaponid);
		if(!Name)
			return;
		
		local Inv = {}
		GetInvTable(Player, Inv);
		local Weapon = null;
		
		foreach(slot, weapon in Inv)
		{
			if(weapon.GetClassname() == Name)
			{
				Weapon = weapon;
				break;
			}
		}
		if(!Weapon)
			return;
		
		if(Name in RandomizeGunAmmoOnPickup.Settings.Reserve)
		{
			local NewAmmo;
			if("RGAOP_ReserveAmmo" in Scope)
			{
				NewAmmo = Scope.RGAOP_ReserveAmmo;
			}
			else
			{
				NewAmmo = RandomInt(RandomizeGunAmmoOnPickup.Settings.Reserve[Name][0], RandomizeGunAmmoOnPickup.Settings.Reserve[Name][1]);
				Scope.RGAOP_ReserveAmmo <- NewAmmo;
			}
			
			local SetAmmo = function()
			{
				if(Weapon.IsValid())
				{
					local Owner = Weapon.GetOwnerEntity();
					if(Owner)
					{
						if(NetProps.GetPropInt(Weapon, "m_isDualWielding") > 0)
							HelperLib.SetReserveAmmo(Weapon, (NewAmmo << 1), Owner);
						else
							HelperLib.SetReserveAmmo(Weapon, NewAmmo, Owner);
					}
				}
			}
			
			HelperLib.RequestFrame(SetAmmo);
		}
		
		if(Name in RandomizeGunAmmoOnPickup.Settings.Clip)
		{
			local NewClip;
			if("RGAOP_Clip" in Scope)
			{
				NewClip = Scope.RGAOP_Clip;
			}
			else
			{
				NewClip = RandomInt(RandomizeGunAmmoOnPickup.Settings.Clip[Name][0], RandomizeGunAmmoOnPickup.Settings.Clip[Name][1]);
				Scope.RGAOP_Clip <- NewClip;
			}
			
			if(NetProps.GetPropInt(Weapon, "m_isDualWielding") > 0)
				Weapon.SetClip1(NewClip << 1);
			else
				Weapon.SetClip1(NewClip);
		}
	}
}

__CollectEventCallbacks(::RandomizeGunAmmoOnPickupEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);