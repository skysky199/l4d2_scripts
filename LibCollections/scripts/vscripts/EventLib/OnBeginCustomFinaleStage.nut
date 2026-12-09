/*
	Event Lib - OnBeginCustomFinaleStage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnBeginCustomFinaleStage" in ::EventLib)
	return;

IncludeScript("EventLib/OnFinaleStart");

::EventLib.OnBeginCustomFinaleStage <- 
{
	Scanner = {}
	
	RootFunc = function(num, type)
	{
		foreach(func in this.Scanner)
			func(num, type);
	}
	
	/*
	GameEvents =
	{
		
	}
	*/
}

::EventLib.OnBeginCustomFinaleStage.RootFunc = ::EventLib.OnBeginCustomFinaleStage.RootFunc.bindenv(::EventLib.OnBeginCustomFinaleStage);

::EventLib.OnFinaleStart.Scanner.OnBeginCustomFinaleStage <- function()
{
	local Scope = ::EventLib_LoadOnBeginCustomFinaleStage;
	if (!("OnBeginCustomFinaleStage" in Scope))
	{
		Scope.OnBeginCustomFinaleStage <- function (num, type)
		{
			foreach(idx, func in Scope.Funcs)
				func(num, type);
		}
	}
	
	Scope.Funcs.clear();
	Scope.Funcs.append(::EventLib.OnBeginCustomFinaleStage.RootFunc);
	
	if ("OnBeginCustomFinaleStage" in g_ModeScript && typeof(g_ModeScript.OnBeginCustomFinaleStage) == "function" && g_ModeScript.OnBeginCustomFinaleStage != Scope.OnBeginCustomFinaleStage)
	{
		Scope.Funcs.append(g_ModeScript.OnBeginCustomFinaleStage);
	}
	else if ("OnBeginCustomFinaleStage" in g_MapScript && typeof(g_MapScript.OnBeginCustomFinaleStage) == "function"&& g_MapScript.OnBeginCustomFinaleStage != Scope.OnBeginCustomFinaleStage)
	{
		Scope.Funcs.append(g_MapScript.OnBeginCustomFinaleStage);
	}
	else if ("OnBeginCustomFinaleStage" in getroottable() && typeof(getroottable().OnBeginCustomFinaleStage) == "function"&& getroottable().OnBeginCustomFinaleStage != Scope.OnBeginCustomFinaleStage)
	{
		Scope.Funcs.append(getroottable().OnBeginCustomFinaleStage);
	}
	
	g_ModeScript.OnBeginCustomFinaleStage <- Scope.OnBeginCustomFinaleStage;
	g_MapScript.OnBeginCustomFinaleStage <- g_ModeScript.OnBeginCustomFinaleStage;
	getroottable().OnBeginCustomFinaleStage <- g_ModeScript.OnBeginCustomFinaleStage;
}

//__CollectEventCallbacks(::EventLib.OnBeginCustomFinaleStage.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);


