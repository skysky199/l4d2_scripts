/*
	Event Lib - OnChangeFinaleStage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnChangeFinaleStage" in ::EventLib)
	return;

IncludeScript("EventLib/OnFinaleStart");

::EventLib.OnChangeFinaleStage <- 
{
	Finale = {}
	
	RootFunc = function(num, type)
	{
		foreach(func in this.Finale)
			func(num, type);
	}
	
	/*
	GameEvents =
	{
		
	}
	*/
}//OnChangeFinaleStage End

::EventLib.OnChangeFinaleStage.RootFunc = ::EventLib.OnChangeFinaleStage.RootFunc.bindenv(::EventLib.OnChangeFinaleStage);

//__CollectEventCallbacks(::EventLib.OnChangeFinaleStage.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);