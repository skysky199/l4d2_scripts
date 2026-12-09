/*
	Finale Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::FinaleModifier <-
{
	Settings = 
	{
		 A_CustomFinale_StageCount = 8
		 A_CustomFinale1 = 0
		 A_CustomFinaleValue1 = 2
		 A_CustomFinale2 = 2
		 A_CustomFinaleValue2 = 12
		 A_CustomFinale3 = 1
		 A_CustomFinaleValue3 = 1
		 A_CustomFinale4 = 2
		 A_CustomFinaleValue4 = 12
		 A_CustomFinale5 = 0
		 A_CustomFinaleValue5 = 2
		 A_CustomFinale6 = 2
		 A_CustomFinaleValue6 = 15
		 A_CustomFinale7 = 1
		 A_CustomFinaleValue7 = 2
		 A_CustomFinale8 = 2
		 A_CustomFinaleValue8 = 10
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("FinaleModifier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"A_CustomFinale_StageCount = 8"
				"A_CustomFinale1 = 0"
				"A_CustomFinaleValue1 = 2"
				"A_CustomFinale2 = 2"
				"A_CustomFinaleValue2 = 12"
				"A_CustomFinale3 = 1"
				"A_CustomFinaleValue3 = 1"
				"A_CustomFinale4 = 2"
				"A_CustomFinaleValue4 = 12"
				"A_CustomFinale5 = 0"
				"A_CustomFinaleValue5 = 2"
				"A_CustomFinale6 = 2"
				"A_CustomFinaleValue6 = 15"
				"A_CustomFinale7 = 1"
				"A_CustomFinaleValue7 = 2"
				"A_CustomFinale8 = 2"
				"A_CustomFinaleValue8 = 10"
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
		FinaleModifier.LoadSettings();
		
		if(!HelperLib.IsFinalMap() || !FinaleModifier.Settings.len() || HelperLib.GetFinaleType() != FINALE_CUSTOM)
		{
			delete ::FinaleModifier;
			delete ::FinaleModifierEvents;
		}
		else
		{
			FinaleModifierEvents.OnGameEvent_round_start_post_nav = function (params){}
		}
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