/*
	Event Lib - OnBash by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnBash" in ::EventLib)
	return;

::EventLib.OnBash <- 
{
	Player = {}
	/*
	GameEvents =
	{
		
	}
	*/
	RootFunc = function (basher, bashee)
	{
		if (!basher || !bashee)
			return 0;
		
		local basherid = basher.GetPlayerUserId();
		
		local bashee_player = null;
		local basheeid = 0;
		
		if(bashee.IsPlayer())
		{
			bashee_player = bashee;
			basheeid = bashee.GetPlayerUserId();
			bashee = null;
		}
		else
		{
			basheeid = bashee.GetEntityIndex();
		}
		
		local ret = 0;
		local temp = 0;
		
		foreach(func in this.Player)
		{
			temp = func(basher, basherid, bashee_player, bashee, basheeid);
			if(temp == null)
				temp = 0;
			ret = ret | temp;
		}
		
		if(ret & 2)
			return 2;
		else if (ret & 1)
			return 1;
		else
			return 0;
	}
}//OnBash End

::EventLib.OnBash.RootFunc = ::EventLib.OnBash.RootFunc.bindenv(::EventLib.OnBash);

//__CollectEventCallbacks(::EventLib.OnBash.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);