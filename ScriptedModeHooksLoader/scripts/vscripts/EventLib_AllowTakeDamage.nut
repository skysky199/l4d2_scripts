/*
	Event Lib - Load AllowTakeDamage by skysky199 (STEAM_1:0:56199937)
	Used for OnTakeDamage and OnGiveDamage
*/

if(!("EventLib_LoadAllowTakeDamage" in getroottable()))
{
	::EventLib_LoadAllowTakeDamage <-
	{
		SkipFirst = false
		Funcs = []
		
		Initialize = function ()
		{
			local Scope = ::EventLib_LoadAllowTakeDamage;
			
			if (!Scope.SkipFirst)//Wait for scripts that might load EventLib.OnTakeDamage or EventLib.OnGiveDamage.
			{
				Scope.SkipFirst = true;
				
				if("AllowTakeDamage" in Scope)//Clean up the functions of the previous round.
				{
					if ("AllowTakeDamage" in g_ModeScript && g_ModeScript.AllowTakeDamage == Scope.AllowTakeDamage)
						delete g_ModeScript.AllowTakeDamage;
					if ("AllowTakeDamage" in g_MapScript && g_MapScript.AllowTakeDamage == Scope.AllowTakeDamage)
						delete g_MapScript.AllowTakeDamage;
					if ("AllowTakeDamage" in getroottable() && getroottable().AllowTakeDamage == Scope.AllowTakeDamage)
						delete getroottable().AllowTakeDamage;
					Scope.Funcs.clear();
				}
				
				return;
			}
			
			Scope.SkipFirst = false;
			
			//Load AllowTakeDamage only if EventLib.OnTakeDamage loaded
			if (!("EventLib" in getroottable()))
				return;
			
			if ("OnTakeDamage" in ::EventLib)
				Scope.Funcs.append(::EventLib.OnTakeDamage.RootFunc);
			if ("OnGiveDamage" in ::EventLib)
				Scope.Funcs.append(::EventLib.OnGiveDamage.RootFunc);
				
			if (Scope.Funcs.len() == 0)
				return;
			
			if (!("AllowTakeDamage" in Scope))
			{
				Scope.AllowTakeDamage <- function (damagetable)
				{
					local ret = true;
					foreach(idx, func in Scope.Funcs)
					{
						if(func(damagetable) == false)
							ret = false;
					}
					return ret;
				}
			}
			
			//Left 4 Lib
			if ("HooksHub" in getroottable()) 
				HooksHub.SetAllowTakeDamage("EventLib", Scope.AllowTakeDamage);
			//VSLib
			else if ("VSLib" in getroottable())
				EasyLogic.OnTakeDamage.EventLib <- Scope.AllowTakeDamage;
			else
			{
				if ("AllowTakeDamage" in g_ModeScript && typeof(g_ModeScript.AllowTakeDamage) == "function")
					Scope.Funcs.append(g_ModeScript.AllowTakeDamage);
				else if ("AllowTakeDamage" in g_MapScript && typeof(g_MapScript.AllowTakeDamage) == "function")
					Scope.Funcs.append(g_MapScript.AllowTakeDamage);
				else if ("AllowTakeDamage" in getroottable() && typeof(getroottable().AllowTakeDamage) == "function")
					Scope.Funcs.append(getroottable().AllowTakeDamage);
				
				g_ModeScript.AllowTakeDamage <- Scope.AllowTakeDamage;
				g_MapScript.AllowTakeDamage <- g_ModeScript.AllowTakeDamage;
				getroottable().AllowTakeDamage <- g_ModeScript.AllowTakeDamage;
			}
		}
	}
}

::EventLib_LoadAllowTakeDamage.Initialize();