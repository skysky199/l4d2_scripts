/*
	Force Tank Rock Animation by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::ForceTankRockAnimation <-
{
	Settings = 
	{
		Initial = 1
		Sequence = [49, 50, 51]
		SequenceBot = [49, 50, 51]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ForceTankRockAnimation/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Initial = 1"
				"Sequence = [49, 50, 51]"
				"SequenceBot = [49, 50, 51]"
			]
			HelperLib.SaveTable("ForceTankRockAnimation/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ForceTankRockAnimation.Settings)
				{
					ForceTankRockAnimation.Settings[name] = val;
				}
			}
		}
		
		ForceTankRockAnimation.Settings.Initial = ForceTankRockAnimation.Settings.Initial.tointeger();
		
		try
		{
			foreach(idx, seq in ForceTankRockAnimation.Settings.Sequence)
			{
				ForceTankRockAnimation.Settings.Sequence[idx] = seq.tointeger();
			}
		}
		catch(a)
		{
			ForceTankRockAnimation.Settings.Sequence = [49, 50, 51];
		}
		
		try
		{
			foreach(idx, seq in ForceTankRockAnimation.Settings.SequenceBot)
			{
				ForceTankRockAnimation.Settings.SequenceBot[idx] = seq.tointeger();
			}
		}
		catch(a)
		{
			ForceTankRockAnimation.Settings.SequenceBot = [49, 50, 51];
		}
		
		delete LoadSettings;
	}
}

::ForceTankRockAnimationEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ForceTankRockAnimation.LoadSettings();
		
		ForceTankRockAnimationEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_tank_spawn = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!Player.ValidateScriptScope())
			return;
		
		local IsBot = IsPlayerABot(Player);
		local Seq = IsBot ? this.SequenceBot : this.Sequence;
		
		local Scope = Player.GetScriptScope();
		Scope.ForceTankRockAnimation_Max <- Seq.len();
		if(Scope.ForceTankRockAnimation_Max == 0)
		{
			return;
		}
		
		Scope.ForceTankRockAnimation_Count <- (this.Initial == 0) ? 0 : RandomInt(0, Scope.ForceTankRockAnimation_Max-1);
		
    }.bindenv(::ForceTankRockAnimation.Settings)
	
	OnGameEvent_ability_use = function (params)
    {
		if(params.ability != "ability_throw")
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!Player.ValidateScriptScope())
			return;
		
		local IsBot = IsPlayerABot(Player);
		local Seq = IsBot ? this.SequenceBot : this.Sequence;
			
		local Scope = Player.GetScriptScope();
		if(!("ForceTankRockAnimation_Max" in Scope))
		{
			Scope.ForceTankRockAnimation_Max <- Seq.len();
			if(Scope.ForceTankRockAnimation_Max == 0)
			{
				return;
			}
			
			Scope.ForceTankRockAnimation_Count <- (this.Initial == 0) ? 0 : RandomInt(0, Scope.ForceTankRockAnimation_Max-1);
		}
		
		if(Scope.ForceTankRockAnimation_Max == 0)
		{
			return;
		}
		
		local Animation = Seq[Scope.ForceTankRockAnimation_Count];
		Scope.ForceTankRockAnimation_Count++;
		if(Scope.ForceTankRockAnimation_Count >= Scope.ForceTankRockAnimation_Max)
			Scope.ForceTankRockAnimation_Count = 0;
		
		Player.SetSequence(Animation);
		
    }.bindenv(::ForceTankRockAnimation.Settings)
}

__CollectEventCallbacks(::ForceTankRockAnimationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);