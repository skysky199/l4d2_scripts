/*
	Event Lib - OnConnected by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnConnected" in ::EventLib)
	return;

::EventLib.OnConnected <- 
{
	Player = {}
	
	GameEvents =
	{
		OnGameEvent_player_connect_full = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(params.userid);
			
			if(Player)
			{
				foreach (func in this.Player)
					func(Player, userid);
			}
		}
	}
}

::EventLib.OnConnected.GameEvents.OnGameEvent_player_connect_full = ::EventLib.OnConnected.GameEvents.OnGameEvent_player_connect_full.bindenv(::EventLib.OnConnected);

__CollectEventCallbacks(::EventLib.OnConnected.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

