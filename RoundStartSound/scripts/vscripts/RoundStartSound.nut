/*
	Round Start Sound by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");

::RoundStartSound <-
{
	Settings = 
	{
		Sounds = 
		[
			"ambient/tones/elev1.wav"
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("RoundStartSound/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Sounds = "
				"["
				"	\"ambient/tones/elev1.wav\""
				"]"
			]
			HelperLib.SaveTable("RoundStartSound/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in RoundStartSound.Settings)
				{
					RoundStartSound.Settings[name] = val;
				}
			}
		}
		
		try
		{
			for(local i = RoundStartSound.Settings.Sounds.len()-1; i >= 0; i--)
			{
				if(RoundStartSound.Settings.Sounds[i] == null || RoundStartSound.Settings.Sounds[i] == "")
				{
					RoundStartSound.Settings.Sounds.remove(i);
				}
				else
				{
					RoundStartSound.Settings.Sounds[i] = RoundStartSound.Settings.Sounds[i].tostring();
				}
			}
		}
		catch(aaa)
		{
			RoundStartSound.Settings.Sounds = ["ambient/tones/elev1.wav"];
		}
		
		delete LoadSettings;
	}
	
	Sound = "ambient/tones/elev1.wav"
}

::RoundStartSoundEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		RoundStartSound.LoadSettings();
		
		local len = RoundStartSound.Settings.Sounds.len();
		if(len)
		{
			RoundStartSound.Sound = RoundStartSound.Settings.Sounds[RandomInt(0, len-1)];
			if(!IsSoundPrecached(RoundStartSound.Sound))
				PrecacheSound(RoundStartSound.Sound);
			
			foreach(player in HelperLib.GetPlayers())
			{
				player.PrecacheScriptSound(RoundStartSound.Sound);
			}
		}
		else
		{
			delete ::RoundStartSound;
			delete ::RoundStartSoundEvents;
		}
		
		RoundStartSoundEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_left_safe_area = function (params)
	{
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
				EmitSoundOn(RoundStartSound.Sound, player);
			}
		}
		
		delete ::RoundStartSound;
		delete ::RoundStartSoundEvents;
	}
}

__CollectEventCallbacks(::RoundStartSoundEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);