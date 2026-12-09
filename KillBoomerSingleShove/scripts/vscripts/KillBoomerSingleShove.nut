/*
	Kill Boomer by Single Shove by skysky199 (STEAM_1:0:56199937)
*/

::KillBoomerSingleShoveEvents <-
{
	OnGameEvent_player_shoved = function (params)
    {
		if (!("userid" in params))
			return
			
        local Victim = GetPlayerFromUserID(params.userid);
		if(!Victim)
			return;
			
		local Attacker = GetPlayerFromUserID(params.attacker);
		if(!Attacker)
			return;
			
		if (Victim.GetZombieType() == 2)
			Victim.TakeDamage(250, 128, Attacker);
	}
}

__CollectEventCallbacks(::KillBoomerSingleShoveEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);