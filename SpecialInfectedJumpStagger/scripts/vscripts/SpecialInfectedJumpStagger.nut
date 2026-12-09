/*
	Special Infected Jump Stagger by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::SpecialInfectedJumpStagger <-
{
	Settings = 
	{
		Targets = 127
		Threshold = 300.0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("SpecialInfectedJumpStagger/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"Targets = 127"
				"Threshold = 300.0"
			]
			HelperLib.SaveTable("SpecialInfectedJumpStagger/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in SpecialInfectedJumpStagger.Settings)
				{
					SpecialInfectedJumpStagger.Settings[setting] = val;
				}
			}
		}
		
		SpecialInfectedJumpStagger.Settings.Targets = SpecialInfectedJumpStagger.Settings.Targets.tointeger();
		SpecialInfectedJumpStagger.Settings.Threshold = SpecialInfectedJumpStagger.Settings.Threshold.tofloat();
		
		local t = SpecialInfectedJumpStagger.Settings.Targets;
		SpecialInfectedJumpStagger.Settings.Targets = (1 << ((t & 1) ? 1 : 0)) | (1 << ((t & 2) ? 2 : 0)) | (1 << ((t & 4) ? 3 : 0)) | 
		(1 << ((t & 8) ? 4 : 0)) | (1 << ((t & 16) ? 5 : 0)) | (1 << ((t & 32) ? 6 : 0)) | (1 << ((t & 64) ? 8 : 0));
		
		delete LoadSettings;
	}
	
	CheckOnGround = function(args)
	{
		local Player = GetPlayerFromUserID(args.userid);
		if(!Player)
			return false;
		if(Player.IsDead() || Player.IsDying())
			return false;
		
		local zclass = Player.GetZombieType();
		if(zclass > 8 || !(SpecialInfectedJumpStagger.Settings.Targets & (1 << zclass)))
			return false;
		if(zclass == 3 && NetProps.GetPropEntity(Player, "m_pounceVictim"))
			return false;
		if(zclass == 5 && NetProps.GetPropEntity(Player, "m_jockeyVictim"))
			return false;
		if(zclass == 8 && Player.IsIncapacitated())
			return false;
		
		local height = Player.GetOrigin().z;
		if(height > args.highest)
		{
			args.highest = height;
		}
		
		if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
		{
			if(!Player.IsGhost() && (args.highest - height) > SpecialInfectedJumpStagger.Settings.Threshold)
			{
				Player.Stagger(Vector(0,0,0));
			}
			
			return false;
		}
		
		return true;
	}
}


::SpecialInfectedJumpStaggerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{	
		SpecialInfectedJumpStagger.LoadSettings();
		
		SpecialInfectedJumpStaggerEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_jump = function (params)
	{
		local PlayerID = params.userid;
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		
		local zclass = Player.GetZombieType();
		if(zclass > 8 || !(SpecialInfectedJumpStagger.Settings.Targets & (1 << zclass)))
			return;
		
		local height = Player.GetOrigin().z;
		
		TimerLib.AddTimerByName("SIJS_" + PlayerID.tostring(), 0.1, SpecialInfectedJumpStagger.CheckOnGround, {userid = PlayerID, highest = height}, TIMER_REPEAT|TIMER_NO_REPLACE);
	}
	
	OnGameEvent_player_jump_apex = function (params)
	{
		local PlayerID = params.userid;
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		
		local zclass = Player.GetZombieType();
		if(zclass > 8 || !(SpecialInfectedJumpStagger.Settings.Targets & (1 << zclass)))
			return;
		
		local height = Player.GetOrigin().z;
		
		TimerLib.AddTimerByName("SIJS_" + PlayerID.tostring(), 0.1, SpecialInfectedJumpStagger.CheckOnGround, {userid = PlayerID, highest = height}, TIMER_REPEAT|TIMER_NO_REPLACE);
	}
	
}

__CollectEventCallbacks(::SpecialInfectedJumpStaggerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);