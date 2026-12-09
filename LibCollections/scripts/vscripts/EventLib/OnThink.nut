/*
	Event Lib - OnThink by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnThink" in ::EventLib)
	return;

::EventLib.OnThink <- 
{
	Scanner = {}
	
	_IsLoaded = false
	_Initialize = function()
	{
		this._IsLoaded = true;
		
		if(Entities.FindByName(null, "EventLib_OnThink"))
			return;
		
		local timethinker = SpawnEntityFromTable("info_target", {targetname = "EventLib_OnThink"})
		if(timethinker.ValidateScriptScope())
		{
			timethinker.GetScriptScope().funcs <- ::EventLib.OnThink.Scanner;
			timethinker.GetScriptScope().Think <- function()
			{
				foreach(func in this.funcs)
					func();
				return 0.01;
			}
			
			AddThinkToEnt(timethinker, "Think");
		}
	}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			DoEntFire("!self", "RunScriptCode", "::EventLib.OnThink._IsLoaded = false", 1.0, null, Entities.First());
		}
		
		OnGameEvent_round_end = function (params)
		{
			::EventLib.OnThink._IsLoaded = false;
		}
	}
}//OnThink End

::EventLib.OnThink._Initialize();

__CollectEventCallbacks(::EventLib.OnThink.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);