/*
	Infected Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

InfectedDamageMultiplier.LoadMultipliers <- function()
{
	local Table = HelperLib.LoadTable("InfectedDamageMultiplier/Multiplier");
	
	if (Table == null)
	{
		local Array = 
		[
			"Smoker ="
			"{"
			"	Claw = 1.0"
			"	Tongue = 1.0"
			"}"
			"Boomer = 1.0"
			"Hunter ="
			"{"
			"	Claw = 1.0"
			"	Pounce = 1.0"
			"}"
			"Spitter ="
			"{"
			"	Claw = 1.0"
			"	Acid = 1.0"
			"}"
			"Jockey ="
			"{"
			"	Claw = 1.0"
			"	Ride = 1.0"
			"}"
			"Charger ="
			"{"
			"	Claw = 1.0"
			"	Impact = 1.0"
			"	Stumble = 1.0"
			"	Fly = 1.0"
			"	Pummel = 1.0"
			"}"
			"Witch = 1.0"
			"Tank ="
			"{"
			"	Claw = 1.0"
			"	Rock = 1.0"
			"	Prop = 1.0"
			"}"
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
				if (typeof (mul) == "table")
				{
					foreach (Type1, mul1 in mul)
					{
						mul1 = mul1.tofloat();
						if (mul1 > 0.0)
							InfectedDamageMultiplier.Multiplier[Type][Type1] = mul1;
						else
							InfectedDamageMultiplier.Multiplier[Type][Type1] = 0.0;
					}
				}
				else
				{
					mul = mul.tofloat();
					if (mul > 0.0)
						InfectedDamageMultiplier.Multiplier[Type] = mul;
					else
						InfectedDamageMultiplier.Multiplier[Type] = 0.0;
				}
			}
		}
	}
	
	if(Multiplier.Smoker.Claw != 1.0 || Multiplier.Smoker.Tongue != 1.0)
	{
		EventLib.OnGiveDamage.Smoker.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (!Victim)
				return;
			
			if (Attacker == NetProps.GetPropEntity(Victim, "m_tongueOwner"))
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Tongue;
			else
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw;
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
	
	if(Multiplier.Hunter.Claw != 1.0 || Multiplier.Hunter.Pounce != 1.0)
	{
		EventLib.OnGiveDamage.Hunter.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (!Victim)
				return;
			
			if (Attacker == NetProps.GetPropEntity(Victim, "m_pounceAttacker"))
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Pounce;
			else
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw;
		}
	}
	
	if(Multiplier.Spitter.Claw != 1.0 || Multiplier.Spitter.Acid != 1.0)
	{
		EventLib.OnGiveDamage.Spitter.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
				
			if (damagetable.DamageType & DMG_RADIATION)
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Acid;
			else
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw;
			
			/*
			Alternative:
			if (!Inflictor)
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw;
			else if (Inflictor.GetClassname()[0] == 'i')//insect_swarm
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Acid;
			else
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw;
			*/
		}
	}
	
	if(Multiplier.Jockey.Claw != 1.0 || Multiplier.Jockey.Ride != 1.0)
	{
		EventLib.OnGiveDamage.Jockey.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (!Victim)
				return;
			
			if (Attacker == NetProps.GetPropEntity(Victim, "m_jockeyAttacker"))
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Ride;
			else
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw;
		}
	}
	
	if(Multiplier.Charger.Claw != 1.0 || Multiplier.Charger.Impact != 1.0 || Multiplier.Charger.Stumble != 1.0 ||
	   Multiplier.Charger.Fly != 1.0 || Multiplier.Charger.Pummel != 1.0)
	{
		EventLib.OnGiveDamage.Charger.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (!Victim)
				return;
			
			if (Attacker == NetProps.GetPropEntity(Victim, "m_pummelAttacker"))
			{
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Pummel;
				return;
			}
			
			if (Attacker == NetProps.GetPropEntity(Victim, "m_carryAttacker"))
			{
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Impact;
				return;
			}
			
			if ("IsStaggering" in Victim)
			{
				if (Victim.IsStaggering())
				{
					damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Stumble;
					return;
				}
			}
			
			local Vic = NetProps.GetPropEntity(Attacker, "m_carryVictim");
			if (Vic)
			{
				if (Victim != Vic)
				{
					damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Fly;
					return;
				}
			}

			damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw;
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
	
	if(Multiplier.Tank.Claw != 1.0 || Multiplier.Tank.Rock != 1.0 || Multiplier.Tank.Prop != 1.0)
	{
		EventLib.OnGiveDamage.Tank.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (!Inflictor)
			{
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Prop;
				return;
			}
			
			local Name = Inflictor.GetClassname()[0];
			if (Name == 't')//tank_rock
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Rock;
			else if (Name == 'w')//weapon_tank_claw
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw;
			else
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Prop;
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