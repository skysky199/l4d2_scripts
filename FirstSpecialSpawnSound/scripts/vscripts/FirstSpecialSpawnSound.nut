/*
	First Special Spawn Sound by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");

::FirstSpecialSpawnSound <-
{
	Settings = 
	{
		Sounds = 
		[
			"buttons/blip2.wav"
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("FirstSpecialSpawnSound/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Sounds = "
				"["
				"	\"buttons/blip2.wav\""
				"]"
			]
			HelperLib.SaveTable("FirstSpecialSpawnSound/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in FirstSpecialSpawnSound.Settings)
				{
					FirstSpecialSpawnSound.Settings[name] = val;
				}
			}
		}
		
		try
		{
			for(local i = FirstSpecialSpawnSound.Settings.Sounds.len()-1; i >= 0; i--)
			{
				if(FirstSpecialSpawnSound.Settings.Sounds[i] == null || FirstSpecialSpawnSound.Settings.Sounds[i] == "")
				{
					FirstSpecialSpawnSound.Settings.Sounds.remove(i);
				}
				else
				{
					FirstSpecialSpawnSound.Settings.Sounds[i] = FirstSpecialSpawnSound.Settings.Sounds[i].tostring();
				}
			}
		}
		catch(aaa)
		{
			FirstSpecialSpawnSound.Settings.Sounds = ["buttons/blip2.wav"];
		}
		
		delete LoadSettings;
	}
	
	Sound = "buttons/blip2.wav"
}

::FirstSpecialSpawnSoundEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		FirstSpecialSpawnSound.LoadSettings();
		
		local len = FirstSpecialSpawnSound.Settings.Sounds.len();
		if(len)
		{
			FirstSpecialSpawnSound.Sound = FirstSpecialSpawnSound.Settings.Sounds[RandomInt(0, len-1)];
			if(!IsSoundPrecached(FirstSpecialSpawnSound.Sound))
				PrecacheSound(FirstSpecialSpawnSound.Sound);
			
			foreach(player in HelperLib.GetPlayers())
			{
				player.PrecacheScriptSound(FirstSpecialSpawnSound.Sound);
			}
		}
		else
		{
			delete ::FirstSpecialSpawnSound;
			delete ::FirstSpecialSpawnSoundEvents;
		}
		
		FirstSpecialSpawnSoundEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(NetProps.GetPropInt(Player, "m_iTeamNum") != 3)
			return;
		
		local poss = [];
		local pos;
		local allowed = true;
		foreach(player in HelperLib.GetPlayers())
		{
			allowed = true;
			pos = player.GetOrigin();
			foreach(idx, p in poss)
			{
				if((pos - p).LengthSqr() <= 62500.0)
				{
					allowed = false;
					break;
				}
			}
			
			if(allowed)
			{
				poss.append(pos);
				EmitSoundOn(FirstSpecialSpawnSound.Sound, player);
			}
		}
		
		delete ::FirstSpecialSpawnSound;
		delete ::FirstSpecialSpawnSoundEvents;
	}
}

__CollectEventCallbacks(::FirstSpecialSpawnSoundEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);