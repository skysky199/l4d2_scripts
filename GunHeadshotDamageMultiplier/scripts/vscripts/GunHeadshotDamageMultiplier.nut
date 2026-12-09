/*
	Gun Headshot Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::GunHeadshotDamageMultiplier <-
{
	Multiplier = 
	{
		SI = 
		{
			weapon_smg				= 1.0
			weapon_smg_silenced		= 1.0
			weapon_smg_mp5			= 1.0
			weapon_shotgun_chrome	= 1.0
			weapon_pumpshotgun		= 1.0
			weapon_shotgun_spas		= 1.0
			weapon_autoshotgun		= 1.0
			weapon_rifle			= 1.0
			weapon_rifle_ak47		= 1.0
			weapon_rifle_desert		= 1.0
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
			weapon_rifle_m60		= 1.0
			weapon_pistol			= 1.0
			weapon_pistol_magnum	= 1.0
		}
		Tank = 
		{
			weapon_smg				= 1.0
			weapon_smg_silenced		= 1.0
			weapon_smg_mp5			= 1.0
			weapon_shotgun_chrome	= 1.0
			weapon_pumpshotgun		= 1.0
			weapon_shotgun_spas		= 1.0
			weapon_autoshotgun		= 1.0
			weapon_rifle			= 1.0
			weapon_rifle_ak47		= 1.0
			weapon_rifle_desert		= 1.0
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
			weapon_rifle_m60		= 1.0
			weapon_pistol			= 1.0
			weapon_pistol_magnum	= 1.0
		}
		Witch =
		{
			weapon_smg				= 1.0
			weapon_smg_silenced		= 1.0
			weapon_smg_mp5			= 1.0
			weapon_shotgun_chrome	= 1.0
			weapon_pumpshotgun		= 1.0
			weapon_shotgun_spas		= 1.0
			weapon_autoshotgun		= 1.0
			weapon_rifle			= 1.0
			weapon_rifle_ak47		= 1.0
			weapon_rifle_desert		= 1.0
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
			weapon_rifle_m60		= 1.0
			weapon_pistol			= 1.0
			weapon_pistol_magnum	= 1.0
		}
		CI = 
		{
			weapon_smg				= 1.0
			weapon_smg_silenced		= 1.0
			weapon_smg_mp5			= 1.0
			weapon_shotgun_chrome	= 1.0
			weapon_pumpshotgun		= 1.0
			weapon_shotgun_spas		= 1.0
			weapon_autoshotgun		= 1.0
			weapon_rifle			= 1.0
			weapon_rifle_ak47		= 1.0
			weapon_rifle_desert		= 1.0
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
			weapon_rifle_m60		= 1.0
			weapon_pistol			= 1.0
			weapon_pistol_magnum	= 1.0
		}
		Survivor =
		{
			weapon_smg				= 1.0
			weapon_smg_silenced		= 1.0
			weapon_smg_mp5			= 1.0
			weapon_shotgun_chrome	= 1.0
			weapon_pumpshotgun		= 1.0
			weapon_shotgun_spas		= 1.0
			weapon_autoshotgun		= 1.0
			weapon_rifle			= 1.0
			weapon_rifle_ak47		= 1.0
			weapon_rifle_desert		= 1.0
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
			weapon_rifle_m60		= 1.0
			weapon_pistol			= 1.0
			weapon_pistol_magnum	= 1.0
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("GunHeadshotDamageMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"SI ="
				"{"
				"	weapon_smg				= 1.0"
				"	weapon_smg_silenced		= 1.0"
				"	weapon_smg_mp5			= 1.0"
				"	weapon_shotgun_chrome	= 1.0"
				"	weapon_pumpshotgun		= 1.0"
				"	weapon_shotgun_spas		= 1.0"
				"	weapon_autoshotgun		= 1.0"
				"	weapon_rifle			= 1.0"
				"	weapon_rifle_ak47		= 1.0"
				"	weapon_rifle_desert		= 1.0"
				"	weapon_rifle_sg552		= 1.0"
				"	weapon_hunting_rifle	= 1.0"
				"	weapon_sniper_military	= 1.0"
				"	weapon_sniper_scout		= 1.0"
				"	weapon_sniper_awp		= 1.0"
				"	weapon_rifle_m60		= 1.0"
				"	weapon_pistol			= 1.0"
				"	weapon_pistol_magnum	= 1.0"
				"}"
				"Tank ="
				"{"
				"	weapon_smg				= 1.0"
				"	weapon_smg_silenced		= 1.0"
				"	weapon_smg_mp5			= 1.0"
				"	weapon_shotgun_chrome	= 1.0"
				"	weapon_pumpshotgun		= 1.0"
				"	weapon_shotgun_spas		= 1.0"
				"	weapon_autoshotgun		= 1.0"
				"	weapon_rifle			= 1.0"
				"	weapon_rifle_ak47		= 1.0"
				"	weapon_rifle_desert		= 1.0"
				"	weapon_rifle_sg552		= 1.0"
				"	weapon_hunting_rifle	= 1.0"
				"	weapon_sniper_military	= 1.0"
				"	weapon_sniper_scout		= 1.0"
				"	weapon_sniper_awp		= 1.0"
				"	weapon_rifle_m60		= 1.0"
				"	weapon_pistol			= 1.0"
				"	weapon_pistol_magnum	= 1.0"
				"}"
				"Witch ="
				"{"
				"	weapon_smg				= 1.0"
				"	weapon_smg_silenced		= 1.0"
				"	weapon_smg_mp5			= 1.0"
				"	weapon_shotgun_chrome	= 1.0"
				"	weapon_pumpshotgun		= 1.0"
				"	weapon_shotgun_spas		= 1.0"
				"	weapon_autoshotgun		= 1.0"
				"	weapon_rifle			= 1.0"
				"	weapon_rifle_ak47		= 1.0"
				"	weapon_rifle_desert		= 1.0"
				"	weapon_rifle_sg552		= 1.0"
				"	weapon_hunting_rifle	= 1.0"
				"	weapon_sniper_military	= 1.0"
				"	weapon_sniper_scout		= 1.0"
				"	weapon_sniper_awp		= 1.0"
				"	weapon_rifle_m60		= 1.0"
				"	weapon_pistol			= 1.0"
				"	weapon_pistol_magnum	= 1.0"
				"}"
				"CI ="
				"{"
				"	weapon_smg				= 1.0"
				"	weapon_smg_silenced		= 1.0"
				"	weapon_smg_mp5			= 1.0"
				"	weapon_shotgun_chrome	= 1.0"
				"	weapon_pumpshotgun		= 1.0"
				"	weapon_shotgun_spas		= 1.0"
				"	weapon_autoshotgun		= 1.0"
				"	weapon_rifle			= 1.0"
				"	weapon_rifle_ak47		= 1.0"
				"	weapon_rifle_desert		= 1.0"
				"	weapon_rifle_sg552		= 1.0"
				"	weapon_hunting_rifle	= 1.0"
				"	weapon_sniper_military	= 1.0"
				"	weapon_sniper_scout		= 1.0"
				"	weapon_sniper_awp		= 1.0"
				"	weapon_rifle_m60		= 1.0"
				"	weapon_pistol			= 1.0"
				"	weapon_pistol_magnum	= 1.0"
				"}"
				"Survivor ="
				"{"
				"	weapon_smg				= 1.0"
				"	weapon_smg_silenced		= 1.0"
				"	weapon_smg_mp5			= 1.0"
				"	weapon_shotgun_chrome	= 1.0"
				"	weapon_pumpshotgun		= 1.0"
				"	weapon_shotgun_spas		= 1.0"
				"	weapon_autoshotgun		= 1.0"
				"	weapon_rifle			= 1.0"
				"	weapon_rifle_ak47		= 1.0"
				"	weapon_rifle_desert		= 1.0"
				"	weapon_rifle_sg552		= 1.0"
				"	weapon_hunting_rifle	= 1.0"
				"	weapon_sniper_military	= 1.0"
				"	weapon_sniper_scout		= 1.0"
				"	weapon_sniper_awp		= 1.0"
				"	weapon_rifle_m60		= 1.0"
				"	weapon_pistol			= 1.0"
				"	weapon_pistol_magnum	= 1.0"
				"}"
			]
			
			HelperLib.SaveTable("GunHeadshotDamageMultiplier/Multiplier", GunHeadshotDamageMultiplier.Multiplier, Array);
		}
		else
		{
			foreach(Type, weapons in Table)
			{
				if (Type in GunHeadshotDamageMultiplier.Multiplier)
				{
					foreach(weapon, mul in weapons)
					{
						mul = mul.tofloat();
						GunHeadshotDamageMultiplier.Multiplier[Type][weapon] <- mul;
					}
				}
			}
		}
		
		Table = clone(GunHeadshotDamageMultiplier.Multiplier);
		foreach(Type, weapons in Table)
		{
			local w = clone(weapons);
			foreach(weapon, mul in w)
			{
				if (mul == 1.0 || mul < 0.0)
					delete GunHeadshotDamageMultiplier.Multiplier[Type][weapon];
			}
		}
		
		if(!GunHeadshotDamageMultiplier.Multiplier.SI.len())
		{
			delete EventLib.OnTakeDamage.Specials.GunHeadshotDamageMultiplier;
			delete EventLib.OnTakeDamage.Specials.GunHeadshotDamageMultiplier_Shotgun;
		}
		else
		{
			if(!("weapon_shotgun_chrome" in GunHeadshotDamageMultiplier.Multiplier.SI) && !("weapon_pumpshotgun" in GunHeadshotDamageMultiplier.Multiplier.SI)
			&& !("weapon_shotgun_spas" in GunHeadshotDamageMultiplier.Multiplier.SI) && !("weapon_autoshotgun" in GunHeadshotDamageMultiplier.Multiplier.SI))
			{
				delete EventLib.OnTakeDamage.Specials.GunHeadshotDamageMultiplier_Shotgun;
			}
			if(GunHeadshotDamageMultiplier.Multiplier.SI.len() <= 4
			&& ("weapon_shotgun_chrome" in GunHeadshotDamageMultiplier.Multiplier.SI) && ("weapon_pumpshotgun" in GunHeadshotDamageMultiplier.Multiplier.SI)
			&& ("weapon_shotgun_spas" in GunHeadshotDamageMultiplier.Multiplier.SI) && ("weapon_autoshotgun" in GunHeadshotDamageMultiplier.Multiplier.SI))
			{
				delete EventLib.OnTakeDamage.Specials.GunHeadshotDamageMultiplier;
			}
		}
		
		if(!GunHeadshotDamageMultiplier.Multiplier.Tank.len())
		{
			delete EventLib.OnTakeDamage.Tank.GunHeadshotDamageMultiplier;
			delete EventLib.OnTakeDamage.Tank.GunHeadshotDamageMultiplier_Shotgun;
		}
		else
		{
			if(!("weapon_shotgun_chrome" in GunHeadshotDamageMultiplier.Multiplier.Tank) && !("weapon_pumpshotgun" in GunHeadshotDamageMultiplier.Multiplier.Tank)
			&& !("weapon_shotgun_spas" in GunHeadshotDamageMultiplier.Multiplier.Tank) && !("weapon_autoshotgun" in GunHeadshotDamageMultiplier.Multiplier.Tank))
			{
				delete EventLib.OnTakeDamage.Tank.GunHeadshotDamageMultiplier_Shotgun;
			}
			if(GunHeadshotDamageMultiplier.Multiplier.Tank.len() <= 4
			&& ("weapon_shotgun_chrome" in GunHeadshotDamageMultiplier.Multiplier.Tank) && ("weapon_pumpshotgun" in GunHeadshotDamageMultiplier.Multiplier.Tank)
			&& ("weapon_shotgun_spas" in GunHeadshotDamageMultiplier.Multiplier.Tank) && ("weapon_autoshotgun" in GunHeadshotDamageMultiplier.Multiplier.Tank))
			{
				delete EventLib.OnTakeDamage.Tank.GunHeadshotDamageMultiplier;
			}
		}
		
		if(!GunHeadshotDamageMultiplier.Multiplier.Witch.len())
		{
			delete EventLib.OnTakeDamage.Witch.GunHeadshotDamageMultiplier;
		}
		
		if(!GunHeadshotDamageMultiplier.Multiplier.CI.len())
		{
			delete EventLib.OnTakeDamage.Common.GunHeadshotDamageMultiplier;
		}
		
		if(!GunHeadshotDamageMultiplier.Multiplier.Survivor.len())
		{
			delete EventLib.OnTakeDamage.Survivor.GunHeadshotDamageMultiplier;
			delete EventLib.OnTakeDamage.Survivor.GunHeadshotDamageMultiplier_Shotgun;
		}
		else
		{
			if(!("weapon_shotgun_chrome" in GunHeadshotDamageMultiplier.Multiplier.Survivor) && !("weapon_pumpshotgun" in GunHeadshotDamageMultiplier.Multiplier.Survivor)
			&& !("weapon_shotgun_spas" in GunHeadshotDamageMultiplier.Multiplier.Survivor) && !("weapon_autoshotgun" in GunHeadshotDamageMultiplier.Multiplier.Survivor))
			{
				delete EventLib.OnTakeDamage.Survivor.GunHeadshotDamageMultiplier_Shotgun;
			}
			if(GunHeadshotDamageMultiplier.Multiplier.Survivor.len() <= 4
			&& ("weapon_shotgun_chrome" in GunHeadshotDamageMultiplier.Multiplier.Survivor) && ("weapon_pumpshotgun" in GunHeadshotDamageMultiplier.Multiplier.Survivor)
			&& ("weapon_shotgun_spas" in GunHeadshotDamageMultiplier.Multiplier.Survivor) && ("weapon_autoshotgun" in GunHeadshotDamageMultiplier.Multiplier.Survivor))
			{
				delete EventLib.OnTakeDamage.Survivor.GunHeadshotDamageMultiplier;
			}
		}
		
		delete LoadSettings;
	}
}

::GunHeadshotDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		GunHeadshotDamageMultiplier.LoadSettings();
		
		GunHeadshotDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::GunHeadshotDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Specials.GunHeadshotDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!((DamageType & DMG_HEADSHOT) && (DamageType & DMG_BULLET)))
		return;
	if (!Weapon)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	
	if(this.SI.rawin(WeaponClassname))
		damagetable.DamageDone *= this.SI[WeaponClassname];
}.bindenv(::GunHeadshotDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Tank.GunHeadshotDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!((DamageType & DMG_HEADSHOT) && (DamageType & DMG_BULLET)))
		return;
	if (!Weapon || Victim.IsIncapacitated())
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	
	if(this.Tank.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Tank[WeaponClassname];
}.bindenv(::GunHeadshotDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Witch.GunHeadshotDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!((DamageType & DMG_HEADSHOT) && (DamageType & DMG_BULLET)))
		return;
	if (!Weapon)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	
	if(this.Witch.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Witch[WeaponClassname];
}.bindenv(::GunHeadshotDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Common.GunHeadshotDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!((DamageType & DMG_HEADSHOT) && (DamageType & DMG_BULLET)))
		return;
	if (!Weapon)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	
	if(this.CI.rawin(WeaponClassname))
		damagetable.DamageDone *= this.CI[WeaponClassname];
}.bindenv(::GunHeadshotDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Survivor.GunHeadshotDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!((DamageType & DMG_HEADSHOT) && (DamageType & DMG_BULLET)))
		return;
	if (!Weapon)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	
	if(this.Survivor.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Survivor[WeaponClassname];
}.bindenv(::GunHeadshotDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Specials.GunHeadshotDamageMultiplier_Shotgun <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BUCKSHOT)
	{
		if (DamageType & DMG_BLAST)
			return;
		if (NetProps.GetPropInt(Victim, "m_LastHitGroup") != 1)
			return;
		if (!Weapon)
			return;
		
		local WeaponClassname = Weapon.GetClassname();
		
		if(this.SI.rawin(WeaponClassname))
			damagetable.DamageDone *= this.SI[WeaponClassname];
	}
}.bindenv(::GunHeadshotDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Tank.GunHeadshotDamageMultiplier_Shotgun <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BUCKSHOT)
	{
		if (DamageType & DMG_BLAST)
			return;
		if (NetProps.GetPropInt(Victim, "m_LastHitGroup") != 1)
			return;
		if (!Weapon)
			return;
		
		local WeaponClassname = Weapon.GetClassname();
		
		if(this.Tank.rawin(WeaponClassname))
			damagetable.DamageDone *= this.Tank[WeaponClassname];
	}
}.bindenv(::GunHeadshotDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Survivor.GunHeadshotDamageMultiplier_Shotgun <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BUCKSHOT)
	{
		if (DamageType & DMG_BLAST)
			return;
		if (NetProps.GetPropInt(Victim, "m_LastHitGroup") != 1)
			return;
		if (!Weapon)
			return;
		
		local WeaponClassname = Weapon.GetClassname();
		
		if(this.Survivor.rawin(WeaponClassname))
			damagetable.DamageDone *= this.Survivor[WeaponClassname];
	}
}.bindenv(::GunHeadshotDamageMultiplier.Multiplier)