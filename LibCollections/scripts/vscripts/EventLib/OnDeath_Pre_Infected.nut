/*
	Event Lib - OnDeath_Pre_Infected by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnDeath_Pre")
IncludeScript("EventLib/OnTakeDamage_Post_Infected")

if ("EventLib_OnDeath_Pre" in ::EventLib.OnTakeDamage_Post.Witch)
	return;

::EventLib.OnTakeDamage_Post.Witch.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= Damage)
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Witch)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)

::EventLib.OnTakeDamage_Post.Common.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= Damage || (DamageType & 1073741824 && HitGroup == 1))//DMG_HEADSHOT
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Common)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)