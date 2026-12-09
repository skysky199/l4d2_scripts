/*
	Event Lib - Debug by skysky199 (STEAM_1:0:56199937)
*/

/*
	Specials = Smoker, Boomer, Hunter, Spitter, Jockey, and Charger
	Specials_Tank = Specials, and Tank
	Infecteds = Specials, Tank, and Witch
*/

/*
	On Spawn Events
	*Note:
		Fire when an infected spawns.
		
	*Order: Infecteds > Specials_Tank > Specials > Single zombie type = Survivor.
		
	*Params:
		1. player instance/entity instance
		2. player userid/entity index
		
	*Example:
		::EventLib.OnSpawn.Smoker.FUNC_NAME <- function(player, player_id)
		{
			//do something...
		}
*/

if("OnSpawn" in EventLib)
{
	::EventLib.OnSpawn.Smoker.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Smoker Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Smoker: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Boomer.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Boomer Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Boomer: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Hunter.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Hunter Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Hunter: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Spitter.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Spitter Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Spitter: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Jockey.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Jockey Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Jockey: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Charger.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Charger Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Charger: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Witch.Debug <- function(Entity, EntityIndex)
	{
		printl("OnSpawn.Witch Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Witch: " + Entity.tostring() + ", " + EntityIndex.tostring());
	}
	::EventLib.OnSpawn.Tank.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Tank Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Tank: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Infecteds.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Infecteds Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Infecteds: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Specials.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Specials Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Specials: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Specials_Tank.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Specials_Tank Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Specials_Tank: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.Survivor.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.Survivor Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.Survivor: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnSpawn.L4D1Survivor.Debug <- function(Player, PlayerID)
	{
		printl("OnSpawn.L4D1Survivor Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnSpawn.L4D1Survivor: " + Player.tostring() + ", " + PlayerID.tostring());
	}
}

/*
	On Take Damage Events
	*Note:
		Fire when an infected/survivor is about to get hurt.
		To modify the damage value and its type, use the damagetable(params-11).
		The related post events will not fire if the damage value is modified to 0.0. (or less than 1?) (Caused by VSLib maybe?)
		If a Common is killed by shoving, the event will not fire. Use the related post event instead.
		Damage types: https://developer.valvesoftware.com/wiki/Damage_types
		
	*Order: Specials_Tank > Specials > Single zombie type = Survivor = Entity
		
	*Params:
		1. victim entity instance
		2. victim userid/entity index
		3. class-player attacker entity instance
		4. class-nonplayer attacker entity instance
		5. attacker userid/entity index
		6. inflictor entity instance
		7. damage done to victim
		8. damage type
		9. weapon (entity instance) used by the attacker 
		10. position of damage (vector)
		11. damage table:
			DamageDone (float/integer)	: copyback variable for how much damage done
			DamageType (integer)		: copyback variable for what type of damage
		
	*Example:
		::EventLib.OnTakeDamage.Smoker.FUNC_NAME <- function(victim, victim_id, attacker_player, attacker_entity, attacker_index, indlictor, damage, damage_type, weapon, damage_position, damagetable)
		{
			//do something...
			
			//modify damage and its type
			damagetable.DamageDone = 99
			damagetable.DamageType = 0
		}
*/
if("OnTakeDamage" in EventLib)
{
	::EventLib.OnTakeDamage.Entity.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Entity Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Entity: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Smoker.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Smoker Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Smoker: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Boomer.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Boomer Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Boomer: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Hunter.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Hunter Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Hunter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Spitter.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Spitter Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Spitter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Jockey.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Jockey Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Jockey: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Charger.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Charger Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Charger: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Witch.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Witch Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Witch: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Common.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Common Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Common: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Tank.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Tank Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Survivor.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Survivor Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.L4D1Survivor.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.L4D1Survivor Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.L4D1Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Specials.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Specials Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Specials: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnTakeDamage.Specials_Tank.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnTakeDamage.Specials_Tank Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Specials_Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	
	if("Smoker2" in ::EventLib.OnTakeDamage)
	{
		::EventLib.OnTakeDamage.Entity2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Entity2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Entity2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Smoker2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Smoker2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Smoker2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Boomer2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Boomer2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Boomer2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Hunter2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Hunter2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Hunter2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Spitter2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Spitter2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Spitter2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Jockey2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Jockey2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Jockey2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Charger2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Charger2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Charger2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Witch2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Witch2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Witch2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Common2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Common2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Common2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Tank2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Tank2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Tank2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Survivor2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Survivor2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Survivor2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.L4D1Survivor2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.L4D1Survivor2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.L4D1Survivor2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Specials2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Specials2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Specials2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnTakeDamage.Specials_Tank2.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnTakeDamage.Specials_Tank2 Time:" + Time());
			if(!AttackerPlayer)
				AttackerPlayer = "(null)";
			if(!AttackerEntity)
				AttackerEntity = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage.Specials_Tank2: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
	}
}

