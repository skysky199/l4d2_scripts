/*
	Fallen Survivor Item Controller - Lite by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnInfectedSpawned");

::FallenSurvivorItemController <-
{
	Settings = 
	{
		ForceItem =
		{
			weapon_molotov = false
			weapon_pipe_bomb = false
			weapon_pain_pills = false
			weapon_first_aid_kit = false
		}
		AllowItem = 
		{
			weapon_molotov = true
			weapon_pipe_bomb = true
			weapon_pain_pills = true
			weapon_first_aid_kit = true
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("FallenSurvivorItemController/Items");
		if (Table == null)
		{
			local Array1 = 
			[
				"weapon_molotov = false"
				"weapon_pipe_bomb = false"
				"weapon_pain_pills = false"
				"weapon_first_aid_kit = false"
			]
			local Array2 = 
			[
				"weapon_molotov = true"
				"weapon_pipe_bomb = true"
				"weapon_pain_pills = true"
				"weapon_first_aid_kit = true"
			]
			
			local FileText = "{"
			
			FileText += "\nForceItem = \n{";
			foreach(a, b in Array1)
			{
				FileText += "\n	" + b;
			}
			
			FileText += "\n}\nAllowItem = \n{"
			foreach(a, b in Array2)
			{
				FileText += "\n	" + b;
			}
			
			FileText += "\n}\n}\n";
			
			StringToFile("FallenSurvivorItemController/Items.tbl", FileText);
		}
		else 
		{
			foreach(mode, items in Table)
			{
				if (mode in Settings)
				{
					foreach(item, value in items)
					{
						Settings[mode][item] <- !!value;
					}
				}
			}
		}
		
		local weapontonum = 
		{
			weapon_molotov = 1
			weapon_pipe_bomb = 2
			weapon_pain_pills = 4
			weapon_first_aid_kit = 8
		}
		
		local FItem = 0;
		
		foreach(item, value in Settings.ForceItem)
		{
			if (!value || !(item in weapontonum))
				continue;
			
			FItem = FItem | weapontonum[item];
		}
		
		Settings.ForceItem = FItem;
		
		delete LoadSettings;
	}
}

FallenSurvivorItemController.LoadSettings();

function EventLib::OnInfectedSpawned::Scanner::FallenSurvivorItemController (Entity, EntityIndex, Gender)
{
	if(Gender == 14)
	{
		NetProps.SetPropInt(Entity, "m_nFallenFlags", NetProps.GetPropInt(Entity, "m_nFallenFlags") | FallenSurvivorItemController.Settings.ForceItem);
	}
}