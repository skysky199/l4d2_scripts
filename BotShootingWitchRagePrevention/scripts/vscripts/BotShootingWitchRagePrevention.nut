/*
	Bot Shooting Witch Rage Prevention by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage");

::EventLib.OnTakeDamage.Witch.BotShootingWitchRagePrevention <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!(DamageType & DMG_BULLET))
		return;
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	if(!IsPlayerABot(AttackerPlayer))
		return;
	if((Victim.GetOrigin() - AttackerPlayer.GetOrigin()).LengthSqr() <= 22500.0)
		return;
	
	if(NetProps.GetPropFloat(Victim, "m_rage") < 1.0)
	{
		damagetable.DamageDone = -1.0;
	}
}