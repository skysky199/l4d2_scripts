/*
	Glowing Tank Toy by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::GlowingTankToy <-
{
	Settings = 
	{
		RealTime = 0
		Fake = 0
		Penetration = 1
		Flashing = 0
		RandomColor = 1
		Color = [255 0 0]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("GlowingTankToy/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"RealTime = 0"
				"Fake = 0"
				"Penetration = 1"
				"Flashing = 0"
				"RandomColor = 1"
				"Color = [255 0 0]"
			]
			HelperLib.SaveTable("GlowingTankToy/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in GlowingTankToy.Settings)
				{
					GlowingTankToy.Settings[name] = val;
				}
			}
		}
		
		GlowingTankToy.Settings.RealTime = !!GlowingTankToy.Settings.RealTime;
		GlowingTankToy.Settings.Fake = !!GlowingTankToy.Settings.Fake;
		GlowingTankToy.Settings.Penetration = !!GlowingTankToy.Settings.Penetration;
		GlowingTankToy.Settings.Flashing = (!!GlowingTankToy.Settings.Flashing).tointeger();
		GlowingTankToy.Settings.RandomColor = GlowingTankToy.Settings.RandomColor.tointeger();
		
		try
		{
			GlowingTankToy.Settings.Color[2];
			foreach(i, v in GlowingTankToy.Settings.Color)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if(v > 255)
					v = 255;
				GlowingTankToy.Settings.Color[i] = v;
			}
		}
		catch(a)
		{
			GlowingTankToy.Settings.Color = [255 0 0];
		}
		
		delete LoadSettings;
	}
	
	OnHitByTank = function(prop)
	{
		local type = this.Settings.Penetration ? 3 : 2;
		local flash = this.Settings.Flashing;
		
		local entity = this.Settings.Fake ? SpawnEntityFromTable("prop_dynamic_override", 
		{
			origin = prop.GetOrigin()
			angles = prop.GetAngles().ToKVString()
			rendermode = "10"
			solid = 0
			model = prop.GetModelName()
		}) : null;
		
		if(entity)
		{
			DoEntFire("!self", "SetParent", "!activator", 0.0, prop, entity);
			prop = entity;
		}
		
		switch(this.Settings.RandomColor)
		{
			case 0:
			{
				local color = HelperLib.GetColor32(this.Settings.Color[0], this.Settings.Color[1], this.Settings.Color[2], 0);
				
				HelperLib.SetEntityGlow(prop, type, 0, 0, color, flash);
				break;
			}
			case 2:
			{
				local t = RandomFloat(0.0, 6.28319);
				local r = 0.0;
				local g = 0.0;
				local b = 0.0;
				
				TimerLib.TriggerTimer(TimerLib.AddTimer(0.1, function()
				{
					if(prop.IsValid())
					{
						t += 0.2;
						r = ((sin(t         ) * 0.5 + 0.5) * 255.0).tointeger() & 255;
						g = ((sin(t + 4.1888) * 0.5 + 0.5) * 255.0).tointeger() & 255;
						b = ((sin(t + 2.0944) * 0.5 + 0.5) * 255.0).tointeger() & 255;
						
						local color = HelperLib.GetColor32(r, g, b, 0);
						
						HelperLib.SetEntityGlow(prop, type, 0, 0, color, flash);
						
						return true;
					}
					
					return false;
				}, null, TIMER_REPEAT));
				break;
			}
			default:
			{
				local color = HelperLib.GetColor32(RandomInt(0, 255), RandomInt(0, 255), RandomInt(0, 255), 0);
				
				HelperLib.SetEntityGlow(prop, type, 0, 0, color, flash);
				break;
			}
		}
	}
}

::GlowingTankToyEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		GlowingTankToy.LoadSettings();
		
		if(GlowingTankToy.Settings.RealTime)
		{
			IncludeScript("EventLib/OnEntitySpawned");
			
			::EventLib.OnEntitySpawned.Scanner.GlowingTankToy <- function(Entity, EntityIndex, Classname)
			{
				switch(Classname)
				{
					case "prop_physics": case "prop_car_alarm":
					{
						EntityOutputs.AddOutput(Entity, "OnHitByTank", "!self", "RunScriptCode", "::GlowingTankToy.OnHitByTank(self)", 0.0, 1);
						break;
					}
				}
			}
		}
		else
		{
			DoEntFire("!self", "RunScriptCode", @"
			DoEntFire(""prop_physics"", ""RunScriptCode"", @""
			EntityOutputs.AddOutput(self, """"OnHitByTank"""", """"!self"""", """"RunScriptCode"""", """"::GlowingTankToy.OnHitByTank(self)"""", 0.0, 1);
			"", 0.0, null, null);
			DoEntFire(""prop_car_alarm"", ""RunScriptCode"", @""
			EntityOutputs.AddOutput(self, """"OnHitByTank"""", """"!self"""", """"RunScriptCode"""", """"::GlowingTankToy.OnHitByTank(self)"""", 0.0, 1);
			"", 0.0, null, null);
			", 2.0, null, Entities.First());
			
			try
			{
				delete ::EventLib.OnEntitySpawned.Scanner.GlowingTankToy;
			}
			catch(a)
			{
			}
		}
		
		GlowingTankToyEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::GlowingTankToyEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);