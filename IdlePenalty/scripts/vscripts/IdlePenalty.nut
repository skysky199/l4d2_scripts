/*
	Idle Penalty by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::IdlePenalty <-
{
	Settings = 
	{
		Threshold = 2
		PenaltyType = 1
		HurtPoints = 10
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("IdlePenalty/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("IdlePenalty/Settings", IdlePenalty.Settings);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in IdlePenalty.Settings)
				{
					IdlePenalty.Settings[setting] = abs(val);
				}
			}
		}
	}
	
	Record = {}
	Penalty = {}
}

::IdlePenaltyEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		IdlePenalty.LoadSettings();
		
		IdlePenaltyEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(!Director.HasAnySurvivorLeftSafeArea())
			return;
			
		if (params.disconnect)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local PlayerIndex = Player.GetEntityIndex();
			
			if(PlayerIndex in IdlePenalty.Record)
				delete IdlePenalty.Record[PlayerIndex];
			if(PlayerIndex in IdlePenalty.Penalty)
				delete IdlePenalty.Penalty[PlayerIndex];
			
			return;
		}
		if (params.isbot)
			return;
		
		if(params.team == 2)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local PlayerIndex = Player.GetEntityIndex();
			
			if (IdlePenalty.Settings.Threshold <= 0)
				IdlePenalty.Penalty[PlayerIndex] <- true;
			
			if (PlayerIndex in IdlePenalty.Penalty)
			{
				local Penalty = function()
				{
					if(Player.IsValid())
					{
						if (IdlePenalty.Settings.PenaltyType & 1)
						{
							Player.Stagger(Vector(0,0,0));
							
							local CheckStagger = function (player)
							{
								if(!player.IsValid())
									return false;
								else if (player.IsStaggering())
									return false;
								else
									player.Stagger(Vector(0,0,0));
								return true;
							}
							
							TimerLib.AddTimer(0.2, CheckStagger, Player, TIMER_REPEAT);
						}
						if (IdlePenalty.Settings.PenaltyType & 2)
						{
							for(local i = 0; i <= 5; i++)
								HelperLib.DropWeapon(Player, i);
						}
						if (IdlePenalty.Settings.PenaltyType & 4)
							Player.HitWithVomit();
						if (IdlePenalty.Settings.PenaltyType & 8)
							Player.TakeDamage(IdlePenalty.Settings.HurtPoints, 0, null);
					}
				}
				
				HelperLib.RequestFrame(Penalty);
			}
			else if (PlayerIndex in IdlePenalty.Record)
			{
				IdlePenalty.Record[PlayerIndex]++;
				
				if (IdlePenalty.Record[PlayerIndex] >= IdlePenalty.Settings.Threshold)
				{
					delete IdlePenalty.Record[PlayerIndex];
					IdlePenalty.Penalty[PlayerIndex] <- true;
				}
			}
			else
			{
				if (IdlePenalty.Settings.Threshold == 1)
					IdlePenalty.Penalty[PlayerIndex] <- true;
				else
					IdlePenalty.Record[PlayerIndex] <- 1;
			}
		}
	}
}

__CollectEventCallbacks(::IdlePenaltyEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);