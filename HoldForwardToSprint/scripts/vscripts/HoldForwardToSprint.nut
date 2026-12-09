/*
	Hold Forward to Sprint by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::HoldForwardToSprint <-
{
	Settings = 
	{
		Acceleration = 0.01
		MaxMultiplier = 2.0
		InitialDelay = 2.0
		DamageThreshold = 10
		HealthThreshold = 40
		ExtraJumpForce = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("HoldForwardToSprint/Settings", HoldForwardToSprint.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"Acceleration = 0.01"
				"MaxMultiplier = 2.0"
				"InitialDelay = 2.0"
				"DamageThreshold = 10"
				"HealthThreshold = 40"
				"ExtraJumpForce = 0"
			]
			
			HelperLib.SaveTable("HoldForwardToSprint/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in HoldForwardToSprint.Settings)
				{
					HoldForwardToSprint.Settings[setting] = val;
				}
			}
		}
		
		HoldForwardToSprint.Settings.Acceleration = HoldForwardToSprint.Settings.Acceleration.tofloat();
		
		HoldForwardToSprint.Settings.MaxMultiplier = HoldForwardToSprint.Settings.MaxMultiplier.tofloat();
		if(HoldForwardToSprint.Settings.MaxMultiplier < 0.0)
			HoldForwardToSprint.Settings.MaxMultiplier = 0.0;
		
		HoldForwardToSprint.Settings.InitialDelay = HoldForwardToSprint.Settings.InitialDelay.tofloat();
		if(HoldForwardToSprint.Settings.InitialDelay < 0.0)
			HoldForwardToSprint.Settings.InitialDelay = 0.0;
		
		HoldForwardToSprint.Settings.DamageThreshold = HoldForwardToSprint.Settings.DamageThreshold.tointeger();
		
		HoldForwardToSprint.Settings.HealthThreshold = HoldForwardToSprint.Settings.HealthThreshold.tointeger();
		
		HoldForwardToSprint.Settings.ExtraJumpForce = HoldForwardToSprint.Settings.ExtraJumpForce.tointeger();
		
		delete LoadSettings;
	}
	
	IsHolding = {}
	ForceReset = {}
	DamageCache = {}
	
	CheckPress = function(args)
	{
		local userid = args.userid;
		
		if(HoldForwardToSprint.IsHolding[userid])
			return true;
		
		local Player = GetPlayerFromUserID(userid);
		if(!Player)
			return false;
		
		if(!Player.IsSurvivor() || Player.IsDead() || Player.IsDying() || Player.IsIncapacitated())
			return true;
			
		local velocity = Player.GetVelocity();
		velocity.z = 0.0;
		
		if(velocity.LengthSqr() <= 625.0)
			return true;
		
		if(args.minhealth > 1)
		{
			local Health = Player.GetHealth() + Player.GetHealthBuffer().tointeger();
			
			if(Health < args.minhealth)
				return true;
		}
		
		if(!(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND))
			return true;
			
		if(Player.GetButtonMask() & IN_FORWARD)
		{
			HoldForwardToSprint.IsHolding[userid] = true;
			HoldForwardToSprint.ForceReset[userid] = false;
			
			local time = Time();
			local movementvalue = NetProps.GetPropFloat(Player, "m_flLaggedMovementValue");
			
			args.initial = movementvalue;
			args.current = movementvalue;
			args.last = time + args.delay;
			args.max = movementvalue * args.realmax;
			
			TimerLib.AddTimerByName("HoldForwardToSprint_CheckHold" + userid.tostring(), 0.01, HoldForwardToSprint.CheckHold, args, TIMER_REPEAT|TIMER_NO_REPLACE);
		}
		
		return true;
	}
	
	CheckHold = function(args)
	{
		local userid = args.userid;
		
		local Player = GetPlayerFromUserID(userid);
		if(!Player)
			return false;
		
		if(HoldForwardToSprint.ForceReset[userid])
		{
			HoldForwardToSprint.ForceReset[userid] = false;
			NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", args.initial);
			HoldForwardToSprint.IsHolding[userid] = false;
			
			return false;
		}
		
		if(!Player.IsSurvivor() || Player.IsDead() || Player.IsDying() || Player.IsIncapacitated())
		{
			NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", args.initial);
			HoldForwardToSprint.IsHolding[userid] = false;
			
			return false;
		}
		
		local velocity = Player.GetVelocity();
		
		if(Vector(velocity.x, velocity.y, 0.0).LengthSqr() <= 625.0)
		{
			NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", args.initial);
			HoldForwardToSprint.IsHolding[userid] = false;
			
			return false;
		}
		
		if(args.minhealth > 1)
		{
			local Health = Player.GetHealth() + Player.GetHealthBuffer().tointeger();
			
			if(Health < args.minhealth)
			{
				NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", args.initial);
				HoldForwardToSprint.IsHolding[userid] = false;
				
				return false;
			}
		}
		
		if(!(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND))
		{
			if(HoldForwardToSprint.Settings.ExtraJumpForce)
			{
				Player.SetVelocity(Vector(velocity.x * args.current, velocity.y * args.current, velocity.z));
			}
			NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", args.initial);
			HoldForwardToSprint.IsHolding[userid] = false;
			
			return false;
		}
		
		local buttons = Player.GetButtonMask();
		if(buttons & IN_FORWARD)
		{
			if(args.current == args.max)
				return true;
			
			local time = Time();
			if(time - args.last >= 0.1)
			{
				args.last = time;
				args.current += args.acce;
				
				if(args.current < 0.0)
					args.current = 0.0;
				else if(args.current > args.max)
					args.current = args.max;
				
				NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", args.current);
			}
			
			return true;
		}
		
		NetProps.SetPropFloat(Player, "m_flLaggedMovementValue", args.initial);
		HoldForwardToSprint.IsHolding[userid] = false;
		
		return false;
	}
}

::HoldForwardToSprintEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		HoldForwardToSprint.LoadSettings();
		
		TimerLib.AddTimer(1.23, function()
		{
			foreach(player in HelperLib.GetSurvivors())
			{
				local userid = player.GetPlayerUserId();
				HoldForwardToSprint.IsHolding[userid] <- false;
				HoldForwardToSprint.ForceReset[userid] <- false;
				TimerLib.AddTimerByName("HoldForwardToSprint_CheckPress" + userid.tostring(), 0.123, HoldForwardToSprint.CheckPress, 
				{
					userid = userid, 
					initial = 0.0, 
					current = 0.0, 
					last = 0.0, 
					delay = HoldForwardToSprint.Settings.InitialDelay, 
					acce = HoldForwardToSprint.Settings.Acceleration, 
					max = HoldForwardToSprint.Settings.MaxMultiplier,
					realmax = HoldForwardToSprint.Settings.MaxMultiplier,
					minhealth = HoldForwardToSprint.Settings.HealthThreshold,
				}, TIMER_REPEAT|TIMER_NO_REPLACE);
			}
			return false;
		});
		
		if(HoldForwardToSprint.Settings.DamageThreshold == 0)
		{
			HoldForwardToSprintEvents.OnGameEvent_player_hurt_concise = function (params)
			{
				local userid = params.userid;
				local Player = GetPlayerFromUserID(userid);
				if(!Player)
					return;
				if(!Player.IsSurvivor())
					return;
				
				HoldForwardToSprint.ForceReset[userid] <- true;
			}
		}
		else if(HoldForwardToSprint.Settings.DamageThreshold < 0)
		{
			HoldForwardToSprintEvents.OnGameEvent_player_hurt_concise = function (params){};
		}
		
		HoldForwardToSprintEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.disconnect)
			return;
		
		local userid = params.userid;
		
		if(params.team == 2)
		{
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			
			HoldForwardToSprint.IsHolding[userid] <- false;
			HoldForwardToSprint.ForceReset[userid] <- false;
			TimerLib.AddTimerByName("HoldForwardToSprint_CheckPress" + userid.tostring(), 0.123, HoldForwardToSprint.CheckPress, 
			{
				userid = userid, 
				initial = 0.0, 
				current = 0.0, 
				last = 0.0, 
				delay = HoldForwardToSprint.Settings.InitialDelay, 
				acce = HoldForwardToSprint.Settings.Acceleration, 
				max = HoldForwardToSprint.Settings.MaxMultiplier,
				realmax = HoldForwardToSprint.Settings.MaxMultiplier,
				minhealth = HoldForwardToSprint.Settings.HealthThreshold,
			}, TIMER_REPEAT|TIMER_NO_REPLACE);
		}
	}
	
	OnGameEvent_player_hurt_concise = function (params)
	{
		local userid = params.userid;
		local Player = GetPlayerFromUserID(userid);
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		
		if(!(userid in HoldForwardToSprint.DamageCache))
			HoldForwardToSprint.DamageCache[userid] <- 0;
		if(HoldForwardToSprint.DamageCache[userid] < 0)
			HoldForwardToSprint.DamageCache[userid] = 0;
		
		local Damage = params.dmg_health;
		HoldForwardToSprint.DamageCache[userid] += Damage;
		
		TimerLib.AddTimer(1.0, function()
		{
			HoldForwardToSprint.DamageCache[userid] -= Damage;
			return false;
		});
		
		if(HoldForwardToSprint.DamageCache[userid] >= HoldForwardToSprint.Settings.DamageThreshold)
		{
			HoldForwardToSprint.ForceReset[userid] <- true;
		}
	}
}

__CollectEventCallbacks(::HoldForwardToSprintEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);