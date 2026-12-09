/*
	Prop Color Randomizer by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::PropColorRandomizer <-
{
	Settings = 
	{
		IsBlacklist = 1
		Filter =
		{
			classnames =
			[
				//"prop_door_rotating",
			]
			models =
			[
				//"models/props_doors/checkpoint_door_01.mdl",
			]
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("PropColorRandomizer/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"IsBlacklist = 1"
				"Filter ="
				"{"
				"	classnames ="
				"	["
				"		//example:"
				"		//\"prop_door_rotating\","
				"	]"
				"	models ="
				"	["
				"		//example:"
				"		//\"models/props_doors/checkpoint_door_01.mdl\","
				"	]"
				"}"
			]
			HelperLib.SaveTable("PropColorRandomizer/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in PropColorRandomizer.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if (n in PropColorRandomizer.Settings[name])
							{
								if(typeof(v) == "array")
								{
									PropColorRandomizer.Settings[name][n] = v;
								}
							}
						}
					}
					else
					{
						PropColorRandomizer.Settings[name] = val;
					}
				}
			}
		}
		
		PropColorRandomizer.Settings.IsBlacklist = !!PropColorRandomizer.Settings.IsBlacklist;
		
		delete LoadSettings;
	}
	
	RandomizePropColor = function()
	{
		local prop = null;
		while(prop = Entities.FindByClassname(prop, "prop_*"))
		{
			if(this.Settings.IsBlacklist)
			{
				if(this.Settings.Filter.classnames.find(prop.GetClassname()) != null || this.Settings.Filter.models.find(prop.GetModelName()) != null)
					continue;
			}
			else
			{
				if(this.Settings.Filter.classnames.find(prop.GetClassname()) == null && this.Settings.Filter.models.find(prop.GetModelName()) == null)
					continue;
			}
			
			NetProps.SetPropInt(prop, "m_clrRender", RandomInt(0,255) | (RandomInt(0,255) << 8) | (RandomInt(0,255) << 16));
		}
	}
}

::PropColorRandomizerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		PropColorRandomizer.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		::PropColorRandomizer.RandomizePropColor();
		delete ::PropColorRandomizer;
		", 0.2, null, Entities.First());
		
		delete ::PropColorRandomizerEvents;
    }
}

__CollectEventCallbacks(::PropColorRandomizerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);