/*
	On Take Damage Post Events
	*Note:
		Fire when an infected/survivor gets hurt.
		For Commons and Witches, damage has still not been taken here.
		Damage types: https://developer.valvesoftware.com/wiki/Damage_types
	
	*Order: Specials_Tank > Specials > Single zombie type = Survivor
		
	*Params:
		1. victim entity instance
		2. victim userid/index
		3. class-player attacker entity instance
		4. class-nonplayer attacker entity instance (always null for witch and common)
		5. attacker userid/index
		6. damage done to victim
		7. damage type
		8. hit group
		
	*Example:
		::EventLib.OnTakeDamage_Post.Smoker.FUNC_NAME <- function(victim, victim_id, attacker_player, attacker_entity, attacker_index, damage, damage_type, hitgroup)
		{
			//do something...
		}
*/

if("OnTakeDamage_Post" in EventLib)
{
	::EventLib.OnTakeDamage_Post.Smoker.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Smoker Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Smoker: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Boomer.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Boomer Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Boomer: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Hunter.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Hunter Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Hunter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Spitter.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Spitter Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Spitter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Jockey.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Jockey Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Jockey: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Charger.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Charger Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Charger: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Witch.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Witch Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Witch: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Common.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Common Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Common: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Tank.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Tank Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Survivor.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Survivor Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.L4D1Survivor.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.L4D1Survivor Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.L4D1Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Specials.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Specials Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Specials: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnTakeDamage_Post.Specials_Tank.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnTakeDamage_Post.Specials_Tank Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnTakeDamage_Post.Specials_Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
}

/*
	On Death Events
	*Note:
		Fire when a infected/survivor is dead.
		Damage types: https://developer.valvesoftware.com/wiki/Damage_types
	
	*Order: Specials_Tank > Specials > Single zombie type = Survivor
		
	*Params:
		1. victim entity instance
		2. victim userid/index
		3. class-player attacker entity instance
		4. class-nonplayer attacker entity instance (always null for witch and common)
		5. attacker userid/index
		6. damage done to victim (if OnTakeDamage_Post_Infected is not included, always 0 for witch and common)
		7. damage type
		8. hit group
		
	*Example:
		::EventLib.OnDeath.Smoker.FUNC_NAME <- function(victim, victim_id, attacker_player, attacker_entity, attacker_index, damage, damage_type, hitgroup)
		{
			//do something...
		}
*/

if("OnDeath" in EventLib)
{
	::EventLib.OnDeath.Smoker.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Smoker Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Smoker: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Boomer.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Boomer Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Boomer: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Hunter.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Hunter Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Hunter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Spitter.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Spitter Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Spitter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Jockey.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Jockey Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Jockey: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Charger.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Charger Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Charger: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Witch.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Witch Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Witch: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Common.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Common Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Common: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Tank.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Tank Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Survivor.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Survivor Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.L4D1Survivor.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.L4D1Survivor Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.L4D1Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Specials.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Specials Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Specials: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath.Specials_Tank.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath.Specials_Tank Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath.Specials_Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
}

/*
	On Death Pre Events
	*Note:
		Fire when a infected/survivor is about to dead.
		Damage types: https://developer.valvesoftware.com/wiki/Damage_types
	
	*Order: Specials_Tank > Specials > Single zombie type = Survivor
		
	*Params:
		1. victim entity instance
		2. victim userid/index
		3. class-player attacker entity instance
		4. class-nonplayer attacker entity instance (always null for witch and common)
		5. attacker userid/index
		6. damage done to victim
		7. damage type
		8. hit group
		
	*Example:
		::EventLib.OnDeath_Pre.Smoker.FUNC_NAME <- function(victim, victim_id, attacker_player, attacker_entity, attacker_index, damage, damage_type, hitgroup)
		{
			//do something...
		}
*/

