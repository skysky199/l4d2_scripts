/*
	Bullet Hitgroup Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

/*
	for jockey, spitter, and charger:
	0 = chest and stomach
	1 = head
	2 = left arm
	3 = right arm
	4 = right leg
	5 = left leg
	
	for others:
	1 = head
	2 = chest
	3 = stomach
	4 = left arm
	5 = right arm
	6 = left leg
	7 = right leg
*/

::BulletHitgroupDamageMultiplier <-
{
	Multiplier = 
	{
		Smoker = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		Boomer = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		Hunter = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		Spitter = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		Jockey = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		Charger = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		Tank = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		Witch =
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		CI = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
		Survivor = 
		{
			["0"] = 1.0,
			["1"] = 1.0,
			["2"] = 1.0,
			["3"] = 1.0,
			["4"] = 1.0,
			["5"] = 1.0,
			["6"] = 1.0,
			["7"] = 1.0,
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("BulletHitgroupDamageMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"Smoker ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"Boomer ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"Hunter ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"Spitter ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"Jockey ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"Charger ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"Tank ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"Witch ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"CI ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
				"Survivor ="
				"{"
				"	[\"0\"] = 1.0,"
				"	[\"1\"] = 1.0,"
				"	[\"2\"] = 1.0,"
				"	[\"3\"] = 1.0,"
				"	[\"4\"] = 1.0,"
				"	[\"5\"] = 1.0,"
				"	[\"6\"] = 1.0,"
				"	[\"7\"] = 1.0,"
				"}"
			]
			
			HelperLib.SaveTable("BulletHitgroupDamageMultiplier/Multiplier", {}, Array);
		}
		else
		{
			foreach(Type, tbl in Table)
			{
				if (Type in BulletHitgroupDamageMultiplier.Multiplier)
				{
					if(typeof(tbl) == "table")
					{
						foreach(hg, mul in tbl)
						{
							BulletHitgroupDamageMultiplier.Multiplier[Type][hg.tointeger()] <- mul.tofloat();
						}
					}
					
				}
			}
		}
		
		Table = clone(BulletHitgroupDamageMultiplier.Multiplier);
		foreach(Type, tbl in Table)
		{
			local t = clone(tbl);
			foreach(hg, mul in t)
			{
				if(typeof(hg) != "integer" || mul == 1.0 || mul < 0.0)
				{
					delete BulletHitgroupDamageMultiplier.Multiplier[Type][hg];
				}
			}
			
			if(BulletHitgroupDamageMultiplier.Multiplier[Type].len() <= 0)
				delete BulletHitgroupDamageMultiplier.Multiplier[Type];
		}
		
		if (!("Smoker" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Smoker.BulletHitgroupDamageMultiplier;
		if (!("Boomer" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Boomer.BulletHitgroupDamageMultiplier;
		if (!("Hunter" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Hunter.BulletHitgroupDamageMultiplier;
		if (!("Spitter" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Spitter.BulletHitgroupDamageMultiplier;
		if (!("Jockey" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Jockey.BulletHitgroupDamageMultiplier;
		if (!("Charger" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Charger.BulletHitgroupDamageMultiplier;
		if (!("Tank" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Tank.BulletHitgroupDamageMultiplier;
		if (!("Witch" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Witch.BulletHitgroupDamageMultiplier;
		if (!("CI" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Common.BulletHitgroupDamageMultiplier;
		if (!("Survivor" in BulletHitgroupDamageMultiplier.Multiplier))
			delete EventLib.OnTakeDamage.Survivor.BulletHitgroupDamageMultiplier;
		
		delete LoadSettings;
	}
}

::BulletHitgroupDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		BulletHitgroupDamageMultiplier.LoadSettings();
		
		BulletHitgroupDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::BulletHitgroupDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Smoker.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Smoker.rawin(HitGroup))
		damagetable.DamageDone *= this.Smoker[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Boomer.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Boomer.rawin(HitGroup))
		damagetable.DamageDone *= this.Boomer[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Hunter.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Hunter.rawin(HitGroup))
		damagetable.DamageDone *= this.Hunter[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Spitter.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Spitter.rawin(HitGroup))
		damagetable.DamageDone *= this.Spitter[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Jockey.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Jockey.rawin(HitGroup))
		damagetable.DamageDone *= this.Jockey[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Charger.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Charger.rawin(HitGroup))
		damagetable.DamageDone *= this.Charger[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Tank.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer || Victim.IsIncapacitated())
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Tank.rawin(HitGroup))
		damagetable.DamageDone *= this.Tank[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Witch.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Witch.rawin(HitGroup))
		damagetable.DamageDone *= this.Witch[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Common.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.CI.rawin(HitGroup))
		damagetable.DamageDone *= this.CI[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)

::EventLib.OnTakeDamage.Survivor.BulletHitgroupDamageMultiplier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!(DamageType & DMG_BULLET) || DamageType & DMG_BLAST)
		return;
	if (!AttackerPlayer)
		return;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	
	if(this.Survivor.rawin(HitGroup))
		damagetable.DamageDone *= this.Survivor[HitGroup];
}.bindenv(::BulletHitgroupDamageMultiplier.Multiplier)