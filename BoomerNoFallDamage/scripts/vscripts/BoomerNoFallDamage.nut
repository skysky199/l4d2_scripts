/*
	Boomer No Fall Damage by skysky199 (STEAM_1:0:56199937)
*/

/*
::BoomerNoFallDamage <-
{
}
*/
::BoomerNoFallDamageEvents <-
{
	OnGameEvent_player_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!IsPlayerABot(Player))
			return;
		if(Player.GetZombieType() != 2)
			return;
		
		DoEntFire("!self", "IgnoreFallDamageWithoutReset", "9999.0", 0.0, null, Player);
	}
}

__CollectEventCallbacks(::BoomerNoFallDamageEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);