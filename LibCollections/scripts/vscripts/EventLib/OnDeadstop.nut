/*
	Event Lib - OnDeadstop by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");
	
if ("OnDeadstop" in ::EventLib)
	return;

IncludeScript("EventLib/OnAbilityUse");
IncludeScript("EventLib/OnShoved");

::EventLib.OnDeadstop <-
{
	Hunter = {}
	Jockey = {}
	
	_HasShoved = {} //If the hunter/jockey is deadstopped, clear at the start of ability.
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._HasShoved.clear();
		}
		
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._HasShoved)
			{
				this._HasShoved[bot] <- this._HasShoved[player];
				delete this._HasShoved[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._HasShoved)
			{
				this._HasShoved[player] <- this._HasShoved[bot];
				delete this._HasShoved[bot];
			}
		}
	}
	
}//OnDeadstop End

::EventLib.OnDeadstop.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnDeadstop.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnDeadstop);
::EventLib.OnDeadstop.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnDeadstop.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnDeadstop);
::EventLib.OnDeadstop.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnDeadstop.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnDeadstop);

::EventLib.OnAbilityUse.Hunter.EventLib_OnDeadstop <- function (player, playerid)
{
	if(playerid in this._HasShoved)
		delete this._HasShoved[playerid];
}.bindenv(::EventLib.OnDeadstop)

::EventLib.OnAbilityUse.Jockey.EventLib_OnDeadstop <- EventLib.OnAbilityUse.Hunter.EventLib_OnDeadstop;

::EventLib.OnShoved.Hunter.EventLib_OnDeadstop <- function (player, playerid, shover, shoverid)
{
	if(player.IsDead() || player.IsDying())
		return;
	if(playerid in this._HasShoved)
		return;
	
	//FL_ONGROUND, MOVETYPE_LADDER
	if (!(NetProps.GetPropEntity(player, "m_pounceVictim") || NetProps.GetPropInt(player, "m_fFlags") & 1 || NetProps.GetPropInt(player, "movetype") == 9))
	{
		this._HasShoved[playerid] <- true;
		
		foreach(func in this.Hunter)
			func(player, playerid, shover, shoverid);
	}
}.bindenv(::EventLib.OnDeadstop)

::EventLib.OnShoved.Jockey.EventLib_OnDeadstop <- function (player, playerid, shover, shoverid)
{
	if(player.IsDead() || player.IsDying())
		return;
	if(playerid in this._HasShoved)
		return;
		
	//FL_ONGROUND, MOVETYPE_LADDER
	if (!(NetProps.GetPropEntity(player, "m_jockeyVictim") || NetProps.GetPropInt(player, "m_fFlags") & 1 || NetProps.GetPropInt(player, "movetype") == 9))
	{
		this._HasShoved[playerid] <- true;
		
		foreach(func in this.Jockey)
			func(player, playerid, shover, shoverid);
	}
}.bindenv(::EventLib.OnDeadstop)

__CollectEventCallbacks(::EventLib.OnDeadstop.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);