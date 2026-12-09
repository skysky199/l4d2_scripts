/*
	Event Lib - Load AllowBash by skysky199 (STEAM_1:0:56199937)
	Used for OnBash
*/

if(!("EventLib_LoadAllowBash" in getroottable()))
{
	::EventLib_LoadAllowBash <-
	{
		SkipFirst = false
		Funcs = []
		
		Initialize = function ()
		{
			local Scope = ::EventLib_LoadAllowBash;
			
			if (!Scope.SkipFirst)//Wait for scripts that might load EventLib.OnBash
			{
				Scope.SkipFirst = true;
				
				if("AllowBash" in Scope)//Clean up the functions of the previous round.
				{
					if ("AllowBash" in g_ModeScript && g_ModeScript.AllowBash == Scope.AllowBash)
						delete g_ModeScript.AllowBash;
					if ("AllowBash" in g_MapScript && g_MapScript.AllowBash == Scope.AllowBash)
						delete g_MapScript.AllowBash;
					if ("AllowBash" in getroottable() && getroottable().AllowBash == Scope.AllowBash)
						delete getroottable().AllowBash;
					Scope.Funcs.clear();
				}
				
				return;
			}
			
			Scope.SkipFirst = false;
			
			//Load AllowBash only if EventLib.OnBash loaded
			
			if (!("EventLib" in getroottable()))
				return;
			if (!("OnBash" in ::EventLib))
				return;
			
			if (!("AllowBash" in Scope))
			{
				Scope.AllowBash <- function (basher, bashee)
				{
					local ret = 0;
					local temp = 0;
					
					foreach(idx, func in Scope.Funcs)
					{
						temp = func(basher, bashee);
						if(temp == null)
							temp = 0;
						ret = ret | temp;
					}
					
					if(ret & 2)
						return 2;
					else if (ret & 1)
						return 1;
					else
						return 0;
				}
			}
			
			Scope.Funcs.append(::EventLib.OnBash.RootFunc);
			
			//Left 4 Lib
			if ("HooksHub" in getroottable())
				HooksHub.SetAllowBash("EventLib", Scope.AllowBash);
			//VSLib
			else if ("VSLib" in getroottable())
			{
				EasyLogic.OnBash.EventLib <- function (basher, bashee)
				{
					Scope.AllowBash(basher.GetBaseEntity(), bashee.GetBaseEntity());
				}
			}
			else
			{
				if ("AllowBash" in g_ModeScript && typeof(g_ModeScript.AllowBash) == "function")
					Scope.Funcs.append(g_ModeScript.AllowBash);
				else if ("AllowBash" in g_MapScript && typeof(g_MapScript.AllowBash) == "function")
					Scope.Funcs.append(g_MapScript.AllowBash);
				else if ("AllowBash" in getroottable() && typeof(getroottable().AllowBash) == "function")
					Scope.Funcs.append(getroottable().AllowBash);
				
				g_ModeScript.AllowBash <- Scope.AllowBash;
				g_MapScript.AllowBash <- g_ModeScript.AllowBash;
				getroottable().AllowBash <- g_ModeScript.AllowBash;
			}
		}
	}
}

::EventLib_LoadAllowBash.Initialize();