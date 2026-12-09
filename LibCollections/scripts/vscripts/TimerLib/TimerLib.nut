/*
	Timer Lib by skysky199 (STEAM_1:0:56199937)
*/
/*
	To make the timer repeat counting, set the flags to TIMER_REPEAT and retrun true.
	
	To prevent a timer with the same name from replacing the existing one, set the flags to TIMER_NO_REPLACE.
	
	To prevent a timer from being deleted at round start, set the flags to TIMER_MAP_CHANGE.
	
	To make the repetitive timer stop, use @KillTimer(), @RemoveTimer() or return false.
	(Non-return is viewed as return false.)
	
	AddTimer() and CreateTimer() will return the timer's index (integer).
	
	AddTimerByName() and CreateTimerByName() will return true if successful.
*/

if ("TimerLib" in getroottable())
	return;

IncludeScript("ConstantLib/ConstantLib");

getconsttable()["TIMER_REPEAT"] <- 1;
getconsttable()["TIMER_NO_REPLACE"] <- 2;
getconsttable()["TIMER_MAP_CHANGE"] <- 4;
	
::TimerLib <-
{
	Timers = {}
	Index = 0
	World = Entities.First()
	
	AddTimer = function (delay, func, params = null, flags = 0)
	{
		local index = this.Index;
		this.Index++;
		
		if (delay <= 0.0)
		{
			if(flags & 1)//TIMER_REPEAT
				delay = 0.001;
			else
				delay = 0.0;
		}
		
		local exec_code = format("this._TimerLib_main(%d)", index);
		
		this.Timers[index] <- 
		{
			self = this.World,
			delay = delay,
			func = func,
			params = params,
			flags = flags,
			lasttime = Time(),
			exec_code = exec_code,
		};
		
		DoEntFire("!self", "RunScriptCode", exec_code, delay, null, this.World);
		
		return index;
	}
	AddTimerByName = function (name, delay, func, params = null, flags = 0)
	{
		if(this.Timers.rawin(name))
		{	
			if(this.Timers[name].flags & 2)//TIMER_NO_REPLACE
				return false;
		}
		
		if (delay <= 0.0)
		{
			if(flags & 1)//TIMER_REPEAT
				delay = 0.001;
			else
				delay = 0.0;
		}
		
		local exec_code = format("this._TimerLib_main(\"%s\")", name);
		
		this.Timers[name] <- 
		{
			self = this.World,
			delay = delay,
			func = func,
			params = params,
			flags = flags,
			lasttime = Time(),
			exec_code = exec_code,
		};
		
		DoEntFire("!self", "RunScriptCode", exec_code, delay, null, this.World);
		
		return true;
	}
	
	CreateTimer = function (delay, func, params = null, flags = 0)
	{
		local index = this.Index;
		this.Index++;
		
		if (delay <= 0.0)
		{
			if(flags & 1)//TIMER_REPEAT
				delay = 0.001;
			else
				delay = 0.0;
		}
		
		local exec_code = format("this._TimerLib_main(%d)", index);
		
		this.Timers[index] <- 
		{
			self = this.World,
			delay = delay,
			func = func,
			params = params,
			flags = flags,
			lasttime = Time(),
			exec_code = exec_code,
		};
		
		DoEntFire("!self", "RunScriptCode", exec_code, delay, null, this.World);
		
		return index;
	}
	CreateTimerByName = function (name, delay, func, params = null, flags = 0)
	{
		if(this.Timers.rawin(name))
		{	
			if(this.Timers[name].flags & 2)//TIMER_NO_REPLACE
				return false;
		}
		
		if (delay <= 0.0)
		{
			if(flags & 1)//TIMER_REPEAT
				delay = 0.001;
			else
				delay = 0.0;
		}
		
		local exec_code = format("this._TimerLib_main(\"%s\")", name);
		
		this.Timers[name] <- 
		{
			self = this.World,
			delay = delay,
			func = func,
			params = params,
			flags = flags,
			lasttime = Time(),
			exec_code = exec_code,
		};
		
		DoEntFire("!self", "RunScriptCode", exec_code, delay, null, this.World);
		
		return true;
	}
	
	KillTimer = function (index)
	{
		if(this.Timers.rawin(index))
		{
			delete this.Timers[index];
			return true;
		}
		return false;
	}
	
	RemoveTimer = function (index)
	{
		if(this.Timers.rawin(index))
		{
			delete this.Timers[index];
			return true;
		}
		return false;
	}
	
	IsTimerExist = function (index)
	{
		if(this.Timers.rawin(index))
			return true;
		return false;
	}
	
	IsTimerValid = function (index)
	{
		if(this.Timers.rawin(index))
			return true;
		return false;
	}
	
	TriggerTimer = function (index, reset = false, remove = false)
	{
		if(this.Timers.rawin(index))
		{
			local timer = this.Timers[index];
			
			if(timer.params == null)
			{
				try
				{
					timer.func();
				}
				catch(exception)
				{
					error("\n********\n");
					error("[TimerLib] Got an ERROR in the timer \"" + index.tostring() + "\": " + exception);
					error("\nAt " + timer.func.getinfos().src);
					error("\n********\n");
				}
			}
			else
			{
				try
				{
					timer.func(timer.params);
				}
				catch(exception)
				{
					error("\n********\n");
					error("[TimerLib] Got an ERROR in the timer \"" + index.tostring() + "\": " + exception);
					error("\nAt " + timer.func.getinfos().src);
					error("\n********\n");
				}
			}
			
			if(remove)
			{
				if(this.Timers.rawin(index))
					delete this.Timers[index];
			}
			else if(reset)
			{
				timer.lasttime = Time();
				DoEntFire("!self", "RunScriptCode", timer.exec_code, timer.delay, null, timer.self);
			}
		}
	}
	
	GetTimeLeft = function (index)
	{
		if(this.Timers.rawin(index))
		{
			local timer = this.Timers[index];
			return (timer.delay - (Time() - timer.lasttime));
		}
		
		return 0.0;
	}
	
	ExecFunction = function(index)
	{
		if(this.Timers.rawin(index))
		{
			local CurTime = Time();
			local timer = this.Timers[index];
			
			//Without adding 0.001 (any < 1 tick number), this result might be incorrect due to floating-point errors.
			if((CurTime - timer.lasttime + 0.001) >= timer.delay)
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
						ret = false;
						error("\n********\n");
						error("[TimerLib] Got an ERROR in the timer \"" + index.tostring() + "\": " + exception);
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
						ret = false;
						error("\n********\n");
						error("[TimerLib] Got an ERROR in the timer \"" + index.tostring() + "\": " + exception);
						error("\nAt " + timer.func.getinfos().src);
						error("\n********\n");
					}
				}
				
				if (ret && timer.flags & 1)//TIMER_REPEAT
				{
					timer.lasttime = CurTime;
					DoEntFire("!self", "RunScriptCode", timer.exec_code, timer.delay, null, timer.self);
				}
				else if(this.Timers.rawin(index))
				{
					if(timer == this.Timers[index])
						delete this.Timers[index];
				}
			}
		}
	}
}//Table End

if(TimerLib.World && TimerLib.World.ValidateScriptScope())
{
	TimerLib.World.GetScriptScope()._TimerLib_main <- TimerLib.ExecFunction.bindenv(::TimerLib);
}

printl(format("Loaded TimerLib version %d", 20260720));