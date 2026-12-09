/*
	Tongue Release Feature Modifier by skysky199 (STEAM_1:0:56199937)
*/

::TongueReleaseFeatureModifier <-
{
	tongue_release_fatigue_penalty = 2500.0
}

::TongueReleaseFeatureModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		TongueReleaseFeatureModifier.tongue_release_fatigue_penalty <- Convars.GetFloat("tongue_release_fatigue_penalty");
		
		DoEntFire("!self", "RunScriptCode", "DirectorScript.TongueReleaseFeatureModifier.tongue_release_fatigue_penalty <- Convars.GetFloat(\"tongue_release_fatigue_penalty\");", 1.0, null, Entities.First());
		
		//TongueReleaseFeatureModifierEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_tongue_release = function (params)
	{
		local Player = "victim" in params ? GetPlayerFromUserID(params.victim) : null;
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		
		DoEntFire("!self", "RunScriptCode", @"
		if(NetProps.GetPropFloat(self, ""m_flStamina"") > DirectorScript.TongueReleaseFeatureModifier.tongue_release_fatigue_penalty)
			NetProps.SetPropFloat(self, ""m_flStamina"", DirectorScript.TongueReleaseFeatureModifier.tongue_release_fatigue_penalty);", 0.01, null, Player);
	}
}

__CollectEventCallbacks(::TongueReleaseFeatureModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);