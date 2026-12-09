/*
	Gun Back Attack Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::GunBackAttackMultiplier <-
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
		local Table = HelperLib.LoadTable("GunBackAttackMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array1 = 
			[
				"SI",
				"Tank",
				"Witch",
				"CI",
				"Survivor"
			]
			local Array2 = 
			[
				"	weapon_smg				= 1.0",
				"	weapon_smg_silenced		= 1.0",
				"	weapon_smg_mp5			= 1.0",
				"	weapon_shotgun_chrome	= 1.0",
				"	weapon_pumpshotgun		= 1.0",
				"	weapon_shotgun_spas		= 1.0",
				"	weapon_autoshotgun		= 1.0",
				"	weapon_rifle			= 1.0",
				"	weapon_rifle_ak47		= 1.0",
				"	weapon_rifle_desert		= 1.0",
				"	weapon_rifle_sg552		= 1.0",
				"	weapon_hunting_rifle	= 1.0",
				"	weapon_sniper_military	= 1.0",
				"	weapon_sniper_scout		= 1.0",
				"	weapon_sniper_awp		= 1.0",
				"	weapon_rifle_m60		= 1.0",
				"	weapon_pistol			= 1.0",
				"	weapon_pistol_magnum	= 1.0"
			]
			
			local FileText = "{";
			
			foreach(a, b in Array1)
			{
				FileText += "\n" + b + " =\n{";
				
				foreach(c, d in Array2)
				{
					FileText += "\n" + d;
				}
				
				FileText += "\n}"
			}
			
			FileText += "\n}\n";
			
			StringToFile("GunBackAttackMultiplier/Multiplier.tbl", FileText);
		}
		else
		{
			foreach(Type, weapons in Table)
			{
				if (Type in GunBackAttackMultiplier.Multiplier)
				{
					foreach(weapon, mul in weapons)
					{
						mul = mul.tofloat();
						GunBackAttackMultiplier.Multiplier[Type][weapon] <- mul;
					}
				}
			}
		}
		
		Table = clone(GunBackAttackMultiplier.Multiplier);
		foreach(Type, weapons in Table)
		{
			local w = clone(weapons);
			foreach(weapon, mul in w)
			{
				if (mul == 1.0 || mul < 0.0)
					delete GunBackAttackMultiplier.Multiplier[Type][weapon];
			}
		}
		
		if(!GunBackAttackMultiplier.Multiplier.SI.len())
		{
			delete EventLib.OnTakeDamage.Specials.GunBackAttackMultiplier;
		}
		
		if(!GunBackAttackMultiplier.Multiplier.Tank.len())
		{
			delete EventLib.OnTakeDamage.Tank.GunBackAttackMultiplier;
		}
		
		if(!GunBackAttackMultiplier.Multiplier.Witch.len())
		{
			delete EventLib.OnTakeDamage.Witch.GunBackAttackMultiplier;
		}
		
		if(!GunBackAttackMultiplier.Multiplier.CI.len())
		{
			delete EventLib.OnTakeDamage.Common.GunBackAttackMultiplier;
		}
		
		if(!GunBackAttackMultiplier.Multiplier.Survivor.len())
		{
			delete EventLib.OnTakeDamage.Survivor.GunBackAttackMultiplier;
		}
		
		delete LoadSettings;
	}
}

::GunBackAttackMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		GunBackAttackMultiplier.LoadSettings();
		
		GunBackAttackMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::GunBackAttackMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Specials.GunBackAttackMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (DamageType & (DMG_BURN|DMG_BLAST|DMG_HEADSHOT))
		return;
	if (!Weapon || !AttackerPlayer)
		return;
	if(HelperLib.DotProduct2D(AttackerPlayer.GetForwardVector(), Victim.GetForwardVector()) < 0.0)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.SI.rawin(WeaponClassname))
		damagetable.DamageDone *= this.SI[WeaponClassname];
}.bindenv(::GunBackAttackMultiplier.Multiplier)

::EventLib.OnTakeDamage.Tank.GunBackAttackMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (DamageType & (DMG_BURN|DMG_BLAST|DMG_HEADSHOT))
		return;
	if (!Weapon || !AttackerPlayer || Victim.IsIncapacitated())
		return;
	if(HelperLib.DotProduct2D(AttackerPlayer.GetForwardVector(), Victim.GetForwardVector()) < 0.0)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.Tank.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Tank[WeaponClassname];
}.bindenv(::GunBackAttackMultiplier.Multiplier)

::EventLib.OnTakeDamage.Witch.GunBackAttackMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (DamageType & (DMG_BURN|DMG_BLAST|DMG_HEADSHOT))
		return;
	if (!Weapon || !AttackerPlayer)
		return;
	if(HelperLib.DotProduct2D(AttackerPlayer.GetForwardVector(), Victim.GetForwardVector()) < 0.0)
		return;
		
	local WeaponClassname = Weapon.GetClassname();
	if(this.Witch.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Witch[WeaponClassname];
}.bindenv(::GunBackAttackMultiplier.Multiplier)

::EventLib.OnTakeDamage.Common.GunBackAttackMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (DamageType & (DMG_BURN|DMG_BLAST|DMG_HEADSHOT))
		return;
	if (!Weapon || !AttackerPlayer)
		return;
	if(HelperLib.DotProduct2D(AttackerPlayer.GetForwardVector(), Victim.GetForwardVector()) < 0.0)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.CI.rawin(WeaponClassname))
		damagetable.DamageDone *= this.CI[WeaponClassname];
}.bindenv(::GunBackAttackMultiplier.Multiplier)

::EventLib.OnTakeDamage.Survivor.GunBackAttackMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (DamageType & DMG_HEADSHOT)
		return;
	if (!Weapon || !AttackerPlayer || Victim.IsIncapacitated())
		return;
	if(HelperLib.DotProduct2D(AttackerPlayer.GetForwardVector(), Victim.GetForwardVector()) < 0.0)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.Survivor.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Survivor[WeaponClassname];
}.bindenv(::GunBackAttackMultiplier.Multiplier)