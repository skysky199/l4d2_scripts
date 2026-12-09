/*
	Force Third-Person View on Round End by skysky199 (STEAM_1:0:56199937)
*/

::ForceThirdPersonViewOnRoundEndEvents <-
{
	OnGameEvent_map_transition = function (params)
	{
		this.OnGameEvent_mission_lost({});
	}
	
	OnGameEvent_round_end = function (params)
	{
		this.OnGameEvent_mission_lost({});
	}
	
	OnGameEvent_mission_lost = function (params)
	{
		local player;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(IsPlayerABot(player))
				continue;
			
			NetProps.SetPropFloat(player, "m_TimeForceExternalView", Time() + 30.0);
		}
		
		this.OnGameEvent_mission_lost = function (params){}
	}
}

__CollectEventCallbacks(::ForceThirdPersonViewOnRoundEndEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);