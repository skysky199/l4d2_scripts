::VSLibTimerFix <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if("VSLib" in getroottable() && !Entities.FindByName(null, "vslib_timer"))
		{
			::VSLib.Timers._thinkTimer <- SpawnEntityFromTable("info_target", { targetname = "vslib_timer" });
			if (::VSLib.Timers._thinkTimer != null)
			{
				::VSLib.Timers._thinkTimer.ValidateScriptScope();
				local scrScope = ::VSLib.Timers._thinkTimer.GetScriptScope();
				scrScope["ThinkTimer"] <- ::VSLib.Timers._thinkFunc;
				AddThinkToEnt(::VSLib.Timers._thinkTimer, "ThinkTimer");
			}
			else
				throw "VSLib Error: Timer system could not be created; Could not create dummy entity";
		}
	}
}

__CollectEventCallbacks(::VSLibTimerFix, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
