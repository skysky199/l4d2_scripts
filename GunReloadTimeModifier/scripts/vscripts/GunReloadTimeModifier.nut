/*
	Gun Reload Time Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::GunReloadTimeModifier <-
{
	Settings = 
	{
		weapon_smg				= 2.235
		weapon_smg_silenced		= 2.235
		weapon_smg_mp5			= 3.05
		weapon_shotgun_chrome	= {Start = 0.475, Insert = 0.5,   End = 0.6}
		weapon_pumpshotgun		= {Start = 0.475, Insert = 0.5,   End = 0.6}
		weapon_shotgun_spas		= {Start = 0.475, Insert = 0.375, End = 0.7}
		weapon_autoshotgun		= {Start = 0.633, Insert = 0.38,  End = 0.675}
		weapon_rifle			= 2.2
		weapon_rifle_ak47		= 2.357
		weapon_rifle_desert		= 3.333
		weapon_rifle_sg552		= 3.4
		weapon_hunting_rifle	= 3.125
		weapon_sniper_military	= 3.333
		weapon_sniper_scout		= 2.9
		weapon_sniper_awp		= 3.67
		weapon_grenade_launcher	= 3.333
		weapon_rifle_m60		= 2.381
		weapon_pistol			= {Normal = 1.67,  Empty = 2.0, Dual = 2.33, DualEmpty = 2.5, 
								   Incap = 2.083, IncapEmpty = 2.5, IncapDual = 2.917, IncapDualEmpty = 3.125}
		weapon_pistol_magnum	= {Normal = 1.633, Empty = 2.0, Incap = 2.04, IncapEmpty = 2.5}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("GunReloadTimeModifier/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"weapon_smg				= 2.235"
				"weapon_smg_silenced		= 2.235"
				"weapon_smg_mp5			= 3.05"
				"weapon_shotgun_chrome	= {Start = 0.475, Insert = 0.5,   End = 0.6}"
				"weapon_pumpshotgun		= {Start = 0.475, Insert = 0.5,   End = 0.6}"
				"weapon_shotgun_spas		= {Start = 0.475, Insert = 0.375, End = 0.7}"
				"weapon_autoshotgun		= {Start = 0.633, Insert = 0.38,  End = 0.675}"
				"weapon_rifle			= 2.2"
				"weapon_rifle_ak47		= 2.357"
				"weapon_rifle_desert		= 3.333"
				"weapon_rifle_sg552		= 3.4"
				"weapon_hunting_rifle	= 3.125"
				"weapon_sniper_military	= 3.333"
				"weapon_sniper_scout		= 2.9"
				"weapon_sniper_awp		= 3.67"
				"weapon_grenade_launcher	= 3.333"
				"weapon_rifle_m60		= 2.381"
				"weapon_pistol			= {Normal = 1.67,  Empty = 2.0, Dual = 2.33, DualEmpty = 2.5,"
				"						   Incap = 2.083, IncapEmpty = 2.5, IncapDual = 2.917, IncapDualEmpty = 3.125}"
				"weapon_pistol_magnum	= {Normal = 1.633, Empty = 2.0, Incap = 2.04, IncapEmpty = 2.5}"
			]
			
			HelperLib.SaveTable("GunReloadTimeModifier/Settings", {}, Array);
		}
		else 
		{
			foreach(weapon, value in Table)
			{
				if(weapon in GunReloadTimeModifier.Settings)
				{
					if (typeof(value) == "table")
					{
						foreach(con, val in value)
						{
							GunReloadTimeModifier.Settings[weapon][con] <- val.tofloat();
						}
					}
					else
					{
						GunReloadTimeModifier.Settings[weapon] <- value.tofloat();
					}
				}
			}
		}
		
		Table = clone(GunReloadTimeModifier.Settings);
		foreach(weapon, value in Table)
		{
			if (typeof(value) == "table")
			{
				local v = clone(value);
				foreach(con, val in v)
				{
					if(val <= 0.0)
						delete GunReloadTimeModifier.Settings[weapon][con];
				}
				
				if(GunReloadTimeModifier.Settings[weapon].len() <= 0)
					delete GunReloadTimeModifier.Settings[weapon];
			}
			else
			{
				if(value <= 0.0)
					delete GunReloadTimeModifier.Settings[weapon];
			}
		}
		
		delete LoadSettings;
	}
}

::GunReloadTimeModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		GunReloadTimeModifier.LoadSettings();
		
		GunReloadTimeModifierEvents.OnGameEvent_round_start_post_nav = function (params) {};
	}
	
	OnGameEvent_weapon_reload = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local ActiveWeapon = Player.GetActiveWeapon();
		if(!ActiveWeapon)
			return;
		
		local WeaponName = ActiveWeapon.GetClassname();
		if (this.rawin(WeaponName))
		{
			if (NetProps.HasProp(ActiveWeapon, "m_reloadInsertDuration"))
			{
				local HasSet = false;
				local NewStart = 1.0;
				local NewInsert = 1.0;
				local NewEnd = 1.0;
				
				TimerLib.AddTimer(0.1, function(settings)
				{
					if(!Player.IsValid())
						return false;
					if(Player.GetActiveWeapon() != ActiveWeapon)
						return false;
						
					if (!HasSet)
					{
						local Start = NetProps.GetPropFloat(ActiveWeapon, "m_reloadStartDuration");
						if (!Start)
							return false;
						local Insert = NetProps.GetPropFloat(ActiveWeapon, "m_reloadInsertDuration");
						local End = NetProps.GetPropFloat(ActiveWeapon, "m_reloadEndDuration");
						
						if (settings[WeaponName].rawin("Start"))
							NewStart = Start / settings[WeaponName].Start;
						if (settings[WeaponName].rawin("Insert"))
							NewInsert = Insert / settings[WeaponName].Insert;
						if (settings[WeaponName].rawin("End"))
							NewEnd = End / settings[WeaponName].End;
						
						if (NewStart >= 0.99 && NewStart <= 1.01)
							NewStart = 1.0;
						if (NewInsert >= 0.99 && NewInsert <= 1.01)
							NewInsert = 1.0;
						if (NewEnd >= 0.99 && NewEnd <= 1.01)
							NewEnd = 1.0;
						
						if (NewStart == 1.0 && NewInsert == 1.0 && NewEnd == 1.0)
							return false;
						
						HasSet = true;
					}
					
					switch(ActiveWeapon.GetSequence())
					{
						case 3:
						{
							if (NewStart != 1.0)
								NetProps.SetPropFloat(ActiveWeapon, "m_flPlaybackRate", NewStart);
							break;
						}
						case 6:
						{
							if (NewInsert != 1.0)
								NetProps.SetPropFloat(ActiveWeapon, "m_flPlaybackRate", NewInsert);
							break;
						}
						case 8:
						{
							if (NewEnd != 1.0)
								NetProps.SetPropFloat(ActiveWeapon, "m_flPlaybackRate", NewEnd);
							NetProps.SetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack", Time());
							NetProps.SetPropFloat(Player, "m_flNextAttack", Time());
							break;
						}
						default:
						{
							NetProps.SetPropFloat(ActiveWeapon, "m_flPlaybackRate", 1.0);
							break;
						}
					}
					
					if (NewStart != 1.0)
						NetProps.SetPropFloat(ActiveWeapon, "m_reloadStartDuration", settings[WeaponName].Start);
					if (NewInsert != 1.0)
						NetProps.SetPropFloat(ActiveWeapon, "m_reloadInsertDuration", settings[WeaponName].Insert);
					if (NewEnd != 1.0)
						NetProps.SetPropFloat(ActiveWeapon, "m_reloadEndDuration", settings[WeaponName].End);
					
					if (!NetProps.GetPropInt(ActiveWeapon, "m_bInReload"))
					{
						NetProps.SetPropFloat(ActiveWeapon, "m_flPlaybackRate", 1.0);
						return false;
					}
					
					return true;
				}, this, TIMER_REPEAT);
			}
			else if(WeaponName == "weapon_pistol" || WeaponName == "weapon_pistol_magnum")
			{
				local GameTime = Time();
				local NextPrimary = NetProps.GetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack");
				local NewTime = NextPrimary;
				local NewRate = 1.0;
				
				if (NetProps.GetPropInt(ActiveWeapon, "m_isDualWielding") > 0)
				{
					if (Player.IsIncapacitated())
					{
						if (ActiveWeapon.Clip1())
						{
							if (this[WeaponName].rawin("IncapDual"))
							{
								NewTime = GameTime + this[WeaponName].IncapDual;
								NewRate = (NextPrimary - GameTime) / this[WeaponName].IncapDual;
							}
						}
						else
						{
							if (this[WeaponName].rawin("IncapDualEmpty"))
							{
								NewTime = GameTime + this[WeaponName].IncapDualEmpty;
								NewRate = (NextPrimary - GameTime) / this[WeaponName].IncapDualEmpty;
							}
						}
					}
					else
					{
						if (ActiveWeapon.Clip1())
						{
							if (this[WeaponName].rawin("Dual"))
							{
								NewTime = GameTime + this[WeaponName].Dual;
								NewRate = (NextPrimary - GameTime) / this[WeaponName].Dual;
							}
						}
						else
						{
							if (this[WeaponName].rawin("DualEmpty"))
							{
								NewTime = GameTime + this[WeaponName].DualEmpty;
								NewRate = (NextPrimary - GameTime) / this[WeaponName].DualEmpty;
							}
						}
					}
				}
				else
				{
					if (Player.IsIncapacitated())
					{
						if (ActiveWeapon.Clip1())
						{
							if (this[WeaponName].rawin("Incap"))
							{
								NewTime = GameTime + this[WeaponName].Incap;
								NewRate = (NextPrimary - GameTime) / this[WeaponName].Incap;
							}
						}
						else
						{
							if (this[WeaponName].rawin("IncapEmpty"))
							{
								NewTime = GameTime + this[WeaponName].IncapEmpty;
								NewRate = (NextPrimary - GameTime) / this[WeaponName].IncapEmpty;
							}
						}
					}
					else
					{
						if (ActiveWeapon.Clip1())
						{
							if (this[WeaponName].rawin("Normal"))
							{
								NewTime = GameTime + this[WeaponName].Normal;
								NewRate = (NextPrimary - GameTime) / this[WeaponName].Normal;
							}
						}
						else
						{
							if (this[WeaponName].rawin("Empty"))
							{
								NewTime = GameTime + this[WeaponName].Empty;
								NewRate = (NextPrimary - GameTime) / this[WeaponName].Empty;
							}
						}
					}
				}
				
				NetProps.SetPropFloat(ActiveWeapon, "m_flPlaybackRate", NewRate);
				NetProps.SetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack", NewTime);
				NetProps.SetPropFloat(Player, "m_flNextAttack", Time());
			}
			else
			{
				local GameTime = Time();
				local Duration = this[WeaponName];
				local NextPrimary = NetProps.GetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack");
				local NewTime = GameTime + Duration;
				local NewRate = (NextPrimary - GameTime) / Duration;
				
				NetProps.SetPropFloat(ActiveWeapon, "m_flPlaybackRate", NewRate);
				NetProps.SetPropFloat(ActiveWeapon, "m_flNextPrimaryAttack", NewTime);
				NetProps.SetPropFloat(Player, "m_flNextAttack", GameTime);
			}
		}
	}.bindenv(::GunReloadTimeModifier.Settings)
}

__CollectEventCallbacks(::GunReloadTimeModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);