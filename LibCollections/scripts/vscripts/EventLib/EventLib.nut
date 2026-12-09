/*
	Event Lib by skysky199 (STEAM_1:0:56199937)
*/

if("EventLib" in getroottable())
	return;

IncludeScript("ConstantLib/ConstantLib");

::EventLib <- 
{
	Cache = 
	{
		_TakeDamage_Weapon = {} //Players are attacked by what weapon.
		_TakeDamage_Inflictor = {} //Players are attacked by who or what thing.
		_TakeDamage_Health = {} //Players' health before taking damage. (For survivors and specials only)
		_TakeDamage_TempHealth = {} //Players' temp health before taking damage. (For survivors only)
		_TakeDamage_DamagePosition = {} //Players are attacked on their bodies at.
		
		_LastDamageAmount = {}//Store how much damage the entity (non-player) last took.
		
		_GiveDamage_Weapon = {} //Weapons used by the attacker.
		_GiveDamage_DamagePosition = {} //Attackers attack on victims' bodies at.
	}
}
printl(format("Loaded EventLib version %d", 20261209));