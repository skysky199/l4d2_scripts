/*
	Train Tank Transformation - Versus by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::TrainTankTransformation <-
{
	Settings = 
	{
		Smoker = 0
		Boomer = 0
		Hunter = 0
		Spitter = 0
		Jockey = 0
		Charger = 0
		Tank = 100
		Witch = 0
		Witch_Bride = 0
		Common = 0
		Jimmy = 0
		Ceda = 0
		Clown = 0
		Mudman = 0
		Roadcrew = 0
		Riot = 0
		FallenSurvivor = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("TrainTankTransformation/Settings", TrainTankTransformation.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"Smoker = 0"
				"Boomer = 0"
				"Hunter = 0"
				"Spitter = 0"
				"Jockey = 0"
				"Charger = 0"
				"Tank = 100"
				"Witch = 0"
				"Witch_Bride = 0"
				"Common = 0"
				"Jimmy = 0"
				"Ceda = 0"
				"Clown = 0"
				"Mudman = 0"
				"Roadcrew = 0"
				"Riot = 0"
				"FallenSurvivor = 0"
			]
			
			HelperLib.SaveTable("TrainTankTransformation/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if(name in TrainTankTransformation.Settings)
					TrainTankTransformation.Settings[name] = value.tointeger();
			}
		}
		
		local total = 0;
		local weighted = [];

		foreach(name, value in TrainTankTransformation.Settings)
		{
			if(value > 0)
			{
				total += value;
				weighted.append({name = name, threshold = total});
			}
		}
		
		if(total > 0)
		{
			local ran = RandomInt(1, total);
			
			foreach(idx, entry in weighted)
			{
				if(ran <= entry.threshold)
				{
					TrainTankTransformation.Selection = entry.name.tolower();
					break;
				}
			}
			
			switch(TrainTankTransformation.Selection)
			{
				case "witch_bride":
				{
					if(!IsModelPrecached("models/infected/witch_bride.mdl"))
						PrecacheModel("models/infected/witch_bride.mdl");
					break;
				}
				case "jimmy":
				{
					if(!IsModelPrecached("models/infected/common_male_jimmy.mdl"))
						PrecacheModel("models/infected/common_male_jimmy.mdl");
					
					TrainTankTransformation.Selection = "male_jimmy";
					break;
				}
				case "ceda":
				{
					if(!IsModelPrecached("models/infected/common_male_ceda_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_ceda_l4d1.mdl");
					
					TrainTankTransformation.Selection = "male_ceda_l4d1";
					break;
				}
				case "clown":
				{
					if(!IsModelPrecached("models/infected/common_male_clown.mdl"))
						PrecacheModel("models/infected/common_male_clown.mdl");
					
					TrainTankTransformation.Selection = "male_clown";
					break;
				}
				case "mudman":
				{
					if(!IsModelPrecached("models/infected/common_male_mud_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_mud_l4d1.mdl");
					
					TrainTankTransformation.Selection = "male_mud_l4d1";
					break;
				}
				case "roadcrew":
				{
					if(!IsModelPrecached("models/infected/common_male_roadcrew_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_roadcrew_l4d1.mdl");
						
					TrainTankTransformation.Selection = "male_roadcrew_l4d1";
					break;
				}
				case "riot":
				{
					if(!IsModelPrecached("models/infected/common_male_riot_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_riot_l4d1.mdl");
					
					TrainTankTransformation.Selection = "male_riot_l4d1";
					break;
				}
				case "fallensurvivor":
				{
					if(!IsModelPrecached("models/infected/common_male_fallen_survivor_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_fallen_survivor_l4d1.mdl");
					
					TrainTankTransformation.Selection = "male_fallen_survivor_l4d1";
					break;
				}
				case "common":
				{
					TrainTankTransformation.Selection = "river";
					break;
				}
			}
		}
		
		delete LoadSettings;
	}
	
	Selection = ""
}


::TrainTankTransformationEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		TrainTankTransformation.LoadSettings();
		
		switch(TrainTankTransformation.Selection)
		{
			case "witch": case "witch_bride": case "river": case "male_jimmy": case "male_ceda_l4d1": case "male_clown":
			case "male_mud_l4d1": case "male_roadcrew_l4d1": case "male_riot_l4d1": case "male_fallen_survivor_l4d1":
			{
				EntFire("spawn_train_tank_versus", "Kill");
				
				local zspawn = Entities.FindByName(null, "spawn_train_tank_coop");
				if(!zspawn)
					return;
				
				local button = Entities.FindByName(null, "tankdoorin_button");
				if(!button)
					return;
				if(!button.ValidateScriptScope())
					return;
					
				button.GetScriptScope().TTT_OnTimeUp <- function()
				{
					EntFire("spawn_train_tank_coop", "SpawnZombie");
					self.DisconnectOutput("OnTimeUp", "TTT_OnTimeUp");
				}
				button.ConnectOutput("OnTimeUp", "TTT_OnTimeUp");
				
				NetProps.SetPropString(zspawn, "m_szPopulation", TrainTankTransformation.Selection);
				break;
			}
			default:
			{
				local zspawn = Entities.FindByName(null, "spawn_train_tank_versus");
				if(!zspawn)
					return;
				if(!zspawn.ValidateScriptScope())
					return;
				
				zspawn.GetScriptScope().InputSpawnZombie <- function()
				{
					local population = NetProps.GetPropString(self, "m_szPopulation");
					if(population == "")
					{
						self.Kill();
						return false;
					}
					else if(population == "spitter")
					{
						ZSpawn({type = 4, pos = self.GetOrigin()});
						self.Kill();
						return false;
					}
					else if (population == "jockey")
					{
						ZSpawn({type = 5, pos = self.GetOrigin()});
						self.Kill();
						return false;
					}
					
					self.Kill();
					return true;
				}
				
				NetProps.SetPropString(zspawn, "m_szPopulation", TrainTankTransformation.Selection);
				break;
			}
		}
		
		delete ::TrainTankTransformation;
		delete ::TrainTankTransformationEvents;
	}
}

__CollectEventCallbacks(::TrainTankTransformationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);