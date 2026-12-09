/*
	Spitter Goo Elevator No Damage by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D2] Spitter Goo Elevator No Damage
*	Author	:	gvazdas
*	Descrp	:	Prevent spitter goo from damaging players on elevators.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2844486
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=gvazdas
*/

IncludeScript("EventLib/OnTakeDamage");

::EventLib.OnTakeDamage.Survivor.SpitterGooElevatorNoDamage <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!(DamageType & DMG_RADIATION))
		return;
	
	local GroundEntity = NetProps.GetPropEntity(Victim, "m_hGroundEntity");
	if(!GroundEntity)
		return;
	else if(GroundEntity.GetClassname() != "func_elevator")
		return;
	
	damagetable.DamageDone = 0.0;
}