/*
	Scripted Mode Hooks Loader by skysky199 (STEAM_1:0:56199937)
	Used for Lib Collections - Event Lib.
*/

if(!("ScriptedModeHooksLoader" in getroottable()))
{
	::ScriptedModeHooksLoader <-
	{
		SkipFirst = true
		Hooks = 
		{
			AllowBash			= {Funcs = [], _init = null, _func = null}
			AllowTakeDamage 	= {Funcs = [], _init = null, _func = null}
			BotQuery			= {Funcs = [], _init = null, _func = null}
			CanPickupObject		= {Funcs = [], _init = null, _func = null}
			InterceptChat		= {Funcs = [], _init = null, _func = null}
			UserConsoleCommand	= {Funcs = [], _init = null, _func = null}
		}
	}
	
	::ScriptedModeHooksLoader.Hooks.AllowBash._init = function(skip)
	{
		if(!skip)//Wait for scripts that might load EventLib.OnBash
		{
			if(this._func)//Clean up the functions of the previous round.
			{
				if("AllowBash" in g_ModeScript && g_ModeScript.AllowBash == this._func)
					delete g_ModeScript.AllowBash;
				if("AllowBash" in g_MapScript && g_MapScript.AllowBash == this._func)
					delete g_MapScript.AllowBash;
				if("AllowBash" in getroottable() && getroottable().AllowBash == this._func)
					delete getroottable().AllowBash;
				this.Funcs.clear();
			}
			
			return;
		}
		
		//Load AllowBash only if EventLib.OnBash loaded
		if(!("EventLib" in getroottable()))
			return;
		if(!("OnBash" in ::EventLib))
			return;
		
		if(this._func == null)
		{
			local Scope = this;
			
			this._func = function(basher, bashee)
			{
				local ret = 0;
				local temp = 0;
				
				foreach(idx, func in Scope.Funcs)
				{
					temp = func(basher, bashee);
					if(temp == 1 || temp == 2)
						ret = ret | temp;
				}
				
				if(ret & 2)
					return 2;
				else if (ret & 1)
					return 1;
				else
					return 0;
			}
		}
		
		this.Funcs.append(::EventLib.OnBash.RootFunc);
		
		//Left 4 Lib
		if("HooksHub" in getroottable())
			::HooksHub.SetAllowBash("EventLib", this._func);
		//VSLib
		else if("VSLib" in getroottable())
		{
			local Scope = this;
			
			::EasyLogic.OnBash.EventLib <- function(basher, bashee)
			{
				return Scope._func(basher.GetBaseEntity(), bashee.GetBaseEntity());
			}
		}
		else
		{
			if("AllowBash" in g_ModeScript && typeof(g_ModeScript.AllowBash) == "function")
				this.Funcs.append(g_ModeScript.AllowBash);
			else if("AllowBash" in g_MapScript && typeof(g_MapScript.AllowBash) == "function")
				this.Funcs.append(g_MapScript.AllowBash);
			else if("AllowBash" in getroottable() && typeof(getroottable().AllowBash) == "function")
				this.Funcs.append(getroottable().AllowBash);
			
			g_ModeScript.AllowBash <- this._func;
			g_MapScript.AllowBash <- g_ModeScript.AllowBash;
			getroottable().AllowBash <- g_ModeScript.AllowBash;
		}
	}
	
	::ScriptedModeHooksLoader.Hooks.AllowTakeDamage._init = function(skip)
	{
		if(!skip)//Wait for scripts that might load EventLib.OnTakeDamage or EventLib.OnGiveDamage.
		{
			if(this._func)//Clean up the functions of the previous round.
			{
				if("AllowTakeDamage" in g_ModeScript && g_ModeScript.AllowTakeDamage == this._func)
					delete g_ModeScript.AllowTakeDamage;
				if("AllowTakeDamage" in g_MapScript && g_MapScript.AllowTakeDamage == this._func)
					delete g_MapScript.AllowTakeDamage;
				if("AllowTakeDamage" in getroottable() && getroottable().AllowTakeDamage == this._func)
					delete getroottable().AllowTakeDamage;
				this.Funcs.clear();
			}
			
			return;
		}
		
		//Load AllowTakeDamage only if EventLib.OnTakeDamage/OnGiveDamage loaded
		if(!("EventLib" in getroottable()))
			return;
		if("OnTakeDamage" in ::EventLib)
			this.Funcs.append(::EventLib.OnTakeDamage.RootFunc);
		if("OnGiveDamage" in ::EventLib)
			this.Funcs.append(::EventLib.OnGiveDamage.RootFunc);
		if(this.Funcs.len() == 0)
			return;
		
		if(this._func == null)
		{
			local Scope = this;
			
			this._func = function (damagetable)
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
		if("HooksHub" in getroottable()) 
			::HooksHub.SetAllowTakeDamage("EventLib", this._func);
		//VSLib
		else if("VSLib" in getroottable())
			::EasyLogic.OnTakeDamage.EventLib <- this._func;
		else
		{
			if("AllowTakeDamage" in g_ModeScript && typeof(g_ModeScript.AllowTakeDamage) == "function")
				this.Funcs.append(g_ModeScript.AllowTakeDamage);
			else if("AllowTakeDamage" in g_MapScript && typeof(g_MapScript.AllowTakeDamage) == "function")
				this.Funcs.append(g_MapScript.AllowTakeDamage);
			else if("AllowTakeDamage" in getroottable() && typeof(getroottable().AllowTakeDamage) == "function")
				this.Funcs.append(getroottable().AllowTakeDamage);
			
			g_ModeScript.AllowTakeDamage <- this._func;
			g_MapScript.AllowTakeDamage <- g_ModeScript.AllowTakeDamage;
			getroottable().AllowTakeDamage <- g_ModeScript.AllowTakeDamage;
		}
	}
	
	::ScriptedModeHooksLoader.Hooks.BotQuery._init = function(skip)
	{
		if(!skip)//Wait for scripts that might load EventLib.OnBotQuery
		{
			if(this._func)//Clean up the functions of the previous round.
			{
				if ("BotQuery" in g_ModeScript && g_ModeScript.BotQuery == this._func)
					delete g_ModeScript.BotQuery;
				if ("BotQuery" in g_MapScript && g_MapScript.BotQuery == this._func)
					delete g_MapScript.BotQuery;
				if ("BotQuery" in getroottable() && getroottable().BotQuery == this._func)
					delete getroottable().BotQuery;
				this.Funcs.clear();
			}
			
			return;
		}
		
		//Load BotQuery only if EventLib.OnBotQuery loaded
		if(!("EventLib" in getroottable()))
			return;
		if(!("OnBotQuery" in ::EventLib))
			return;
		
		if(this._func == null)
		{
			local Scope = this;
			
			this._func = function (queryflag, entity, defaultvalue)
			{
				local ret = true;
				
				foreach(idx, func in Scope.Funcs)
				{
					if(!func(queryflag, entity, defaultvalue))
						ret = false;
				}
				
				return ret;
			}
		}
		
		this.Funcs.append(::EventLib.OnBotQuery.RootFunc);
		
		//Left 4 Lib
		if("HooksHub" in getroottable())
			::HooksHub.SetBotQuery("EventLib", this._func);
		//VSLib
		else if("VSLib" in getroottable())
		{
			::EasyLogic.OnBotQuery.EventLib <- this._func;
		}
		else
		{
			if("BotQuery" in g_ModeScript && typeof(g_ModeScript.BotQuery) == "function")
				this.Funcs.append(g_ModeScript.BotQuery);
			else if("BotQuery" in g_MapScript && typeof(g_MapScript.BotQuery) == "function")
				this.Funcs.append(g_MapScript.BotQuery);
			else if("BotQuery" in getroottable() && typeof(getroottable().BotQuery) == "function")
				this.Funcs.append(getroottable().BotQuery);
			
			g_ModeScript.BotQuery <- this._func;
			g_MapScript.BotQuery <- g_ModeScript.BotQuery;
			getroottable().BotQuery <- g_ModeScript.BotQuery;
		}
	}
	
	::ScriptedModeHooksLoader.Hooks.CanPickupObject._init = function(skip)
	{
		if(!skip)//Wait for scripts that might load EventLib.CanPickupObject
		{
			if(this._func)//Clean up the functions of the previous round.
			{
				if("CanPickupObject" in g_ModeScript && g_ModeScript.CanPickupObject == this._func)
					delete g_ModeScript.CanPickupObject;
				if("CanPickupObject" in g_MapScript && g_MapScript.CanPickupObject == this._func)
					delete g_MapScript.CanPickupObject;
				if("CanPickupObject" in getroottable() && getroottable().CanPickupObject == this._func)
					delete getroottable().CanPickupObject;
				this.Funcs.clear();
			}
			
			return;
		}
		
		//Load CanPickupObject only if EventLib.CanPickupObject loaded
		if(!("EventLib" in getroottable()))
			return;
		if(!("CanPickupObject" in ::EventLib))
			return;
		
		if (this._func == null)
		{
			local Scope = this;
			
			this._func = function(object)
			{
				local ret = true;
				
				foreach(idx, func in Scope.Funcs)
				{
					if(!func(object))
						ret = false;
				}
				
				return ret;
			}
		}
		
		this.Funcs.append(::EventLib.CanPickupObject.RootFunc);
		
		//Left 4 Lib
		if ("HooksHub" in getroottable())
			::HooksHub.SetCanPickupObject("EventLib", this._func);
		//VSLib
		else if ("VSLib" in getroottable())
		{
			local Scope = this;
			
			::EasyLogic.Notifications.CanPickupObject.EventLib <- function(object, classname)
			{
				return Scope._func(object.GetBaseEntity());
			}.bindenv(this)
		}
		else
		{
			if("CanPickupObject" in g_ModeScript && typeof(g_ModeScript.CanPickupObject) == "function")
				this.Funcs.append(g_ModeScript.CanPickupObject);
			else if("CanPickupObject" in g_MapScript && typeof(g_MapScript.CanPickupObject) == "function")
				this.Funcs.append(g_MapScript.CanPickupObject);
			else if("CanPickupObject" in getroottable() && typeof(getroottable().CanPickupObject) == "function")
				this.Funcs.append(getroottable().CanPickupObject);
			
			g_ModeScript.CanPickupObject <- this._func;
			g_MapScript.CanPickupObject <- g_ModeScript.CanPickupObject;
			getroottable().CanPickupObject <- g_ModeScript.CanPickupObject;
		}
	}
	
	::ScriptedModeHooksLoader.Hooks.InterceptChat._init = function(skip)
	{
		if(!skip)//Wait for scripts that might load EventLib.InterceptChat
		{
			if(this._func)//Clean up the functions of the previous round.
			{
				if("InterceptChat" in g_ModeScript && g_ModeScript.InterceptChat == this._func)
					delete g_ModeScript.InterceptChat;
				if("InterceptChat" in g_MapScript && g_MapScript.InterceptChat == this._func)
					delete g_MapScript.InterceptChat;
				if("InterceptChat" in getroottable() && getroottable().InterceptChat == this._func)
					delete getroottable().InterceptChat;
				this.Funcs.clear();
			}
			
			return;
		}
		
		//Load InterceptChat only if EventLib.InterceptChat loaded
		if(!("EventLib" in getroottable()))
			return;
		if(!("InterceptChat" in ::EventLib))
			return;
		
		if(this._func == null)
		{
			local Scope = this;
			
			this._func <- function (message, speaker)
			{
				local ret = true;
				
				foreach(idx, func in Scope.Funcs)
				{
					if(!func(message, speaker))
						ret = false;
				}
				
				return ret;
			}
		}
		
		this.Funcs.append(::EventLib.InterceptChat.RootFunc);
		
		//Left 4 Lib
		if ("HooksHub" in getroottable())
			::HooksHub.SetInterceptChat("EventLib", this._func);
		//VSLib
		else if ("VSLib" in getroottable())
		{
			::EasyLogic.AddInterceptChat(this._func);
		}
		else
		{
			if("InterceptChat" in g_ModeScript && typeof(g_ModeScript.InterceptChat) == "function")
				this.Funcs.append(g_ModeScript.InterceptChat);
			else if("InterceptChat" in g_MapScript && typeof(g_MapScript.InterceptChat) == "function")
				this.Funcs.append(g_MapScript.InterceptChat);
			else if("InterceptChat" in getroottable() && typeof(getroottable().InterceptChat) == "function")
				this.Funcs.append(getroottable().InterceptChat);
			
			g_ModeScript.InterceptChat <- this._func;
			g_MapScript.InterceptChat <- g_ModeScript.InterceptChat;
			getroottable().InterceptChat <- g_ModeScript.InterceptChat;
		}
	}
	
	::ScriptedModeHooksLoader.Hooks.UserConsoleCommand._init = function(skip)
	{
		if(!skip)//Wait for scripts that might load EventLib.OnConsoleCommand
		{
			if(this._func)//Clean up the functions of the previous round.
			{
				if("UserConsoleCommand" in g_ModeScript && g_ModeScript.UserConsoleCommand == this._func)
					delete g_ModeScript.UserConsoleCommand;
				if("UserConsoleCommand" in g_MapScript && g_MapScript.UserConsoleCommand == this._func)
					delete g_MapScript.UserConsoleCommand;
				if("UserConsoleCommand" in getroottable() && getroottable().UserConsoleCommand == this._func)
					delete getroottable().UserConsoleCommand;
				this.Funcs.clear();
			}
			
			return;
		}
		
		//Load UserConsoleCommand only if EventLib.OnConsoleCommand loaded
		if(!("EventLib" in getroottable()))
			return;
		if(!("OnConsoleCommand" in ::EventLib))
			return;
		
		if(this._func == null)
		{
			local Scope = this;
			
			this._func = function(playerScript, arg)
			{
				foreach(idx, func in Scope.Funcs)
					func(playerScript, arg);
			}
		}
		
		this.Funcs.append(::EventLib.OnConsoleCommand.RootFunc);
		
		//Left 4 Lib
		if ("HooksHub" in getroottable())
			::HooksHub.SetUserConsoleCommand("EventLib", this._func);
		//VSLib
		else if ("VSLib" in getroottable())
		{
			local Scope = this;
			
			::EasyLogic.OnUserCommand.EventLib <- function(player, argArray, arg)
			{
				Scope._func(player.GetBaseEntity(), arg);
			}
		}
		else
		{
			if ("UserConsoleCommand" in g_ModeScript && typeof(g_ModeScript.UserConsoleCommand) == "function")
				this.Funcs.append(g_ModeScript.UserConsoleCommand);
			else if ("UserConsoleCommand" in g_MapScript && typeof(g_MapScript.UserConsoleCommand) == "function")
				this.Funcs.append(g_MapScript.UserConsoleCommand);
			else if ("UserConsoleCommand" in getroottable() && typeof(getroottable().UserConsoleCommand) == "function")
				this.Funcs.append(getroottable().UserConsoleCommand);
			
			g_ModeScript.UserConsoleCommand <- this._func;
			g_MapScript.UserConsoleCommand <- g_ModeScript.UserConsoleCommand;
			getroottable().UserConsoleCommand <- g_ModeScript.UserConsoleCommand;
		}
	}
}

::ScriptedModeHooksLoader.SkipFirst = !::ScriptedModeHooksLoader.SkipFirst;

local SkipFirst = ::ScriptedModeHooksLoader.SkipFirst;

foreach(name, tbl in ::ScriptedModeHooksLoader.Hooks)
{
	tbl._init(SkipFirst);
}