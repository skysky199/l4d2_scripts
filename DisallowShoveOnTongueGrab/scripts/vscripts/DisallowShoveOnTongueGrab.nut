/*
	Disallow Shove on Tongue Grab by skysky199 (STEAM_1:0:56199937)
*/

::DisallowShoveOnTongueGrab <-
{
	NextShoveTime = {}
}

::DisallowShoveOnTongueGrabEvents <-
{
	OnGameEvent_tongue_grab = function (params)
	{
		local VictimID = params.victim;
		if(!this.rawin(VictimID))
		{
			local Victim = GetPlayerFromUserID(VictimID);
			if(!Victim)
				return;
			
			this[VictimID] <- NetProps.GetPropFloat(Victim, "m_flNextShoveTime");
			NetProps.SetPropFloat(Victim, "m_flNextShoveTime", Time() + 2.0);
		}
	}.bindenv(::DisallowShoveOnTongueGrab.NextShoveTime)
	
	OnGameEvent_tongue_release = function (params)
	{
		local VictimID = params.victim;
		if(this.rawin(VictimID))
		{
			local Victim = GetPlayerFromUserID(VictimID);
			if(!Victim)
				return;
			
			NetProps.SetPropFloat(Victim, "m_flNextShoveTime", this[VictimID]);
			
			delete this[VictimID];
		}
	}.bindenv(::DisallowShoveOnTongueGrab.NextShoveTime)
}

__CollectEventCallbacks(::DisallowShoveOnTongueGrabEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

