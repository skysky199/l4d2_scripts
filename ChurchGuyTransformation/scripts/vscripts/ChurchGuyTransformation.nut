/*
	Church Guy Transformation by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::ChurchGuyTransformation <-
{
	Settings = 
	{
		Smoker = 100
		Boomer = 0
		Hunter = 0
		Spitter = 0
		Jockey = 0
		Charger = 0
		Tank = 0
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
		local Table = HelperLib.LoadTable("ChurchGuyTransformation/Settings", ChurchGuyTransformation.Settings.len());
		if (Table == null)
		{
			local Array = 
			[
				"Smoker = 100"
				"Boomer = 0"
				"Hunter = 0"
				"Spitter = 0"
				"Jockey = 0"
				"Charger = 0"
				"Tank = 0"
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
			
			HelperLib.SaveTable("ChurchGuyTransformation/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if(name in ChurchGuyTransformation.Settings)
					ChurchGuyTransformation.Settings[name] = value.tointeger();
			}
		}
		
		local total = 0;
		local weighted = [];

		foreach(name, value in ChurchGuyTransformation.Settings)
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
					ChurchGuyTransformation.Selection = entry.name.tolower();
					break;
				}
			}
			
			switch(ChurchGuyTransformation.Selection)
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
					
					ChurchGuyTransformation.Selection = "male_jimmy";
					break;
				}
				case "ceda":
				{
					if(!IsModelPrecached("models/infected/common_male_ceda_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_ceda_l4d1.mdl");
					
					ChurchGuyTransformation.Selection = "male_ceda_l4d1";
					break;
				}
				case "clown":
				{
					if(!IsModelPrecached("models/infected/common_male_clown.mdl"))
						PrecacheModel("models/infected/common_male_clown.mdl");
					
					ChurchGuyTransformation.Selection = "male_clown";
					break;
				}
				case "mudman":
				{
					if(!IsModelPrecached("models/infected/common_male_mud_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_mud_l4d1.mdl");
					
					ChurchGuyTransformation.Selection = "male_mud_l4d1";
					break;
				}
				case "roadcrew":
				{
					if(!IsModelPrecached("models/infected/common_male_roadcrew_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_roadcrew_l4d1.mdl");
						
					ChurchGuyTransformation.Selection = "male_roadcrew_l4d1";
					break;
				}
				case "riot":
				{
					if(!IsModelPrecached("models/infected/common_male_riot_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_riot_l4d1.mdl");
					
					ChurchGuyTransformation.Selection = "male_riot_l4d1";
					break;
				}
				case "fallensurvivor":
				{
					if(!IsModelPrecached("models/infected/common_male_fallen_survivor_l4d1.mdl"))
						PrecacheModel("models/infected/common_male_fallen_survivor_l4d1.mdl");
					
					ChurchGuyTransformation.Selection = "male_fallen_survivor_l4d1";
					break;
				}
				case "common":
				{
					ChurchGuyTransformation.Selection = "defaultrural_l4d1";
					break;
				}
			}
		}
		
		delete LoadSettings;
	}
	
	Selection = ""
}


::ChurchGuyTransformationEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ChurchGuyTransformation.LoadSettings();
		
		local zspawn = Entities.FindByName(null, "spawn_church_zombie");
		if(!zspawn)
			return;
		if(!zspawn.ValidateScriptScope())
			return;
		
		local scope = zspawn.GetScriptScope();
		
		scope.InputSpawnZombie <- function()
		{
			local population = NetProps.GetPropString(self, "m_szPopulation");
			if(population == "")//Probably not necessary, but whatever.
			{
				return false;
			}
			else if(population == "spitter")
			{
				local DOTable = DirectorScript.GetDirectorOptions();
				local max = "MaxSpecials" in DOTable ? DOTable.MaxSpecials : null;
				local cm_max = "cm_MaxSpecials" in DOTable ? DOTable.cm_MaxSpecials : null;
				
				DOTable.MaxSpecials <- 999;
				DOTable.cm_MaxSpecials <- 999;
				
				ZSpawn({type = 4, pos = self.GetOrigin()});
				
				if(max == null)
					delete DOTable.MaxSpecials;
				else
					DOTable.MaxSpecials <- max;
				
				if(cm_max == null)
					delete DOTable.cm_MaxSpecials;
				else
					DOTable.cm_MaxSpecials <- cm_max;
				
				return false;
			}
			else if (population == "jockey")
			{
				local DOTable = DirectorScript.GetDirectorOptions();
				local max = "MaxSpecials" in DOTable ? DOTable.MaxSpecials : null;
				local cm_max = "cm_MaxSpecials" in DOTable ? DOTable.cm_MaxSpecials : null;
				
				DOTable.MaxSpecials <- 999;
				DOTable.cm_MaxSpecials <- 999;
				
				ZSpawn({type = 5, pos = self.GetOrigin()});
				
				if(max == null)
					delete DOTable.MaxSpecials;
				else
					DOTable.MaxSpecials <- max;
				
				if(cm_max == null)
					delete DOTable.cm_MaxSpecials;
				else
					DOTable.cm_MaxSpecials <- cm_max;
				
				return false;
			}
			
			return true;
		}
		
		NetProps.SetPropString(zspawn, "m_szPopulation", ChurchGuyTransformation.Selection);
		
		delete ::ChurchGuyTransformation;
		delete ::ChurchGuyTransformationEvents;
	}
}

__CollectEventCallbacks(::ChurchGuyTransformationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);