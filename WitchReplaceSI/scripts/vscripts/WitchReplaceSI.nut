/*
	Witch Replace SI by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");

::WitchReplaceSI <-
{
	Settings = 
	{
		StartleOnSpawn = 1
		BrideChance = 1
		ReplaceChance = 
		{
			Smoker = 100
			Boomer = 100
			Hunter = 100
			Spitter = 100
			Jockey = 100
			Charger = 100
			Tank = 0
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("WitchReplaceSI/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"StartleOnSpawn = 1"
				"BrideChance = 1"
				"ReplaceChance ="
				"{"
				"	Smoker = 100"
				"	Boomer = 100"
				"	Hunter = 100"
				"	Spitter = 100"
				"	Jockey = 100"
				"	Charger = 100"
				"	Tank = 0"
				"}"
			]
			HelperLib.SaveTable("WitchReplaceSI/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in WitchReplaceSI.Settings)
				{
					if (typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if (n in WitchReplaceSI.Settings[name])
							{
								WitchReplaceSI.Settings[name][n] = v;
							}
						}
					}
					else
					{
						WitchReplaceSI.Settings[name] = val;
					}
				}
			}
		}
		
		WitchReplaceSI.Settings.StartleOnSpawn = !!WitchReplaceSI.Settings.StartleOnSpawn;
		
		WitchReplaceSI.Settings.BrideChance = WitchReplaceSI.Settings.BrideChance.tointeger();
		if(WitchReplaceSI.Settings.BrideChance < 0)
			WitchReplaceSI.Settings.BrideChance = 0;
		else if(WitchReplaceSI.Settings.BrideChance > 100)
			WitchReplaceSI.Settings.BrideChance = 100;
		
		WitchReplaceSI.Chance[1] = WitchReplaceSI.Settings.ReplaceChance.Smoker.tointeger();
		WitchReplaceSI.Chance[2] = WitchReplaceSI.Settings.ReplaceChance.Boomer.tointeger();
		WitchReplaceSI.Chance[3] = WitchReplaceSI.Settings.ReplaceChance.Hunter.tointeger();
		WitchReplaceSI.Chance[4] = WitchReplaceSI.Settings.ReplaceChance.Spitter.tointeger();
		WitchReplaceSI.Chance[5] = WitchReplaceSI.Settings.ReplaceChance.Jockey.tointeger();
		WitchReplaceSI.Chance[6] = WitchReplaceSI.Settings.ReplaceChance.Charger.tointeger();
		WitchReplaceSI.Chance[8] = WitchReplaceSI.Settings.ReplaceChance.Tank.tointeger();
		
		foreach(idx, val in WitchReplaceSI.Chance)
		{
			if(val < 0)
				val = 0;
			else if(val > 100)
				val = 100;
		}
		
		delete LoadSettings;
	}
	
	Chance = {[1] = 100, [2] = 100, [3] = 100, [4] = 100, [5] = 100, [6] = 100, [8] = 0}
}

::WitchReplaceSIEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		WitchReplaceSI.LoadSettings();
		
		if(WitchReplaceSI.Settings.BrideChance > 0)
		{
			if(!IsModelPrecached( "models/infected/witch_bride.mdl"))
				PrecacheModel("models/infected/witch_bride.mdl");
		}
		
		if(!IsModelPrecached("models/infected/witch.mdl"))
			PrecacheModel("models/infected/witch.mdl");
		
		WitchReplaceSIEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_spawn = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!IsPlayerABot(Player) || Player.IsSurvivor())
			return;
		
		local ZombieType = Player.GetZombieType();
		if(ZombieType in this.Chance)
		{
			if(RandomInt(1, 100) > this.Chance[ZombieType])
			{
				return;
			}
		}
		else
		{
			return;
		}
		
		local pos = Player.GetOrigin();
		local ang = Player.GetAngles();
		Player.Kill();
		
		local Witch = (RandomInt(0, 99) > this.Settings.BrideChance) ? ::HelperLib.SpawnWitch(pos, ang, true, Player) : ::HelperLib.SpawnWitchBride(pos, ang, true, Player);
		if(!Witch)
			return;
		
		if(this.Settings.StartleOnSpawn)
		{
			DoEntFire("!self", "RunScriptCode", @"
			local Target = Director.GetRandomSurvivor();
			if(Target && NetProps.GetPropFloat(self, ""m_rage"") < 1.0)
			{
				::HelperLib.ForceWitchAttack(self, Target);
			}
			", 2.0, null, Witch);
		}
		
    }.bindenv(::WitchReplaceSI)
}

__CollectEventCallbacks(::WitchReplaceSIEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);