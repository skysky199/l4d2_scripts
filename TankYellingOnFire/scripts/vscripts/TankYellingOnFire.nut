/*
	Tank Yelling On Fire by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("TimerLib/TimerLib");
/*
::TankYellingOnFire <-
{
	
}
*/
::TankYellingOnFireEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		local arr = 
		[
			"HulkZombie.PainFire"
			"player/tank/voice/pain/tank_fire_01.wav"
			"player/tank/voice/pain/tank_fire_02.wav"
			"player/tank/voice/pain/tank_fire_03.wav"
			"player/tank/voice/pain/tank_fire_04.wav"
			"player/tank/voice/pain/tank_fire_05.wav"
			"player/tank/voice/pain/tank_fire_06.wav"
			"player/tank/voice/pain/tank_fire_07.wav"
			"player/tank/voice/pain/tank_fire_08.wav"
		]
		
		foreach(i, p in arr)
		{
			if(!IsSoundPrecached(p))
				PrecacheSound(p);
		}
		
		for(local ent = null; ent = Entities.FindByClassname(ent, "player"); )
		{
			if (ent.IsValid())
			{
				if(!IsPlayerABot(ent))
				{
					foreach(i, p in arr)
					{
						ent.PrecacheScriptSound(p);
					}
				}
			}
		}
		
		TankYellingOnFireEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_transitioned = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		
		local arr = 
		[
			"HulkZombie.PainFire"
			"player/tank/voice/pain/tank_fire_01.wav"
			"player/tank/voice/pain/tank_fire_02.wav"
			"player/tank/voice/pain/tank_fire_03.wav"
			"player/tank/voice/pain/tank_fire_04.wav"
			"player/tank/voice/pain/tank_fire_05.wav"
			"player/tank/voice/pain/tank_fire_06.wav"
			"player/tank/voice/pain/tank_fire_07.wav"
			"player/tank/voice/pain/tank_fire_08.wav"
		]
		
		foreach(i, p in arr)
		{
			Player.PrecacheScriptSound(p);
		}
	}
	
	OnGameEvent_tank_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid)
		if(Player)
		{
			if(Player.ValidateScriptScope())
			{
				local Scope = Player.GetScriptScope();
				
				Scope.TYOF_OnIgnite <- function()
				{
					if(self.IsIncapacitated())
						return;
					
					local name = "TYOF_Yell" + self.GetPlayerUserId().tostring();
					if(TimerLib.IsTimerExist(name))
						return;
					
					EmitAmbientSoundOn("HulkZombie.PainFire", 7.0, 1250, 100, self);
					//DoEntFire("!self", "RunScriptCode", "StopAmbientSoundOn(\"HulkZombie.PainFire\", self)", GetSoundDuration("HulkZombie.PainFire", ""), null, self);
					
					local Yell = function(tank)
					{
						if(!tank.IsValid())
							return false;
						if(tank.IsIncapacitated() || tank.IsDead() || tank.IsDying() || !tank.IsOnFire())
							return false;
						
						EmitAmbientSoundOn("HulkZombie.PainFire", 7.0, 1250, 100, tank);
						//DoEntFire("!self", "RunScriptCode", "StopAmbientSoundOn(\"HulkZombie.PainFire\", self)", GetSoundDuration("HulkZombie.PainFire", ""), null, tank);
						return true;
					}
					
					TimerLib.AddTimerByName(name, 4.0, Yell, self, TIMER_REPEAT|TIMER_NO_REPLACE);
				}
				
				Player.ConnectOutput("OnIgnite", "TYOF_OnIgnite");
			}
		}
	}
	
}

__CollectEventCallbacks(::TankYellingOnFireEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);