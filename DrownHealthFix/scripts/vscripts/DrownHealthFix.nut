/*
	Drown Health Fix by skysky199 (STEAM_1:0:56199937)
*/

/*
::DrownHealthFix <-
{
	
}
*/

::DrownHealthFixEvents <-
{
	OnGameEvent_player_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
		{
			NetProps.SetPropInt(Player, "m_idrowndmg", -99999999);
			NetProps.SetPropInt(Player, "m_idrownrestored", 0);
		}
	}
}

__CollectEventCallbacks(::DrownHealthFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);