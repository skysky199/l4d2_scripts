/*
	Cache Lib - Is First Round by skysky199 (STEAM_1:0:56199937)
	
	Indicates if the current map is in the first round.
*/

IncludeScript("CacheLib/CacheLib");

if("IsFirstRound" in ::CacheLib)
	return;

::CacheLib.IsFirstRound <- true;

::CacheLib.IsFirstRoundEvents <-
{
	OnGameEvent_round_end = function (params)
	{
		::CacheLib.IsFirstRound = false;
	}
	OnGameEvent_map_transition = function (params)
	{
		::CacheLib.IsFirstRound = false;
	}
	OnGameEvent_mission_lost = function (params)
	{
		::CacheLib.IsFirstRound = false;
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		::CacheLib.IsFirstRound = false;
	}
}

__CollectEventCallbacks(::CacheLib.IsFirstRoundEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);