/*
	Adrenaline Revive Takeover by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::AdrenalineReviveTakeover <-
{
	survivor_revive_duration_adrenaline = 2.5
}

::AdrenalineReviveTakeoverEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", @"
		::AdrenalineReviveTakeover.survivor_revive_duration_adrenaline <- Convars.GetFloat(""survivor_revive_duration"") * Convars.GetFloat(""adrenaline_revive_speedup"");
		", 1.0, null, Entities.First());
		
		AdrenalineReviveTakeoverEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::AdrenalineReviveTakeoverEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.AdrenalineReviveTakeover <- function(Player, PlayerID, Button)
{
	if(Button & IN_USE)
	{
		if(!Player.IsAdrenalineActive())
			return;
		
		local Potential = ::HelperLib.GetLookingEntity(Player);
		if(!Potential)
			return;
		if(!Potential.IsPlayer())
			return;
		if(!Potential.IsIncapacitated())
			return;
		
		local Owner = NetProps.GetPropEntity(Potential, "m_reviveOwner");
		if(!Owner)
			return;
		if(Owner == Player)
			return;
		
		local Remain = NetProps.GetPropFloat(Owner, "m_flProgressBarDuration") - Time() + NetProps.GetPropFloat(Owner, "m_flProgressBarStartTime");
		if(Remain >= this.survivor_revive_duration_adrenaline)
		{
			::HelperLib.StopReviving(Owner);
		}
	}
}.bindenv(::AdrenalineReviveTakeover)