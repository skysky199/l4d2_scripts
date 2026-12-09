/*
	Event Lib - OnFinaleStart by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnFinaleStart" in ::EventLib)
	return;

IncludeScript("TimerLib/TimerLib");

::EventLib.OnFinaleStart <- 
{
	Scanner = {}
	
	_Started = false
	
	_CheckFinale = function()
	{
		if (Director.IsFinale())
		{
			if(this._Started)
				return false;
			this._Started = true;
			
			foreach(func in this.Scanner)
				func();
			return false;
		}
		
		return true;
	}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function (params)
		{
			this._Started = false;
		}
		
		OnGameEvent_round_end = function (params)
		{
			this._Started = false;
		}
		
		OnGameEvent_player_left_safe_area = function(params)
		{
			if(this._Started)
				return;
			
			if (IsMissionFinalMap() || Entities.FindByClassname(null, "env_outtro_stats") || Entities.FindByClassname(null, "trigger_finale"))
				::TimerLib.AddTimerByName("EventLib_CheckFinale", 1.0, this._CheckFinale, null, 1);//TIMER_REPEAT
		}
		
		OnGameEvent_finale_start = function (params)
		{
			if(this._Started)
				return;
			
			this._Started = true;
			
			::TimerLib.RemoveTimer("EventLib_CheckFinale");
			
			foreach(func in this.Scanner)
				func();
		}
	}
}

::EventLib.OnFinaleStart._CheckFinale = ::EventLib.OnFinaleStart._CheckFinale.bindenv(::EventLib.OnFinaleStart);
::EventLib.OnFinaleStart.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnFinaleStart.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnFinaleStart);
::EventLib.OnFinaleStart.GameEvents.OnGameEvent_round_end = ::EventLib.OnFinaleStart.GameEvents.OnGameEvent_round_end.bindenv(::EventLib.OnFinaleStart);
::EventLib.OnFinaleStart.GameEvents.OnGameEvent_player_left_safe_area = ::EventLib.OnFinaleStart.GameEvents.OnGameEvent_player_left_safe_area.bindenv(::EventLib.OnFinaleStart);
::EventLib.OnFinaleStart.GameEvents.OnGameEvent_finale_start = ::EventLib.OnFinaleStart.GameEvents.OnGameEvent_finale_start.bindenv(::EventLib.OnFinaleStart);

__CollectEventCallbacks(::EventLib.OnFinaleStart.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);