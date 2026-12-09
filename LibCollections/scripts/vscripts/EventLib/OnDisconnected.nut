/*
	Event Lib - OnDisconnected by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnDisconnected" in ::EventLib)
	return;

::EventLib.OnDisconnected <- 
{
	Player = {}
	
	GameEvents =
	{
		OnGameEvent_player_disconnect = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			
			if(Player)
			{
				local reason = "reason" in params ? params.reason : "";
				
				foreach (func in this.Player)
					func(Player, userid, reason);
			}
		}
	}
}

::EventLib.OnDisconnected.GameEvents.OnGameEvent_player_disconnect = ::EventLib.OnDisconnected.GameEvents.OnGameEvent_player_disconnect.bindenv(::EventLib.OnDisconnected);

__CollectEventCallbacks(::EventLib.OnDisconnected.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);