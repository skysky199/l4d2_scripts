/*
	Prevent Common Headshot Instant Kill by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage");

function EventLib::OnTakeDamage::Common::PreventCommonHeadshotInstantKill (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_HEADSHOT)
	{
		NetProps.SetPropInt(Victim, "m_LastHitGroup", 2);
	}
}