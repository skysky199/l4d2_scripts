/*
	Force Third-Person View on Flying by skysky199 (STEAM_1:0:56199937)
*/

::ForceThirdPersonViewOnFlying <-
{
	ForceThird = function(player)
	{
		if(player.IsHangingFromLedge() || player.IsDead() || player.IsDying())
			return;
		if(NetProps.GetPropInt(player, "m_fFlags") & FL_ONGROUND)
			return;
		
		NetProps.SetPropFloat(player, "m_TimeForceExternalView", Time() + 1.5);
		
		DoEntFire("!self", "RunScriptCode", "::ForceThirdPersonViewOnFlying.ForceThird(self)", 0.1, null, player);
	}
}

::ForceThirdPersonViewOnFlyingEvents <-
{
	OnGameEvent_player_hurt_concise = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		
		local AttackerID = params.attackerentid;
		if(AttackerID <= 0)
			return;
		if(AttackerID > 32)
			return;
		
		local Attacker = EntIndexToHScript(params.attackerentid);
		if(!Attacker)
			return;
		if(Attacker.GetZombieType() != 8)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::ForceThirdPersonViewOnFlying.ForceThird(self)", 0.1, null, Player);
	}
}

__CollectEventCallbacks(::ForceThirdPersonViewOnFlyingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);