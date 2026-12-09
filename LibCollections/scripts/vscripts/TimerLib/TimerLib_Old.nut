/*
	Timer Lib by skysky199 (STEAM_1:0:56199937)
*/
/*
	To make the timer repeat counting, set the flags to TIMER_REPEAT and retrun true.
	
	To prevent a timer with the same name from replacing the existing one, set the flags to TIMER_NO_REPLACE.
	
	To prevent a timer from being deleted at round start, set the flags to TIMER_MAP_CHANGE.
	
	To make the repetitive timer stop, use @KillTimer(), @RemoveTimer() or return false.
	(It seems that a non-return is viewed as return false.)
	
	CreateTimer() will return the thinker entity, and if you want to stop it, use ent.Kill().
	
	You can use Entities.FindByName() to find the timer created by @CreateTimerByName(), or @GetTimerEntityByName().
*/
/*
//director_base_addon.nut
if ("TimerLib" in getroottable())
{
	TimerLib.Index = 0;
	
	local DummyEnt = Entities.FindByName(null, "TimerLib_DummyEnt");
	//Create dummy entity
	if (!DummyEnt)
	{
		DummyEnt = SpawnEntityFromTable("info_target", {targetname = "TimerLib_DummyEnt"});
		if(DummyEnt.ValidateScriptScope())
		{
			DummyEnt.GetScriptScope().Think <- function()
			{
				TimerLib.ThinkFunction();
				return 0.1;
			}
			AddThinkToEnt(DummyEnt, "Think");
		}
		else
		{
			error("\n********\n");
			error("[TimerLib] Failed to create a dummy entity!");
			error("\n********\n");
		}
	}
	
	local table = clone(TimerLib.Timers);
	
	foreach(name, tbl in table)
	{
		if(tbl.flags & 4)//TIMER_MAP_CHANGE
			continue;
		
		delete TimerLib.Timers[name];
	}
	
	table = clone(TimerLib.Thinkers);
	
	foreach(name, tbl in table)
	{
		if(tbl.ent.IsValid())
			tbl.ent.Kill();
		
		delete TimerLib.Thinkers[name];
	}
}
*/
IncludeScript("ConstantLib/ConstantLib");

