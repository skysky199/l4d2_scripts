/*
	Infected Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

InfectedDamageMultiplier.Multiplier =
{
	Smoker = {Claw = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}, Tongue = 1.0}
	Boomer = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}
	Hunter = {Claw = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}, Pounce = 1.0}
	Spitter = {Claw = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}, Acid = 1.0}
	Jockey = {Claw = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}, Ride = 1.0}
	Charger = {Claw = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}, Impact = 1.0, Stumble = 1.0, Fly = 1.0, Pummel = 1.0}
	Witch = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}
	Tank = {Claw = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}, Rock = 1.0, Prop = 1.0}
	CI = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 1.0, Witch = 1.0, Tank = 1.0, CI = 1.0, Survivor = 1.0}
}

InfectedDamageMultiplier.TypeFuncs <- {}

InfectedDamageMultiplier.LoadMultipliers <- function()
{
	local Table = HelperLib.LoadTable("InfectedDamageMultiplier/Multiplier");
	
	if (Table == null)
	{
		local Array = 
		[
			"Smoker ="
			"{"
			"	Claw ="
			"	{"
			"		Smoker = 1.0"
			"		Boomer = 1.0"
			"		Hunter = 1.0"
			"		Spitter = 1.0"
			"		Jockey = 1.0"
			"		Charger = 1.0"
			"		Witch = 1.0"
			"		Tank = 1.0"
			"		CI = 1.0"
			"		Survivor = 1.0"
			"	}"
			"	Tongue = 1.0"
			"}"
			"Boomer ="
			"{"
			"	Smoker = 1.0"
			"	Boomer = 1.0"
			"	Hunter = 1.0"
			"	Spitter = 1.0"
			"	Jockey = 1.0"
			"	Charger = 1.0"
			"	Witch = 1.0"
			"	Tank = 1.0"
			"	CI = 1.0"
			"	Survivor = 1.0"
			"}"
			"Hunter ="
			"{"
			"	Claw ="
			"	{"
			"		Smoker = 1.0"
			"		Boomer = 1.0"
			"		Hunter = 1.0"
			"		Spitter = 1.0"
			"		Jockey = 1.0"
			"		Charger = 1.0"
			"		Witch = 1.0"
			"		Tank = 1.0"
			"		CI = 1.0"
			"		Survivor = 1.0"
			"	}"
			"	Pounce = 1.0"
			"}"
			"Spitter ="
			"{"
			"	Claw ="
			"	{"
			"		Smoker = 1.0"
			"		Boomer = 1.0"
			"		Hunter = 1.0"
			"		Spitter = 1.0"
			"		Jockey = 1.0"
			"		Charger = 1.0"
			"		Witch = 1.0"
			"		Tank = 1.0"
			"		CI = 1.0"
			"		Survivor = 1.0"
			"	}"
			"	Acid = 1.0"
			"}"
			"Jockey ="
			"{"
			"	Claw ="
			"	{"
			"		Smoker = 1.0"
			"		Boomer = 1.0"
			"		Hunter = 1.0"
			"		Spitter = 1.0"
			"		Jockey = 1.0"
			"		Charger = 1.0"
			"		Witch = 1.0"
			"		Tank = 1.0"
			"		CI = 1.0"
			"		Survivor = 1.0"
			"	}"
			"	Ride = 1.0"
			"}"
			"Charger ="
			"{"
			"	Claw ="
			"	{"
			"		Smoker = 1.0"
			"		Boomer = 1.0"
			"		Hunter = 1.0"
			"		Spitter = 1.0"
			"		Jockey = 1.0"
			"		Charger = 1.0"
			"		Witch = 1.0"
			"		Tank = 1.0"
			"		CI = 1.0"
			"		Survivor = 1.0"
			"	}"
			"	Impact = 1.0"
			"	Stumble = 1.0"
			"	Fly = 1.0"
			"	Pummel = 1.0"
			"}"
			"Witch = "
			"{"
			"	Smoker = 1.0"
			"	Boomer = 1.0"
			"	Hunter = 1.0"
			"	Spitter = 1.0"
			"	Jockey = 1.0"
			"	Charger = 1.0"
			"	Witch = 1.0"
			"	Tank = 1.0"
			"	CI = 1.0"
			"	Survivor = 1.0"
			"}"
			"Tank ="
			"{"
			"	Claw ="
			"	{"
			"		Smoker = 1.0"
			"		Boomer = 1.0"
			"		Hunter = 1.0"
			"		Spitter = 1.0"
			"		Jockey = 1.0"
			"		Charger = 1.0"
			"		Witch = 1.0"
			"		Tank = 1.0"
			"		CI = 1.0"
			"		Survivor = 1.0"
			"	}"
			"	Rock = 1.0"
			"	Prop = 1.0"
			"}"
			"CI ="
			"{"
			"	Smoker = 1.0"
			"	Boomer = 1.0"
			"	Hunter = 1.0"
			"	Spitter = 1.0"
			"	Jockey = 1.0"
			"	Charger = 1.0"
			"	Witch = 1.0"
			"	Tank = 1.0"
			"	CI = 1.0"
			"	Survivor = 1.0"
			"}"
		]
		
		HelperLib.SaveTable("InfectedDamageMultiplier/Multiplier.tbl", {}, Array);
	}
	else 
	{
		foreach(ty, muls in Table)
		{
			if (ty in InfectedDamageMultiplier.Multiplier)
			{
				foreach(Type, mul in muls)
				{
					if(Type in InfectedDamageMultiplier.Multiplier[ty])
					{
						if (typeof (mul) == "table")
						{
							foreach (Type1, mul1 in mul)
							{
								if(Type1 in InfectedDamageMultiplier.Multiplier[ty][Type])
								{
									mul1 = mul1.tofloat();
									if (mul1 > 0.0)
										InfectedDamageMultiplier.Multiplier[ty][Type][Type1] = mul1;
									else
										InfectedDamageMultiplier.Multiplier[ty][Type][Type1] = 0.0;
								}
							}
						}
						else
						{
							mul = mul.tofloat();
							if (mul > 0.0)
								InfectedDamageMultiplier.Multiplier[ty][Type] = mul;
							else
								InfectedDamageMultiplier.Multiplier[ty][Type] = 0.0;
						}
					}
				}
			}
		}
	}
	
	local IsNormal = true;
	local mul_saved = InfectedDamageMultiplier.Multiplier.Smoker.Claw.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.Smoker.Claw)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		Multiplier.Smoker.Claw = mul_saved;
		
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
	}
	else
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
			{
				if(Victim.IsPlayer())
				{
					switch(Victim.GetZombieType())
					{
						case 1:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Smoker;
							break;
						}
						case 2:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Boomer;
							break;
						}
						case 3:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Hunter;
							break;
						}
						case 4:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Spitter;
							break;
						}
						case 5:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Jockey;
							break;
						}
						case 6:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Charger;
							break;
						}
						case 8:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Tank;
							break;
						}
						case 9:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Survivor;
							break;
						}
					}
				}
				else
				{
					switch(Victim.GetClassname())
					{
						case "infected":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.CI;
							break;
						}
						case "witch":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Smoker.Claw.Witch;
							break;
						}
					}
				}
			}
		}
	}
	
	IsNormal = true;
	mul_saved = InfectedDamageMultiplier.Multiplier.Boomer.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.Boomer)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		InfectedDamageMultiplier.Multiplier.Boomer = mul_saved;
		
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
	}
	else
	{
		EventLib.OnGiveDamage.Boomer.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (!Victim)
				return;
				
			if(Victim.IsPlayer())
			{
				switch(Victim.GetZombieType())
				{
					case 1:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Smoker;
						break;
					}
					case 2:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Boomer;
						break;
					}
					case 3:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Hunter;
						break;
					}
					case 4:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Spitter;
						break;
					}
					case 5:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Jockey;
						break;
					}
					case 6:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Charger;
						break;
					}
					case 8:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Tank;
						break;
					}
					case 9:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Survivor;
						break;
					}
				}
			}
			else
			{
				switch(Victim.GetClassname())
				{
					case "infected":
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.CI;
						break;
					}
					case "witch":
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Boomer.Witch;
						break;
					}
				}
			}
		}
	}
	
	IsNormal = true;
	mul_saved = InfectedDamageMultiplier.Multiplier.Hunter.Claw.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.Hunter.Claw)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		InfectedDamageMultiplier.Multiplier.Hunter.Claw = mul_saved;
		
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
	}
	else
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
			{
				if(Victim.IsPlayer())
				{
					switch(Victim.GetZombieType())
					{
						case 1:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Smoker;
							break;
						}
						case 2:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Boomer;
							break;
						}
						case 3:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Hunter;
							break;
						}
						case 4:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Spitter;
							break;
						}
						case 5:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Jockey;
							break;
						}
						case 6:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Charger;
							break;
						}
						case 8:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Tank;
							break;
						}
						case 9:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Survivor;
							break;
						}
					}
				}
				else
				{
					switch(Victim.GetClassname())
					{
						case "infected":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.CI;
							break;
						}
						case "witch":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Hunter.Claw.Witch;
							break;
						}
					}
				}
			}
		}
	}
	
	IsNormal = true;
	mul_saved = InfectedDamageMultiplier.Multiplier.Spitter.Claw.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.Spitter.Claw)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		Multiplier.Spitter.Claw = mul_saved;
		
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
			}
		}
	}
	else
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
			{
				if(Victim.IsPlayer())
				{
					switch(Victim.GetZombieType())
					{
						case 1:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Smoker;
							break;
						}
						case 2:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Boomer;
							break;
						}
						case 3:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Hunter;
							break;
						}
						case 4:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Spitter;
							break;
						}
						case 5:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Jockey;
							break;
						}
						case 6:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Charger;
							break;
						}
						case 8:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Tank;
							break;
						}
						case 9:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Survivor;
							break;
						}
					}
				}
				else
				{
					switch(Victim.GetClassname())
					{
						case "infected":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.CI;
							break;
						}
						case "witch":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Spitter.Claw.Witch;
							break;
						}
					}
				}
			}
		}
	}
	
	IsNormal = true;
	mul_saved = InfectedDamageMultiplier.Multiplier.Jockey.Claw.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.Jockey.Claw)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		Multiplier.Jockey.Claw = mul_saved;
		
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
	}
	else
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
			{
				if(Victim.IsPlayer())
				{
					switch(Victim.GetZombieType())
					{
						case 1:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Smoker;
							break;
						}
						case 2:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Boomer;
							break;
						}
						case 3:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Hunter;
							break;
						}
						case 4:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Spitter;
							break;
						}
						case 5:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Jockey;
							break;
						}
						case 6:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Charger;
							break;
						}
						case 8:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Tank;
							break;
						}
						case 9:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Survivor;
							break;
						}
					}
				}
				else
				{
					switch(Victim.GetClassname())
					{
						case "infected":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.CI;
							break;
						}
						case "witch":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Jockey.Claw.Witch;
							break;
						}
					}
				}
			}
		}
	}
	
	IsNormal = true;
	mul_saved = InfectedDamageMultiplier.Multiplier.Charger.Claw.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.Charger.Claw)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		InfectedDamageMultiplier.Multiplier.Charger.Claw = mul_saved;
		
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
	}
	else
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
			
			if(Victim.IsPlayer())
			{
				switch(Victim.GetZombieType())
				{
					case 1:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Smoker;
						break;
					}
					case 2:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Boomer;
						break;
					}
					case 3:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Hunter;
						break;
					}
					case 4:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Spitter;
						break;
					}
					case 5:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Jockey;
						break;
					}
					case 6:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Charger;
						break;
					}
					case 8:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Tank;
						break;
					}
					case 9:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Survivor;
						break;
					}
				}
			}
			else
			{
				switch(Victim.GetClassname())
				{
					case "infected":
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.CI;
						break;
					}
					case "witch":
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Charger.Claw.Witch;
						break;
					}
				}
			}
		}
	}
	
	IsNormal = true;
	mul_saved = InfectedDamageMultiplier.Multiplier.Witch.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.Witch)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		InfectedDamageMultiplier.Multiplier.Witch = mul_saved;
		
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
	}
	else
	{
		EventLib.OnGiveDamage.Witch.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (DamageType & DMG_BURN)
				return;
			if (!Victim)
				return;
			
			if(Victim.IsPlayer())
			{
				switch(Victim.GetZombieType())
				{
					case 1:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Smoker;
						break;
					}
					case 2:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Boomer;
						break;
					}
					case 3:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Hunter;
						break;
					}
					case 4:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Spitter;
						break;
					}
					case 5:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Jockey;
						break;
					}
					case 6:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Charger;
						break;
					}
					case 8:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Tank;
						break;
					}
					case 9:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Survivor;
						break;
					}
				}
			}
			else
			{
				switch(Victim.GetClassname())
				{
					case "infected":
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.CI;
						break;
					}
					case "witch":
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Witch.Witch;
						break;
					}
				}
			}
		}
	}
	
	IsNormal = true;
	mul_saved = InfectedDamageMultiplier.Multiplier.Tank.Claw.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.Tank.Claw)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		InfectedDamageMultiplier.Multiplier.Tank.Claw = mul_saved;
		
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
	}
	else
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
			if (!Victim)
				return;
			
			local Name = Inflictor.GetClassname()[0];
			if (Name == 't')//tank_rock
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Rock;
			else if (Name == 'w')//weapon_tank_claw
			{
				if(Victim.IsPlayer())
				{
					switch(Victim.GetZombieType())
					{
						case 1:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Smoker;
							break;
						}
						case 2:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Boomer;
							break;
						}
						case 3:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Hunter;
							break;
						}
						case 4:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Spitter;
							break;
						}
						case 5:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Jockey;
							break;
						}
						case 6:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Charger;
							break;
						}
						case 8:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Tank;
							break;
						}
						case 9:
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Survivor;
							break;
						}
					}
				}
				else
				{
					switch(Victim.GetClassname())
					{
						case "infected":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.CI;
							break;
						}
						case "witch":
						{
							damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Claw.Witch;
							break;
						}
					}
				}
			}
			else
				damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.Tank.Prop;
		}
	}
	
	IsNormal = true;
	mul_saved = InfectedDamageMultiplier.Multiplier.CI.Smoker;
	
	foreach(Type, mul in InfectedDamageMultiplier.Multiplier.CI)
	{
		if(mul != mul_saved)
		{
			IsNormal = false;
			break;
		}
	}
	
	if(IsNormal)
	{
		InfectedDamageMultiplier.Multiplier.CI = mul_saved;
		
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
	}
	else
	{
		EventLib.OnGiveDamage.Common.InfectedDamageMultiplier <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			if (!Damage)
				return;
			if (!DamageType)
				return;
			if (!Victim)
				return;
			
			if(Victim.IsPlayer())
			{
				switch(Victim.GetZombieType())
				{
					case 1:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Smoker;
						break;
					}
					case 2:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Boomer;
						break;
					}
					case 3:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Hunter;
						break;
					}
					case 4:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Spitter;
						break;
					}
					case 5:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Jockey;
						break;
					}
					case 6:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Charger;
						break;
					}
					case 8:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Tank;
						break;
					}
					case 9:
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Survivor;
						break;
					}
				}
			}
			else
			{
				switch(Victim.GetClassname())
				{
					case "infected":
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.CI;
						break;
					}
					case "witch":
					{
						damagetable.DamageDone *= InfectedDamageMultiplier.Multiplier.CI.Witch;
						break;
					}
				}
			}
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