/*
	Event Lib - Load InterceptChat by skysky199 (STEAM_1:0:56199937)
	Used for InterceptChat
*/

if(!("EventLib_LoadInterceptChat" in getroottable()))
{
	::EventLib_LoadInterceptChat <-
	{
		SkipFirst = false
		Funcs = []
		
		Initialize = function ()
		{
			local Scope = ::EventLib_LoadInterceptChat;
			
			if (!Scope.SkipFirst)//Wait for scripts that might load EventLib.InterceptChat
			{
				Scope.SkipFirst = true;
				
				if("InterceptChat" in Scope)//Clean up the functions of the previous round.
				{
					if ("InterceptChat" in g_ModeScript && g_ModeScript.InterceptChat == Scope.InterceptChat)
						delete g_ModeScript.InterceptChat;
					if ("InterceptChat" in g_MapScript && g_MapScript.InterceptChat == Scope.InterceptChat)
						delete g_MapScript.InterceptChat;
					if ("InterceptChat" in getroottable() && getroottable().InterceptChat == Scope.InterceptChat)
						delete getroottable().InterceptChat;
					Scope.Funcs.clear();
				}
				
				return;
			}
			
			Scope.SkipFirst = false;
			
			//Load InterceptChat only if EventLib.InterceptChat loaded
			
			if (!("EventLib" in getroottable()))
				return;
			if (!("InterceptChat" in ::EventLib))
				return;
			
			if (!("InterceptChat" in Scope))
			{
				Scope.InterceptChat <- function (message, speaker)
				{
					local ret = true;
					
					foreach(idx, func in Scope.Funcs)
					{
						if(!func(message, speaker))
							ret = false;
					}
					
					return ret;
				}
			}
			
			Scope.Funcs.append(::EventLib.InterceptChat.RootFunc);
			
			//Left 4 Lib
			if ("HooksHub" in getroottable())
				HooksHub.SetInterceptChat("EventLib", Scope.InterceptChat);
			//VSLib
			else if ("VSLib" in getroottable())
			{
				VSLib.EasyLogic.AddInterceptChat(Scope.InterceptChat);
			}
			else
			{
				if ("InterceptChat" in g_ModeScript && typeof(g_ModeScript.InterceptChat) == "function")
					Scope.Funcs.append(g_ModeScript.InterceptChat);
				else if ("InterceptChat" in g_MapScript && typeof(g_MapScript.InterceptChat) == "function")
					Scope.Funcs.append(g_MapScript.InterceptChat);
				else if ("InterceptChat" in getroottable() && typeof(getroottable().InterceptChat) == "function")
					Scope.Funcs.append(getroottable().InterceptChat);
				
				g_ModeScript.InterceptChat <- Scope.InterceptChat;
				g_MapScript.InterceptChat <- g_ModeScript.InterceptChat;
				getroottable().InterceptChat <- g_ModeScript.InterceptChat;
			}
		}
	}
}

::EventLib_LoadInterceptChat.Initialize();