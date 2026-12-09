/*
	Drop Secondary Weapon On Death <Custom> by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("WeaponLib/WeaponLib");
IncludeScript("HelperLib/HelperLib");
IncludeScript("CacheLib/Inventory");

::DropSecondaryWeapon <-
{
	Settings = 
	{
		ModelBlacklist = true
		Model = []
		NameBlacklist = true
		Name = []
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("DropSecondaryWeapon/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"ModelBlacklist = true"
				"Model ="
				"["
				"	//\"models/v_models/v_pistolA.mdl\","
				"	//\"models/v_models/v_dual_pistolA.mdl\","
				"	//\"models/v_models/v_desert_eagle.mdl\","
				"	//\"models/weapons/melee/v_chainsaw.mdl\","
				"	//\"models/weapons/melee/v_bat.mdl\","
				"	//\"models/weapons/melee/v_cricket_bat.mdl\","
				"	//\"models/weapons/melee/v_crowbar.mdl\","
				"	//\"models/weapons/melee/v_electric_guitar.mdl\","
				"	//\"models/weapons/melee/v_fireaxe.mdl\","
				"	//\"models/weapons/melee/v_frying_pan.mdl\","
				"	//\"models/weapons/melee/v_golfclub.mdl\","
				"	//\"models/weapons/melee/v_katana.mdl\","
				"	//\"models/v_models/v_knife_t.mdl\","
				"	//\"models/weapons/melee/v_machete.mdl\","
				"	//\"models/weapons/melee/v_pitchfork.mdl\","
				"	//\"models/weapons/melee/v_shovel.mdl\","
				"	//\"models/weapons/melee/v_tonfa.mdl\","
				"	//\"models/weapons/melee/v_riotshield.mdl\","
				"	//\"models/weapons/melee/v_morgenstern.mdl\","
				"	//\"models/weapons/melee/v_shadowhand.mdl\","
				"	//\"models/weapons/melee/v_sof.mdl\","
				"	//\"models/weapons/melee/v_chalice.mdl\","
				"]"
				"NameBlacklist = true"
				"Name ="
				"["
				"	//\"weapon_pistol\","
				"	//\"weapon_pistol_magnum\","
				"	//\"weapon_chainsaw\","
				"	//\"weapon_melee\","
				"	//\"cricket_bat\","
				"	//\"crowbar\","
				"	//\"electric_guitar\","
				"	//\"fireaxe\","
				"	//\"frying_pan\","
				"	//\"golfclub\","
				"	//\"katana\","
				"	//\"knife\","
				"	//\"machete\","
				"	//\"pitchfork\","
				"	//\"shovel\","
				"	//\"tonfa\","
				"	//\"riotshield\","
				"	//\"weapon_morgenstern\","
				"	//\"weapon_shadowhand\","
				"	//\"weapon_sof\","
				"	//\"weapon_chalice\","
				"]"
			]
			HelperLib.SaveTable("DropSecondaryWeapon/Settings", {}, Array);
		}
		else
		{
			if("ModelBalcklist" in Table)
				Table.ModelBlacklist <- Table.ModelBalcklist;
			if("NameBalcklist" in Table)
				Table.NameBlacklist <- Table.NameBalcklist;
			
			
			foreach(setting, value in Table)
			{
				if (setting in DropSecondaryWeapon.Settings)
				{
					DropSecondaryWeapon.Settings[setting] = value;
				}
			}
		}
		
		delete LoadSettings;
	}
}

::DropSecondaryWeaponEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DropSecondaryWeapon.LoadSettings();
		
		DropSecondaryWeaponEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_death = function (params)
	{
		if (!("userid" in params))
			return;
			
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (!Player.IsSurvivor())
			return;
		
		if (!(params.userid in CacheLib.Inventory))
			return;
		if (!("slot1" in CacheLib.Inventory[params.userid]))
			return;
			
		local SecWeapon = CacheLib.Inventory[params.userid].slot1;
		if (!SecWeapon.IsValid())
			return;
		if (HelperLib.GetOwner(SecWeapon) != Player)
			return;
		
		local ModelName = SecWeapon.GetModelName();
		if(DropSecondaryWeapon.Settings.ModelBlacklist)
		{
			if(DropSecondaryWeapon.Settings.Model.find(ModelName) >= 0)
				return;
		}
		else
		{
			if(DropSecondaryWeapon.Settings.Model.find(ModelName) < 0)
				return;
		}
		
		local WeaponName = SecWeapon.GetClassname();
		local Name = WeaponName.slice(7, WeaponName.len());
		if(DropSecondaryWeapon.Settings.NameBlacklist)
		{
			if(DropSecondaryWeapon.Settings.Name.find(WeaponName) >= 0)
				return;
		}
		else
		{
			if(DropSecondaryWeapon.Settings.Name.find(WeaponName) < 0)
				return;
		}
			
		local Weapon;
		local IsDual = false;
		local WeaponSkin = HelperLib.GetSkin(SecWeapon);
		local SpawnPos = Player.EyePosition();
		local Velocity = Player.EyeAngles().Forward()*90.0;
		
		if (WeaponName[7] == 'm')
		{
			WeaponName = WeaponLib.GetMeleeName(SecWeapon);
			if (WeaponName == null)
				return;
			
			if(DropSecondaryWeapon.Settings.NameBlacklist)
			{
				if(DropSecondaryWeapon.Settings.Name.find(WeaponName) >= 0)
					return;
			}
			else
			{
				if(DropSecondaryWeapon.Settings.Name.find(WeaponName) < 0)
					return;
			}
				
			Weapon = SpawnEntityFromTable("weapon_melee", 
			{
				origin = SpawnPos,
				count = 1,
				melee_script_name = WeaponName,
			});
		}
		else if (WeaponName[7] == 'c')
		{
			Weapon = SpawnEntityFromTable(WeaponName, 
			{
				origin = SpawnPos,
				count = 1,
			});
		}
		else
		{
			IsDual = NetProps.GetPropInt(SecWeapon, "m_isDualWielding");
			
			Weapon = SpawnEntityFromTable(WeaponName, 
			{
				origin = SpawnPos,
				count = 1,
			});
		}
		
		if (Weapon)
		{
			HelperLib.SetSkin(Weapon, WeaponSkin);
			Weapon.ApplyAbsVelocityImpulse(Velocity);
			
			if (IsDual)
			{
				Weapon.SetClip1(SecWeapon.Clip1() >> 1);
				
				Weapon = SpawnEntityFromTable(WeaponName, 
				{
					origin = SpawnPos,
					count = 1,
				});
				
				if (Weapon)
				{
					HelperLib.SetSkin(Weapon, WeaponSkin);
					Weapon.ApplyAbsVelocityImpulse(Velocity);
					Weapon.SetClip1(SecWeapon.Clip1() >> 1);
				}
				
			}
			else
				Weapon.SetClip1(SecWeapon.Clip1());
			
			SecWeapon.ValidateScriptScope();
			Weapon.ValidateScriptScope();
			
			local scope_old = clone(SecWeapon.GetScriptScope());
			local scope = Weapon.GetScriptScope();
			
			delete scope_old.self;
			delete scope_old.__vname;
			delete scope_old.__vrefs;
			
			foreach(a, b in scope_old)
			{
				scope[a] <- b;
			}
			
			SecWeapon.Kill();
			FireGameEvent("weapon_drop", {userid = params.userid, item = Name, propid = Weapon.GetEntityIndex()});
		}
	}
}

__CollectEventCallbacks(::DropSecondaryWeaponEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);