/*
	Stagger Nearby Survivors on Grab by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::StaggerNearbySurvivorsOnGrab <-
{
	Settings = 
	{
		Smoker = 1
		Hunter = 1
		Jockey = 1
		Charger = 1
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("StaggerNearbySurvivorsOnGrab/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Smoker = 1"
				"Hunter = 1"
				"Jockey = 1"
				"Charger = 1"
			]
			HelperLib.SaveTable("StaggerNearbySurvivorsOnGrab/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in StaggerNearbySurvivorsOnGrab.Settings)
				{
					StaggerNearbySurvivorsOnGrab.Settings[name] = val;
				}
			}
		}
		
		delete LoadSettings;
	}
	
	Survivors = []
	UpdateSurvivors = function()
	{
		this.Survivors.clear();
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor())
				this.Survivors.append(player);
		}
	}
	
	StaggerNear = function(Player)
	{
		if(!Player)
			return;
		
		local pos1 = Player.GetOrigin();
		local pos2;
		local vec;
		foreach(idx, survivor in this.Survivors)
		{
			if(!survivor.IsValid() || Player == survivor)
				continue;
			if(!survivor.IsSurvivor() || survivor.IsDominatedBySpecialInfected() || survivor.IsIncapacitated() || survivor.IsDead() || survivor.IsDying())
				continue;
			
			pos2 = survivor.GetOrigin();
			vec = pos1 - pos2;
			if(vec.LengthSqr() > 10000.0)
				continue;
			
			survivor.Stagger(pos2 + vec);
		}
	}
}

::StaggerNearbySurvivorsOnGrabEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		StaggerNearbySurvivorsOnGrab.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "::StaggerNearbySurvivorsOnGrab.UpdateSurvivors()", 1.0, null, Entities.First());
		
		if(!StaggerNearbySurvivorsOnGrab.Settings.Smoker)
			StaggerNearbySurvivorsOnGrabEvents.OnGameEvent_tongue_grab = function (params){}
		if(!StaggerNearbySurvivorsOnGrab.Settings.Hunter)
			StaggerNearbySurvivorsOnGrabEvents.OnGameEvent_lunge_pounce = function (params){}
		if(!StaggerNearbySurvivorsOnGrab.Settings.Jockey)
			StaggerNearbySurvivorsOnGrabEvents.OnGameEvent_jockey_ride = function (params){}
		if(!StaggerNearbySurvivorsOnGrab.Settings.Charger)
			StaggerNearbySurvivorsOnGrabEvents.OnGameEvent_charger_carry_end = function (params){}
		
		StaggerNearbySurvivorsOnGrabEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
    {
		if(params.team == 2 || params.team == 4)
			DoEntFire("!self", "RunScriptCode", "::StaggerNearbySurvivorsOnGrab.UpdateSurvivors()", 0.01, null, Entities.First());
    }
	
	OnGameEvent_tongue_grab = function (params)
	{
		this.StaggerNear(GetPlayerFromUserID(params.victim));
	}.bindenv(::StaggerNearbySurvivorsOnGrab)
	
	OnGameEvent_lunge_pounce = function (params)
	{
		this.StaggerNear(GetPlayerFromUserID(params.victim));
	}.bindenv(::StaggerNearbySurvivorsOnGrab)
	
	OnGameEvent_jockey_ride = function (params)
	{
		this.StaggerNear(GetPlayerFromUserID(params.victim));
	}.bindenv(::StaggerNearbySurvivorsOnGrab)
	
	OnGameEvent_charger_carry_end = function (params)
	{
		this.StaggerNear(GetPlayerFromUserID(params.victim));
	}.bindenv(::StaggerNearbySurvivorsOnGrab)
}

__CollectEventCallbacks(::StaggerNearbySurvivorsOnGrabEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);