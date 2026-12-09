/*
	Event Lib - CanPickupObject by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("CanPickupObject" in ::EventLib)
	return;

::EventLib.CanPickupObject <- 
{
	Player = {}
	/*
	GameEvents =
	{
		
	}
	*/
	RootFunc = function (object)
	{
		local classname = object.GetClassname();
		local index = object.GetEntityIndex();
		
		local ret = true;
		foreach(func in this.Player)
		{
			if(!func(object, index, classname))
				ret = false;
		}
		
		return ret;
	}
}//CanPickupObject End

::EventLib.CanPickupObject.RootFunc = ::EventLib.CanPickupObject.RootFunc.bindenv(::EventLib.CanPickupObject);

//__CollectEventCallbacks(::EventLib.CanPickupObject.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);