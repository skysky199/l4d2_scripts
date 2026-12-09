/*
	NoDroppedWeaponAbsorb by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");

::NoDroppedWeaponAbsorb <-
{
	Settings = 
	{
		IgnoreWeapons = 
		[
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("NoDroppedWeaponAbsorb/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"IgnoreWeapons ="
				"["
				"	//\"weapon_smg\""
				"	//\"weapon_smg_silenced\""
				"	//\"weapon_smg_mp5\""
				"	//\"weapon_shotgun_chrome\""
				"	//\"weapon_pumpshotgun\""
				"	//\"weapon_shotgun_spas\""
				"	//\"weapon_autoshotgun\""
				"	//\"weapon_rifle\""
				"	//\"weapon_rifle_ak47\""
				"	//\"weapon_rifle_desert\""
				"	//\"weapon_rifle_sg552\""
				"	//\"weapon_hunting_rifle\""
				"	//\"weapon_sniper_military\""
				"	//\"weapon_sniper_scout\""
				"	//\"weapon_sniper_awp\""
				"	//\"weapon_grenade_launcher\""
				"	//\"weapon_rifle_m60\""
				""
				"	//\"weapon_pistol\""
				"	//\"weapon_pistol_magnum\""
				"]"
			]
			HelperLib.SaveTable("NoDroppedWeaponAbsorb/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in NoDroppedWeaponAbsorb.Settings)
				{
					NoDroppedWeaponAbsorb.Settings[name] = val;
				}
			}
		}
		
		if(typeof(NoDroppedWeaponAbsorb.Settings.IgnoreWeapons) != "array")
			NoDroppedWeaponAbsorb.Settings.IgnoreWeapons = [];
		
		NoDroppedWeaponAbsorb.CheckWeapon = NoDroppedWeaponAbsorb.Settings.IgnoreWeapons.len() > 0
		
		delete LoadSettings;
	}
	
	CheckWeapon = false
}

::NoDroppedWeaponAbsorbEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		NoDroppedWeaponAbsorb.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		local weapon = null;
		local spawnflags;
		while(weapon = Entities.FindByClassname(weapon, ""weapon_*""))
		{
			if(NetProps.HasProp(weapon, ""m_weaponID""))
			{
				spawnflags = NetProps.GetPropInt(weapon, ""m_spawnflags"");
				if(spawnflags & 4)
					NetProps.SetPropInt(weapon, ""m_spawnflags"", spawnflags & (~4));
			}
		}
		", 2.0, null, Entities.First());
		
		NoDroppedWeaponAbsorbEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	//For late spawned, e.g. by scripts.
	OnGameEvent_weapon_spawn_visible = function (params)
	{
		local Weapon = "subject" in params ? EntIndexToHScript(params.subject) : null;
		if(!Weapon)
			return;
		
		if(NetProps.HasProp(Weapon, "m_weaponID"))
		{
			local spawnflags = NetProps.GetPropInt(Weapon, "m_spawnflags");
			if(spawnflags & 4)
				NetProps.SetPropInt(Weapon, "m_spawnflags", spawnflags & (~4));
		}
	}
	
	OnGameEvent_weapon_drop = function (params)
    {
		local Weapon = "propid" in params ? EntIndexToHScript(params.propid) : null;
		if(!Weapon)
			return;
		if(this.CheckWeapon && (this.Settings.IgnoreWeapons.find(Weapon.GetClassname()) != null))
			return;
		
		local Upgrade = NetProps.HasProp(Weapon, "m_upgradeBitVec") ? NetProps.GetPropInt(Weapon, "m_upgradeBitVec") : 1;
		if(!(Upgrade & 7))
		{
			NetProps.SetPropInt(Weapon, "m_upgradeBitVec", 1);
			DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_upgradeBitVec\", 0);", 0.01, null, Weapon);
		}
    }.bindenv(::NoDroppedWeaponAbsorb)
}

__CollectEventCallbacks(::NoDroppedWeaponAbsorbEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);