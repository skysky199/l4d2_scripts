/*
	Reload Magazine Count Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::ReloadMagazineCountModifier <-
{
	Settings = 
	{
		ReloadCount =
		{
			/*
			weapon_smg				= -1
			weapon_smg_silenced		= -1
			weapon_smg_mp5			= -1
			weapon_rifle			= -1
			weapon_rifle_ak47		= -1
			weapon_rifle_desert		= -1
			weapon_rifle_sg552		= -1
			weapon_hunting_rifle	= -1
			weapon_sniper_military	= -1
			weapon_sniper_scout		= -1
			weapon_sniper_awp		= -1
			weapon_rifle_m60		= -1
			weapon_grenade_launcher	= -1
			weapon_pistol			= -1
			weapon_pistol_magnum	= -1
			weapon_shotgun_chrome	= -1
			weapon_pumpshotgun		= -1
			weapon_shotgun_spas		= -1
			weapon_autoshotgun		= -1
			*/
		}
		StartFromZero =
		{
			/*
			weapon_smg				= 0
			weapon_smg_silenced		= 0
			weapon_smg_mp5			= 0
			weapon_rifle			= 0
			weapon_rifle_ak47		= 0
			weapon_rifle_desert		= 0
			weapon_rifle_sg552		= 0
			weapon_hunting_rifle	= 0
			weapon_sniper_military	= 0
			weapon_sniper_scout		= 0
			weapon_sniper_awp		= 0
			weapon_rifle_m60		= 0
			weapon_grenade_launcher	= 0
			weapon_pistol			= 0
			weapon_pistol_magnum	= 0
			weapon_shotgun_chrome	= 0
			weapon_pumpshotgun		= 0
			weapon_shotgun_spas		= 0
			weapon_autoshotgun		= 0
			*/
		}
		
		AllowReloadingFire = 1
		ContinueReloading = 1
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ReloadMagazineCountModifier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"ReloadCount ="
				"{"
				"	weapon_smg				= -1"
				"	weapon_smg_silenced		= -1"
				"	weapon_smg_mp5			= -1"
				"	weapon_rifle			= -1"
				"	weapon_rifle_ak47		= -1"
				"	weapon_rifle_desert		= -1"
				"	weapon_rifle_sg552		= -1"
				"	weapon_hunting_rifle	= -1"
				"	weapon_sniper_military	= -1"
				"	weapon_sniper_scout		= -1"
				"	weapon_sniper_awp		= -1"
				"	weapon_rifle_m60		= -1"
				"	weapon_grenade_launcher	= -1"
				"	weapon_pistol			= -1"
				"	weapon_pistol_magnum	= -1"
				"	weapon_shotgun_chrome	= -1"
				"	weapon_pumpshotgun		= -1"
				"	weapon_shotgun_spas		= -1"
				"	weapon_autoshotgun		= -1"
				"}"
				"StartFromZero ="
				"{"
				"	weapon_smg				= 0"
				"	weapon_smg_silenced		= 0"
				"	weapon_smg_mp5			= 0"
				"	weapon_rifle			= 0"
				"	weapon_rifle_ak47		= 0"
				"	weapon_rifle_desert		= 0"
				"	weapon_rifle_sg552		= 0"
				"	weapon_hunting_rifle	= 0"
				"	weapon_sniper_military	= 0"
				"	weapon_sniper_scout		= 0"
				"	weapon_sniper_awp		= 0"
				"	weapon_rifle_m60		= 0"
				"	weapon_grenade_launcher	= 0"
				"	weapon_pistol			= 0"
				"	weapon_pistol_magnum	= 0"
				"	weapon_shotgun_chrome	= 0"
				"	weapon_pumpshotgun		= 0"
				"	weapon_shotgun_spas		= 0"
				"	weapon_autoshotgun		= 0"
				"}"
				""
				"AllowReloadingFire = 1"
				"ContinueReloading = 1"
			]
			HelperLib.SaveTable("ReloadMagazineCountModifier/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ReloadMagazineCountModifier.Settings)
				{
					ReloadMagazineCountModifier.Settings[name] = val;
				}
			}
		}
		
		if(typeof(ReloadMagazineCountModifier.Settings.ReloadCount) != "table")
			ReloadMagazineCountModifier.Settings.ReloadCount = {};
		
		foreach(a, b in clone(ReloadMagazineCountModifier.Settings.ReloadCount))
		{
			b = b.tointeger();
			if(b < 0)
				delete ReloadMagazineCountModifier.Settings.ReloadCount[a];
			else
				ReloadMagazineCountModifier.Settings.ReloadCount[a] = b;
		}
		
		foreach(a, b in clone(ReloadMagazineCountModifier.Settings.StartFromZero))
		{
			b = !!b;
			if(!b)
				delete ReloadMagazineCountModifier.Settings.StartFromZero[a];
			else
				ReloadMagazineCountModifier.Settings.StartFromZero[a] = b;
		}
		
		ReloadMagazineCountModifier.Settings.AllowReloadingFire = !!ReloadMagazineCountModifier.Settings.AllowReloadingFire;
		
		ReloadMagazineCountModifier.Settings.ContinueReloading = !!ReloadMagazineCountModifier.Settings.ContinueReloading;
		
		delete LoadSettings;
	}
}

::ReloadMagazineCountModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ReloadMagazineCountModifier.LoadSettings();
		
		if(ReloadMagazineCountModifier.Settings.ReloadCount.len() > 0)
		{
			ReloadMagazineCountModifierEvents.OnGameEvent_round_start_post_nav = function (params){}
		}
		else
		{
			delete ::ReloadMagazineCountModifier;
			delete ::ReloadMagazineCountModifierEvents;
		}
    }
	
	OnGameEvent_weapon_fire = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
			
		local Name = Weapon.GetClassname();
		if(!(Name in this.Settings.ReloadCount))
			return;
		
		if(Weapon.ValidateScriptScope())
		{
			if(Name in this.Settings.StartFromZero)
				Weapon.GetScriptScope().ReloadMagazineCountModifier_Clip1 <- 0;
			else
				Weapon.GetScriptScope().ReloadMagazineCountModifier_Clip1 <- Weapon.Clip1()-1;
		}
	}.bindenv(::ReloadMagazineCountModifier)
	
	OnGameEvent_weapon_reload = function (params)
	{
		local userid = params.userid;
		local Player = GetPlayerFromUserID(userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		local Name = Weapon.GetClassname();
		if(!(Name in this.Settings.ReloadCount))
			return;
		
		local ReloadCount = this.Settings.ReloadCount[Name];
		
		if(NetProps.HasProp(Weapon, "m_shellsInserted"))//Shotguns
		{
			local AmmoType = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
			local Ammo;
			
			local LastClip = Weapon.Clip1();
			local MaxClip = Weapon.GetMaxClip1();
			
			if(Name in this.Settings.StartFromZero)
			{
				Ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", AmmoType);
				NetProps.SetPropIntArray(Player, "m_iAmmo", Ammo + LastClip, AmmoType);
				
				Weapon.SetClip1(0);
				LastClip = 0;
			}
			
			if(LastClip >= MaxClip)
				return;
			
			if(ReloadCount > 0)
				DoEntFire("!self", "RunScriptCode", format("NetProps.SetPropInt(self, \"m_reloadNumShells\", %d);", (MaxClip - LastClip + ReloadCount - 1)/ReloadCount), 0.01, null, Weapon);
			else
				DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_reloadNumShells\", 15);", 0.01, null, Weapon); //4 bits maximum
			
			::TimerLib.AddTimerByName("ReloadMagazineCountModifier" + userid.tostring(), 0.01, function()
			{
				if(Player.IsValid() && Player.GetActiveWeapon() == Weapon)
				{
					local Clip = Weapon.Clip1();
					if(Clip > LastClip)
					{
						LastClip += ReloadCount;
						if(LastClip > MaxClip)
							LastClip = MaxClip;
						
						Ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", AmmoType);
						NetProps.SetPropIntArray(Player, "m_iAmmo", Ammo + Clip - LastClip, AmmoType);
						
						Weapon.SetClip1(LastClip);
						
						if(LastClip >= MaxClip)
						{
							NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", NetProps.GetPropFloat(Weapon, "m_flNextSecondaryAttack"));
							NetProps.SetPropFloat(Player, "m_flNextAttack", 0.0);
							NetProps.SetPropFloat(Weapon, "m_reloadStartTime", 0.0);
							return false;
						}
					}
					else if (Clip < LastClip)
					{
						return false;
					}
					
					return true;
				}
				
				return false;
			}, null, TIMER_REPEAT);
		}
		else
		{
			local Scope = Weapon.GetScriptScope();
			local LastClip = (Scope && "ReloadMagazineCountModifier_Clip1" in Scope) ? Scope.ReloadMagazineCountModifier_Clip1 : 0;
			local MaxClip = Weapon.GetMaxClip1();
			
			if(LastClip >= MaxClip)
				return;
			
			local AmmoType = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
			local Ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", AmmoType);
			
			NetProps.SetPropIntArray(Player, "m_iAmmo", Ammo - LastClip, AmmoType);
			
			Weapon.SetClip1(LastClip);
			
			local AllowReloadingFire = this.Settings.AllowReloadingFire;
			local ContinueReloading = this.Settings.ContinueReloading;
			
			::TimerLib.AddTimerByName("ReloadMagazineCountModifier" + userid.tostring(), 0.01, function()
			{
				if(Player.IsValid() && Player.GetActiveWeapon() == Weapon)
				{
					local Clip = Weapon.Clip1();
					local IsFiring = Player.IsFiringWeapon();
					
					if(AllowReloadingFire)
					{
						if(Player.GetButtonMask() & IN_ATTACK
							&& Clip > 0
							&& NetProps.GetPropInt(Weapon, "m_bInReload")
							&& Time() >= NetProps.GetPropFloat(Weapon, "m_flNextSecondaryAttack"))
						{
							NetProps.SetPropInt(Weapon, "m_bInReload", 0);
							NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", 0.0);
							NetProps.SetPropFloat(Player, "m_flNextAttack", 0.0);
							
							return false;
						}
					}
					
					if((Clip + IsFiring.tointeger()) >= MaxClip)
					{
						LastClip += ReloadCount;
						if(LastClip > MaxClip)
							LastClip = MaxClip;
						
						if(IsFiring)
						{
							Ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", AmmoType);
							NetProps.SetPropIntArray(Player, "m_iAmmo", Ammo + Clip - LastClip + 1, AmmoType);
							
							Weapon.SetClip1(LastClip - 1);
							
							Scope.ReloadMagazineCountModifier_Clip1 <- LastClip - 1;
						}
						else
						{
							if(ContinueReloading && LastClip < MaxClip)
							{
								Ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", AmmoType);
								NetProps.SetPropIntArray(Player, "m_iAmmo", Ammo + Clip - MaxClip + 1, AmmoType);
								
								Weapon.SetClip1(MaxClip - 1);
								
								Scope.ReloadMagazineCountModifier_Clip1 <- LastClip;
								
								if(Player.GetButtonMask() & IN_ATTACK2)
									NetProps.SetPropInt(Weapon, "m_releasedAltFireButton", 1);
								NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", 0.0);
								Weapon.Reload();
							}
							else
							{
								Ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", AmmoType);
								NetProps.SetPropIntArray(Player, "m_iAmmo", Ammo + Clip - LastClip, AmmoType);
								
								Weapon.SetClip1(LastClip);
								
								Scope.ReloadMagazineCountModifier_Clip1 <- LastClip;
							}
						}
						
						return false;
					}
					
					return true;
				}
				
				return false;
			}, null, TIMER_REPEAT);
		}
	}.bindenv(::ReloadMagazineCountModifier)
}

__CollectEventCallbacks(::ReloadMagazineCountModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);