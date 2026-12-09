/*
	Allow Jumping When Hurt by skysky199 (STEAM_1:0:56199937)
*/

::AllowJumpingWhenHurtEvents <-
{
	OnGameEvent_player_hurt_concise = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		
		NetProps.SetPropFloat(Player, "m_jumpSupressedUntil", 0.0);
    }
}

__CollectEventCallbacks(::AllowJumpingWhenHurtEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);