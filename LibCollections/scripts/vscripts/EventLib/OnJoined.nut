/*
	Event Lib - OnJoined by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnJoined" in ::EventLib)
	return;

IncludeScript("TimerLib/TimerLib");

::EventLib.OnJoined <- 
{
	Player = {}
	
	GameEvents =
	{
		OnGameEvent_player_connect = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			
			if(!Player)
			{
				if(!("_timeout" in params))
					params._timeout <- 60;
				
				params._timeout--;
				if(params._timeout >= 0)
					::TimerLib.AddTimer(1.0, this.GameEvents.OnGameEvent_player_connect, params);
				return;
			}
			
			local IP = "address" in params ? params.address : null;
			local xuid = "xuid" in params ? params.xuid : null;
			
			foreach (func in this.Player)
				func(Player, userid, IP, xuid);
		}
	}
}

::EventLib.OnJoined.GameEvents.OnGameEvent_player_connect = ::EventLib.OnJoined.GameEvents.OnGameEvent_player_connect.bindenv(::EventLib.OnJoined);

__CollectEventCallbacks(::EventLib.OnJoined.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

