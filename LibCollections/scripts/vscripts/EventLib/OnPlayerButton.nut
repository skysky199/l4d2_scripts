/*
	Event Lib - OnPlayerButton by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnPlayerButton" in ::EventLib)
	return;

IncludeScript("EventLib/OnThink");

::EventLib.OnPlayerButton <- 
{	
	Press = {}
	Hold = {}
	Release = {}
	
	_MaxClients = 18
	_Cache = {} //Store players' userid and the last button pressed
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			this._MaxClients = getconsttable().MaxClients;
			this._Cache.clear();
		}
		OnGameEvent_player_team = function (params)
		{
			if(params.disconnect)
			{
				if(params.userid in this._Cache)
					delete this._Cache[params.userid];
			}
		}
	}
}//OnPlayerButton End

::EventLib.OnPlayerButton.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnPlayerButton.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnPlayerButton)
::EventLib.OnPlayerButton.GameEvents.OnGameEvent_player_team = ::EventLib.OnPlayerButton.GameEvents.OnGameEvent_player_team.bindenv(::EventLib.OnPlayerButton)

::EventLib.OnThink.Scanner.OnPlayerButton <- function ()
{
	local player, id, last, current, calculate;
	for(local i = 1; i <= this._MaxClients; i++)
	{
		player = PlayerInstanceFromIndex(i);
		if(!player)
			continue;
		
		id = player.GetPlayerUserId();
		if(!(id in this._Cache))
			this._Cache[id] <- 0;
		
		last = this._Cache[id];
		current = player.GetButtonMask();
		this._Cache[id] = current;
		
		calculate = (~last) & current;
		
		if(calculate)
		{
			foreach(func in this.Press)
				func(player, id, calculate);
		}
		
		if(current)
		{
			foreach(func in this.Hold)
				func(player, id, current);
		}
		
		calculate = last & (~current);
		
		if(calculate)
		{
			foreach(func in this.Release)
				func(player, id, calculate);
		}
	}
}.bindenv(::EventLib.OnPlayerButton)

__CollectEventCallbacks(::EventLib.OnPlayerButton.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);