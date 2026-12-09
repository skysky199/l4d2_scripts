/*
	Allow Temporary Health Overflow by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::AllowTemporaryHealthOverflow <-
{
	Settings = 
	{
		TotalMax = 0.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("AllowTemporaryHealthOverflow/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"TotalMax = 0.0"
			]
			HelperLib.SaveTable("AllowTemporaryHealthOverflow/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in AllowTemporaryHealthOverflow.Settings)
				{
					AllowTemporaryHealthOverflow.Settings[name] = val;
				}
			}
		}
		
		AllowTemporaryHealthOverflow.Settings.TotalMax = AllowTemporaryHealthOverflow.Settings.TotalMax.tofloat();
		
		delete LoadSettings;
	}
	
	HealthRecords = {}
}

::AllowTemporaryHealthOverflowEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		AllowTemporaryHealthOverflow.LoadSettings();
		
		AllowTemporaryHealthOverflowEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_weapon_fire = function (params)
	{
		switch(params.weaponid)
		{
			case 15: case 23:
			{
				local PlayerID = params.userid;
				local Player = GetPlayerFromUserID(PlayerID);
				if(!Player)
					return;
				
				AllowTemporaryHealthOverflow.HealthRecords[PlayerID] <- 
				{
					time = Time()
					temp_health = Player.GetHealthBuffer()
				}
				break;
			}
		}
	}
	
	OnGameEvent_pills_used = function (params)
	{
		local PlayerID = params.userid;
		if(!(PlayerID in AllowTemporaryHealthOverflow.HealthRecords))
			return;
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		if(Player.IsIncapacitated())
			return;
		
		local time = Time();
		local restore = Convars.GetFloat("pain_pills_health_value");
		local decay = Convars.GetFloat("pain_pills_decay_rate");
		
		local old = AllowTemporaryHealthOverflow.HealthRecords[PlayerID].temp_health - (time - AllowTemporaryHealthOverflow.HealthRecords[PlayerID].time) * decay;
		local new = old + restore;
		if(new < 0.0)
			new = 0.0;
		else if(new > 200.0)
			new = 200.0;
		
		if(AllowTemporaryHealthOverflow.Settings.TotalMax > 0.0)
		{
			local over = AllowTemporaryHealthOverflow.Settings.TotalMax - Player.GetHealth().tofloat() - new;
			if(over < 0.0)
				new += over;
		}
		
		Player.SetHealthBuffer(new);
	}
	OnGameEvent_adrenaline_used = function (params)
	{
		local PlayerID = params.userid;
		if(!(PlayerID in AllowTemporaryHealthOverflow.HealthRecords))
			return;
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		if(Player.IsIncapacitated())
			return;
		
		local time = Time();
		local restore = Convars.GetFloat("adrenaline_health_buffer");
		local decay = Convars.GetFloat("pain_pills_decay_rate");
		
		local old = AllowTemporaryHealthOverflow.HealthRecords[PlayerID].temp_health - (time - AllowTemporaryHealthOverflow.HealthRecords[PlayerID].time) * decay;
		local new = old + restore;
		if(new < 0.0)
			new = 0.0;
		else if(new > 200.0)
			new = 200.0;
		
		if(AllowTemporaryHealthOverflow.Settings.TotalMax > 0.0)
		{
			local over = AllowTemporaryHealthOverflow.Settings.TotalMax - Player.GetHealth().tofloat() - new;
			if(over < 0.0)
				new += over;
		}
		
		Player.SetHealthBuffer(new);
	}
}

__CollectEventCallbacks(::AllowTemporaryHealthOverflowEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);