if (!("TimerLib" in getroottable()))
{
	getconsttable()["TIMER_REPEAT"] <- 1;
	getconsttable()["TIMER_NO_REPLACE"] <- 2;
	getconsttable()["TIMER_MAP_CHANGE"] <- 4;
	
::TimerLib <-
{
	Timers = {}
	Thinkers = {}
	Index = 0
	
	AddTimer = function (delay, func, params = null, flags = 0)
	{
		TimerLib.Index = TimerLib.Index >> 15 ? 0 : TimerLib.Index+1;
		
		TimerLib.Timers[TimerLib.Index] <- 
		{
			delay = delay,
			func = func,
			params = params,
			flags = flags,
			lasttime = Time()
		};
		
		return TimerLib.Index;
	}
	AddTimerByName = function (name, delay, func, params = null, flags = 0)
	{
		if(name in TimerLib.Timers)
		{	
			if(TimerLib.Timers[name].flags & 2)//TIMER_NO_REPLACE
				return false;
		}
		
		TimerLib.Timers[name] <- 
		{
			delay = delay,
			func = func,
			params = params,
			flags = flags,
			lasttime = Time()
		};
		
		return true;
	}
	
	KillTimer = function (index)
	{
		if(index in TimerLib.Timers)
		{
			delete TimerLib.Timers[index];
			return true;
		}
		if(index in TimerLib.Thinkers)
		{
			if (TimerLib.Thinkers[index].ent.IsValid())
				TimerLib.Thinkers[index].ent.Kill();
			
			delete TimerLib.Thinkers[index];
			return true;
		}
		return false;
	}
	
	RemoveTimer = function (index)
	{
		if(index in TimerLib.Timers)
		{
			delete TimerLib.Timers[index];
			return true;
		}
		return false;
	}
	
	IsTimerExist = function (index)
	{
		if(index in TimerLib.Timers || index in TimerLib.Thinkers)
			return true;
		return false;
	}
	
	GetTimerEntityByName = function(name)
	{
		if(name in TimerLib.Thinkers)
		{
			if(TimerLib.Thinkers[name].ent.IsValid())
				return TimerLib.Thinkers[name].ent;
		}
		return null;
	}
	
	TriggerTimer = function (index, reset = false)
	{
		if(index in TimerLib.Timers)
		{
			if(TimerLib.Timers[index].params == null)
			{
				try
				{
					TimerLib.Timers[index].func();
				}
				catch(exception)
				{
					error("\n********\n");
					error("[TimerLib] Got an ERROR in the timer \"" + index.tostring() + "\": " + exception);
					error("\nAt " + TimerLib.Timers[index].func.getinfos().src);
					error("\n********\n");
				}
			}
			else
			{
				try
				{
					TimerLib.Timers[index].func(TimerLib.Timers[index].params);
				}
				catch(exception)
				{
					error("\n********\n");
					error("[TimerLib] Got an ERROR in the timer \"" + index.tostring() + "\": " + exception);
					error("\nAt " + TimerLib.Timers[index].func.getinfos().src);
					error("\n********\n");
				}
			}
			
			if(reset)
				TimerLib.Timers[index].lasttime = Time();
		}
		else if (index in TimerLib.Thinkers)
		{
			local timethinker = TimerLib.Thinkers[index].ent;
			local scope = TimerLib.Thinkers[index].scope;
			if(scope.params == null)
			{
				try
				{
					ret = scope.func();
				}
				catch(exception)
				{
					error("\n********\n");
					error("[TimerLib] Got an ERROR in a thinker: " + exception);
					error("\nAt " + scope.func.getinfos().src);
					error("\n********\n");
				}
			}
			else
			{
				try
				{
					ret = scope.func(scope.params);
				}
				catch(exception)
				{
					error("\n********\n");
					error("[TimerLib] Got an ERROR in a thinker: " + exception);
					error("\nAt " + scope.func.getinfos().src);
					error("\n********\n");
				}
			}
			
			if(reset)
				scope.lasttime = Time();
		}
	}
	
	ThinkFunction = function()
	{
		local CurTime = Time();
		
		foreach (name, timer in TimerLib.Timers)
		{
			if ((CurTime - timer.lasttime) >= timer.delay)
			{
				local ret;
				
				if(timer.params == null)
				{
					try
					{
						ret = timer.func();
					}
					catch(exception)
					{
						error("\n********\n");
						error("[TimerLib] Got an ERROR in the timer \"" + name.tostring() + "\": " + exception);
						error("\nAt " + timer.func.getinfos().src);
						error("\n********\n");
					}
				}
				else
				{
					try
					{
						ret = timer.func(timer.params);
					}
					catch(exception)
					{
						error("\n********\n");
						error("[TimerLib] Got an ERROR in the timer \"" + name.tostring() + "\": " + exception);
						error("\nAt " + timer.func.getinfos().src);
						error("\n********\n");
					}
				}
				
				if (ret && timer.flags & 1)//TIMER_REPEAT
					timer.lasttime = CurTime;
				else if (name in TimerLib.Timers)
					delete TimerLib.Timers[name];
			}
		}
	}
	
	CreateTimer = function (delay, func, params = null, flags = 0)
	{
		local name = UniqueString();
		local timethinker = SpawnEntityFromTable("info_target", {targetname = name});
		if(timethinker && timethinker.ValidateScriptScope())
		{
			local scope = timethinker.GetScriptScope();
			
			scope.lasttime <- Time();
			scope.delay <- delay;
			scope.func <- func;
			scope.params <- params;
			scope.flags <- flags;
			scope.Think <- function()
			{
				local CurTime = Time();
				local scope = self.GetScriptScope();
				if ((CurTime - scope.lasttime) >= scope.delay)
				{
					local ret;
					
					if(scope.params == null)
					{
						try
						{
							ret = scope.func();
						}
						catch(exception)
						{
							error("\n********\n");
							error("[TimerLib] Got an ERROR in a thinker: " + exception);
							error("\nAt " + scope.func.getinfos().src);
							error("\n********\n");
						}
					}
					else
					{
						try
						{
							ret = scope.func(scope.params);
						}
						catch(exception)
						{
							error("\n********\n");
							error("[TimerLib] Got an ERROR in a thinker: " + exception);
							error("\nAt " + scope.func.getinfos().src);
							error("\n********\n");
						}
					}
					
					if(ret && (scope.flags & 1))//TIMER_REPEAT
						return scope.delay;
					else
					{
						if(name in TimerLib.Thinkers)
							delete TimerLib.Thinkers[name];
						self.Kill();
					}
				}
				else
					return 0.01;
			}
			AddThinkToEnt(timethinker, "Think");
			
			TimerLib.Thinkers[name] <- 
			{
				ent = timethinker
				scope = scope
			}
			return timethinker;
		}
		else
		{
			error("\n********\n");
			error("[TimerLib] Failed to create a thinker entity!");
			error("\n********\n");
		}
		
		return null;
	}
	
	CreateTimerByName = function (name, delay, func, params = null, flags = 0)
	{
		local timethinker;
		local scope;
		local notexist = false;
		
		if(name in TimerLib.Thinkers)
		{	
			scope = TimerLib.Thinkers[name].scope;
			if(scope.flags & 2)//TIMER_NO_REPLACE
				return null;
			
			timethinker = TimerLib.Thinkers[name].ent;
		}
		else
		{
			timethinker = SpawnEntityFromTable("info_target", {targetname = name});
			if(timethinker && timethinker.ValidateScriptScope())
			{
				scope = timethinker.GetScriptScope();
			}
			else
			{
				error("\n********\n");
				error("[TimerLib] Failed to create a thinker entity!");
				error("\n********\n");
				return null;
			}
			
			notexist = true;
		}
		
		scope.lasttime <- Time();
		scope.delay <- delay;
		scope.func <- func;
		scope.params <- params;
		scope.flags <- flags;
		scope.Think <- function()
		{
			local CurTime = Time();
			local scope = self.GetScriptScope();
			if ((CurTime - scope.lasttime) >= scope.delay)
			{
				local ret;
				
				if(scope.params == null)
				{
					try
					{
						ret = scope.func();
					}
					catch(exception)
					{
						error("\n********\n");
						error("[TimerLib] Got an ERROR in a thinker: " + exception);
						error("\nAt " + scope.func.getinfos().src);
						error("\n********\n");
					}
				}
				else
				{
					try
					{
						ret = scope.func(scope.params);
					}
					catch(exception)
					{
						error("\n********\n");
						error("[TimerLib] Got an ERROR in a thinker: " + exception);
						error("\nAt " + scope.func.getinfos().src);
						error("\n********\n");
					}
				}
				
				if(ret && (scope.flags & 1))//TIMER_REPEAT
					return scope.delay;
				else
				{
					if(name in TimerLib.Thinkers)
						delete TimerLib.Thinkers[name];
					self.Kill();
				}
			}
			else
				return 0.01;
		}
		if(notexist)
			AddThinkToEnt(timethinker, "Think");
		
		TimerLib.Thinkers[name] <- 
		{
			ent = timethinker
			scope = scope
		}
		return timethinker;
	}
	
}//Table End
	printl(format("Loaded TimerLib version %d", 20251111));
}//Timer Lib End