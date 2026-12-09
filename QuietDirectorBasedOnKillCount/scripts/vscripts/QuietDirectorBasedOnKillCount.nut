/*
	Quiet Director Based on Kill Count by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnDeath");

::QuietDirectorBasedOnKillCount <-
{
	Settings = 
	{
		CounterTotal = 222
		QuietTotal = 3
		DurationTotal = 10.0
		
		CounterSI = 33
		QuietSI = 1
		DurationSI = 10.0
		
		CounterCI = 99
		QuietCI = 2
		DurationCI = 10.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("QuietDirectorBasedOnKillCount/Settings", QuietDirectorBasedOnKillCount.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"CounterTotal = 222"
				"QuietTotal = 3"
				"DurationTotal = 10.0"
				""
				"CounterSI = 33"
				"QuietSI = 1"
				"DurationSI = 10.0"
				""
				"CounterCI = 99"
				"QuietCI = 2"
				"DurationCI = 10.0"
			]
			
			HelperLib.SaveTable("QuietDirectorBasedOnKillCount/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					QuietDirectorBasedOnKillCount.Settings[name] = value;
				}
			}
		}
		
		QuietDirectorBasedOnKillCount.Settings.CounterTotal = QuietDirectorBasedOnKillCount.Settings.CounterTotal.tointeger();
		QuietDirectorBasedOnKillCount.Settings.QuietTotal = QuietDirectorBasedOnKillCount.Settings.QuietTotal.tointeger();
		QuietDirectorBasedOnKillCount.Settings.DurationTotal = QuietDirectorBasedOnKillCount.Settings.DurationTotal.tofloat();
		
		QuietDirectorBasedOnKillCount.Settings.CounterSI = QuietDirectorBasedOnKillCount.Settings.CounterSI.tointeger();
		QuietDirectorBasedOnKillCount.Settings.QuietSI = QuietDirectorBasedOnKillCount.Settings.QuietSI.tointeger();
		QuietDirectorBasedOnKillCount.Settings.DurationSI = QuietDirectorBasedOnKillCount.Settings.DurationSI.tofloat();
		
		QuietDirectorBasedOnKillCount.Settings.CounterCI = QuietDirectorBasedOnKillCount.Settings.CounterCI.tointeger();
		QuietDirectorBasedOnKillCount.Settings.QuietCI = QuietDirectorBasedOnKillCount.Settings.QuietCI.tointeger();
		QuietDirectorBasedOnKillCount.Settings.DurationCI = QuietDirectorBasedOnKillCount.Settings.DurationCI.tofloat();
		
		if(QuietDirectorBasedOnKillCount.Settings.CounterSI <= 0 || QuietDirectorBasedOnKillCount.Settings.QuietSI == 0 || QuietDirectorBasedOnKillCount.Settings.DurationSI < 0.0)
			delete EventLib.OnDeath.Specials.QuietDirectorBasedOnKillCount;
		if(QuietDirectorBasedOnKillCount.Settings.CounterCI <= 0 || QuietDirectorBasedOnKillCount.Settings.QuietCI == 0 || QuietDirectorBasedOnKillCount.Settings.DurationCI < 0.0)
			delete EventLib.OnDeath.Common.QuietDirectorBasedOnKillCount;
		if(QuietDirectorBasedOnKillCount.Settings.CounterTotal <= 0 || QuietDirectorBasedOnKillCount.Settings.QuietTotal == 0 || QuietDirectorBasedOnKillCount.Settings.DurationTotal < 0.0)
		{
			delete EventLib.OnDeath.Specials.QuietDirectorBasedOnKillCount_Total;
			delete EventLib.OnDeath.Common.QuietDirectorBasedOnKillCount_Total;
		}
		
		delete LoadSettings;
	}
	
	Counter = {Total = 0, SI = 0, CI = 0}
}

::QuietDirectorBasedOnKillCountEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		QuietDirectorBasedOnKillCount.LoadSettings();
		
		QuietDirectorBasedOnKillCountEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::QuietDirectorBasedOnKillCountEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnDeath::Specials::QuietDirectorBasedOnKillCount (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
		
	QuietDirectorBasedOnKillCount.Counter.SI++;
	
	if(QuietDirectorBasedOnKillCount.Counter.SI >= QuietDirectorBasedOnKillCount.Settings.CounterSI)
	{
		QuietDirectorBasedOnKillCount.Counter.SI = 0;
		
		local DOTable = "SessionOptions" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();
		if(QuietDirectorBasedOnKillCount.Settings.QuietSI & 1)
		{
			TimerLib.TriggerTimer("QDBOKC_SpecialsLimit", false, true);
			
			local SmokerLimit  = "SmokerLimit"  in DOTable ? DOTable.SmokerLimit  : null;
			local BoomerLimit  = "BoomerLimit"  in DOTable ? DOTable.BoomerLimit  : null;
			local HunterLimit  = "HunterLimit"  in DOTable ? DOTable.HunterLimit  : null;
			local SpitterLimit = "SpitterLimit" in DOTable ? DOTable.SpitterLimit : null;
			local JockeyLimit  = "JockeyLimit"  in DOTable ? DOTable.JockeyLimit  : null;
			local ChargerLimit = "ChargerLimit" in DOTable ? DOTable.ChargerLimit : null;
			
			DOTable.SmokerLimit  <- 0;
			DOTable.BoomerLimit  <- 0;
			DOTable.HunterLimit  <- 0;
			DOTable.SpitterLimit <- 0;
			DOTable.JockeyLimit  <- 0;
			DOTable.ChargerLimit <- 0;
			
			TimerLib.AddTimerByName("QDBOKC_SpecialsLimit", QuietDirectorBasedOnKillCount.Settings.DurationSI, function()
			{
				if (SmokerLimit != null)
					DOTable.SmokerLimit <- SmokerLimit;
				else if ("SmokerLimit" in DOTable)
					delete DOTable.SmokerLimit;
				
				if (BoomerLimit != null)
					DOTable.BoomerLimit <- BoomerLimit;
				else if ("BoomerLimit" in DOTable)
					delete DOTable.BoomerLimit;
				
				if (HunterLimit != null)
					DOTable.HunterLimit <- HunterLimit;
				else if ("HunterLimit" in DOTable)
					delete DOTable.HunterLimit;
				
				if (SpitterLimit != null)
					DOTable.SpitterLimit <- SpitterLimit;
				else if ("SpitterLimit" in DOTable)
					delete DOTable.SpitterLimit;
				
				if (JockeyLimit != null)
					DOTable.JockeyLimit <- JockeyLimit;
				else if ("JockeyLimit" in DOTable)
					delete DOTable.JockeyLimit;
				
				if (ChargerLimit != null)
					DOTable.ChargerLimit <- ChargerLimit;
				else if ("ChargerLimit" in DOTable)
					delete DOTable.ChargerLimit;
			});
		}
		if(QuietDirectorBasedOnKillCount.Settings.QuietSI & 2)
		{
			TimerLib.TriggerTimer("QDBOKC_CommonLimit", false, true);
			
			local CommonLimit = "CommonLimit" in DOTable ? DOTable.CommonLimit : null;
			local cm_CommonLimit = "cm_CommonLimit" in DOTable ? DOTable.cm_CommonLimit : null;
			
			DOTable.CommonLimit <- 0;
			DOTable.cm_CommonLimit <- 0;
			
			TimerLib.AddTimerByName("QDBOKC_CommonLimit", QuietDirectorBasedOnKillCount.Settings.DurationSI, function()
			{
				if(CommonLimit != null)
					DOTable.CommonLimit <- CommonLimit;
				else if("CommonLimit" in DOTable)
					delete DOTable.CommonLimit;
				
				if(cm_CommonLimit != null)
					DOTable.cm_CommonLimit <- cm_CommonLimit;
				else if("cm_CommonLimit" in DOTable)
					delete DOTable.cm_CommonLimit;
			});
		}
	}
}

function EventLib::OnDeath::Common::QuietDirectorBasedOnKillCount (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
		
	QuietDirectorBasedOnKillCount.Counter.CI++;
	
	if(QuietDirectorBasedOnKillCount.Counter.CI >= QuietDirectorBasedOnKillCount.Settings.CounterSI)
	{
		QuietDirectorBasedOnKillCount.Counter.CI = 0;
		
		local DOTable = "SessionOptions" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();
		if(QuietDirectorBasedOnKillCount.Settings.QuietCI & 1)
		{
			TimerLib.TriggerTimer("QDBOKC_SpecialsLimit", false, true);
			
			local SmokerLimit  = "SmokerLimit"  in DOTable ? DOTable.SmokerLimit  : null;
			local BoomerLimit  = "BoomerLimit"  in DOTable ? DOTable.BoomerLimit  : null;
			local HunterLimit  = "HunterLimit"  in DOTable ? DOTable.HunterLimit  : null;
			local SpitterLimit = "SpitterLimit" in DOTable ? DOTable.SpitterLimit : null;
			local JockeyLimit  = "JockeyLimit"  in DOTable ? DOTable.JockeyLimit  : null;
			local ChargerLimit = "ChargerLimit" in DOTable ? DOTable.ChargerLimit : null;
			
			DOTable.SmokerLimit  <- 0;
			DOTable.BoomerLimit  <- 0;
			DOTable.HunterLimit  <- 0;
			DOTable.SpitterLimit <- 0;
			DOTable.JockeyLimit  <- 0;
			DOTable.ChargerLimit <- 0;
			
			TimerLib.AddTimerByName("QDBOKC_SpecialsLimit", QuietDirectorBasedOnKillCount.Settings.DurationCI, function()
			{
				if (SmokerLimit != null)
					DOTable.SmokerLimit <- SmokerLimit;
				else if ("SmokerLimit" in DOTable)
					delete DOTable.SmokerLimit;
				
				if (BoomerLimit != null)
					DOTable.BoomerLimit <- BoomerLimit;
				else if ("BoomerLimit" in DOTable)
					delete DOTable.BoomerLimit;
				
				if (HunterLimit != null)
					DOTable.HunterLimit <- HunterLimit;
				else if ("HunterLimit" in DOTable)
					delete DOTable.HunterLimit;
				
				if (SpitterLimit != null)
					DOTable.SpitterLimit <- SpitterLimit;
				else if ("SpitterLimit" in DOTable)
					delete DOTable.SpitterLimit;
				
				if (JockeyLimit != null)
					DOTable.JockeyLimit <- JockeyLimit;
				else if ("JockeyLimit" in DOTable)
					delete DOTable.JockeyLimit;
				
				if (ChargerLimit != null)
					DOTable.ChargerLimit <- ChargerLimit;
				else if ("ChargerLimit" in DOTable)
					delete DOTable.ChargerLimit;
			});
		}
		if(QuietDirectorBasedOnKillCount.Settings.QuietCI & 2)
		{
			TimerLib.TriggerTimer("QDBOKC_CommonLimit", false, true);
			
			local CommonLimit = "CommonLimit" in DOTable ? DOTable.CommonLimit : null;
			local cm_CommonLimit = "cm_CommonLimit" in DOTable ? DOTable.cm_CommonLimit : null;
			
			DOTable.CommonLimit <- 0;
			DOTable.cm_CommonLimit <- 0;
			
			TimerLib.AddTimerByName("QDBOKC_CommonLimit", QuietDirectorBasedOnKillCount.Settings.DurationCI, function()
			{
				if(CommonLimit != null)
					DOTable.CommonLimit <- CommonLimit;
				else if("CommonLimit" in DOTable)
					delete DOTable.CommonLimit;
				
				if(cm_CommonLimit != null)
					DOTable.cm_CommonLimit <- cm_CommonLimit;
				else if("cm_CommonLimit" in DOTable)
					delete DOTable.cm_CommonLimit;
			});
		}
	}
}

function EventLib::OnDeath::Specials::QuietDirectorBasedOnKillCount_Total (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	QuietDirectorBasedOnKillCount.Counter.Total++;
	
	if(QuietDirectorBasedOnKillCount.Counter.Total >= QuietDirectorBasedOnKillCount.Settings.CounterTotal)
	{
		QuietDirectorBasedOnKillCount.Counter.Total = 0;
		
		local DOTable = "SessionOptions" in getroottable() ? SessionOptions : DirectorScript.GetDirectorOptions();
		if(QuietDirectorBasedOnKillCount.Settings.QuietTotal & 1)
		{
			TimerLib.TriggerTimer("QDBOKC_SpecialsLimit", false, true);
			
			local SmokerLimit  = "SmokerLimit"  in DOTable ? DOTable.SmokerLimit  : null;
			local BoomerLimit  = "BoomerLimit"  in DOTable ? DOTable.BoomerLimit  : null;
			local HunterLimit  = "HunterLimit"  in DOTable ? DOTable.HunterLimit  : null;
			local SpitterLimit = "SpitterLimit" in DOTable ? DOTable.SpitterLimit : null;
			local JockeyLimit  = "JockeyLimit"  in DOTable ? DOTable.JockeyLimit  : null;
			local ChargerLimit = "ChargerLimit" in DOTable ? DOTable.ChargerLimit : null;
			
			DOTable.SmokerLimit  <- 0;
			DOTable.BoomerLimit  <- 0;
			DOTable.HunterLimit  <- 0;
			DOTable.SpitterLimit <- 0;
			DOTable.JockeyLimit  <- 0;
			DOTable.ChargerLimit <- 0;
			
			TimerLib.AddTimerByName("QDBOKC_SpecialsLimit", QuietDirectorBasedOnKillCount.Settings.DurationTotal, function()
			{
				if (SmokerLimit != null)
					DOTable.SmokerLimit <- SmokerLimit;
				else if ("SmokerLimit" in DOTable)
					delete DOTable.SmokerLimit;
				
				if (BoomerLimit != null)
					DOTable.BoomerLimit <- BoomerLimit;
				else if ("BoomerLimit" in DOTable)
					delete DOTable.BoomerLimit;
				
				if (HunterLimit != null)
					DOTable.HunterLimit <- HunterLimit;
				else if ("HunterLimit" in DOTable)
					delete DOTable.HunterLimit;
				
				if (SpitterLimit != null)
					DOTable.SpitterLimit <- SpitterLimit;
				else if ("SpitterLimit" in DOTable)
					delete DOTable.SpitterLimit;
				
				if (JockeyLimit != null)
					DOTable.JockeyLimit <- JockeyLimit;
				else if ("JockeyLimit" in DOTable)
					delete DOTable.JockeyLimit;
				
				if (ChargerLimit != null)
					DOTable.ChargerLimit <- ChargerLimit;
				else if ("ChargerLimit" in DOTable)
					delete DOTable.ChargerLimit;
			});
		}
		if(QuietDirectorBasedOnKillCount.Settings.QuietTotal & 2)
		{
			TimerLib.TriggerTimer("QDBOKC_CommonLimit", false, true);
			
			local CommonLimit = "CommonLimit" in DOTable ? DOTable.CommonLimit : null;
			local cm_CommonLimit = "cm_CommonLimit" in DOTable ? DOTable.cm_CommonLimit : null;
			
			DOTable.CommonLimit <- 0;
			DOTable.cm_CommonLimit <- 0;
			
			TimerLib.AddTimerByName("QDBOKC_CommonLimit", QuietDirectorBasedOnKillCount.Settings.DurationTotal, function()
			{
				if(CommonLimit != null)
					DOTable.CommonLimit <- CommonLimit;
				else if("CommonLimit" in DOTable)
					delete DOTable.CommonLimit;
				
				if(cm_CommonLimit != null)
					DOTable.cm_CommonLimit <- cm_CommonLimit;
				else if("cm_CommonLimit" in DOTable)
					delete DOTable.cm_CommonLimit;
			});
		}
	}
}

EventLib.OnDeath.Common.QuietDirectorBasedOnKillCount_Total <- EventLib.OnDeath.Specials.QuietDirectorBasedOnKillCount_Total;