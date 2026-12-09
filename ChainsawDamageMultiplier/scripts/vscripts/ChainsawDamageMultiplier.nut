/*
	Chainsaw Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::ChainsawDamageMultiplier <-
{
	Multiplier = 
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
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ChainsawDamageMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"Smoker = 1.0"
				"Boomer = 1.0"
				"Hunter = 1.0"
				"Spitter = 1.0"
				"Jockey = 1.0"
				"Charger = 1.0"
				"Tank = 1.0"
				"Witch = 1.0"
				"CI = 1.0"
				"Survivor = 1.0"
			]
			
			HelperLib.SaveTable("ChainsawDamageMultiplier/Multiplier", {}, Array);
		}
		else
		{
			foreach(Type, mul in Table)
			{
				if (Type in ChainsawDamageMultiplier.Multiplier)
				{
					mul = mul.tofloat();
					ChainsawDamageMultiplier.Multiplier[Type] <- mul;
				}
			}
		}
		
		Table = clone(ChainsawDamageMultiplier.Multiplier);
		foreach(Type, mul in Table)
		{
			if (mul == 1.0 || mul < 0.0)
				delete ChainsawDamageMultiplier.Multiplier[Type];
		}
		
		if (!("Smoker" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Smoker.ChainsawDamageMultiplier;
		if (!("Boomer" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Boomer.ChainsawDamageMultiplier;
		if (!("Hunter" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Hunter.ChainsawDamageMultiplier;
		if (!("Spitter" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Spitter.ChainsawDamageMultiplier;
		if (!("Jockey" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Jockey.ChainsawDamageMultiplier;
		if (!("Charger" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Charger.ChainsawDamageMultiplier;
		if (!("Tank" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Tank.ChainsawDamageMultiplier;
		if (!("Witch" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Witch.ChainsawDamageMultiplier;
		if (!("CI" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Common.ChainsawDamageMultiplier;
		if (!("Survivor" in ChainsawDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Survivor.ChainsawDamageMultiplier;
		
		delete LoadSettings;
	}
}

::ChainsawDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ChainsawDamageMultiplier.LoadSettings();
		
		ChainsawDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::ChainsawDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Smoker.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Smoker;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Boomer.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Boomer;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Hunter.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Hunter;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Spitter.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Spitter;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Jockey.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Jockey;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Charger.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Charger;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Tank.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Tank;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Witch.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Witch;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Common.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.CI;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Survivor.ChainsawDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_DISSOLVE))
		return;
	if (!AttackerPlayer)
		return;
	
	damagetable.DamageDone *= this.Survivor;
}.bindenv(::ChainsawDamageMultiplier.Multiplier)