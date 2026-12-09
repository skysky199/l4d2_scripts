/*
	Event Lib - OnGiveDamage by skysky199 (STEAM_1:0:56199937)
	Used for modifications that need to be applied after OnGiveDamage.
	This still runs within AllowTakeDamage().
*/

IncludeScript("EventLib/EventLib");

if (!("OnGiveDamage" in ::EventLib))
	IncludeScript("EventLib/OnGiveDamage");

if ("Smoker2" in ::EventLib.OnGiveDamage)
	return;

::EventLib.OnGiveDamage.Smoker2 <- {};
::EventLib.OnGiveDamage.Boomer2 <- {};
::EventLib.OnGiveDamage.Hunter2 <- {};
::EventLib.OnGiveDamage.Spitter2 <- {};
::EventLib.OnGiveDamage.Jockey2 <- {};
::EventLib.OnGiveDamage.Charger2 <- {};
::EventLib.OnGiveDamage.Witch2 <- {};
::EventLib.OnGiveDamage.Tank2 <- {};
::EventLib.OnGiveDamage.Common2 <- {};
::EventLib.OnGiveDamage.Survivor2 <- {};
::EventLib.OnGiveDamage.L4D1Survivor2 <- {};
::EventLib.OnGiveDamage.Entity2 <- {};
::EventLib.OnGiveDamage.Specials_Tank2 <- {};
::EventLib.OnGiveDamage.Specials2 <- {};

::EventLib.OnTakeDamage.GameEvents.OnGameEvent_round_start_post_nav <- function(params)
{
	this.Cache._GiveDamage_Weapon.clear();
	this.Cache._GiveDamage_DamagePosition.clear();
	
	DoEntFire("!self", "RunScriptCode", @"
	local scope = ::EventLib.OnGiveDamage;
	local groups = 
	[
		scope.Smoker, scope.Boomer, scope.Hunter, scope.Spitter, scope.Jockey, scope.Charger,
		scope.Smoker2, scope.Boomer2, scope.Hunter2, scope.Spitter2, scope.Jockey2, scope.Charger2,
		scope.Witch, scope.Tank, scope.Common, scope.Survivor, scope.L4D1Survivor, scope.Entity,
		scope.Witch2, scope.Tank2, scope.Common2, scope.Survivor2, scope.L4D1Survivor2, scope.Entity2,
		scope.Specials_Tank, scope.Specials,
		scope.Specials_Tank2, scope.Specials2,
	];
	
	scope._HasAnyFunction <- false;
	foreach (group in groups)
	{
		if (group.len() > 0)
		{
			scope._HasAnyFunction = true;
			break;
		}
	}
	", 2.0, null, Entities.First());
}.bindenv(::EventLib)

::EventLib.OnGiveDamage.RootFunc <- function (damageTable)
{
	if(!this.OnGiveDamage._HasAnyFunction)
		return;
	
	local Attacker = damageTable.Attacker;
	
	if (!Attacker)
		return true;
	
	local Victim = damageTable.Victim;
	local Inflictor = damageTable.Inflictor;
	local DamageDone = damageTable.DamageDone;
	local DamageType = damageTable.DamageType;
	local Weapon = damageTable.Weapon;
	local Location = damageTable.Location;
	
	local VictimID = 0;
	if(Victim)
	{
		if(Victim.IsPlayer())
			VictimID = Victim.GetPlayerUserId();
		else
			VictimID = Victim.GetEntityIndex();
	}
	
	local Classname = Attacker.GetClassname();
	
	switch(Classname)
	{
		case "player":
		{
			local AttackerID = Attacker.GetPlayerUserId();
				
			this.Cache._GiveDamage_Weapon[AttackerID] <- Weapon;
			this.Cache._GiveDamage_DamagePosition[AttackerID] <- Location;
			
			switch(Attacker.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
			{
				case 1:
				{
					foreach(func in this.OnGiveDamage.Specials_Tank)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials_Tank2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Smoker)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Smoker2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 2:
				{
					foreach(func in this.OnGiveDamage.Specials_Tank)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials_Tank2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Boomer)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Boomer2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 3:
				{
					foreach(func in this.OnGiveDamage.Specials_Tank)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials_Tank2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Hunter)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Hunter2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 4:
				{
					foreach(func in this.OnGiveDamage.Specials_Tank)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials_Tank2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Spitter)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Spitter2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 5:
				{
					foreach(func in this.OnGiveDamage.Specials_Tank)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials_Tank2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Jockey)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Jockey2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 6:
				{
					foreach(func in this.OnGiveDamage.Specials_Tank)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials_Tank2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Charger)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Charger2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 8:
				{
					foreach(func in this.OnGiveDamage.Specials_Tank)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Specials_Tank2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Tank)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnGiveDamage.Tank2)
						func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 9:
				{
					if (NetProps.GetPropInt(Attacker, "m_iTeamNum") == 2)
					{
						foreach(func in this.OnGiveDamage.Survivor)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Survivor2)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					}
					else
					{
						foreach(func in this.OnGiveDamage.L4D1Survivor)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.L4D1Survivor2)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					}
					break;
				}
				default:
					return true;
			}
			
			break;
		}
		case "infected":
		{
			local AttackerID = Attacker.GetEntityIndex();
			
			foreach(func in this.OnGiveDamage.Common)
				func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			
			foreach(func in this.OnGiveDamage.Common2)
				func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			break;
		}
		case "witch":
		{
			local AttackerID = Attacker.GetEntityIndex();
			
			foreach(func in this.OnGiveDamage.Witch)
				func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			
			foreach(func in this.OnGiveDamage.Witch2)
				func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			break;
		}
	}
	
	if (damageTable.DamageDone < 0.0)
	{
		damageTable.DamageDone = 0.0;
		return false;
	}
	return true;
}.bindenv(::EventLib)