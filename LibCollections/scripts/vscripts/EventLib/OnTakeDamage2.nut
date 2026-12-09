/*
	Event Lib - OnTakeDamage2 by skysky199 (STEAM_1:0:56199937)
	Used for modifications that need to be applied after OnTakeDamage.
	This still runs within AllowTakeDamage().
*/

IncludeScript("EventLib/EventLib");

if (!("OnTakeDamage" in ::EventLib))
	IncludeScript("EventLib/OnTakeDamage");

if ("Smoker2" in ::EventLib.OnTakeDamage)
	return;
	
::EventLib.OnTakeDamage.Smoker2 <- {};
::EventLib.OnTakeDamage.Boomer2 <- {};
::EventLib.OnTakeDamage.Hunter2 <- {};
::EventLib.OnTakeDamage.Spitter2 <- {};
::EventLib.OnTakeDamage.Jockey2 <- {};
::EventLib.OnTakeDamage.Charger2 <- {};
::EventLib.OnTakeDamage.Witch2 <- {};
::EventLib.OnTakeDamage.Tank2 <- {};
::EventLib.OnTakeDamage.Common2 <- {};
::EventLib.OnTakeDamage.Survivor2 <- {};
::EventLib.OnTakeDamage.L4D1Survivor2 <- {};
::EventLib.OnTakeDamage.Entity2 <- {};
::EventLib.OnTakeDamage.Specials_Tank2 <- {};
::EventLib.OnTakeDamage.Specials2 <- {};

::EventLib.OnTakeDamage.GameEvents.OnGameEvent_round_start_post_nav <- function(params)
{
	this.Cache._TakeDamage_Weapon.clear();
	this.Cache._TakeDamage_Inflictor.clear();
	this.Cache._TakeDamage_Health.clear();
	this.Cache._TakeDamage_TempHealth.clear();
	this.Cache._TakeDamage_DamagePosition.clear();
	
	DoEntFire("!self", "RunScriptCode", @"
	local scope = ::EventLib.OnTakeDamage;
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

::EventLib.OnTakeDamage.RootFunc <- function (damageTable)
{
	if(!this.OnTakeDamage._HasAnyFunction)
		return true;
	
	local Victim = damageTable.Victim;
	
	if (!Victim)
		return true;
		
	local Inflictor = damageTable.Inflictor;
	local DamageDone = damageTable.DamageDone;
	local DamageType = damageTable.DamageType;
	local Weapon = damageTable.Weapon;
	local Location = damageTable.Location;
	
	local Attacker = damageTable.Attacker
	local AttackerPlayer = null;
	local AttackerEntity = null;
	local AttackerID = 0;
	if(Attacker)
	{
		if(Attacker.IsPlayer())
		{
			AttackerPlayer = Attacker;
			AttackerID = Attacker.GetPlayerUserId();
		}
		else
		{
			AttackerEntity = Attacker;
			AttackerID = Attacker.GetEntityIndex();
		}
	}
	
	local Classname = Victim.GetClassname();
	
	switch(Classname)
	{
		case "player":
		{
			local VictimID = Victim.GetPlayerUserId();
			
			this.Cache._TakeDamage_Weapon[VictimID] <- Weapon;
			this.Cache._TakeDamage_Inflictor[VictimID] <- Inflictor;
			this.Cache._TakeDamage_DamagePosition[VictimID] <- Location;
			
			switch(Victim.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
			{
				case 1:
				{
					this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
					
					foreach(func in this.OnTakeDamage.Specials_Tank)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials_Tank2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Smoker)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Smoker2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 2:
				{
					this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
					
					foreach(func in this.OnTakeDamage.Specials_Tank)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials_Tank2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Boomer)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Boomer2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 3:
				{
					this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
					
					foreach(func in this.OnTakeDamage.Specials_Tank)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials_Tank2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Hunter)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Hunter2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 4:
				{
					this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
					
					foreach(func in this.OnTakeDamage.Specials_Tank)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials_Tank2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Spitter)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Spitter2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 5:
				{
					this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
					
					foreach(func in this.OnTakeDamage.Specials_Tank)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials_Tank2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Jockey)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Jockey2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 6:
				{
					this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
					
					foreach(func in this.OnTakeDamage.Specials_Tank)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials_Tank2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Charger)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Charger2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 8:
				{
					if(!Victim.IsIncapacitated())
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						
					foreach(func in this.OnTakeDamage.Specials_Tank)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Specials_Tank2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Tank)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					
					foreach(func in this.OnTakeDamage.Tank2)
						func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					break;
				}
				case 9:
				{
					if (NetProps.GetPropInt(Victim, "m_iTeamNum") == 2)
					{
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						if("GetHealthBuffer" in Victim)
							this.Cache._TakeDamage_TempHealth[VictimID] <- Victim.GetHealthBuffer();
						else
							this.Cache._TakeDamage_TempHealth[VictimID] <- 0.0;
						
						foreach(func in this.OnTakeDamage.Survivor)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Survivor2)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
					}
					else
					{
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						if("GetHealthBuffer" in Victim)
							this.Cache._TakeDamage_TempHealth[VictimID] <- Victim.GetHealthBuffer();
						else
							this.Cache._TakeDamage_TempHealth[VictimID] <- 0.0;
						
						foreach(func in this.OnTakeDamage.L4D1Survivor)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.L4D1Survivor2)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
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
			local VictimID = Victim.GetEntityIndex();
			
			foreach(func in this.OnTakeDamage.Common)
				func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			
			foreach(func in this.OnTakeDamage.Common2)
				func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			break;
		}
		case "witch":
		{
			local VictimID = Victim.GetEntityIndex();
			
			foreach(func in this.OnTakeDamage.Witch)
				func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			
			foreach(func in this.OnTakeDamage.Witch2)
				func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			break;
		}
		default:
		{
			local VictimID = Victim.GetEntityIndex();
			
			foreach(func in this.OnTakeDamage.Entity)
				func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
			
			foreach(func in this.OnTakeDamage.Entity2)
				func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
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