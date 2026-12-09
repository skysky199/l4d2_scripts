/*
	Event Lib - OnBotQuery by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnBotQuery" in ::EventLib)
	return;

::EventLib.OnBotQuery <- 
{
	Player = {}
	/*
	GameEvents =
	{
		
	}
	*/
	RootFunc = function (queryflag, entity, defaultvalue)
	{
		local index = entity.GetEntityIndex();
		local ret = true;
		foreach(func in this.Player)
		{
			if(!func(entity, index, queryflag, defaultvalue))
				ret = false;
		}
		
		return ret;
	}
}//OnBotQuery End

::EventLib.OnBotQuery.RootFunc = ::EventLib.OnBotQuery.RootFunc.bindenv(::EventLib.OnBotQuery);

//__CollectEventCallbacks(::EventLib.OnBotQuery.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);