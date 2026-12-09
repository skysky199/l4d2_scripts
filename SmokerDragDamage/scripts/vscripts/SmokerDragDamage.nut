/*
	Smoker Drag Damage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::SmokerDragDamage <-
{
	Settings = 
	{
		InitialDelay = 1.0
		Interval = 1.0
		Damage = 
		{
			Easy = 1.0
			Normal = 2.0
			Hard = 4.0
			Impossible = 8.0
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("SmokerDragDamage/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"InitialDelay = 1.0"
				"Interval = 1.0"
				"Damage ="
				"{"
				"	Easy = 1.0"
				"	Normal = 2.0"
				"	Hard = 4.0"
				"	Impossible = 8.0"
				"}"
			]
			HelperLib.SaveTable("SmokerDragDamage/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in SmokerDragDamage.Settings)
				{
					SmokerDragDamage.Settings[name] = val;
				}
			}
		}
		
		SmokerDragDamage.Settings.InitialDelay = SmokerDragDamage.Settings.InitialDelay.tofloat();
		if(SmokerDragDamage.Settings.InitialDelay < 0.0)
			SmokerDragDamage.Settings.InitialDelay = 0.0;
		
		SmokerDragDamage.Settings.Interval = SmokerDragDamage.Settings.Interval.tofloat();
		if(SmokerDragDamage.Settings.Interval < 0.01)
			SmokerDragDamage.Settings.Interval = 0.01;
		
		SmokerDragDamage.Settings.Damage.Easy = SmokerDragDamage.Settings.Damage.Easy.tofloat();
		SmokerDragDamage.Settings.Damage.Normal = SmokerDragDamage.Settings.Damage.Normal.tofloat();
		SmokerDragDamage.Settings.Damage.Hard = SmokerDragDamage.Settings.Damage.Hard.tofloat();
		SmokerDragDamage.Settings.Damage.Impossible = SmokerDragDamage.Settings.Damage.Impossible.tofloat();
		
		delete LoadSettings;
	}
	
	DragDamage = 1.0
}

::SmokerDragDamageEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		SmokerDragDamage.LoadSettings();
		
		SmokerDragDamageEvents.OnGameEvent_difficulty_changed({});
		
		SmokerDragDamageEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_difficulty_changed = function (params)
    {
		switch(GetDifficulty())
		{
			case 0:
			{
				this.DragDamage = this.Settings.Damage.Easy;
				break;
			}
			case 1:
			{
				this.DragDamage = this.Settings.Damage.Normal;
				break;
			}
			case 2:
			{
				this.DragDamage = this.Settings.Damage.Hard;
				break;
			}
			case 3:
			{
				this.DragDamage = this.Settings.Damage.Impossible;
				break;
			}
			default:
			{
				this.DragDamage = this.Settings.Damage.Normal;
				break;
			}
		}
    }.bindenv(::SmokerDragDamage)
	
	OnGameEvent_tongue_grab = function (params)
    {
		if(this.DragDamage <= 0.0)
			return;
		
		local Attacker = GetPlayerFromUserID(params.userid);
		if(!Attacker)
			return;
		
		local victimid = params.victim;
		local Victim = GetPlayerFromUserID(victimid);
		if(!Victim)
			return;
		local name = "SmokerDragDamage" + victimid.tostring();
		
		::TimerLib.AddTimerByName(name, this.Settings.InitialDelay, function(scope)
		{
			if(!Victim.IsValid())
				return false;
			if(!Attacker.IsValid())
				return false;
			if(NetProps.GetPropEntity(Attacker, "m_tongueVictim") != Victim)
				return false;
			
			local damage = scope.DragDamage;
			Victim.TakeDamage(damage, DMG_CLUB, Attacker);
			
			::TimerLib.AddTimerByName(name, scope.Settings.Interval, function()
			{
				if(!Victim.IsValid())
					return false;
				if(!Attacker.IsValid())
					return false;
				if(NetProps.GetPropEntity(Attacker, "m_tongueVictim") != Victim)
					return false;
				
				Victim.TakeDamage(damage, DMG_CLUB, Attacker);
				
				return true;
			}, null, TIMER_REPEAT);
		}, this);
		
    }.bindenv(::SmokerDragDamage)
	
	OnGameEvent_choke_start = function (params)
	{
		::TimerLib.RemoveTimer("SmokerDragDamage" + params.victim.tostring())
	}
	
	OnGameEvent_tongue_release = function (params)
	{
		::TimerLib.RemoveTimer("SmokerDragDamage" + params.victim.tostring())
	}
}

__CollectEventCallbacks(::SmokerDragDamageEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);