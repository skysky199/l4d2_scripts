/*
	Event Lib - Debug by skysky199 (STEAM_1:0:56199937)
*/

/*
	On Skeet Events
	*Note:
		Fire when a hunter/jockey got skeeted by a player.
	
	*Params:
		1. victim entity instance
		2. victim userid
		3. attacker entity instance
		4. attacker userid
		5. inflictor entity instance
		6. damage done to victim
		7. damage type
		8. weapon instance that attacker uses
		9. hit group
		10. attackers' damage-done table
		
	*Example:
		::EventLib.OnSkeet.Hunter.FUNC_NAME <- function(ent, ent_index, attacker, attacker_id, inflictor, damage, damage_type, weapon, hitgroup, attackers_table)
		{
			//do something...
		}
*/

if("OnSkeet" in EventLib)
{
	::EventLib.OnSkeet.Hunter.Debug <- function(Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
	{
		printl("OnSkeet.Hunter Time: " + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnSkeet.Hunter: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Attacker.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Inflictor.tostring() + ", " + Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + HitGroup.tostring());
		foreach(atk, dmg in AttackersTable)
			ClientPrint(null, HUD_PRINTTALK, atk.tostring() + ": " + dmg.tostring());
	}
	::EventLib.OnSkeet.Jockey.Debug <- function(Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
	{
		printl("OnSkeet.Jockey Time: " + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnSkeet.Jockey: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Attacker.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Inflictor.tostring() + ", " + Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + HitGroup.tostring());
		foreach(atk, dmg in AttackersTable)
			ClientPrint(null, HUD_PRINTTALK, atk.tostring() + ": " + dmg.tostring());
	}
}

/*
	On Deadstop Events
	*Note:
		Fire when a hunter/jockey got shoved when using ability.
	
	*Params:
		1. victim entity instance
		2. victim userid
		3. shover entity instance
		4. shover userid
		
	*Example:
		::EventLib.OnDeadstop.Hunter.FUNC_NAME <- function(victim, victim_id, shover, shover_id)
		{
			//do something...
		}
*/

if("OnDeadstop" in EventLib)
{
	::EventLib.OnDeadstop.Hunter.Debug <- function(Player, PlayerID, Shover, ShoverID)
	{
		printl("OnDeadstop.Hunter Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnDeadstop.Hunter: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnDeadstop.Jockey.Debug <- function(Player, PlayerID, Shover, ShoverID)
	{
		printl("OnDeadstop.Jockey Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnDeadstop.Jockey: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
}

/*
	On Pounce Events
	*Note:
		Fire when a hunter/jockey pounces a player.
		Jockey's position at lunge start may be a 0 vector.
		Damage done will always be 0 if the attacker is a jockey or gamemode is not versus type.
	
	*Params:
		1. hunter/jockey entity instance
		2. hunter/jockey userid
		3. victim entity instance
		4. victim userid
		5. Position at lunge start
		6. Position at pounce
		7. Damage done to the victim
		
	*Example:
		::EventLib.OnPounce.Hunter.FUNC_NAME <- function(attacker, attacker_id, victim, victim_id, start_pos, pounce_pos, damage)
		{
			//do something...
		}
*/

if("OnPounce" in EventLib)
{
	::EventLib.OnPounce.Hunter.Debug <- function(Player, PlayerID, Victim, VictimID, StartPosition, PouncePosition, Damage)
	{
		printl("OnPounce.Hunter Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnPounce.Hunter: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK, StartPosition.tostring() + ", " + PouncePosition.tostring() + ", " + Damage.tostring());
	}
	::EventLib.OnPounce.Jockey.Debug <- function(Player, PlayerID, Victim, VictimID, StartPosition, PouncePosition, Damage)
	{
		printl("OnPounce.Jockey Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnPounce.Jockey: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK, StartPosition.tostring() + ", " + PouncePosition.tostring() + ", " + Damage.tostring());
	}
}

/*
	On Level Events
	*Note:
		Fire when a charger be leveled by a player.
	
	*Params:
		1. victim entity instance
		2. victim userid
		3. attacker entity instance
		4. attacker userid
		5. inflictor entity instance
		6. damage done to victim
		7. damage type
		8. weapon (entity instance) used by the attacker 
		9. hit group
		10. attackers' damage-done table
		
	*Example:
		::EventLib.OnLevel.Charger.FUNC_NAME <- function(victim, victim_id, attacker, attacker_id, inflictor, damage, damage_type, weapon, hitgroup, attackers_table)
		{
			//do something...
		}
*/

if("OnLevel" in EventLib)
{
	::EventLib.OnLevel.Charger.Debug <- function(Player, PlayerID, Attacker, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, AttackersTable)
	{
		printl("OnLevel.Charger Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnLevel.Charger: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Attacker.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Inflictor.tostring() + ", " + Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + HitGroup.tostring());
		foreach(atk, dmg in AttackersTable)
			ClientPrint(null, HUD_PRINTTALK, atk.tostring() + ": " + dmg.tostring());
	}
}
/*
	On Tongue Release Events
	*Note:
		Fire when a smoker's tongue breaks.
	
	*Params:
		type - help by teammate:
		1. smoker entity instance
		2. smoker userid
		3. victim entity instance
		4. victim userid
		5. helper entity instance (null if not a player)
		6. helper userid (0 if not a player)
		7. is chainsaw? (for melee-cut tongue events only)
		   is choking? (for non-cut event only)
		
		type - self:
		1. smoker entity instance
		2. smoker userid
		3. victim entity instance
		3. victim userid
		4. is chainsaw? (for melee-cut tongue event only)
		   is choking? (for non-cut event only)
		 
	*Example:
		::EventLib.OnTongueRelease.Smoker_SelfShove.FUNC_NAME <- function(smoker, smoker_id, victim, victim_id, is_choking)
		{
			//do something...
		}
		::EventLib.OnTongueRelease.Smoker_SelfMeleeCut.FUNC_NAME <- function(smoker, smoker_id, victim, victim_id, is_chainsaw)
		{
			//do something...
		}
*/

if("OnTongueRelease" in EventLib)
{
	::EventLib.OnTongueRelease.Smoker_SelfShove.Debug <- function(Smoker, SmokerID, Victim, VictimID, IsChoking)
	{
		printl("OnTongueRelease.Smoker_SelfShove Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTongueRelease.Smoker_SelfShove: " + Smoker.tostring() + ", " + SmokerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + IsChoking.tostring());
	}
	::EventLib.OnTongueRelease.Smoker_SelfClear.Debug <- function(Smoker, SmokerID, Victim, VictimID, IsChoking)
	{
		printl("OnTongueRelease.Smoker_SelfClear Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTongueRelease.Smoker_SelfClear: " + Smoker.tostring() + ", " + SmokerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + IsChoking.tostring());
	}
	::EventLib.OnTongueRelease.Smoker_SelfMeleeCut.Debug <- function(Smoker, SmokerID, Victim, VictimID, IsChainsaw)
	{
		printl("OnTongueRelease.Smoker_SelfMeleeCut Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTongueRelease.Smoker_SelfMeleeCut: " + Smoker.tostring() + ", " + SmokerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + IsChainsaw.tostring());
	}
	::EventLib.OnTongueRelease.Smoker_Shoved.Debug <- function(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, IsChoking)
	{
		printl("OnTongueRelease.Smoker_Shoved Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnTongueRelease.Smoker_Shoved: " + Smoker.tostring() + ", " + SmokerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Helper.tostring() + ", " + HelperID.tostring() + ", " + IsChoking.tostring());
	}
	::EventLib.OnTongueRelease.Smoker_ShovedByTeam.Debug <- function(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, IsChoking)
	{
		printl("OnTongueRelease.Smoker_ShovedByTeam Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnTongueRelease.Smoker_ShovedByTeam: " + Smoker.tostring() + ", " + SmokerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Helper.tostring() + ", " + HelperID.tostring() + ", " + IsChoking.tostring());
	}
	::EventLib.OnTongueRelease.Smoker_Clear.Debug <- function(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, IsChoking)
	{
		printl("OnTongueRelease.Smoker_Clear Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnTongueRelease.Smoker_Clear: " + Smoker.tostring() + ", " + SmokerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Helper.tostring() + ", " + HelperID.tostring() + ", " + IsChoking.tostring());
	}
	::EventLib.OnTongueRelease.Smoker_MeleeCut.Debug <- function(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, IsChainsaw)
	{
		printl("OnTongueRelease.Smoker_MeleeCut Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnTongueRelease.Smoker_MeleeCut: " + Smoker.tostring() + ", " + SmokerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Helper.tostring() + ", " + HelperID.tostring() + ", " + IsChainsaw.tostring());
	}
	::EventLib.OnTongueRelease.Smoker_ShootCut.Debug <- function(Smoker, SmokerID, Victim, VictimID, Helper, HelperID)
	{
		printl("OnTongueRelease.Smoker_ShootCut Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnTongueRelease.Smoker_ShootCut: " + Smoker.tostring() + ", " + SmokerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Helper.tostring() + ", " + HelperID.tostring());
	}
}

/*
	On Help Events
	*Note:
		Fire when a pinned-player is rescued by others.
	
	*Params:
		1. attacker entity instance
		2. attacker userid
		3. victim entity instance
		4. victim userid
		5. helper entity instance (null if not a player)
		6. helper userid (0 if not a player)
		7. duration between being pinned and rescued.
		8. is carrying a player? (for charger event only)
		   tongue release type (for smoker event only)
		   0 = By shoving smoker
		   1 = By shoving survivor
		   2 = By killing smoker
		   3 = By cutting tongue
		   4 = By shooting tongue
		 
	*Example:
		::EventLib.OnHelp.Smoker.FUNC_NAME <- function(attacker, attacker_id, victim, victim_id, helper, helper_id, duration, type)
		{
			//do something...
		}
*/

if("OnHelp" in EventLib)
{
	::EventLib.OnHelp.Smoker.Debug <- function(Player, PlayerID, Victim, VictimID, Helper, HelperID, Duration, Type)
	{
		printl("OnHelp.Smoker Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnHelp.Smoker: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Helper.tostring() + ", " + HelperID.tostring() + ", " + Duration.tostring() + ", " + Type.tostring());
	}
	::EventLib.OnHelp.Hunter.Debug <- function(Player, PlayerID, Victim, VictimID, Helper, HelperID, Duration)
	{
		printl("OnHelp.Hunter Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnHelp.Hunter: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Helper.tostring() + ", " + HelperID.tostring() + ", " + Duration.tostring());
	}
	::EventLib.OnHelp.Jockey.Debug <- function(Player, PlayerID, Victim, VictimID, Helper, HelperID, Duration)
	{
		printl("OnHelp.Jockey Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnHelp.Jockey: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Helper.tostring() + ", " + HelperID.tostring() + ", " + Duration.tostring());
	}
	::EventLib.OnHelp.Charger.Debug <- function(Player, PlayerID, Victim, VictimID, Helper, HelperID, Duration, IsCarrying)
	{
		printl("OnHelp.Charger Time: " + Time());
		if(!Helper)
			Helper = "Console";
		ClientPrint(null, HUD_PRINTTALK, "OnHelp.Charger: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Helper.tostring() + ", " + HelperID.tostring() + ", " + Duration.tostring());
	}
}

/*
	On Death Charge Events
	*Note:
		Fire when a player got kill by a charging charger.
	
	*Params:
		Carry:
		1. attacker entity instance
		2. attacker userid
		3. victim entity instance
		4. victim userid
		5. Position at charge start (vector)
		6. Position at charge end (vector)
		7. damage type
		8. true if player is incapped, false is dead.
		Impact
		1. attacker entity instance (may be null)
		2. attacker userid (0 if instance is null)
		3. victim entity instance
		4. victim userid
		5. Position of the highest (vector)
		6. Position of the lowest (vector)
		7. damage type
		8. true if player is incapped, false is dead.
		 
	*Example:
		::EventLib.OnDeathCharge.Charger_Carry.FUNC_NAME <- function(attacker, attacker_id, victim, victim_id, position_start, position_end, damage_type, is_incapped)
		{
			//do something...
		}
*/

if("OnDeathCharge" in EventLib)
{
	::EventLib.OnDeathCharge.Charger_Carry.Debug <- function(Player, PlayerID, Victim, VictimID, StartPosition, EndPosition, DamageType, IsIncapped)
	{
		printl("OnDeathCharge.Charger_Carry Time: " + Time());
		if(!Player)
			Player = "Charger";
		ClientPrint(null, HUD_PRINTTALK, "OnDeathCharge.Charger_Carry: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK, StartPosition.tostring() + ", " + EndPosition.tostring() + ", " + DamageType.tostring() + ", " + IsIncapped.tostring());
	}
	::EventLib.OnDeathCharge.Charger_Impact.Debug <- function(Player, PlayerID, Victim, VictimID, HighestPosition, LowestPosition, DamageType, IsIncapped)
	{
		printl("OnDeathCharge.Charger_Impact Time: " + Time());
		if(!Player)
			Player = "Charger";
		ClientPrint(null, HUD_PRINTTALK, "OnDeathCharge.Charger_Impact: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK, HighestPosition.tostring() + ", " + LowestPosition.tostring() + ", " + DamageType.tostring() + ", " + IsIncapped.tostring());
	}
}

/*
	On Trigger Car Alarm Events
	*Note:
		Fire when a player triggers a car alarm
	
	*Params:
		1. player entity instance
		2. player userid
		3. inflictor/attacker entity instance (may be null for boomer/bomb/other)
		4. attacker userid/inflictor entity index
		5. weapon entity instance (for boomer/bomb/other only and may be null)
		6. damage type (for boomer/bomb/other only)
		
		 
	*Example:
		::EventLib.OnTriggerCarAlarm.Smoker.FUNC_NAME <- function(survivor, survivor_id, smoker, smoker_id)
		{
			//do something...
		}
*/

if("OnTriggerCarAlarm" in EventLib)
{
	::EventLib.OnTriggerCarAlarm.Smoker.Debug <- function(Player, PlayerID, Attacker, AttackerID)
	{
		printl("OnTriggerCarAlarm.Smoker Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Smoker: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Attacker.tostring() + ", " + AttackerID.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Hunter.Debug <- function(Player, PlayerID, Attacker, AttackerID)
	{
		printl("OnTriggerCarAlarm.Hunter Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Hunter: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Attacker.tostring() + ", " + AttackerID.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Jockey.Debug <- function(Player, PlayerID, Attacker, AttackerID)
	{
		printl("OnTriggerCarAlarm.Jockey Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Jockey: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Attacker.tostring() + ", " + AttackerID.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Charger.Debug <- function(Player, PlayerID, Attacker, AttackerID)
	{
		printl("OnTriggerCarAlarm.Charger Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Charger: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Attacker.tostring() + ", " + AttackerID.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Boomer.Debug <- function(Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
	{
		printl("OnTriggerCarAlarm.Boomer Time: " + Time());
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Boomer: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Inflictor.tostring() + ", " + InflictorIndex.tostring() + ", " + Weapon.tostring() + ", " + DamageType.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Bomb.Debug <- function(Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
	{
		printl("OnTriggerCarAlarm.Bomb Time: " + Time());
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Bomb: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Inflictor.tostring() + ", " + InflictorIndex.tostring() + ", " + Weapon.tostring() + ", " + DamageType.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Bullet.Debug <- function(Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
	{
		printl("OnTriggerCarAlarm.Bullet Time: " + Time());
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Bullet: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Inflictor.tostring() + ", " + InflictorIndex.tostring() + ", " + Weapon.tostring() + ", " + DamageType.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Melee.Debug <- function(Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
	{
		printl("OnTriggerCarAlarm.Melee Time: " + Time());
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Melee: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Inflictor.tostring() + ", " + InflictorIndex.tostring() + ", " + Weapon.tostring() + ", " + DamageType.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Shove.Debug <- function(Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
	{
		printl("OnTriggerCarAlarm.Shove Time: " + Time());
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Shove: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Inflictor.tostring() + ", " + InflictorIndex.tostring() + ", " + Weapon.tostring() + ", " + DamageType.tostring());
	}
	::EventLib.OnTriggerCarAlarm.Other.Debug <- function(Player, PlayerID, Inflictor, InflictorIndex, Weapon, DamageType)
	{
		printl("OnTriggerCarAlarm.Other Time: " + Time());
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTriggerCarAlarm.Other: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Inflictor.tostring() + ", " + InflictorIndex.tostring() + ", " + Weapon.tostring() + ", " + DamageType.tostring());
	}
}

/*
	On Stop Events
	*Note:
		Fire when a player stop boomer and spit does ability.
	
	*Params:
		1. boomer/spitter entity instance
		2. boomer/spitter userid
		3. stopper entity instance (null if nobody or not a player)
		4. stopper userid (0 if nobody or not a player)
		5. ability duration
		6. how many survivors are hit by vomit (boomer event)
		   has spitter spitted (spitter event)
		 
	*Example:
		::EventLib.OnStop.Boomer.FUNC_NAME <- function(victim, victim_id, stopper, stopper_id, duration, vomit_amount)
		{
			//do something...
		}
*/

if("OnStop" in EventLib)
{
	::EventLib.OnStop.Boomer.Debug <- function(Player, PlayerID, Stopper, StopperID, Duration, VomitAmount)
	{
		printl("OnStop.Boomer Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnStop.Boomer: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Stopper.tostring() + ", " + StopperID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Duration.tostring() + ", " + VomitAmount.tostring());
	}
	::EventLib.OnStop.Spitter.Debug <- function(Player, PlayerID, Stopper, StopperID, Duration, HasSpitted)
	{
		printl("OnStop.Spitter Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnStop.Spitter: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Stopper.tostring() + ", " + StopperID.tostring());
		ClientPrint(null, HUD_PRINTTALK, Duration.tostring() + ", " + HasSpitted.tostring());
	}
}

/*
	On Rock Killed Events
	*Note:
		Fire when a rock is killed.
	
	*Params:
		1. attacker entity instance
		2. attacker userid
		3. rock entity instance
		4. owner tank entity instance
		5. damage type
		6. killed by what (weapon instance)
		 
	*Example:
		::EventLib.OnRockKilled.Tank.FUNC_NAME <- function(breaker, breaker_id, rock, rock_index, tank, damage_type, weapon)
		{
			//do something...
		}
*/

if("OnRockKilled" in EventLib)
{
	::EventLib.OnRockKilled.Tank.Debug <- function(Player, PlayerID, Rock, Tank, DamageType, Weapon)
	{
		printl("OnRockKilled.Tank Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnRockKilled.Tank: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + Rock.tostring());
		ClientPrint(null, HUD_PRINTTALK, Tank.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring());
	}
}

/*
	On Witch Death Ex Events
	*Note:
		Fire when a witch is dead.
		
	*Params:
		1. witch entity instance
		2. witch entity index
		3. class-player attacker entity instance
		4. class-nonplayer attacker entity instance
		5. attacker userid/entity index
		6. inflictor entity instance
		7. damage done to victim
		8. damage type
		9. weapon instance
		10. hit group
		11. is there only one attacker
		12. is only hit by melee
		13. is insta-kill
		14. is the witch triggered and killed instantly when close to the attacker
		
	*Examples:
		::EventLib.OnWitchDeathEx.Witch.FUNC_NAME <- function(victim, victim_index, attacker_player, attacker_entity, attacker_index, damage, damage_type, hitgroup, is_solo, is_melee_only, is_insta_kill, is_draw_kill)
		{
			//do something...
		}
*/

if("OnWitchDeathEx" in EventLib)
{
	::EventLib.OnWitchDeathEx.Witch.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, IsSolo, IsMeleeOnly, IsInstaKill, IsDrawKill)
	{
		printl("OnWitchDeathEx.Witch Time: " + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnWitchDeathEx.Witch: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Inflictor.tostring() + ", " + Damage.tostring() + ", " + DamageType.tostring()  + ", " + Weapon.tostring() + ", " + HitGroup.tostring());
		ClientPrint(null, HUD_PRINTTALK,  IsSolo.tostring() + ", " + IsMeleeOnly.tostring() + ", " + IsInstaKill.tostring() + ", " + IsDrawKill.tostring());
	}
}