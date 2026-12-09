/*
	Common Infected No Collision On Death by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnDeath");

function EventLib::OnDeath::Common::CommonNoCollisionOnDeath (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	NetProps.SetPropInt(Victim, "m_CollisionGroup", 16); //COLLISION_GROUP_DISSOLVING
}