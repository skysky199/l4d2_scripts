/*
	Time Info HUD by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("CacheLib/HUD");

local GetHUDTable = ::CacheLib.GetHUDTable.bindenv(::CacheLib)

if("TimeInfoHUD" in getroottable())
{
	foreach(name, settings in TimeInfoHUD.Settings)
	{
		::CacheLib.RemoveHUDTable(name);
	}
}

::TimeInfoHUD <-
{
	Settings = 
	{
		LocalTimeHUD = 
		{
			ShowTeam = 0
			Blink = 0
			Background = 0
			Align = 0
			PositionX = 0.87
			PositionY = 0.0
			Width = 0.12
			Height = 0.04
			Rate = 1.0
			Format = 0
			Separator = ":"
		}
		DateHUD = 
		{
			ShowTeam = 0
			Blink = 0
			Background = 0
			Align = 2
			PositionX = 0.01
			PositionY = 0.0
			Width = 0.12
			Height = 0.04
			Rate = 0.0
			Format = 4
			Separator = "-"
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("TimeInfoHUD/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"LocalTimeHUD ="
				"{"
				"	ShowTeam = 0"
				"	Blink = 0"
				"	Background = 0"
				"	Align = 0"
				"	PositionX = 0.84"
				"	PositionY = 0.0"
				"	Width = 0.15"
				"	Height = 0.04"
				"	Rate = 1.0"
				"	Format = 0"
				"	Separator = \":\""
				"}"
				"DateHUD ="
				"{"
				"	ShowTeam = 0"
				"	Blink = 0"
				"	Background = 0"
				"	Align = 2"
				"	PositionX = 0.01"
				"	PositionY = 0.0"
				"	Width = 0.15"
				"	Height = 0.04"
				"	Rate = 0.0"
				"	Format = 4"
				"	Separator = \"-\""
				"}"
			]
			HelperLib.SaveTable("TimeInfoHUD/Settings", {}, Array);
		}
		else 
		{
			TimeInfoHUD.Settings = Table;
		}
		
		Table = clone(TimeInfoHUD.Settings);
		
		foreach(name, settings in Table)
		{
			if(typeof(settings) == "table")
			{
				if("ShowTeam" in settings && "Blink" in settings && "Background" in settings && "Align" in settings &&
				"PositionX" in settings && "PositionY" in settings && "Width" in settings && "Height" in settings &&
				"Rate" in settings && "Format" in settings && "Separator" in settings)
				{
					TimeInfoHUD.Settings[name].ShowTeam = settings.ShowTeam.tointeger();
					
					TimeInfoHUD.Settings[name].Blink = !!settings.Blink;
					
					TimeInfoHUD.Settings[name].Background = !!settings.Background;
					
					TimeInfoHUD.Settings[name].Align = settings.Align.tointeger();
					
					settings.PositionX = settings.PositionX.tofloat();
					if(settings.PositionX < 0.0)
						settings.PositionX = 0.0;
					else if(settings.PositionX > 1.0)
						settings.PositionX = 1.0;
					TimeInfoHUD.Settings[name].PositionX = settings.PositionX;
					
					settings.PositionY = settings.PositionY.tofloat();
					if(settings.PositionY < 0.0)
						settings.PositionY = 0.0;
					else if(settings.PositionY > 1.0)
						settings.PositionY = 1.0;
					TimeInfoHUD.Settings[name].PositionY = settings.PositionY;
					
					settings.Width = settings.Width.tofloat();
					if(settings.Width < 0.0)
						settings.Width = 0.0;
					else if(settings.Width > 1.0)
						settings.Width = 1.0;
					TimeInfoHUD.Settings[name].Width = settings.Width;
					
					settings.Height = settings.Height.tofloat();
					if(settings.Height < 0.0)
						settings.Height = 0.0;
					else if(settings.Height > 1.0)
						settings.Height = 1.0;
					TimeInfoHUD.Settings[name].Height = settings.Height;
					
					TimeInfoHUD.Settings[name].Rate = settings.Rate.tofloat();
					
					TimeInfoHUD.Settings[name].Format = settings.Format.tointeger();
					
					TimeInfoHUD.Settings[name].Separator = settings.Separator.tostring();
					
					continue;
				}
			}
			
			delete TimeInfoHUD.Settings[name];
		}
		
		delete LoadSettings;
	}
	
	HUDFlags = {/*LocalTimeHUD = 832, DateHUD = 320*/}
	
	TimeTable = {}
	LastTime = 0.0
	
	Synchronize = function()
	{
		local sec = this.TimeTable.second;
		
		TimerLib.AddTimer(0.01, function(scope)
		{
			scope.TimeTable.clear();
			LocalTime(scope.TimeTable);
			if(sec == scope.TimeTable.second)
				return true;
			
			foreach(name, settings in scope.Settings)
			{
				if(settings.Rate > 0.0)
				{
					TimerLib.AddTimerByName(name, settings.Rate, scope.UpdateHUD.bindenv(scope), name, TIMER_REPEAT);
					TimerLib.TriggerTimer(name);
				}
			}
			
			return false;
		}, this, TIMER_REPEAT);
	}
	
	UpdateHUD = function(name)
	{
		local HUDTable = GetHUDTable(name);
		if(!HUDTable)
			return false;
		
		local settings = this.Settings[name];
		
		if(!("dataval" in HUDTable))
		{
			HUDTable.flags <- this.HUDFlags[name];
			
			HUDPlace(HUDTable.slot,
			settings.PositionX,
			settings.PositionY,
			settings.Width,
			settings.Height);
		}
		
		local GameTime = Time();
		if((GameTime - this.LastTime) >= 0.01)
		{
			LocalTime(this.TimeTable);
			this.LastTime = GameTime;
		}
		
		switch(settings.Format)
		{
			case 0:
			{
				HUDTable.dataval <- format("%s%s%s%s%s",
				(this.TimeTable.hour < 10)   ? ("0" + this.TimeTable.hour.tostring()) : this.TimeTable.hour.tostring(),
				settings.Separator,
				(this.TimeTable.minute < 10) ? ("0" + this.TimeTable.minute.tostring()) : this.TimeTable.minute.tostring(),
				settings.Separator,
				(this.TimeTable.second < 10) ? ("0" + this.TimeTable.second.tostring()) : this.TimeTable.second.tostring());
				
				break;
			}
			case 1:
			{
				local AMPM;
				if(this.TimeTable.hour > 12)
				{
					AMPM = "PM"
					this.TimeTable.hour -= 12;
				}
				else
				{
					AMPM = "AM"
				}
				
				HUDTable.dataval <- format("%s%s%s%s%s %s",
				(this.TimeTable.hour < 10)   ? ("0" + this.TimeTable.hour.tostring()) : this.TimeTable.hour.tostring(),
				settings.Separator,
				(this.TimeTable.minute < 10) ? ("0" + this.TimeTable.minute.tostring()) : this.TimeTable.minute.tostring(),
				settings.Separator,
				(this.TimeTable.second < 10) ? ("0" + this.TimeTable.second.tostring()) : this.TimeTable.second.tostring(),
				AMPM);
				
				break;
			}
			case 2:
			{
				HUDTable.dataval <- format("%s%s%s",
				(this.TimeTable.hour < 10)   ? ("0" + this.TimeTable.hour.tostring()) : this.TimeTable.hour.tostring(),
				settings.Separator,
				(this.TimeTable.minute < 10) ? ("0" + this.TimeTable.minute.tostring()) : this.TimeTable.minute.tostring());
				
				break;
			}
			case 3:
			{
				local AMPM;
				if(this.TimeTable.hour > 12)
				{
					AMPM = "PM"
					this.TimeTable.hour -= 12;
				}
				else
				{
					AMPM = "AM"
				}
				
				HUDTable.dataval <- format("%s%s%s %s",
				(this.TimeTable.hour < 10)   ? ("0" + this.TimeTable.hour.tostring()) : this.TimeTable.hour.tostring(),
				settings.Separator,
				(this.TimeTable.minute < 10) ? ("0" + this.TimeTable.minute.tostring()) : this.TimeTable.minute.tostring(),
				AMPM);
				
				break;
			}
			case 4:
			{
				HUDTable.dataval <- format("%s%s%s%s%s",
				this.TimeTable.year.tostring(),
				settings.Separator,
				(this.TimeTable.month < 10) ? ("0" + this.TimeTable.month.tostring()) : this.TimeTable.month.tostring(),
				settings.Separator,
				(this.TimeTable.day < 10) ? ("0" + this.TimeTable.day.tostring()) : this.TimeTable.day.tostring());
				
				break;
			}
			case 5:
			{
				HUDTable.dataval <- format("%s%s%s%s%s",
				(this.TimeTable.month < 10) ? ("0" + this.TimeTable.month.tostring()) : this.TimeTable.month.tostring(),
				settings.Separator,
				(this.TimeTable.day < 10) ? ("0" + this.TimeTable.day.tostring()) : this.TimeTable.day.tostring(),
				settings.Separator,
				this.TimeTable.year.tostring());
				
				break;
			}
			case 6:
			{
				HUDTable.dataval <- format("%s%s%s%s%s",
				(this.TimeTable.day < 10) ? ("0" + this.TimeTable.day.tostring()) : this.TimeTable.day.tostring(),
				settings.Separator,
				(this.TimeTable.month < 10) ? ("0" + this.TimeTable.month.tostring()) : this.TimeTable.month.tostring(),
				settings.Separator,
				this.TimeTable.year.tostring());
				
				break;
			}
		}
		
		return true;
	}
}

::TimeInfoHUDEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		TimeInfoHUD.LoadSettings();
		
		LocalTime(TimeInfoHUD.TimeTable);
		TimeInfoHUD.Synchronize();
		
		local flags, HUDTable;
		foreach(name, settings in TimeInfoHUD.Settings)
		{
			flags = 0;
			if(settings.ShowTeam == 1)
				flags = flags | HUD_FLAG_TEAM_SURVIVORS;
			else if(settings.ShowTeam == 2)
				flags = flags | HUD_FLAG_TEAM_INFECTED;
				
			if(settings.Blink)
				flags = flags | HUD_FLAG_BLINK;
			
			if(!settings.Background)
				flags = flags | HUD_FLAG_NOBG;
			
			if(settings.Align == 1)
				flags = flags | HUD_FLAG_ALIGN_CENTER;
			else if(settings.Align == 2)
				flags = flags | HUD_FLAG_ALIGN_LEFT;
			else
				flags = flags | HUD_FLAG_ALIGN_RIGHT;
				
			TimeInfoHUD.HUDFlags[name] <- flags;
			
			HUDTable = GetHUDTable(name);
			if("dataval" in HUDTable)
				delete HUDTable.dataval;
			
			TimeInfoHUD.UpdateHUD(name);
		}
		
		TimeInfoHUDEvents.OnGameEvent_round_start_post_nav = function (params){}
	}
}

__CollectEventCallbacks(::TimeInfoHUDEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);