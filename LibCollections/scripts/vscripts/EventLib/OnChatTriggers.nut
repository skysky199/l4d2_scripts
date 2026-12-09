/*
	Event Lib - OnChatTriggers by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnChatTriggers" in ::EventLib)
	return;

::EventLib.OnChatTriggers <- 
{
	Player = {}
	
	GameEvents =
	{
		OnGameEvent_player_say = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if (!Player)
				return;
			
			local text = params.text;
			if (text == "")//when a client says "
				return;
			if (text[0] != '!' && text[0] != '/')
				return;
			
			text = text.slice(1, text.len());
			
			local args, length;
			local cmds = split(text, ";;");
			
			text = params.text;
			
			foreach(cmd in cmds)
			{
				if(cmd == null || cmd == "")
					continue;
				
				args = split(cmd, " ");
				length = args.len();
				if(!length)
					return;
				
				if(args[0][0] == '!' || args[0][0] == '/')
				{
					args[0] = args[0].slice(1, args[0].len());
					if(args[0] == "")
						continue;
				}
				
				foreach(func in this.Player)
					func(Player, userid, args, length, text);
			}
		}
	}
}

::EventLib.OnChatTriggers.GameEvents.OnGameEvent_player_say = ::EventLib.OnChatTriggers.GameEvents.OnGameEvent_player_say.bindenv(::EventLib.OnChatTriggers);

__CollectEventCallbacks(::EventLib.OnChatTriggers.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

