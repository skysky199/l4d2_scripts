/*
	Cache Lib - Melees by skysky199 (STEAM_1:0:56199937)
	
	Stores Melees' names and models.
*/

IncludeScript("CacheLib/CacheLib");

if("Melees" in ::CacheLib)
	return;

::CacheLib._BaseMeleeModel <- null;
::CacheLib.Melees <- {};

/*
	Input a melee name and return its model.
	Returns null if the name is invalid.
*/
::CacheLib.ValidateMelee <- function(name)
{
	local basemodel = this._BaseMeleeModel;
	if(basemodel == null)
	{
		local melee = SpawnEntityFromTable("weapon_melee", {});
		if(melee)
		{
			basemodel = melee.GetModelName();
			this._BaseMeleeModel = basemodel;
			melee.Kill();
		}
	}
	
	if(name in this.Melees)
	{
		return this.Melees[name];
	}
	else
	{
		local melee = SpawnEntityFromTable("weapon_melee", {melee_script_name = name});
		if(melee)
		{
			local model = melee.GetModelName();
			if(model == "" || model == basemodel)
			{
				if(basemodel)
				{
					this.Melees[name] <- null;
				}
				
				melee.Kill();
				
				return null;
			}
			else
			{
				this.Melees[name] <- model;
				melee.Kill();
				
				return model;
			}
		}
	}
	
	return null;
}

//Preload general ones.
::CacheLib.ValidateMelee("baseball_bat");
::CacheLib.ValidateMelee("cricket_bat");
::CacheLib.ValidateMelee("crowbar");
::CacheLib.ValidateMelee("electric_guitar");
::CacheLib.ValidateMelee("fireaxe");
::CacheLib.ValidateMelee("frying_pan");
::CacheLib.ValidateMelee("golfclub");
::CacheLib.ValidateMelee("katana");
::CacheLib.ValidateMelee("knife");
::CacheLib.ValidateMelee("machete");
::CacheLib.ValidateMelee("pitchfork");
::CacheLib.ValidateMelee("shovel");
::CacheLib.ValidateMelee("tonfa");
::CacheLib.ValidateMelee("riotshield");