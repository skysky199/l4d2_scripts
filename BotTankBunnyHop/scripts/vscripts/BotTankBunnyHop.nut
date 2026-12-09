/*
	Bot Tank Bunny Hop by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::BotTankBunnyHop <-
{
	Settings = 
	{
		Acceleration = 60.0
		Initial = 0.0
		MaxHopTimes = 0
		Cooldown = 30.0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("BotTankBunnyHop/Settings", BotTankBunnyHop.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"Acceleration = 60.0"
				"Initial = 0.0"
				"MaxHopTimes = 0"
				"Cooldown = 30.0"
			]
			
			HelperLib.SaveTable("BotTankBunnyHop/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in BotTankBunnyHop.Settings)
				{
					BotTankBunnyHop.Settings[setting] = val;
				}
			}
		}
		
		BotTankBunnyHop.Settings.Acceleration = BotTankBunnyHop.Settings.Acceleration.tofloat();
		if(BotTankBunnyHop.Settings.Acceleration < 0.0)
			BotTankBunnyHop.Settings.Acceleration = 0.0;
		
		BotTankBunnyHop.Settings.Initial = BotTankBunnyHop.Settings.Initial.tofloat();
		if(BotTankBunnyHop.Settings.Initial < 0.0)
			BotTankBunnyHop.Settings.Initial = 0.0;
		
		BotTankBunnyHop.Settings.MaxHopTimes = BotTankBunnyHop.Settings.MaxHopTimes.tointeger();
		if(BotTankBunnyHop.Settings.MaxHopTimes < 0)
			BotTankBunnyHop.Settings.MaxHopTimes = 0;
		
		BotTankBunnyHop.Settings.Cooldown = BotTankBunnyHop.Settings.Cooldown.tofloat();
		if(BotTankBunnyHop.Settings.Cooldown < 0.1)
			BotTankBunnyHop.Settings.Cooldown = 0.1;
		
		delete LoadSettings;
	}
	
	BHop = function(args)
	{
		local PlayerID = args.userid;
		if(PlayerID in BotTankBunnyHop.IsInCooldown)
			return true;
		
		local Player = GetPlayerFromUserID(PlayerID);
		if (!Player)
			return false;
		if (Player.IsIncapacitated() || Player.IsDead() || Player.IsDying())
			return false;
		
		if (NetProps.GetPropInt(Player, "movetype") == MOVETYPE_LADDER || NetProps.GetPropInt(Player, "m_nWaterLevel") > 1 || !NetProps.GetPropInt(Player, "m_hasVisibleThreats"))
			return true;
		
		local vel = Player.GetVelocity();
		local speed = Vector(vel.x, vel.y, 0.0).LengthSqr();
		if(speed < 36100.0)
			return true;
		
		local pos = Player.GetOrigin();
		
		local nearest_dist = -1.23;
		foreach(survivor in HelperLib.GetAliveSurvivors())
		{
			local dist = (survivor.GetOrigin() - pos).LengthSqr();
			if(nearest_dist < 0.0 || dist < nearest_dist)
			{
				nearest_dist = dist;
			}
		}
		
		if(11025.0 < nearest_dist && nearest_dist < 2250000.0)
		{
			if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
			{
				if(args.init && BotTankBunnyHop.Settings.Initial)
				{
					args.init = false;
					BotTankBunnyHop.IsInCooldown[PlayerID] <- true;
					TimerLib.AddTimer(BotTankBunnyHop.Settings.Initial, function()
					{
						if(PlayerID in BotTankBunnyHop.IsInCooldown)
							delete BotTankBunnyHop.IsInCooldown[PlayerID];
						return false;
					});
					
					return true;
				}
				
				NetProps.SetPropInt(Player,"m_afButtonForced", NetProps.GetPropInt(Player,"m_afButtonForced") | IN_JUMP);
				HelperLib.RequestFrame(function(){NetProps.SetPropInt(Player,"m_afButtonForced", NetProps.GetPropInt(Player,"m_afButtonForced") & (~IN_JUMP));}, null, Player);
				
				local ang = Player.EyeAngles();
				local buttons = Player.GetButtonMask();
				
				if(buttons & IN_BACK)
					ang.y += 180.0;
				if(buttons & IN_MOVELEFT)
					ang.y += 90.0;
				if(buttons & IN_MOVERIGHT)
					ang.y += 270.0;
				
				Player.SetVelocity(vel + ang.Forward().Scale(BotTankBunnyHop.Settings.Acceleration));
				
				if(args.disablethrowing)//disallow for 10s, allow for 10s, and so on.
				{
					args.disablethrowing = false;
					NetProps.SetPropInt(Player,"m_afButtonDisabled", NetProps.GetPropInt(Player,"m_afButtonDisabled") | IN_ATTACK2);
					TimerLib.AddTimerByName("BTBH_AllowThrowing1" + PlayerID.tostring(), 10.0, function()
					{
						NetProps.SetPropInt(Player,"m_afButtonDisabled", NetProps.GetPropInt(Player,"m_afButtonDisabled") & (~IN_ATTACK2));
						return false;
					});
					
					TimerLib.AddTimerByName("BTBH_AllowThrowing2" + PlayerID.tostring(), 20.0, function()
					{
						args.disablethrowing = true;
						return false;
					});
				}
				
				if(BotTankBunnyHop.Settings.MaxHopTimes)
				{
					args.times++;
					
					if(args.times >= BotTankBunnyHop.Settings.MaxHopTimes)
					{
						BotTankBunnyHop.IsInCooldown[PlayerID] <- true;
						args.times = 0;
						
						TimerLib.TriggerTimer("BTBH_AllowThrowing1" + PlayerID.tostring(), false, true);
						TimerLib.TriggerTimer("BTBH_AllowThrowing2" + PlayerID.tostring(), false, true);
						
						TimerLib.AddTimer(BotTankBunnyHop.Settings.Cooldown, function()
						{
							if(PlayerID in BotTankBunnyHop.IsInCooldown)
								delete BotTankBunnyHop.IsInCooldown[PlayerID];
							return false;
						});
					}
				}
			}
		}
		
		return true;
	}
	
	IsInCooldown = {}
}

::BotTankBunnyHopEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		BotTankBunnyHop.LoadSettings();
		
		BotTankBunnyHopEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_tank_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if (!Player)
			return;
		if (!IsPlayerABot(Player))
			return;
		
		TimerLib.AddTimer(0.01, BotTankBunnyHop.BHop, {userid = params.userid, times = 0, init = true, disablethrowing = true}, TIMER_REPEAT);
	}
}

__CollectEventCallbacks(::BotTankBunnyHopEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);