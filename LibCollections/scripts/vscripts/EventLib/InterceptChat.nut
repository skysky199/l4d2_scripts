/*
	Event Lib - InterceptChat by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("InterceptChat" in ::EventLib)
	return;

::EventLib.InterceptChat <- 
{
	Player = {}
	/*
	GameEvents =
	{
		
	}
	*/
	RootFunc = function (message, speaker)
	{
		local id = speaker.GetPlayerUserId();
		
		local pos = message.find(": ");
		local text = message.slice(pos+1, message.len());
		
		local ret = true;
		foreach(func in this.Player)
		{
			if(!func(speaker, id, text, message))
				ret = false;
		}
		
		return ret;
	}
}//InterceptChat End

::EventLib.InterceptChat.RootFunc = ::EventLib.InterceptChat.RootFunc.bindenv(::EventLib.InterceptChat);

//__CollectEventCallbacks(::EventLib.InterceptChat.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);