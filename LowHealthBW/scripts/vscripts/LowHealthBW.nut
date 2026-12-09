/*
	Low Health Black and White by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::LowHealthBW <-
{
	Settings = 
	{
		Mode = 0
		Threshold = 40
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("LowHealthBW/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("LowHealthBW/Settings", @"
			Mode = 1
			Threshold = 40
			");
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in LowHealthBW.Settings)
				{
					LowHealthBW.Settings[name] = val;
				}
			}
		}
		
		LowHealthBW.Settings.Mode = LowHealthBW.Settings.Mode.tointeger();
		
		LowHealthBW.Settings.Threshold = LowHealthBW.Settings.Threshold.tointeger();
		
		delete LoadSettings;
	}
	
	CheckThreshold = function(player)
	{
		if(!player.IsSurvivor() || player.IsDead() || player.IsDying())
			return;
		
		if(player.IsIncapacitated())
		{
			if(!player.IsHangingFromLedge())
			{
				NetProps.SetPropInt(player, "m_bIsOnThirdStrike", 1);
				NetProps.SetPropInt(player, "m_isGoingToDie", 1);
			}
			
			return;
		}
		
		local set;
		switch(this.Settings.Mode)
		{
			case 1:
			{
				local health = player.GetHealth() + floor(player.GetHealthBuffer() + 0.5);
				
				if(health < this.Settings.Threshold)
					set = true;
				else
					set = false;
				
				break;
			}
			case 2:
			{
				local health = floor(player.GetHealthBuffer() + 0.5);
				
				if(health < this.Settings.Threshold)
					set = true;
				else
					set = false;
				
				break;
			}
			default:
			{
				local health = player.GetHealth();
				
				if(health < this.Settings.Threshold)
					set = true;
				else
					set = false;
				
				break;
			}
		}
		
		if(set)
		{
			NetProps.SetPropInt(player, "m_bIsOnThirdStrike", 1);
			NetProps.SetPropInt(player, "m_isGoingToDie", 1);
		}
		else
		{
			NetProps.SetPropInt(player, "m_bIsOnThirdStrike", 0);
			NetProps.SetPropInt(player, "m_isGoingToDie", 0);
		}
	}
	
	Think = function(world)
	{
		local player;
		for(local i = 1; i <= MaxClients; i++)
		{
			player = PlayerInstanceFromIndex(i);
			if(player)
			{
				this.CheckThreshold(player);
			}
		}
		
		DoEntFire("!self", "RunScriptCode", "::LowHealthBW.Think(self)", 1.0, null, world);
	}
}

::LowHealthBWEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		LowHealthBW.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "::LowHealthBW.Think(self)", 0.1, null, Entities.First());
		
		LowHealthBWEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_left_safe_area = function (params)
	{
		DoEntFire("player", "RunScriptCode", "::LowHealthBW.CheckThreshold(self)", 0.01, null, null);
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.disconnect)
			return;
		if(params.team != 2)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::LowHealthBW.CheckThreshold(self)", 0.01, null, Player);
	}
	
	OnGameEvent_player_incapacitated = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!Player.IsSurvivor())
			return;
		
		NetProps.SetPropInt(Player, "m_bIsOnThirdStrike", 1);
		NetProps.SetPropInt(Player, "m_isGoingToDie", 1);
    }
	
	OnGameEvent_player_hurt_concise = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		this.CheckThreshold(Player);
    }.bindenv(::LowHealthBW)
	
	OnGameEvent_heal_success = function (params)
    {
		local Player = GetPlayerFromUserID(params.subject);
		if(!Player)
			return;
		
		this.CheckThreshold(Player);
    }.bindenv(::LowHealthBW)
	
	OnGameEvent_defibrillator_used = function (params)
    {
		local Player = GetPlayerFromUserID(params.subject);
		if(!Player)
			return;
		
		this.CheckThreshold(Player);
    }.bindenv(::LowHealthBW)
	
	OnGameEvent_pills_used = function (params)
    {
		local Player = GetPlayerFromUserID(params.subject);
		if(!Player)
			return;
		
		this.CheckThreshold(Player);
    }.bindenv(::LowHealthBW)
	
	OnGameEvent_adrenaline_used = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		this.CheckThreshold(Player);
    }.bindenv(::LowHealthBW)
	
	OnGameEvent_revive_success = function (params)
    {
		local Player = GetPlayerFromUserID(params.subject);
		if(!Player)
			return;
		
		this.CheckThreshold(Player);
    }.bindenv(::LowHealthBW)
	
	OnGameEvent_survivor_rescued = function (params)
    {
		local Player = GetPlayerFromUserID(params.victim);
		if(!Player)
			return;
		
		this.CheckThreshold(Player);
    }.bindenv(::LowHealthBW)
}

__CollectEventCallbacks(::LowHealthBWEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);