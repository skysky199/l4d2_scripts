/*
	Stop Bot Revival When Hurt by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage_Post_Player");

/*
::StopBotRevivalWhenHurt <-
{
	
}
*/

function EventLib::OnTakeDamage_Post::Survivor::StopBotRevivalWhenHurt (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(DamageType != DMG_CLUB)
		return;
	if(!Victim.IsIncapacitated())
		return;
	
	local Reviver = HelperLib.GetReviveOwner(Victim);
	if(!Reviver)
		return;
	if(!IsPlayerABot(Reviver))
		return;
	
	if(AttackerPlayer)
	{
		if(AttackerPlayer.GetZombieType() > 6)
			return;
		
		HelperLib.StopReviving(Reviver);
	}
	else if (AttackerEntity)
	{
		if(AttackerEntity.GetClassname() != "infected")
			return;
		
		HelperLib.StopReviving(Reviver);
	}
}