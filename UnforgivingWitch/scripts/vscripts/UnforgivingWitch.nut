/*
	Unforgiving Witch by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::UnforgivingWitch <-
{
	FirstHarasser = {}
}

::UnforgivingWitchEvents <-
{
	OnGameEvent_witch_spawn = function (params)
    {
		local witchid = params.witchid;
		if(witchid in this.FirstHarasser)
			delete this.FirstHarasser[witchid];
    }.bindenv(::UnforgivingWitch)
	
	OnGameEvent_witch_killed = function (params)
    {
		local witchid = params.witchid;
		if(witchid in this.FirstHarasser)
			delete this.FirstHarasser[witchid];
    }.bindenv(::UnforgivingWitch)
	
	OnGameEvent_witch_harasser_set = function (params)
    {
		local witchid = params.witchid;
		if(witchid in this.FirstHarasser)
			return;
		
		this.FirstHarasser[witchid] <- params.userid;
    }.bindenv(::UnforgivingWitch)
	
	OnGameEvent_player_bot_replace = function (params)
    {
		local player = params.player;
		local bot = params.bot;
		
		foreach(w, h in this.FirstHarasser)
		{
			if(h == player)
				this.FirstHarasser[w] = bot;
		}
    }.bindenv(::UnforgivingWitch)
	
	OnGameEvent_bot_player_replace = function (params)
    {
		local player = params.player;
		local bot = params.bot;
		
		foreach(w, h in this.FirstHarasser)
		{
			if(h == bot)
				this.FirstHarasser[w] = player;
		}
    }.bindenv(::UnforgivingWitch)
	
	OnGameEvent_player_incapacitated = function (params)
    {
		if(!("attackerentid" in params))
			return;
		
		local witchid = params.attackerentid;
		
		if(witchid in this.FirstHarasser)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			if(!Player.IsSurvivor())
				return;
			
			local Witch = EntIndexToHScript(witchid);
			if(!Witch)
				return;
			
			if(userid == this.FirstHarasser[witchid])
				return;
			
			//Game will crash if no delay.
			::HelperLib.RequestFrame(function(scope)
			{
				if(witchid in scope)
				{
					local Harasser = GetPlayerFromUserID(scope[witchid]);
					if(!Harasser)
						return;
					if(!Harasser.IsSurvivor())
						return;
					
					::HelperLib.ForceWitchAttack(self, Harasser);
				}
			}, this.FirstHarasser, Witch);
		}
    }.bindenv(::UnforgivingWitch)
	
	OnGameEvent_player_death = function (params)
	{
		if("userid" in params)
			this.OnGameEvent_player_incapacitated(params);
	}
}

__CollectEventCallbacks(::UnforgivingWitchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);