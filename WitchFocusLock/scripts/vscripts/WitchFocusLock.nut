/*
	Witch Focus Lock by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

Convars.SetValue("z_witch_allow_change_victim", 0);

::WitchFocusLock <-
{
	Redirect = function(witch)
	{
		local witchid = witch.GetEntityIndex();
		if(witchid in this.FirstHarasser)
		{
			local userid = this.FirstHarasser[witchid];
			local harasser = GetPlayerFromUserID(userid);
			if(!harasser)
				return;
			if(!harasser.IsSurvivor())
				return;
			
			::HelperLib.ForceWitchAttack(witch, harasser);
		}
	}
	
	FirstHarasser = {}
	
	vomitjar_radius_sqr = 48400.0
}

::WitchFocusLockEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", @"
		::WitchFocusLock.vomitjar_radius_sqr <- pow(Convars.GetFloat(""vomitjar_radius"") * 2.0, 2.0)
		", 1.0, null, Entities.First());
		
		WitchFocusLockEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_witch_spawn = function (params)
    {
		local witchid = params.witchid;
		if(witchid in this.FirstHarasser)
			delete this.FirstHarasser[witchid];
		
		local Witch = EntIndexToHScript(witchid);
		if(!Witch)
			return;
		
		EntityOutputs.AddOutput(Witch, "OnIgnite", "!self", "RunScriptCode", "::WitchFocusLock.Redirect(self)", 0.0, -1);
    }.bindenv(::WitchFocusLock)
	
	OnGameEvent_witch_killed = function (params)
    {
		local witchid = params.witchid;
		if(witchid in this.FirstHarasser)
			delete this.FirstHarasser[witchid];
    }.bindenv(::WitchFocusLock)
	
	OnGameEvent_witch_harasser_set = function (params)
    {
		local witchid = params.witchid;
		if(witchid in this.FirstHarasser)
			return;
		
		this.FirstHarasser[witchid] <- params.userid;
    }.bindenv(::WitchFocusLock)
	
	OnGameEvent_player_bot_replace = function (params)
    {
		local player = params.player;
		local bot = params.bot;
		
		foreach(w, h in this.FirstHarasser)
		{
			if(h == player)
				this.FirstHarasser[w] = bot;
		}
    }.bindenv(::WitchFocusLock)
	
	OnGameEvent_bot_player_replace = function (params)
    {
		local player = params.player;
		local bot = params.bot;
		
		foreach(w, h in this.FirstHarasser)
		{
			if(h == bot)
				this.FirstHarasser[w] = player;
		}
    }.bindenv(::WitchFocusLock)
}

__CollectEventCallbacks(::WitchFocusLockEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnEntitySpawned.Scanner.WitchFocusLock <- function(Entity, EntityIndex, Classname)
{
	if(Classname != "info_goal_infected_chase")
		return;
	
	local pos = Entity.GetOrigin();
	local witch;
	foreach(w, h in this.FirstHarasser)
	{
		witch = EntIndexToHScript(w);
		if(!witch)
			continue;
		
		if((witch.GetOrigin() - pos).LengthSqr() <= this.vomitjar_radius_sqr)
		{
			this.Redirect(witch);
		}
	}
}.bindenv(::WitchFocusLock)