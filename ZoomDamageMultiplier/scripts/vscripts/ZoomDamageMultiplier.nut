/*
	Zoom Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::ZoomDamageMultiplier <-
{
	Multiplier = 
	{
		SI = 
		{
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
			
		}
		Tank = 
		{
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
		}
		Witch =
		{
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
		}
		CI = 
		{
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
		}
		Survivor =
		{
			weapon_rifle_sg552		= 1.0
			weapon_hunting_rifle	= 1.0
			weapon_sniper_military	= 1.0
			weapon_sniper_scout		= 1.0
			weapon_sniper_awp		= 1.0
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ZoomDamageMultiplier/Multiplier");
		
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
				"	weapon_rifle_sg552		= 1.0",
				"	weapon_hunting_rifle	= 1.0",
				"	weapon_sniper_military	= 1.0",
				"	weapon_sniper_scout		= 1.0",
				"	weapon_sniper_awp		= 1.0",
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
			
			StringToFile("ZoomDamageMultiplier/Multiplier.tbl", FileText);
		}
		else
		{
			foreach(Type, weapons in Table)
			{
				if (Type in ZoomDamageMultiplier.Multiplier)
				{
					foreach(weapon, mul in weapons)
					{
						mul = mul.tofloat();
						ZoomDamageMultiplier.Multiplier[Type][weapon] <- mul;
					}
				}
			}
		}
		
		Table = clone(ZoomDamageMultiplier.Multiplier);
		foreach(Type, weapons in Table)
		{
			local w = clone(weapons);
			foreach(weapon, mul in w)
			{
				if (mul == 1.0 || mul < 0.0)
					delete ZoomDamageMultiplier.Multiplier[Type][weapon];
			}
		}
		
		if(!ZoomDamageMultiplier.Multiplier.SI.len())
		{
			delete EventLib.OnTakeDamage.Specials.ZoomDamageMultiplier;
		}
		
		if(!ZoomDamageMultiplier.Multiplier.Tank.len())
		{
			delete EventLib.OnTakeDamage.Tank.ZoomDamageMultiplier;
		}
		
		if(!ZoomDamageMultiplier.Multiplier.Witch.len())
		{
			delete EventLib.OnTakeDamage.Witch.ZoomDamageMultiplier;
		}
		
		if(!ZoomDamageMultiplier.Multiplier.CI.len())
		{
			delete EventLib.OnTakeDamage.Common.ZoomDamageMultiplier;
		}
		
		if(!ZoomDamageMultiplier.Multiplier.Survivor.len())
		{
			delete EventLib.OnTakeDamage.Survivor.ZoomDamageMultiplier;
		}
		
		delete LoadSettings;
	}
}

::ZoomDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ZoomDamageMultiplier.LoadSettings();
		
		ZoomDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::ZoomDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Specials.ZoomDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon)
		return;
	if (!AttackerPlayer)
		return;
	if (!NetProps.GetPropEntity(AttackerPlayer, "m_hZoomOwner"))
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.SI.rawin(WeaponClassname))
		damagetable.DamageDone *= this.SI[WeaponClassname];
}.bindenv(::ZoomDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Tank.ZoomDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon || Victim.IsIncapacitated())
		return;
	if (!AttackerPlayer)
		return;
	if (!NetProps.GetPropEntity(AttackerPlayer, "m_hZoomOwner"))
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.Tank.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Tank[WeaponClassname];
}.bindenv(::ZoomDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Witch.ZoomDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon)
		return;
	if (!AttackerPlayer)
		return;
	if (!NetProps.GetPropEntity(AttackerPlayer, "m_hZoomOwner"))
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.Witch.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Witch[WeaponClassname];
}.bindenv(::ZoomDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Common.ZoomDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon)
		return;
	if (!AttackerPlayer)
		return;
	if (!NetProps.GetPropEntity(AttackerPlayer, "m_hZoomOwner"))
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.CI.rawin(WeaponClassname))
		damagetable.DamageDone *= this.CI[WeaponClassname];
}.bindenv(::ZoomDamageMultiplier.Multiplier)
::EventLib.OnTakeDamage.Survivor.ZoomDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET))
		return;
	if (!Weapon)
		return;
	if (!AttackerPlayer)
		return;
	if (!NetProps.GetPropEntity(AttackerPlayer, "m_hZoomOwner"))
		return;
	
	local WeaponClassname = Weapon.GetClassname();
	if(this.Survivor.rawin(WeaponClassname))
		damagetable.DamageDone *= this.Survivor[WeaponClassname];
}.bindenv(::ZoomDamageMultiplier.Multiplier)