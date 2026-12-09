/*
	Upgraded Ammo Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::UpgradedAmmoDamageMultiplier <-
{
	Multiplier = 
	{
		Incendiary = 
		{
			Smoker = 1.0
			Boomer = 1.0
			Hunter = 1.0
			Spitter = 1.0
			Jockey = 1.0
			Charger = 1.0
			Tank = 1.0
			Witch = 1.0
			CI = 1.0
			Survivor = 1.0
		}
		Explosive = 
		{
			Smoker = 1.0
			Boomer = 1.0
			Hunter = 1.0
			Spitter = 1.0
			Jockey = 1.0
			Charger = 1.0
			Tank = 1.0
			Witch = 1.0
			CI = 1.0
			Survivor = 1.0
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("UpgradedAmmoDamageMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"Incendiary ="
				"{"
				"	Smoker = 1.0"
				"	Boomer = 1.0"
				"	Hunter = 1.0"
				"	Spitter = 1.0"
				"	Jockey = 1.0"
				"	Charger = 1.0"
				"	Tank = 1.0"
				"	Witch = 1.0"
				"	CI = 1.0"
				"	Survivor = 1.0"
				"}"
				"Explosive ="
				"{"
				"	Smoker = 1.0"
				"	Boomer = 1.0"
				"	Hunter = 1.0"
				"	Spitter = 1.0"
				"	Jockey = 1.0"
				"	Charger = 1.0"
				"	Tank = 1.0"
				"	Witch = 1.0"
				"	CI = 1.0"
				"	Survivor = 1.0"
				"}"
			]
			
			HelperLib.SaveTable("UpgradedAmmoDamageMultiplier/Multiplier", {}, Array);
		}
		else
		{
			foreach(upgrade, tbl in Table)
			{
				if(upgrade in UpgradedAmmoDamageMultiplier.Multiplier && typeof(tbl) == "table")
				{
					foreach(type, mul in tbl)
					{
						mul = mul.tofloat();
						UpgradedAmmoDamageMultiplier.Multiplier[upgrade][type] <- mul;
					}
				}
			}
		}
		
		Table = clone(UpgradedAmmoDamageMultiplier.Multiplier);
		foreach(upgrade, tbl in Table)
		{
			foreach(type, mul in tbl)
			{
				if(mul == 1.0 || mul < 0.0)
					delete UpgradedAmmoDamageMultiplier.Multiplier[upgrade][type];
			}
		}
		
		local multiplier = UpgradedAmmoDamageMultiplier.Multiplier.Incendiary;
		local OnTakeDamage = EventLib.OnTakeDamage;
		
		if(!("Smoker" in multiplier))
			delete OnTakeDamage.Smoker.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("Boomer" in multiplier))
			delete OnTakeDamage.Boomer.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("Hunter" in multiplier))
			delete OnTakeDamage.Hunter.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("Spitter" in multiplier))
			delete OnTakeDamage.Spitter.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("Jockey" in multiplier))
			delete OnTakeDamage.Jockey.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("Charger" in multiplier))
			delete OnTakeDamage.Charger.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("Tank" in multiplier))
			delete OnTakeDamage.Tank.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("Witch" in multiplier))
			delete OnTakeDamage.Witch.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("CI" in multiplier))
			delete OnTakeDamage.Common.UpgradedAmmoDamageMultiplier_Incendiary;
		if(!("Survivor" in multiplier))
			delete OnTakeDamage.Survivor.UpgradedAmmoDamageMultiplier_Incendiary;
		
		multiplier = UpgradedAmmoDamageMultiplier.Multiplier.Explosive;
		
		if(!("Smoker" in multiplier))
			delete OnTakeDamage.Smoker.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("Boomer" in multiplier))
			delete OnTakeDamage.Boomer.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("Hunter" in multiplier))
			delete OnTakeDamage.Hunter.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("Spitter" in multiplier))
			delete OnTakeDamage.Spitter.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("Jockey" in multiplier))
			delete OnTakeDamage.Jockey.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("Charger" in multiplier))
			delete OnTakeDamage.Charger.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("Tank" in multiplier))
			delete OnTakeDamage.Tank.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("Witch" in multiplier))
			delete OnTakeDamage.Witch.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("CI" in multiplier))
			delete OnTakeDamage.Common.UpgradedAmmoDamageMultiplier_Explosive;
		if(!("Survivor" in multiplier))
			delete OnTakeDamage.Survivor.UpgradedAmmoDamageMultiplier_Explosive;
		
		delete LoadSettings;
	}
}

::UpgradedAmmoDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		UpgradedAmmoDamageMultiplier.LoadSettings();
		
		UpgradedAmmoDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::UpgradedAmmoDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Smoker.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Smoker;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Boomer.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Boomer;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Hunter.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Hunter;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Spitter.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Spitter;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Jockey.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Jockey;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Charger.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Charger;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Tank.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Tank;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Witch.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Witch;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Common.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.CI;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Survivor.UpgradedAmmoDamageMultiplier_Incendiary <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			damagetable.DamageDone *= this.Survivor;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Incendiary)

::EventLib.OnTakeDamage.Smoker.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Smoker;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Boomer.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Boomer;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Hunter.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Hunter;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Spitter.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Spitter;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Jockey.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Jockey;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Charger.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Charger;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Tank.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Tank;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Witch.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Witch;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Common.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.CI;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)

::EventLib.OnTakeDamage.Survivor.UpgradedAmmoDamageMultiplier_Explosive <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BLAST)
		{
			damagetable.DamageDone *= this.Survivor;
		}
	}
}.bindenv(::UpgradedAmmoDamageMultiplier.Multiplier.Explosive)