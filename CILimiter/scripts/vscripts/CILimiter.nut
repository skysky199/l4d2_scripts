/*
	CI Limiter by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::CILimiter <-
{
	Settings = 
	{
		Enable = 1
		Mode = 0
		Interval = 40.0
		Threshold = 120
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("CILimiter/maps/" + Director.GetMapName());
		
		if(Table == null)
		{
			Table = HelperLib.LoadTable("CILimiter/Settings");
			
			if(Table == null)
			{
				local Array = 
				[
					"Enable = 1"
					"Mode = 0"
					"Interval = 40.0"
					"Threshold = 120"
				]
				
				HelperLib.SaveTable("CILimiter/Settings", {}, Array);
			}
		}
		
		if(Table != null)
		{
			foreach(setting, val in Table)
			{
				if (setting in CILimiter.Settings)
				{
					CILimiter.Settings[setting] = val;
				}
			}
		}
		
		CILimiter.Settings.Enable = !!CILimiter.Settings.Enable;
		
		CILimiter.Settings.Mode = CILimiter.Settings.Mode.tointeger();
		
		CILimiter.Settings.Interval = CILimiter.Settings.Interval.tofloat();
		
		CILimiter.Settings.Threshold = CILimiter.Settings.Threshold.tointeger();
		
		if(CILimiter.Settings.Interval < 0.1)
			CILimiter.Settings.Interval = 0.1;
		
		if(CILimiter.Settings.Threshold <= 0)
		{
			CILimiter.Settings.Threshold = 0;
			CILimiter.Settings.Mode = 1;
		}
		
		delete LoadSettings;
	}
}

::CILimiterEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		CILimiter.LoadSettings();
		
		if(CILimiter.Settings.Enable)
		{
			if(CILimiter.Settings.Mode == 0)
			{
				CILimiter.Pending <- 0;
				CILimiter.CIAmountCheck <- function()
				{
					if(Director.GetCommonInfectedCount() > this.Settings.Threshold)
					{
						local infs = [];
						local count = 0;
						local infected = null;
						while(infected = Entities.FindByClassname(infected, "infected"))
						{
							infs.append(infected);
							count++;
						}
						
						printl(format("CI Limiter: Amount of CI exceeds the limit, deleting... (%d -> %d)", count, this.Settings.Threshold));
						
						while(count > this.Settings.Threshold)
						{
							infs.pop().Kill();
							count--;
							this.Pending++;
						}
						
						::TimerLib.AddTimer(15.0, this.CIAmountCheck);
					}
					else if(this.Pending)
					{
						local DOTable = DirectorScript.GetDirectorOptions();
						if(!("CommonLimit" in this))
							this.CommonLimit <- "CommonLimit" in DOTable ? DOTable.CommonLimit : null;
						if(!("cm_CommonLimit" in this))
							this.cm_CommonLimit <- "cm_CommonLimit" in DOTable ? DOTable.cm_CommonLimit : null;
						
						DOTable.CommonLimit <- this.Pending;
						DOTable.cm_CommonLimit <- this.Pending;
						ZSpawn({type = 10, pos = Vector(0,0,0)});//Spawn mob (call horde)
						DOTable.CommonLimit <- this.Settings.Threshold;
						DOTable.cm_CommonLimit <- this.Settings.Threshold;
						
						printl(format("CI Limiter: Spawning the deleted CI back... (%d)", this.Pending));
						this.Pending = 0;
						
						::TimerLib.AddTimerByName("CILimiter_Restore", 5.0, function()
						{
							if(Director.GetPendingMobCount() <= 0)
							{
								if("CommonLimit" in this)
								{
									if(this.CommonLimit == null)
									{
										if("CommonLimit" in DOTable)
										{
											delete DOTable.CommonLimit;
										}
									}
									else
									{
										DOTable.CommonLimit <- this.CommonLimit;
									}
								}
								
								if("cm_CommonLimit" in this)
								{
									if(this.cm_CommonLimit == null)
									{
										if("cm_CommonLimit" in DOTable)
										{
											delete DOTable.cm_CommonLimit;
										}
									}
									else
									{
										DOTable.cm_CommonLimit <- this.cm_CommonLimit;
									}
								}
								
								printl("CI Limiter: Delete and spawn processes ended...");
								return false;
							}
							
							return true;
						}.bindenv(this), null, TIMER_REPEAT);
					}
					
					return true;
				}.bindenv(::CILimiter);
			}
			else
			{
				CILimiter.CIAmountCheck <- function()
				{
					if(Director.GetCommonInfectedCount() > this.Settings.Threshold)
					{
						local infs = [];
						local count = 0;
						local infected = null;
						while(infected = Entities.FindByClassname(infected, "infected"))
						{
							infs.append(infected);
							count++;
						}
						
						while(count > this.Settings.Threshold)
						{
							infs.pop().Kill();
							count--;
						}
					}
					
					return true;
				}.bindenv(::CILimiter)
			}
			
			TimerLib.AddTimerByName("CILimiter", CILimiter.Settings.Interval, CILimiter.CIAmountCheck, null, TIMER_REPEAT);
			
			CILimiterEvents.OnGameEvent_round_start_post_nav = function (params) {}
		}
		else
		{
			delete ::CILimiter;
			delete ::CILimiterEvents;
		}
	}
	
	OnGameEvent_round_end = function (params)
	{
		TimerLib.KillTimer("CILimiter");
	}
	OnGameEvent_map_transition = function (params)
	{
		TimerLib.KillTimer("CILimiter");
	}
	OnGameEvent_mission_lost = function (params)
	{
		TimerLib.KillTimer("CILimiter");
	}
	OnGameEvent_finale_vehicle_leaving = function (params)
	{
		TimerLib.KillTimer("CILimiter");
	}
}

__CollectEventCallbacks(::CILimiterEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);