/*
	Shotgun Headshot Damage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnTakeDamage");

function EventLib::OnTakeDamage::Specials::ShotgunHeadshot (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_BLAST)
		return;
	if(DamageType & DMG_BUCKSHOT)
	{
		local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
		
		if(HitGroup == 1)
		{
			damagetable.DamageDone *= 4.0;
			damagetable.DamageType = damagetable.DamageType | DMG_HEADSHOT;
		}
	}
}