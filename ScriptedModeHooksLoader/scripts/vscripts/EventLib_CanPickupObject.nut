/*
	Event Lib - Load CanPickupObject by skysky199 (STEAM_1:0:56199937)
	Used for CanPickupObject
*/

if(!("EventLib_LoadCanPickupObject" in getroottable()))
{
	::EventLib_LoadCanPickupObject <-
	{
		SkipFirst = false
		Funcs = []
		
		Initialize = function ()
		{
			local Scope = ::EventLib_LoadCanPickupObject;
			
			if (!Scope.SkipFirst)//Wait for scripts that might load EventLib.CanPickupObject
			{
				Scope.SkipFirst = true;
				
				if("CanPickupObject" in Scope)//Clean up the functions of the previous round.
				{
					if ("CanPickupObject" in g_ModeScript && g_ModeScript.CanPickupObject == Scope.CanPickupObject)
						delete g_ModeScript.CanPickupObject;
					if ("CanPickupObject" in g_MapScript && g_MapScript.CanPickupObject == Scope.CanPickupObject)
						delete g_MapScript.CanPickupObject;
					if ("CanPickupObject" in getroottable() && getroottable().CanPickupObject == Scope.CanPickupObject)
						delete getroottable().CanPickupObject;
					Scope.Funcs.clear();
				}
				
				return;
			}
			
			Scope.SkipFirst = false;
			
			//Load CanPickupObject only if EventLib.CanPickupObject loaded
			
			if (!("EventLib" in getroottable()))
				return;
			if (!("CanPickupObject" in ::EventLib))
				return;
			
			if (!("CanPickupObject" in Scope))
			{
				Scope.CanPickupObject <- function (object)
				{
					local ret = true;
					
					foreach(idx, func in Scope.Funcs)
					{
						if(!func(object))
							ret = false;
					}
					
					return ret;
				}
			}
			
			Scope.Funcs.append(::EventLib.CanPickupObject.RootFunc);
			
			//Left 4 Lib
			if ("HooksHub" in getroottable())
				HooksHub.SetCanPickupObject("EventLib", Scope.CanPickupObject);
			//VSLib
			else if ("VSLib" in getroottable())
			{
				EasyLogic.Notifications.CanPickupObject.EventLib <- function (object, classname)
				{
					Scope.CanPickupObject(object.GetBaseEntity());
				}
			}
			else
			{
				if ("CanPickupObject" in g_ModeScript && typeof(g_ModeScript.CanPickupObject) == "function")
					Scope.Funcs.append(g_ModeScript.CanPickupObject);
				else if ("CanPickupObject" in g_MapScript && typeof(g_MapScript.CanPickupObject) == "function")
					Scope.Funcs.append(g_MapScript.CanPickupObject);
				else if ("CanPickupObject" in getroottable() && typeof(getroottable().CanPickupObject) == "function")
					Scope.Funcs.append(getroottable().CanPickupObject);
				
				g_ModeScript.CanPickupObject <- Scope.CanPickupObject;
				g_MapScript.CanPickupObject <- g_ModeScript.CanPickupObject;
				getroottable().CanPickupObject <- g_ModeScript.CanPickupObject;
			}
		}
	}
}

::EventLib_LoadCanPickupObject.Initialize();