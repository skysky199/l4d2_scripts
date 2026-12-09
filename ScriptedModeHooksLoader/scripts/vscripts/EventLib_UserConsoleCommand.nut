/*
	Event Lib - Load UserConsoleCommand by skysky199 (STEAM_1:0:56199937)
	Used for OnConsoleCommand
*/

if(!("EventLib_LoadUserConsoleCommand" in getroottable()))
{
	::EventLib_LoadUserConsoleCommand <-
	{
		SkipFirst = false
		Funcs = []
		
		Initialize = function ()
		{
			local Scope = ::EventLib_LoadUserConsoleCommand;
			
			if (!Scope.SkipFirst)//Wait for scripts that might load EventLib.OnConsoleCommand
			{
				Scope.SkipFirst = true;
				
				if("UserConsoleCommand" in Scope)//Clean up the functions of the previous round.
				{
					if ("UserConsoleCommand" in g_ModeScript && g_ModeScript.UserConsoleCommand == Scope.UserConsoleCommand)
						delete g_ModeScript.UserConsoleCommand;
					if ("UserConsoleCommand" in g_MapScript && g_MapScript.UserConsoleCommand == Scope.UserConsoleCommand)
						delete g_MapScript.UserConsoleCommand;
					if ("UserConsoleCommand" in getroottable() && getroottable().UserConsoleCommand == Scope.UserConsoleCommand)
						delete getroottable().UserConsoleCommand;
					Scope.Funcs.clear();
				}
				
				return;
			}
			
			Scope.SkipFirst = false;
			
			//Load UserConsoleCommand only if EventLib.OnConsoleCommand loaded
			
			if (!("EventLib" in getroottable()))
				return;
			if (!("OnConsoleCommand" in ::EventLib))
				return;
			
			if (!("UserConsoleCommand" in Scope))
			{
				Scope.UserConsoleCommand <- function (playerScript, arg)
				{
					foreach(idx, func in Scope.Funcs)
						func(playerScript, arg);
				}
			}
			
			Scope.Funcs.append(EventLib.OnConsoleCommand.RootFunc);
			
			//Left 4 Lib
			if ("HooksHub" in getroottable())
				HooksHub.SetUserConsoleCommand("EventLib", Scope.UserConsoleCommand);
			//VSLib
			else if ("VSLib" in getroottable())
			{
				EasyLogic.OnUserCommand.EventLib <- function (player, argArray, arg)
				{
					Scope.UserConsoleCommand(player.GetBaseEntity(), arg);
				}
			}
			else
			{
				if ("UserConsoleCommand" in g_ModeScript && typeof(g_ModeScript.UserConsoleCommand) == "function")
					Scope.Funcs.append(g_ModeScript.UserConsoleCommand);
				else if ("UserConsoleCommand" in g_MapScript && typeof(g_MapScript.UserConsoleCommand) == "function")
					Scope.Funcs.append(g_MapScript.UserConsoleCommand);
				else if ("UserConsoleCommand" in getroottable() && typeof(getroottable().UserConsoleCommand) == "function")
					Scope.Funcs.append(getroottable().UserConsoleCommand);
				
				g_ModeScript.UserConsoleCommand <- Scope.UserConsoleCommand;
				g_MapScript.UserConsoleCommand <- g_ModeScript.UserConsoleCommand;
				getroottable().UserConsoleCommand <- g_ModeScript.UserConsoleCommand;
			}
		}
	}
}

::EventLib_LoadUserConsoleCommand.Initialize();