if("OnDeath_Pre" in EventLib)
{
	::EventLib.OnDeath_Pre.Smoker.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Smoker Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Smoker: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Boomer.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Boomer Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Boomer: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Hunter.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Hunter Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Hunter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Spitter.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Spitter Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Spitter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Jockey.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Jockey Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Jockey: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Charger.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Charger Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Charger: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Witch.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Witch Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Witch: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Common.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Common Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Common: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Tank.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Tank Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Survivor.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Survivor Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Specials.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Specials Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Specials: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnDeath_Pre.Specials_Tank.Debug <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
	{
		printl("OnDeath_Pre.Specials_Tank Time:" + Time());
		if(!AttackerPlayer)
			AttackerPlayer = "(null)";
		if(!AttackerEntity)
			AttackerEntity = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnDeath_Pre.Specials_Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + AttackerPlayer.tostring() + ", " + AttackerEntity.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
}

/*
	On Ability Use Events
	*Note:
		Fire when an infected uses their ability.
		
	*Params:
		1. player instance
		2. player userid
		
	*Example:
		::EventLib.OnAbilityUse.Smoker.FUNC_NAME <- function(player, player_id)
		{
			//do something...
		}
*/

if("OnAbilityUse" in EventLib)
{
	::EventLib.OnAbilityUse.Smoker.Debug <- function(Player, PlayerID)
	{
		printl("OnAbilityUse.Smoker Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnAbilityUse.Smoker: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnAbilityUse.Hunter.Debug <- function(Player, PlayerID)
	{
		printl("OnAbilityUse.Hunter Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnAbilityUse.Hunter: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnAbilityUse.Boomer.Debug <- function(Player, PlayerID)
	{
		printl("OnAbilityUse.Boomer Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnAbilityUse.Boomer: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnAbilityUse.Spitter.Debug <- function(Player, PlayerID)
	{
		printl("OnAbilityUse.Spitter Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnAbilityUse.Spitter: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnAbilityUse.Jockey.Debug <- function(Player, PlayerID)
	{
		printl("OnAbilityUse.Jockey Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnAbilityUse.Jockey: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnAbilityUse.Charger.Debug <- function(Player, PlayerID)
	{
		printl("OnAbilityUse.Charger Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnAbilityUse.Charger: " + Player.tostring() + ", " + PlayerID.tostring());
	}
	::EventLib.OnAbilityUse.Tank.Debug <- function(Player, PlayerID)
	{
		printl("OnAbilityUse.Tank Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnAbilityUse.Tank: " + Player.tostring() + ", " + PlayerID.tostring());
	}
}

/*
	On Shoved Events
	*Note:
		Fire when an infected or entity be shoved.
		
	*Params:
		1. victim entity instance
		2. victim userid/entity index
		3. shover entity instance
		4. shover userid
		
	*Examples:
		::EventLib.OnShoved.Smoker.FUNC_NAME <- function(victim, victim_id, shover, shover_id)
		{
			//do something...
		}
*/

if("OnShoved" in EventLib)
{
	::EventLib.OnShoved.Smoker.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Smoker Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Smoker: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Hunter.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Hunter Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Hunter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Boomer.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Boomer Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Boomer: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Spitter.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Spitter Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Spitter: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Jockey.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Jockey Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Jockey: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Charger.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Charger Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Charger: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Tank.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Tank Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Witch.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Witch Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Witch: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Common.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Common Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Common: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Survivor.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Survivor Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.L4D1Survivor.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.L4D1Survivor Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.L4D1Survivor: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Entity.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Entity Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Entity: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Specials.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Specials Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Specials: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
	::EventLib.OnShoved.Specials_Tank.Debug <- function(Victim, VictimID, Shover, ShoverID)
	{
		printl("OnShoved.Specials_Tank Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnShoved.Specials_Tank: " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Shover.tostring() + ", " + ShoverID.tostring());
	}
}

/*
	On Give Damage Events
	*Note:
		Fire when an entity is about to hurt another entity.
		To modify the damage value and its type, use the damagetable(params 10).
		The related post events will not fire if the damage value is modified to 0. (or less than 1?)
		If a Common is killed by shoving, the event will not fire. Use the related post event instead.
		Damage types: https://developer.valvesoftware.com/wiki/Damage_types
		
	*Order: Specials_Tank > Specials > Single zombie type = Survivor = Entity
		
	*Params:
		1. attacker entity instance
		2. attacker userid/entity index
		3. victim entity instance
		4. victim userid/entity index
		5. inflictor entity instance
		6. damage done to victim
		7. damage type
		8. weapon (entity instance) used by the attacker 
		9. position of damage (vector)
		10. damage table:
			DamageDone (float/integer)	: copyback variable for how much damage done
			DamageType (integer)		: copyback variable for what type of damage
		
	*Example:
		::EventLib.OnGiveDamage.Smoker.FUNC_NAME <- function(attacker, attacker_id, victim, victim_index, indlictor, damage, damage_type, weapon, damage_position, damagetable)
		{
			//do something...
			
			//modify damage and its type
			damagetable.DamageDone = 99
			damagetable.DamageType = 0
		}
*/

if("OnGiveDamage" in EventLib)
{
	::EventLib.OnGiveDamage.Entity.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Entity Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Entity: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Smoker.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Smoker Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Smoker: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Boomer.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Boomer Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Boomer: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Hunter.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Hunter Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Hunter: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Spitter.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Spitter Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Spitter: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Jockey.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Jockey Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Jockey: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Charger.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Charger Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Charger: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Witch.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Witch Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Witch: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Common.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Common Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Common: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Tank.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Tank Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Tank: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Survivor.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Survivor Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Survivor: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.L4D1Survivor.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.L4D1Survivor Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.L4D1Survivor: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Specials.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Specials Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Specials: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	::EventLib.OnGiveDamage.Specials_Tank.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
	{
		printl("OnGiveDamage.Specials_Tank Time:" + Time());
		if(!Victim)
			Victim = "(null)";
		if(!Inflictor)
			Inflictor = "(null)";
		if(!Weapon)
			Weapon = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Specials_Tank: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
	}
	
	if("Smoker2" in ::EventLib.OnGiveDamage)
	{
		::EventLib.OnGiveDamage.Entity2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Entity2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Entity2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Smoker2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Smoker2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Smoker2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Boomer2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Boomer2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Boomer2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Hunter2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Hunter2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Hunter2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Spitter2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Spitter2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Spitter2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Jockey2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Jockey2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Jockey2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Charger2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Charger2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Charger2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Witch2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Witch2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Witch2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Common2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Common2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Common2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Tank2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Tank2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Tank2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Survivor2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Survivor2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Survivor2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.L4D1Survivor2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.L4D1Survivor2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.L4D1Survivor2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Specials2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Specials2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Specials2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
		::EventLib.OnGiveDamage.Specials_Tank2.Debug <- function(Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
		{
			printl("OnGiveDamage.Specials_Tank2 Time:" + Time());
			if(!Victim)
				Victim = "(null)";
			if(!Inflictor)
				Inflictor = "(null)";
			if(!Weapon)
				Weapon = "(null)";
			ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage.Specials_Tank2: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring() + ", " + Inflictor.tostring());
			ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + Weapon.tostring() + ", " + DamagePosition.tostring() + ", " + damagetable.tostring());
		}
	}
}

/*
	On Give Damage Post Events
	*Note:
		Fire when an entity hurts another entity.
		For Commons and Witches, damage has still not been taken here.
		Damage types: https://developer.valvesoftware.com/wiki/Damage_types
	
	*Order: Specials_Tank > Specials > Single zombie type = Survivor
		
	*Params:
		1. attacker entity instance
		2. attacker userid/entity index
		3. victim entity instance
		4. victim userid/entity index
		5. damage done to victim
		6. damage type
		7. hit group
		
	*Examples:
		::EventLib.OnGiveDamage.Smoker_Post.FUNC_NAME <- function(victim, victim_id, attacker, damage, damage_type, weapon, damage_position, hitgroup)
		{
			//do something...
		}
*/

if("OnGiveDamage_Post" in EventLib)
{
	::EventLib.OnGiveDamage_Post.Entity.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Entity Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Entity: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Smoker.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Smoker Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Smoker: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Boomer.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Boomer Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Boomer: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Hunter.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Hunter Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Hunter: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Spitter.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Spitter Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Spitter: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Jockey.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Jockey Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Jockey: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Charger.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Charger Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Charger: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Witch.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Witch Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Witch: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Tank.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Tank Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Tank: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Common.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Common Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Common: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Survivor.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Survivor Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Survivor: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.L4D1Survivor.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.L4D1Survivor Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.L4D1Survivor: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Specials.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Specials Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Specials: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
	::EventLib.OnGiveDamage_Post.Specials_Tank.Debug <- function(Attacker, AttackerID, Victim, VictimID, Damage, DamageType, HitGroup)
	{
		printl("OnGiveDamage_Post.Specials_Tank Time:" + Time());
		if(!Attacker)
			Attacker = "(null)";
		if(!Victim)
			Victim = "(null)";
		ClientPrint(null, HUD_PRINTTALK, "OnGiveDamage_Post.Specials_Tank: " + Attacker.tostring() + ", " + AttackerID.tostring() + ", " + Victim.tostring() + ", " + VictimID.tostring());
		ClientPrint(null, HUD_PRINTTALK,  Damage.tostring() + ", " + DamageType.tostring() + ", " + HitGroup.tostring());
	}
}

/*
	On Chat Triggers Events
	*Note:
		Fire when a player says a word starting with ! or /.
		
	*Params:
		1. player entity instance
		2. player userid
		3. arguments (an array)
		4. length of arguments 
		5. original text
		
	*Example:
		::EventLib.OnChatTriggers.Player.FUNC_NAME <- function(player, player_id, args, length, text)
		{
			//do something...
		}
*/

if("OnChatTriggers" in EventLib)
{
	::EventLib.OnChatTriggers.Player.Debug <- function(Player, PlayerID, args, length, text)
	{
		printl("OnChatTriggers.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnChatTriggers.Player: " + Player.tostring() + ", " + PlayerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, args.tostring() + ", " + length.tostring() + ", " + text.tostring());
	}
}

/*
	On Joined Events
	*Note:
		Fire when a player is joining server.
		
	*Params:
		1. player entity instance
		2. player userid
		3. player's IP
		4. player's xuid
		
	*Example:
		::EventLib.OnJoined.Player.FUNC_NAME <- function(player, player_id, IP, xuid)
		{
			//do something...
		}
*/

if("OnJoined" in EventLib)
{
	::EventLib.OnJoined.Player.Debug <- function(Player, PlayerID, IP, xuid)
	{
		printl("OnJoined.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnJoined.Player: " + Player.tostring() + ", " + PlayerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, IP.tostring() + ", " + xuid.tostring());
	}
}

/*
	On Connected Events
	*Note:
		Fire when a player connected to server.
		
	*Params:
		1. player entity instance
		2. player userid
		
	*Example:
		::EventLib.OnConnected.Player.FUNC_NAME <- function(player, player_id)
		{
			//do something...
		}
*/

if("OnConnected" in EventLib)
{
	::EventLib.OnConnected.Player.Debug <- function(Player, PlayerID)
	{
		printl("OnConnected.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnConnected.Player: " + Player.tostring() + ", " + PlayerID.tostring());
	}
}

/*
	On Disconnected Events
	*Note:
		Fire when a player disconnected from server.
		
	*Params:
		1. player entity instance
		2. player userid
		3. disconnect reason
		
	*Example:
		::EventLib.OnDisconnected.Player.FUNC_NAME <- function(player, player_id, reason)
		{
			//do something...
		}
*/

if("OnDisconnected" in EventLib)
{
	::EventLib.OnDisconnected.Player.Debug <- function(Player, PlayerID, reason)
	{
		printl("OnDisconnected.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnDisconnected.Player: " + Player.tostring() + ", " + PlayerID.tostring() + ", " + reason.tostring());
	}
}

/*
	On OnConsoleCommand Events
	*Note:
		Fire when a user does a scripted_user_func argument at console.
		
	*Params:
		1. player entity instance
		2. player userid
		3. arguments (an array)
		4. length of arguments
		5. original argument
		
	*Example:
		::EventLib.OnConsoleCommand.Player.FUNC_NAME <- function(player, player_id, args, length)
		{
			//do something...
		}
*/

if("OnConsoleCommand" in EventLib)
{
	::EventLib.OnConsoleCommand.Player.Debug <- function(Player, PlayerID, args, length, arg)
	{
		printl("OnConsoleCommand.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnConsoleCommand.Player: " + Player.tostring() + ", " + PlayerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, args.tostring() + ", " + length.tostring() + ", " + arg.tostring());
	}
}

/*
	On Bash Events
	*Note:
		Fire when a melee bash (shove) is used.
		Returns these values:
		ALLOW_BASH_ALL - normal melee behavior
		ALLOW_BASH_NONE - do nothing at all
		ALLOW_BASH_PUSHONLY - applies physics push but deals no damage (including prevention of insta-kill ambush behavior)
		
	*Params:
		1. attacker player instance
		2. attacker userid
		3. victim player instance
		4. victim entity instance
		5. victim userid/entity index
		
	*Example:
		::EventLib.OnBash.Player.FUNC_NAME <- function(attacker, attackerid, victim_player, victim_entity, victim_index)
		{
			//do something...
		}
*/

if("OnBash" in EventLib)
{
	::EventLib.OnBash.Player.Debug <- function(Attacker, AttackerID, VictimPlayer, VictimEntity, VictimID)
	{
		if(!Attacker)
			Attacker = "(null)";
		if(!VictimPlayer)
			VictimPlayer = "(null)";
		if(!VictimEntity)
			VictimEntity = "(null)";
		printl("OnBash.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnBash.Player: " + Attacker.tostring() + ", " + AttackerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, VictimPlayer.tostring() + ", " + VictimEntity.tostring() + ", " + VictimID.tostring());
	}
}

/*
	On Bot Query Events
	*Note:
		Controls survivor bot behavior. Only one known flag is supported.
		BOT_QUERY_NOTARGET - Fired when a bot wants to bash a prop. Returning false disallows the bashing.
		
	*Params:
		1. entity instance
		2. entity index
		3. query flag
		4. default value
		
	*Example:
		::EventLib.OnBotQuery.Player.FUNC_NAME <- function(entity, entity_index, query_flag, default_value)
		{
			//do something...
		}
*/

if("OnBotQuery" in EventLib)
{
	::EventLib.OnBotQuery.Player.Debug <- function(Entity, EntityIndex, QueryFlag, DefaultValue)
	{
		if(!Entity)
			Entity = "(null)";
		printl("OnBotQuery.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnBotQuery.Player: " + Entity.tostring() + ", " + EntityIndex.tostring());
		ClientPrint(null, HUD_PRINTTALK, QueryFlag.tostring() + ", " + DefaultValue.tostring());
	}
}

/*
	Can Pickup Object Events
	*Note:
		Decides whether a given prop should be pickupable (HL2 style). 
		Returning true makes the players able to pick up the object. 
		Only functional for server side props. If this is defined, it must return true for the PickupObject() ::to <- functionwork.
		
	*Params:
		1. entity instance
		2. entity index
		3. entity classname
		
	*Example:
		::EventLib.CanPickupObject.Player.FUNC_NAME <- function(entity, entityIndex, classname)
		{
			//do something...
		}
*/

if("CanPickupObject" in EventLib)
{
	::EventLib.CanPickupObject.Player.Debug <- function(Entity, EntityIndex, Classname)
	{
		printl("CanPickupObject.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "CanPickupObject.Player: " + Entity.tostring() + ", " + EntityIndex.tostring());
		ClientPrint(null, HUD_PRINTTALK, Classname.tostring());
	}
}

/*
	Intercept Chat Events
	*Note:
		Fire on all chat messages. 
		Returning false prevent other players from seeing the chat message except for the player who entered it.
		
	*Params:
		1. player instance
		2. player userid
		3. text
		4. massage - (Survivor) player name: text
		
	*Example:
		::EventLib.InterceptChat.Player.FUNC_NAME <- function(player, player_id, text, message)
		{
			//do something...
		}
*/

if("InterceptChat" in EventLib)
{
	::EventLib.InterceptChat.Player.Debug <- function(Player, PlayerID, text, message)
	{
		printl("InterceptChat.Player Time:" + Time());
		ClientPrint(null, HUD_PRINTTALK, "InterceptChat.Player: " + Player.tostring() + ", " + PlayerID.tostring());
		ClientPrint(null, HUD_PRINTTALK, text.tostring());
		ClientPrint(null, HUD_PRINTTALK, message.tostring());
	}
}

/*
	On Change Finale Stage Events
	*Note:
		Fire when finale stage changes.
		Called right before OnBeginCustomFinaleStage.
	
	*Params:
		1. finale type.
		2. finale stage type. FINALE_ prefixed, enumeration.
		
	*Example:
		::EventLib.OnChangeFinaleStage.Scanner.FUNC_NMAE <- function(finale_type, stage_type)
		{
			//do something...
		}
*/

if("OnChangeFinaleStage" in EventLib)
{
	::EventLib.OnChangeFinaleStage.Finale.Debug <- function(finale_type, stage_type)
	{
		printl("OnChangeFinaleStage.Finale Time: " + Time());
		ClientPrint(null, HUD_PRINTTALK, "OnChangeFinaleStage.Finale: " + finale_type.tostring() + ", " + stage_type.tostring());
	}
}