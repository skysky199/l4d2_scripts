/*
	Event Lib - Load OnBeginCustomFinaleStage by skysky199 (STEAM_1:0:56199937)
*/

if(!("EventLib_LoadOnBeginCustomFinaleStage" in getroottable()))
{
	::EventLib_LoadOnBeginCustomFinaleStage <-
	{
		SkipFirst = false
		Funcs = []
		
		Initialize = function ()
		{
			local Scope = ::EventLib_LoadOnBeginCustomFinaleStage;
			
			if (!Scope.SkipFirst)//Wait for scripts that might load EventLib.OnBeginCustomFinaleStage.
			{
				Scope.SkipFirst = true;
				
				if("OnBeginCustomFinaleStage" in Scope)//Clean up the functions of the previous round.
				{
					if ("OnBeginCustomFinaleStage" in g_ModeScript && g_ModeScript.OnBeginCustomFinaleStage == Scope.OnBeginCustomFinaleStage)
						delete g_ModeScript.OnBeginCustomFinaleStage;
					if ("OnBeginCustomFinaleStage" in g_MapScript && g_MapScript.OnBeginCustomFinaleStage == Scope.OnBeginCustomFinaleStage)
						delete g_MapScript.OnBeginCustomFinaleStage;
					if ("OnBeginCustomFinaleStage" in getroottable() && getroottable().OnBeginCustomFinaleStage == Scope.OnBeginCustomFinaleStage)
						delete getroottable().OnBeginCustomFinaleStage;
					Scope.Funcs.clear();
				}
				
				return;
			}
			
			Scope.SkipFirst = false;
			
			//Load OnBeginCustomFinaleStage only if EventLib.OnBeginCustomFinaleStage loaded
			if (!("EventLib" in getroottable()))
				return;
			if (!("OnBeginCustomFinaleStage" in ::EventLib))
				return;
			
			Scope.Funcs.append(EventLib.OnBeginCustomFinaleStage.RootFunc);
			
			if (!("OnBeginCustomFinaleStage" in Scope))
			{
				Scope.OnBeginCustomFinaleStage <- function (num, type)
				{
					foreach(idx, func in Scope.Funcs)
						func(num, type);
				}
			}
			
			if ("OnBeginCustomFinaleStage" in g_ModeScript && typeof(g_ModeScript.OnBeginCustomFinaleStage) == "function")
				Scope.Funcs.append(g_ModeScript.OnBeginCustomFinaleStage);
			else if ("OnBeginCustomFinaleStage" in g_MapScript && typeof(g_MapScript.OnBeginCustomFinaleStage) == "function")
				Scope.Funcs.append(g_MapScript.OnBeginCustomFinaleStage);
			else if ("OnBeginCustomFinaleStage" in getroottable() && typeof(getroottable().OnBeginCustomFinaleStage) == "function")
				Scope.Funcs.append(getroottable().OnBeginCustomFinaleStage);
			
			g_ModeScript.OnBeginCustomFinaleStage <- Scope.OnBeginCustomFinaleStage;
			g_MapScript.OnBeginCustomFinaleStage <- g_ModeScript.OnBeginCustomFinaleStage;
			getroottable().OnBeginCustomFinaleStage <- g_ModeScript.OnBeginCustomFinaleStage;
		}
	}
}

::EventLib_LoadOnBeginCustomFinaleStage.Initialize();