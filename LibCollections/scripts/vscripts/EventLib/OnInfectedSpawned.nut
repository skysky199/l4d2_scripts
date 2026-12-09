/*
	Event Lib - OnInfectedSpawned by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnInfectedSpawned" in ::EventLib)
	return;

IncludeScript("EventLib/OnEntitySpawned");

::EventLib.OnInfectedSpawned <- 
{	
	Scanner = {}
	/*
	GameEvents =
	{
		
	}
	*/
	
}//OnInfectedSpawned End

::EventLib.OnEntitySpawned.Scanner.OnInfectedSpawned <- function (Entity, EntityIndex, Classname)
{
	if(Classname == "infected")
	{
		local gender = NetProps.GetPropInt(Entity, "m_Gender");
		
		foreach(func in this.Scanner)
			func(Entity, EntityIndex, gender);
	}
}.bindenv(::EventLib.OnInfectedSpawned)

//__CollectEventCallbacks(::EventLib.OnInfectedSpawned.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);