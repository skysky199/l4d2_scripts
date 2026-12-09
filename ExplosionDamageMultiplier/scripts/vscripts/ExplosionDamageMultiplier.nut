/*
	Explosion Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::ExplosionDamageMultiplier <-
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
		local Table = HelperLib.LoadTable("ExplosionDamageMultiplier/Multiplier");
		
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
			
			HelperLib.SaveTable("ExplosionDamageMultiplier/Multiplier", {}, Array);
		}
		else
		{
			foreach(Type, mul in Table)
			{
				if (Type in ExplosionDamageMultiplier.Multiplier)
				{
					mul = mul.tofloat();
					ExplosionDamageMultiplier.Multiplier[Type] <- mul;
				}
			}
		}
		
		Table = clone(ExplosionDamageMultiplier.Multiplier);
		foreach(Type, mul in Table)
		{
			if (mul == 1.0 || mul < 0.0)
				delete ExplosionDamageMultiplier.Multiplier[Type];
		}
		
		if (!("Smoker" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Smoker.ExplosionDamageMultiplier;
		if (!("Boomer" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Boomer.ExplosionDamageMultiplier;
		if (!("Hunter" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Hunter.ExplosionDamageMultiplier;
		if (!("Spitter" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Spitter.ExplosionDamageMultiplier;
		if (!("Jockey" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Jockey.ExplosionDamageMultiplier;
		if (!("Charger" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Charger.ExplosionDamageMultiplier;
		if (!("Tank" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Tank.ExplosionDamageMultiplier;
		if (!("Witch" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Witch.ExplosionDamageMultiplier;
		if (!("CI" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Common.ExplosionDamageMultiplier;
		if (!("Survivor" in ExplosionDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Survivor.ExplosionDamageMultiplier;
		
		delete LoadSettings;
	}
}

::ExplosionDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ExplosionDamageMultiplier.LoadSettings();
		
		ExplosionDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::ExplosionDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Smoker.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Smoker;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Boomer.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Boomer;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Hunter.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Hunter;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Spitter.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Spitter;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Jockey.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Jockey;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Charger.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Charger;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Tank.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Tank;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Witch.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Witch;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Common.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.CI;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Survivor.ExplosionDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BLAST) || DamageType & DMG_BULLET)
		return;
	if (!Inflictor)
		return;
	if (Inflictor.GetClassname() != "pipe_bomb_projectile")
		return;
	
	damagetable.DamageDone *= this.Survivor;
}.bindenv(::ExplosionDamageMultiplier.Multiplier)