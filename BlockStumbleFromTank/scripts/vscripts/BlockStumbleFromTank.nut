/*
	Block Stumble From Tank by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventEx/EventEx");
IncludeScript("EventEx/EventEx/OnTakeDamage");

::BlockStumbleFromTank <-
{
	
}

::BlockStumbleFromTankEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		
		BlockStumbleFromTankEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::BlockStumbleFromTankEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventEx::OnTakeDamage::Survivor::BlockStumbleFromTank (Victim, VictimIndex, AttackerPlayer, AttackerEntity, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType != DMG_CLUB)
		return;
	if(!Inflictor)
		return;
	if(!AttackerPlayer)
		return;
	if(AttackerPlayer.GetZombieType() != 8)
		return;
	if(Victim.IsDead() || Victim.IsDying() || Victim.IsIncapacitated() || Victim.IsHangingFromLedge())
		return;
	
	local Origin = Victim.GetOrigin();
	local Velocity = Victim.GetVelocity();
	
	local delay = function ()
	{
		if(Victim.IsValid())
		{
			if(Victim.IsDead() || Victim.IsDying() || Victim.IsIncapacitated() || Victim.IsHangingFromLedge())
				return;
			
			Victim.SetModel(Victim.GetModelName());
			Victim.SetVelocity(Velocity);
			Victim.SetOrigin(Origin);
		}
	}
	
	HelperLib.RequestFrame(delay);
}