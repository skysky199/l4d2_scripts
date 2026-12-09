/*
	Hunter Deadstop Stagger by skysky199 (STEAM_1:0:56199937)
*/

::HunterDeadstopStagger <-
{
	IsPouncing = {}
}

::HunterDeadstopStaggerEvents <-
{
	OnGameEvent_ability_use = function (params)
    {
		if(params.ability != "ability_lunge")
			return;
		
		this.IsPouncing[params.userid] <- true;
    }.bindenv(::HunterDeadstopStagger)
	
	OnGameEvent_pounce_end = function (params)
    {
		local userid = params.userid;
		
		if(userid in this.IsPouncing)
			delete this.IsPouncing[userid];
    }.bindenv(::HunterDeadstopStagger)
	
	OnGameEvent_player_shoved = function (params)
    {
		local userid = params.userid;
		local Victim = GetPlayerFromUserID(userid);
		if(!Victim)
			return;
		if(userid in this.IsPouncing)
		{
			delete this.IsPouncing[userid];
			
			if(Victim.GetZombieType() != 3)
				return;
			if(NetProps.GetPropInt(Victim, "m_fFlags") & 1)//FL_ONGROUND
				return;
			
			local Attacker = GetPlayerFromUserID(params.attacker);
			if(!Attacker)
				return;
			
			local start_pos = NetProps.GetPropVector(Victim, "m_pounceStartPosition");
			local pos = Victim.GetOrigin();
			
			local dist = (start_pos - pos).LengthSqr();
			local duration = 0.5 + dist * 0.0000045;
			if(duration > 7.77)
				duration = 7.77;
			
			Attacker.Stagger(start_pos);
			NetProps.SetPropFloat(Attacker, "m_staggerTimer.m_timestamp", Time() + duration);
		}
    }.bindenv(::HunterDeadstopStagger)
}

__CollectEventCallbacks(::HunterDeadstopStaggerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);