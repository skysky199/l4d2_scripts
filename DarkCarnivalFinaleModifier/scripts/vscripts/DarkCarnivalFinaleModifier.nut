/*
	Finale Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::FinaleModifier <-
{
	Settings = 
	{
		 PanicEvents = []
		 
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("FinaleModifier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				
			]
			
			HelperLib.SaveTable("FinaleModifier/Settings", {}, Array);
		}
		else 
		{
			if (Table.len())
			{
				FinaleModifier.Settings = Table;
			}
		}
		
		delete LoadSettings;
	}
}

::FinaleModifierEvents <-
{	
	OnGameEvent_round_start_post_nav = function (params)
	{
		//FinaleModifier.LoadSettings();
		
		foreach(ent in HelperLib.GetEntities("logic_relay"))
		{
			printl(ent)
			printl(ent.GetName())
			ent.ValidateScriptScope()
			foreach(n, v in ent.GetScriptScope())
			{
				printl(n.tostring() + " = " + v.tostring());
			}
			printl("--------")
		}
		
		FinaleModifierEvents.OnGameEvent_round_start_post_nav = function (params){}
	}
	
	OnGameEvent_finale_start = function (params)
	{
		local Override = function()
		{
			if ("SharedOptions" in DirectorScript.MapScript)
			{
				foreach(Name, value in DirectorScript.MapScript.SharedOptions)
				{
					if (typeof(Name) != "string")
						continue;

					if (Name.find("CustomFinale"))
						delete DirectorScript.MapScript.SharedOptions[Name];
				}
				
				foreach(Name, value in FinaleModifier.Settings)
				{
					DirectorScript.MapScript.SharedOptions[Name] <- value;
				}
			}
			
			if ("DirectorOptions" in DirectorScript.MapScript)
			{
				foreach(Name, value in DirectorScript.MapScript.DirectorOptions)
				{
					if (typeof(Name) != "string")
						continue;

					if (Name.find("CustomFinale"))
						delete DirectorScript.MapScript.DirectorOptions[Name];
				}
				
				foreach(Name, value in FinaleModifier.Settings)
				{
					DirectorScript.MapScript.DirectorOptions[Name] <- value;
				}
			}
			else
			{
				DirectorScript.MapScript.DirectorOptions <- {};
				
				foreach(Name, value in DirectorScript.MapScript.DirectorOptions)
				{
					if (typeof(Name) != "string")
						continue;

					if (Name.find("CustomFinale"))
						delete DirectorScript.MapScript.DirectorOptions[Name];
				}
				
				foreach(Name, value in FinaleModifier.Settings)
				{
					DirectorScript.MapScript.DirectorOptions[Name] <- value;
				}
			}
			
			delete ::FinaleModifier;
			delete ::FinaleModifierEvents;
		}
		
		HelperLib.RequestFrame(Override);
	}
}

__CollectEventCallbacks(::FinaleModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);