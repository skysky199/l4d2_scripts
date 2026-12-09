/*
	Infected Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

InfectedDamageMultiplier.Multiplier =
{
	Smoker = 1.0
	Boomer = 1.0
	Hunter = 1.0
	Spitter = 1.0
	Jockey = 1.0
	Charger = 1.0
	Witch = 1.0
	Tank = 1.0
	CI = 1.0
}

InfectedDamageMultiplier.LoadMultipliers <- function()
{
	local Table = HelperLib.LoadTable("InfectedDamageMultiplier/Multiplier");
	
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
			"Witch = 1.0"
			"Tank = 1.0"
			"CI = 1.0"
		]
		
		HelperLib.SaveTable("InfectedDamageMultiplier/Multiplier.tbl", {}, Array);
	}
	else 
	{
		foreach(Type, mul in Table)
		{
			if (Type in InfectedDamageMultiplier.Multiplier)
			{
				mul = mul.tofloat();
				if (mul > 0.0)
					InfectedDamageMultiplier.Multiplier[Type] = mul;
				else
					InfectedDamageMultiplier.Multiplier[Type] = 0.0;
			}
		}
	}
	
	if(Multiplier.Smoker != 1.0)
	{
		EventLib.OnGiveDamage.Smoker.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			
			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker
		}
	}
	
	if(Multiplier.Boomer != 1.0)
	{
		EventLib.OnGiveDamage.Boomer.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;

			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer;
		}
	}
	
	if(Multiplier.Hunter != 1.0)
	{
		EventLib.OnGiveDamage.Hunter.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
				
			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter;
		}
	}
	
	if(Multiplier.Spitter != 1.0)
	{
		EventLib.OnGiveDamage.Spitter.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
				
			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter;
		}
	}
	
	if(Multiplier.Jockey != 1.0)
	{
		EventLib.OnGiveDamage.Jockey.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			
			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey;
		}
	}
	
	if(Multiplier.Charger != 1.0)
	{
		EventLib.OnGiveDamage.Charger.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			
			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger;
		}
	}
	
	if(Multiplier.Witch != 1.0)
	{
		EventLib.OnGiveDamage.Witch.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (DamageType & DMG_BURN)
				return;
				
			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch;
		}
	}
	
	if(Multiplier.Tank != 1.0)
	{
		EventLib.OnGiveDamage.Tank.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			
			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank;
		}
	}
	
	if(Multiplier.CI != 1.0)
	{
		EventLib.OnGiveDamage.Common.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			
			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI;
		}
	}
	
	InfectedDamageMultiplier.Settings.DifficultyOnly = InfectedDamageMultiplier.Settings.DifficultyOnly.tointeger();
	
	if(InfectedDamageMultiplier.Settings.DifficultyOnly >= 0 && InfectedDamageMultiplier.Settings.DifficultyOnly != GetDifficulty())
	{
		local list =
		[
			"Smoker",
			"Boomer",
			"Hunter",
			"Spitter",
			"Jockey",
			"Charger",
			"Witch",
			"Tank",
			"Common"
		];	
		foreach(idx, name in list)
		{
			if("InfectedDamageMultiplier" in EventLib.OnGiveDamage[name])
			{
				InfectedDamageMultiplier.CloneFuncs[name] <- EventLib.OnGiveDamage[name].InfectedDamageMultiplier;
				delete EventLib.OnGiveDamage[name].InfectedDamageMultiplier;
			}
		}
	}
	
	delete LoadMultipliers;
}