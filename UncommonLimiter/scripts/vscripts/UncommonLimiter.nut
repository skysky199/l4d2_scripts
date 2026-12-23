/*
	Uncommon Limiter by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");

::UncommonLimiter <-
{
	Settings = 
	{
		Enable = 1
		Mode = 0
		Ceda = 30
		Mudman = 30
		Roadcrew = 30
		FallenSurvivor = -1
		Riot = 0
		Clown = 30
		Jimmy = -1
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("UncommonLimiter/maps/" + Director.GetMapName());
		if (Table == null)
			Table = HelperLib.LoadTable("UncommonLimiter/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Enable = 1"
				"Mode = 0"
				"Ceda = 30"
				"Mudman = 30"
				"Roadcrew = 30"
				"FallenSurvivor = -1"
				"Riot = 30"
				"Clown = 30"
				"Jimmy = -1"
			]
			
			HelperLib.SaveTable("UncommonLimiter/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in UncommonLimiter.Settings)
				{
					UncommonLimiter.Settings[setting] = val.tointeger();
				}
			}
		}
		
		if(UncommonLimiter.Settings.Enable)
		{
			if (UncommonLimiter.Settings.Ceda >= 0)
				UncommonLimiter.Counter[11].max = UncommonLimiter.Settings.Ceda;
			else
				delete UncommonLimiter.Counter[11];

			if (UncommonLimiter.Settings.Mudman >= 0)
				UncommonLimiter.Counter[12].max = UncommonLimiter.Settings.Mudman;
			else
				delete UncommonLimiter.Counter[12];

			if (UncommonLimiter.Settings.Roadcrew >= 0)
				UncommonLimiter.Counter[13].max = UncommonLimiter.Settings.Roadcrew;
			else
				delete UncommonLimiter.Counter[13];

			if (UncommonLimiter.Settings.FallenSurvivor >= 0)
				UncommonLimiter.Counter[14].max = UncommonLimiter.Settings.FallenSurvivor;
			else
				delete UncommonLimiter.Counter[14];

			if (UncommonLimiter.Settings.Riot >= 0)
				UncommonLimiter.Counter[15].max = UncommonLimiter.Settings.Riot;
			else
				delete UncommonLimiter.Counter[15];

			if (UncommonLimiter.Settings.Clown >= 0)
				UncommonLimiter.Counter[16].max = UncommonLimiter.Settings.Clown;
			else
				delete UncommonLimiter.Counter[16];

			if (UncommonLimiter.Settings.Jimmy >= 0)
				UncommonLimiter.Counter[17].max = UncommonLimiter.Settings.Jimmy;
			else
				delete UncommonLimiter.Counter[17];
			
			if(UncommonLimiter.Counter.len() <= 0)
			{
				UncommonLimiter.Settings.Enable = 0;
			}
			else if(UncommonLimiter.Settings.Mode == 1)
			{
				foreach(i, tbl in UncommonLimiter.Counter)
				{
					tbl.infecteds <- [];
				}
			}
		}
		
		delete LoadSettings;
	}
	
	Counter = 
	{
		[11] = {current = 0, max = 30},
		[12] = {current = 0, max = 30},
		[13] = {current = 0, max = 30},
		[14] = {current = 0, max = 30},
		[15] = {current = 0, max = 30},
		[15] = {current = 0, max = 30},
		[15] = {current = 0, max = 30},
		[16] = {current = 0, max = 30},
		[17] = {current = 0, max = 30},
	}
	
	Pending = 0
}

::UncommonLimiterEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		UncommonLimiter.LoadSettings();
		
		if(UncommonLimiter.Settings.Enable)
		{
			IncludeScript("EventLib/OnInfectedSpawned");
			
			::EventLib.OnInfectedSpawned.Scanner.UncommonLimiter <- function (Entity, EntityIndex, Gender)
			{
				if(Gender in this.Counter)
				{
					local tbl = this.Counter[Gender];
					
					switch(this.Settings.Mode)
					{
						case 1:
						{
							local infected;
							for(local i = tbl.current-1; i >= 0; i--)
							{
								infected = tbl.infecteds[i];
								if(infected == null || !infected.IsValid())
								{
									tbl.infecteds[i] = tbl.infecteds[tbl.current-1];
									tbl.current--;
									tbl.infecteds.pop();
								}
							}
							
							if((tbl.current + 1) > tbl.max)
							{
								this.Pending++;
								
								if(Director.GetCommonInfectedCount() <= 60)
								{
									if(this.Pending >= 5)
									{
										this.Pending = this.Pending - 6;
										
										local pos = Entity.GetOrigin();	
										for(local i = 5; i > 0; i--)
										{
											ZSpawn({type = 0, pos = pos});
										}
										
										if(NetProps.GetPropInt(Entity, "m_mobRush"))
										{
											local ent = Entity;
											while(ent = Entities.FindByClassname(ent, "infected"))
											{
												NetProps.SetPropInt(ent, "m_mobRush", 1);
											}
										}
									}
								}
								
								Entity.Kill();
							}
							else
							{
								tbl.current++;
								tbl.infecteds.append(Entity.weakref());
							}
							
							break;
						}
						default:
						{
							if(tbl.current >= tbl.max)
							{
								this.Pending++;
								
								if(Director.GetCommonInfectedCount() <= 60)
								{
									if(this.Pending >= 5)
									{
										this.Pending = this.Pending - 6;
										
										local pos = Entity.GetOrigin();	
										for(local i = 5; i > 0; i--)
										{
											ZSpawn({type = 0, pos = pos});
										}
										
										if(NetProps.GetPropInt(Entity, "m_mobRush"))
										{
											local ent = Entity;
											while(ent = Entities.FindByClassname(ent, "infected"))
											{
												NetProps.SetPropInt(ent, "m_mobRush", 1);
											}
										}
									}
								}
								
								Entity.Kill();
							}
							else
							{
								tbl.current++;
							}
							
							break;
						}
					}
				}
			}.bindenv(::UncommonLimiter)
		}
		else
		{
			try {delete ::EventLib.OnInfectedSpawned.Scanner.UncommonLimiter;}
			catch(a){}
			
			delete ::UncommonLimiter;
			delete ::UncommonLimiterEvents;
			return;
		}
		
		UncommonLimiterEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::UncommonLimiterEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);