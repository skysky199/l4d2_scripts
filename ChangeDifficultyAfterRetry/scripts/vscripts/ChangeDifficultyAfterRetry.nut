/*
	ChangeDifficultyAfterRetry by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

if (!("ChangeDifficultyAfterRetryCache" in getroottable()))
{
	::ChangeDifficultyAfterRetryCache <- 
	{
		RetryTime = -1
	}
}

::ChangeDifficultyAfterRetry <-
{
	Settings = 
	{
		Thresholds = 
		{
			//["1"] = "Impossible",
			//["1"] = "Hard",
			["1"] = "Normal",
			//["1"] = "Easy",
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ChangeDifficultyAfterRetry/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"Thresholds ="
				"{"
				"	//[\"1\"] = \"Impossible\","
				"	//[\"1\"] = \"Hard\","
				"	[\"1\"] = \"Normal\","
				"	//[\"1\"] = \"Easy\","
				"}"
			]
			
			HelperLib.SaveTable("ChangeDifficultyAfterRetry/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					if(typeof(value) == "table")
					{
						Settings[name] = {};
						
						if("0" in value)
							delete value["0"];
						
						foreach(num, diff in value)
						{
							Settings[name][num.tointeger()] <- diff;
						}
					}
				}
			}
		}
		
		delete LoadSettings;
	}
}


::ChangeDifficultyAfterRetryEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ChangeDifficultyAfterRetry.LoadSettings();
		
		if(!("Original" in ChangeDifficultyAfterRetryCache))
			ChangeDifficultyAfterRetryCache.Original <- GetDifficulty().tostring();
			
		ChangeDifficultyAfterRetryCache.RetryTime++;
		
		if(ChangeDifficultyAfterRetryCache.RetryTime in ChangeDifficultyAfterRetry.Settings.Thresholds)
			Convars.SetValue("z_difficulty", ChangeDifficultyAfterRetry.Settings.Thresholds[ChangeDifficultyAfterRetryCache.RetryTime]);
		
		ChangeDifficultyAfterRetryEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_transitioned = function (params)
	{
		if(ChangeDifficultyAfterRetryCache.RetryTime >= 1)
			return;
		
		local tbl = {};
		RestoreTable("CDAR_Difficulty", tbl);
		if(tbl != null && "difficulty" in tbl)
		{
			switch(tbl.difficulty.tointeger())
			{
				case 0:
				{
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"z_difficulty\", \"Easy\");", 1.0, null, Entities.First());
					ChangeDifficultyAfterRetryCache.Original <- "0";
					break;
				}
				case 1:
				{
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"z_difficulty\", \"Normal\");", 1.0, null, Entities.First());
					ChangeDifficultyAfterRetryCache.Original <- "1";
					break;
				}
				case 2:
				{
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"z_difficulty\", \"Hard\");", 1.0, null, Entities.First());
					ChangeDifficultyAfterRetryCache.Original <- "2";
					break;
				}
				case 3:
				{
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"z_difficulty\", \"Impossible\");", 1.0, null, Entities.First());
					ChangeDifficultyAfterRetryCache.Original <- "3";
					break;
				}
			}
		}
		else if("Original" in ChangeDifficultyAfterRetryCache)
		{
			switch(ChangeDifficultyAfterRetryCache.Original.tointeger())
			{
				case 0:
				{
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"z_difficulty\", \"Easy\");", 1.0, null, Entities.First());
					break;
				}
				case 1:
				{
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"z_difficulty\", \"Normal\");", 1.0, null, Entities.First());
					break;
				}
				case 2:
				{
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"z_difficulty\", \"Hard\");", 1.0, null, Entities.First());
					break;
				}
				case 3:
				{
					DoEntFire("!self", "RunScriptCode", "Convars.SetValue(\"z_difficulty\", \"Impossible\");", 1.0, null, Entities.First());
					break;
				}
			}
		}
	}
	
	OnGameEvent_map_transition = function (params)
	{
		SaveTable("CDAR_Difficulty", {difficulty = ChangeDifficultyAfterRetryCache.Original});
	}
}

__CollectEventCallbacks(::ChangeDifficultyAfterRetryEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);