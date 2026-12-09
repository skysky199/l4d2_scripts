/*
	Gun Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::GunDamageMultiplier <-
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
			weapon_grenade_launcher	= 1.0
			prop_minigun			= 1.0
			prop_minigun_l4d1		= 1.0
			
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
			weapon_grenade_launcher	= 1.0
			prop_minigun			= 1.0
			prop_minigun_l4d1		= 1.0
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
			weapon_grenade_launcher	= 1.0
			prop_minigun			= 1.0
			prop_minigun_l4d1		= 1.0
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
			weapon_grenade_launcher	= 1.0
			prop_minigun			= 1.0
			prop_minigun_l4d1		= 1.0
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
			weapon_grenade_launcher	= 1.0
			prop_minigun			= 1.0
			prop_minigun_l4d1		= 1.0
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("GunDamageMultiplier/Multiplier");
		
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
				"	weapon_pistol_magnum	= 1.0",
				"	weapon_grenade_launcher	= 1.0",
				"	prop_minigun			= 1.0",
				"	prop_minigun_l4d1		= 1.0",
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
			
			StringToFile("GunDamageMultiplier/Multiplier.tbl", FileText);
		}
		else
		{
			foreach(Type, weapons in Table)
			{
				if (Type in GunDamageMultiplier.Multiplier)
				{
					foreach(weapon, mul in weapons)
					{
						mul = mul.tofloat();
						GunDamageMultiplier.Multiplier[Type][weapon] <- mul;
					}
				}
			}
		}
		
		Table = clone(GunDamageMultiplier.Multiplier);
		foreach(Type, weapons in Table)
		{
			local w = clone(weapons);
			foreach(weapon, mul in w)
			{
				if (mul == 1.0 || mul < 0.0)
					delete GunDamageMultiplier.Multiplier[Type][weapon];
			}
		}
		
		if(!GunDamageMultiplier.Multiplier.SI.len())
		{
			delete EventLib.OnTakeDamage.Specials.GunDamageMultiplier;
			delete EventLib.OnTakeDamage.Specials.GunDamageMultiplier_GL;
		}
		else
		{
			if (!("weapon_grenade_launcher" in GunDamageMultiplier.Multiplier.SI))
				delete EventLib.OnTakeDamage.Specials.GunDamageMultiplier_GL;
			if (!("prop_minigun" in GunDamageMultiplier.Multiplier.SI) && !("prop_minigun_l4d1" in GunDamageMultiplier.Multiplier.SI))
				delete EventLib.OnTakeDamage.Specials.GunDamageMultiplier_MG;
			
			Table = clone(GunDamageMultiplier.Multiplier.SI);
			Table.weapon_grenade_launcher <- 0;
			Table.prop_minigun <- 0;
			Table.prop_minigun_l4d1 <- 0;
			delete Table.weapon_grenade_launcher;
			delete Table.prop_minigun;
			delete Table.prop_minigun_l4d1;
			
			if(Table.len() == 0)
				delete EventLib.OnTakeDamage.Specials.GunDamageMultiplier;
		}
		
		if(!GunDamageMultiplier.Multiplier.Tank.len())
		{
			delete EventLib.OnTakeDamage.Tank.GunDamageMultiplier;
			delete EventLib.OnTakeDamage.Tank.GunDamageMultiplier_GL;
		}
		else
		{
			if (!("weapon_grenade_launcher" in GunDamageMultiplier.Multiplier.Tank))
				delete EventLib.OnTakeDamage.Tank.GunDamageMultiplier_GL;
			if (!("prop_minigun" in GunDamageMultiplier.Multiplier.Tank) && !("prop_minigun_l4d1" in GunDamageMultiplier.Multiplier.Tank))
				delete EventLib.OnTakeDamage.Tank.GunDamageMultiplier_MG;
			
			Table = clone(GunDamageMultiplier.Multiplier.Tank);
			Table.weapon_grenade_launcher <- 0;
			Table.prop_minigun <- 0;
			Table.prop_minigun_l4d1 <- 0;
			delete Table.weapon_grenade_launcher;
			delete Table.prop_minigun;
			delete Table.prop_minigun_l4d1;
			
			if(Table.len() == 0)
				delete EventLib.OnTakeDamage.Tank.GunDamageMultiplier;
		}
		
		if(!GunDamageMultiplier.Multiplier.Witch.len())
		{
			delete EventLib.OnTakeDamage.Witch.GunDamageMultiplier;
			delete EventLib.OnTakeDamage.Witch.GunDamageMultiplier_GL;
		}
		else
		{
			if (!("weapon_grenade_launcher" in GunDamageMultiplier.Multiplier.Witch))
				delete EventLib.OnTakeDamage.Witch.GunDamageMultiplier_GL;
			if (!("prop_minigun" in GunDamageMultiplier.Multiplier.Witch) && !("prop_minigun_l4d1" in GunDamageMultiplier.Multiplier.Witch))
				delete EventLib.OnTakeDamage.Witch.GunDamageMultiplier_MG;
			
			Table = clone(GunDamageMultiplier.Multiplier.Witch);
			Table.weapon_grenade_launcher <- 0;
			Table.prop_minigun <- 0;
			Table.prop_minigun_l4d1 <- 0;
			delete Table.weapon_grenade_launcher;
			delete Table.prop_minigun;
			delete Table.prop_minigun_l4d1;
			
			if(Table.len() == 0)
				delete EventLib.OnTakeDamage.Witch.GunDamageMultiplier;
		}
		
		if(!GunDamageMultiplier.Multiplier.CI.len())
		{
			delete EventLib.OnTakeDamage.Common.GunDamageMultiplier;
			delete EventLib.OnTakeDamage.Common.GunDamageMultiplier_GL;
		}
		else
		{
			if (!("weapon_grenade_launcher" in GunDamageMultiplier.Multiplier.CI))
				delete EventLib.OnTakeDamage.Common.GunDamageMultiplier_GL;
			if (!("prop_minigun" in GunDamageMultiplier.Multiplier.CI) && !("prop_minigun_l4d1" in GunDamageMultiplier.Multiplier.CI))
				delete EventLib.OnTakeDamage.Common.GunDamageMultiplier_MG;
			
			Table = clone(GunDamageMultiplier.Multiplier.CI);
			Table.weapon_grenade_launcher <- 0;
			Table.prop_minigun <- 0;
			Table.prop_minigun_l4d1 <- 0;
			delete Table.weapon_grenade_launcher;
			delete Table.prop_minigun;
			delete Table.prop_minigun_l4d1;
			
			if(Table.len() == 0)
				delete EventLib.OnTakeDamage.Common.GunDamageMultiplier;
		}
		
		if(!GunDamageMultiplier.Multiplier.Survivor.len())
		{
			delete EventLib.OnTakeDamage.Survivor.GunDamageMultiplier;
			delete EventLib.OnTakeDamage.Survivor.GunDamageMultiplier_GL;
		}
		else
		{
			if (!("weapon_grenade_launcher" in GunDamageMultiplier.Multiplier.Survivor))
				delete EventLib.OnTakeDamage.Survivor.GunDamageMultiplier_GL;
			if (!("prop_minigun" in GunDamageMultiplier.Multiplier.Survivor) && !("prop_minigun_l4d1" in GunDamageMultiplier.Multiplier.Survivor))
				delete EventLib.OnTakeDamage.Survivor.GunDamageMultiplier_MG;
			
			Table = clone(GunDamageMultiplier.Multiplier.Survivor);
			Table.weapon_grenade_launcher <- 0;
			Table.prop_minigun <- 0;
			Table.prop_minigun_l4d1 <- 0;
			delete Table.weapon_grenade_launcher;
			delete Table.prop_minigun;
			delete Table.prop_minigun_l4d1;
			
			if(Table.len() == 0)
				delete EventLib.OnTakeDamage.Survivor.GunDamageMultiplier;
		}
		
		delete LoadSettings;
	}
}

::GunDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		GunDamageMultiplier.LoadSettings();
		
		GunDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::GunDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Specials.GunDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.SI.rawin(WeaponClassname))
		damagetable.DamageDone *= this.SI[WeaponClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Tank.GunDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon || Victim.IsIncapacitated())
		return;
	local WeaponClassname = Weapon.GetClassname();
	if(this.Tank.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Tank[WeaponClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Witch.GunDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.Witch.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Witch[WeaponClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Common.GunDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.CI.rawin(WeaponClassname))
		damagetable.DamageDone *= this.CI[WeaponClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Survivor.GunDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon)
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.Survivor.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Survivor[WeaponClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Specials.GunDamageMultiplier_GL <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST || DamageType == DMG_AIRBOAT || DamageType == (DMG_AIRBOAT|DMG_HEADSHOT)))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(InflictorClassname == "grenade_launcher_projectile")
		damagetable.DamageDone *= this.SI.weapon_grenade_launcher;
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Tank.GunDamageMultiplier_GL <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST || DamageType == DMG_AIRBOAT || DamageType == (DMG_AIRBOAT|DMG_HEADSHOT)))
		return;
	if (!Inflictor || Victim.IsIncapacitated())
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(InflictorClassname == "grenade_launcher_projectile")
		damagetable.DamageDone *= this.Tank.weapon_grenade_launcher;
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Witch.GunDamageMultiplier_GL <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST || DamageType == DMG_AIRBOAT || DamageType == (DMG_AIRBOAT|DMG_HEADSHOT)))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(InflictorClassname == "grenade_launcher_projectile")
		damagetable.DamageDone *= this.Witch.weapon_grenade_launcher;
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Common.GunDamageMultiplier_GL <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST || DamageType == DMG_AIRBOAT || DamageType == (DMG_AIRBOAT|DMG_HEADSHOT)))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(InflictorClassname == "grenade_launcher_projectile")
		damagetable.DamageDone *= this.CI.weapon_grenade_launcher;
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Survivor.GunDamageMultiplier_GL <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST || DamageType == DMG_AIRBOAT || DamageType == (DMG_AIRBOAT|DMG_HEADSHOT)))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(InflictorClassname == "grenade_launcher_projectile")
		damagetable.DamageDone *= this.Survivor.weapon_grenade_launcher;
}.bindenv(::GunDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Specials.GunDamageMultiplier_MG <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(this.SI.rawin(InflictorClassname))
		damagetable.DamageDone *= this.SI[InflictorClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Tank.GunDamageMultiplier_MG <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(this.Tank.rawin(InflictorClassname))
		damagetable.DamageDone *= this.Tank[InflictorClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Witch.GunDamageMultiplier_MG <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(this.Witch.rawin(InflictorClassname))
		damagetable.DamageDone *= this.Witch[InflictorClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Common.GunDamageMultiplier_MG <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(this.CI.rawin(InflictorClassname))
		damagetable.DamageDone *= this.CI[InflictorClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Survivor.GunDamageMultiplier_MG <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Inflictor)
		return;
	
	local InflictorClassname = Inflictor.GetClassname();
	if(this.Survivor.rawin(InflictorClassname))
		damagetable.DamageDone *= this.Survivor[InflictorClassname];
}.bindenv(::GunDamageMultiplier.Multiplier)