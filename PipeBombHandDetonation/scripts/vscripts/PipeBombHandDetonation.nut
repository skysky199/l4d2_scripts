/*
	Pipe Bomb Hand Detonation by skysky199 (STEAM_1:0:56199937)
*/

//IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnWeaponSwitch");

::PipeBombHandDetonation <-
{
	pipe_bomb_beep_interval_delta = 0.025
	pipe_bomb_beep_min_interval	= 0.1
	pipe_bomb_initial_beep_interval	= 0.5
	pipe_bomb_timer_duration = 6.0
}

::PipeBombHandDetonationEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", @"
		::PipeBombHandDetonation.pipe_bomb_beep_interval_delta <- Convars.GetFloat(""pipe_bomb_beep_interval_delta"");
		::PipeBombHandDetonation.pipe_bomb_beep_min_interval <- Convars.GetFloat(""pipe_bomb_beep_min_interval"");
		::PipeBombHandDetonation.pipe_bomb_initial_beep_interval <- Convars.GetFloat(""pipe_bomb_initial_beep_interval"");
		::PipeBombHandDetonation.pipe_bomb_timer_duration <- Convars.GetFloat(""pipe_bomb_timer_duration"");", 1.0, null, Entities.First());
		
		if(!IsSoundPrecached("PipeBomb.TimerBeep"))
			PrecacheSound("PipeBomb.TimerBeep");
		
		PipeBombHandDetonationEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::PipeBombHandDetonationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnWeaponSwitch.Scanner.PipeBombHandDetonation <- function(Player, PlayerID, Weapon, PreWeapon)
{
	if(!Weapon)
		return;
	if(Weapon.GetClassname() == "weapon_pipe_bomb")
	{
		local start = Time();
		local last = start;
		local beep = this.pipe_bomb_initial_beep_interval;
		local duration = this.pipe_bomb_timer_duration;
		local min_interval = this.pipe_bomb_beep_min_interval;
		local interval = this.pipe_bomb_beep_interval_delta;
		
		EmitSoundOn("PipeBomb.TimerBeep", Player);
		
		beep -= interval;
		if(beep < min_interval)
			beep = min_interval;
		
		local rush = start;
		
		RushVictim(Player, 500.0);
		
		::TimerLib.AddTimerByName("PipeBombHandDetonation" + PlayerID.tostring(), 0.01, function()
		{
			if(!Player.IsValid())
				return false;
			if(!Weapon.IsValid())
				return false;
			if(Player.GetActiveWeapon() != Weapon)
				return false;
			if(NetProps.GetPropInt(Weapon, "m_bRedraw"))
				return false;
			
			local time = Time();
			
			if(time >= start + duration)
			{
				local pipebomb = SpawnEntityFromTable("pipe_bomb_projectile", 
				{
					origin = Player.EyePosition() + Player.GetForwardVector().Scale(16.0)
					effects = 32
				});
				
				if(!pipebomb)
					return false;
				
				NetProps.SetPropInt(pipebomb, "m_Collision.m_nSolidType", 0);
				NetProps.SetPropEntity(pipebomb, "m_hThrower", Player);
				NetProps.SetPropFloat(pipebomb, "m_flDamage", 25.0);
				NetProps.SetPropFloat(pipebomb, "m_DmgRadius", 400.0);
				NetProps.SetPropInt(pipebomb, "m_takedamage", 2);
				pipebomb.TakeDamage(9999.0, 0, Player);
				
				NetProps.SetPropEntity(Player, "m_hActiveWeapon", null);
				Weapon.Kill();
				
				return false;
			}
			else if(time >= last + beep)
			{
				last = time;
				
				beep -= interval;
				if(beep < min_interval)
					beep = min_interval;
				
				EmitSoundOn("PipeBomb.TimerBeep", Player);
			}
			
			if(time >= rush + 2.0)
			{
				rush = time;
				
				RushVictim(Player, 300.0);
			}
			
			return true;
		}, null, TIMER_REPEAT);
	}
	
	return false;
}.bindenv(::PipeBombHandDetonation)