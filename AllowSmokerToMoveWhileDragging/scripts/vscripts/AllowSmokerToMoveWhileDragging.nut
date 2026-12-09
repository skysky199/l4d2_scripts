/*
	Allow Smoker to Move While Dragging by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D] Smoke IT!
*	Author	:	Olj
*	Descrp	:	Allows smokers to move while smoking (dragging the victim also)
*	Link	:	https://forums.alliedmods.net/showthread.php?t=103994
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=olj
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::AllowSmokerToMoveWhileDragging <-
{
	Settings = 
	{
		Targets = 3
		SpeedMod = 0.42
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("AllowSmokerToMoveWhileDragging/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Targets = 3"
				"SpeedMod = 0.42"
			]
			HelperLib.SaveTable("AllowSmokerToMoveWhileDragging/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in AllowSmokerToMoveWhileDragging.Settings)
				{
					AllowSmokerToMoveWhileDragging.Settings[name] = val;
				}
			}
		}
		
		AllowSmokerToMoveWhileDragging.Settings.Targets = AllowSmokerToMoveWhileDragging.Settings.Targets.tointeger();
		
		AllowSmokerToMoveWhileDragging.Settings.SpeedMod = AllowSmokerToMoveWhileDragging.Settings.SpeedMod.tofloat();
		if(AllowSmokerToMoveWhileDragging.Settings.SpeedMod < 0.01)
			AllowSmokerToMoveWhileDragging.Settings.SpeedMod = 0.01;
		
		delete LoadSettings;
	}
	
	tongue_range_sqr = 562500.0 //750.0*750.0
}

::AllowSmokerToMoveWhileDraggingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		AllowSmokerToMoveWhileDragging.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		local range = Convars.GetFloat(""tongue_range"");
		::AllowSmokerToMoveWhileDragging.tongue_range_sqr <- range * range;
		", 1.0, null, Entities.First());
		
		AllowSmokerToMoveWhileDraggingEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_tongue_grab = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		if(IsPlayerABot(Player))
		{
			if(!(this.Settings.Targets & 2))
				return;
		}
		else
		{
			if(!(this.Settings.Targets & 1))
				return;
		}
		
		local Victim = GetPlayerFromUserID(params.victim);
		if(!Victim)
			return;
		
		NetProps.SetPropInt(Player, "movetype", MOVETYPE_ISOMETRIC);
		
		if(this.Settings.SpeedMod != 1.0)
			NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue") * this.Settings.SpeedMod);
		
		::TimerLib.AddTimerByName("AllowSmokerToMoveWhileDragging_CheckLen" + params.userid.tostring(), 0.2, function(length_sqr_max)
		{
			if(Player.IsValid() && Victim.IsValid())
			{
				if(Victim.GetSpecialInfectedDominatingMe() == Player)
				{
					if((Player.GetOrigin() - Victim.GetOrigin()).LengthSqr() > length_sqr_max)
					{
						Player.Stagger(Vector(0.0,0.0,0.0));
						NetProps.SetPropFloat(Player, "m_staggerTimer.m_timestamp", 0.0);
					}
					else
					{
						return true;
					}
				}
			}
			
			return false;
		}, this.tongue_range_sqr, TIMER_REPEAT);
    }.bindenv(::AllowSmokerToMoveWhileDragging)
	
	OnGameEvent_tongue_release = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		if(IsPlayerABot(Player))
		{
			if(!(this.Settings.Targets & 2))
				return;
		}
		else
		{
			if(!(this.Settings.Targets & 1))
				return;
		}
		
		if(NetProps.GetPropInt(Player, "movetype") != MOVETYPE_ISOMETRIC)
			return;
		
		NetProps.SetPropInt(Player, "movetype", MOVETYPE_WALK);
		
		if(this.Settings.SpeedMod != 1.0)
			NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", NetProps.GetPropFloat(Player, "m_flLaggedMovementValue") / this.Settings.SpeedMod);
		
		::TimerLib.RemoveTimer("AllowSmokerToMoveWhileDragging_CheckLen" + params.userid.tostring())
    }.bindenv(::AllowSmokerToMoveWhileDragging)
}

__CollectEventCallbacks(::AllowSmokerToMoveWhileDraggingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);