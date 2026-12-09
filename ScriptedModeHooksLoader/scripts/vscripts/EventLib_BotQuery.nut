/*
	Event Lib - Load BotQuery by skysky199 (STEAM_1:0:56199937)
	Used for OnBotQuery
*/

if(!("EventLib_LoadBotQuery" in getroottable()))
{
	::EventLib_LoadBotQuery <-
	{
		SkipFirst = false
		Funcs = []
		
		Initialize = function ()
		{
			local Scope = ::EventLib_LoadBotQuery;
			
			if (!Scope.SkipFirst)//Wait for scripts that might load EventLib.OnBotQuery
			{
				Scope.SkipFirst = true;
				
				if("BotQuery" in Scope)//Clean up the functions of the previous round.
				{
					if ("BotQuery" in g_ModeScript && g_ModeScript.BotQuery == Scope.BotQuery)
						delete g_ModeScript.BotQuery;
					if ("BotQuery" in g_MapScript && g_MapScript.BotQuery == Scope.BotQuery)
						delete g_MapScript.BotQuery;
					if ("BotQuery" in getroottable() && getroottable().BotQuery == Scope.BotQuery)
						delete getroottable().BotQuery;
					Scope.Funcs.clear();
				}
				
				return;
			}
			
			Scope.SkipFirst = false;
			
			//Load BotQuery only if EventLib.OnBotQuery loaded
			
			if (!("EventLib" in getroottable()))
				return;
			if (!("OnBotQuery" in ::EventLib))
				return;
			
			if (!("BotQuery" in Scope))
			{
				Scope.BotQuery <- function (queryflag, entity, defaultvalue)
				{
					local ret = true;
					
					foreach(idx, func in Scope.Funcs)
					{
						if(!func(queryflag, entity, defaultvalue))
							ret = false;
					}
					
					return ret;
				}
			}
			
			Scope.Funcs.append(::EventLib.OnBotQuery.RootFunc);
			
			//Left 4 Lib
			if ("HooksHub" in getroottable())
				HooksHub.SetBotQuery("EventLib", Scope.BotQuery);
			//VSLib
			else if ("VSLib" in getroottable())
			{
				EasyLogic.OnBotQuery.EventLib <- function (queryflag, entity, defaultvalue)
				{
					Scope.BotQuery(queryflag, entity, defaultvalue);
				}
			}
			else
			{
				if ("BotQuery" in g_ModeScript && typeof(g_ModeScript.BotQuery) == "function")
					Scope.Funcs.append(g_ModeScript.BotQuery);
				else if ("BotQuery" in g_MapScript && typeof(g_MapScript.BotQuery) == "function")
					Scope.Funcs.append(g_MapScript.BotQuery);
				else if ("BotQuery" in getroottable() && typeof(getroottable().BotQuery) == "function")
					Scope.Funcs.append(getroottable().BotQuery);
				
				g_ModeScript.BotQuery <- Scope.BotQuery;
				g_MapScript.BotQuery <- g_ModeScript.BotQuery;
				getroottable().BotQuery <- g_ModeScript.BotQuery;
			}
		}
	}
}

::EventLib_LoadBotQuery.Initialize();