/*
	Glowing Tank Rock by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTankRock");

::GlowingTankRock <-
{
	Settings = 
	{
		Fake = 0
		Timing = 0
		Penetration = 0
		Flashing = 0
		RandomColor = 1
		Color = [255 0 0]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("GlowingTankRock/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Fake = 0"
				"Timing = 0"
				"Penetration = 0"
				"Flashing = 0"
				"RandomColor = 1"
				"Color = [255 0 0]"
			]
			HelperLib.SaveTable("GlowingTankRock/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in GlowingTankRock.Settings)
				{
					GlowingTankRock.Settings[name] = val;
				}
			}
		}
		
		GlowingTankRock.Settings.Fake = !!GlowingTankRock.Settings.Fake;
		GlowingTankRock.Settings.Timing = GlowingTankRock.Settings.Timing.tointeger();
		GlowingTankRock.Settings.Penetration = !!GlowingTankRock.Settings.Penetration;
		GlowingTankRock.Settings.Flashing = (!!GlowingTankRock.Settings.Flashing).tointeger();
		GlowingTankRock.Settings.RandomColor = GlowingTankRock.Settings.RandomColor.tointeger();
		
		try
		{
			GlowingTankRock.Settings.Color[2];
			foreach(i, v in GlowingTankRock.Settings.Color)
			{
				v = v.tointeger();
				if(v < 0)
					v = 0;
				else if(v > 255)
					v = 255;
				GlowingTankRock.Settings.Color[i] = v;
			}
		}
		catch(a)
		{
			GlowingTankRock.Settings.Color = [255 0 0];
		}
		
		delete LoadSettings;
	}
}

::GlowingTankRockEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		GlowingTankRock.LoadSettings();
		
		if(GlowingTankRock.Settings.Timing == 1)
		{
			EventLib.OnTankRock.Release.GlowingTankRock <- EventLib.OnTankRock.Grab.GlowingTankRock;
			delete EventLib.OnTankRock.Grab.GlowingTankRock;
		}
		
		GlowingTankRockEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::GlowingTankRockEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTankRock::Grab::GlowingTankRock (Tank, TankID, Rock, RockIndex, Position)
{
	local type = GlowingTankRock.Settings.Penetration ? 3 : 2;
	local flash = GlowingTankRock.Settings.Flashing;
	
	local entity = GlowingTankRock.Settings.Fake ? SpawnEntityFromTable("prop_dynamic_override", 
	{
		origin = Rock.GetOrigin()
		angles = Rock.GetAngles().ToKVString()
		rendermode = "10"
		solid = 0
		model = Rock.GetModelName()
	}) : null;
	
	if(entity)
	{
		DoEntFire("!self", "SetParent", "!activator", 0.0, Rock, entity);
		Rock = entity;
	}
	
	switch(GlowingTankRock.Settings.RandomColor)
	{
		case 0:
		{
			local color = HelperLib.GetColor32(GlowingTankRock.Settings.Color[0], GlowingTankRock.Settings.Color[1], GlowingTankRock.Settings.Color[2], 0);
			
			HelperLib.SetEntityGlow(Rock, type, 0, 0, color, flash);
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
				if(Rock.IsValid())
				{
					t += 0.2;
					r = ((sin(t         ) * 0.5 + 0.5) * 255.0).tointeger() & 255;
					g = ((sin(t + 4.1888) * 0.5 + 0.5) * 255.0).tointeger() & 255;
					b = ((sin(t + 2.0944) * 0.5 + 0.5) * 255.0).tointeger() & 255;
					
					local color = HelperLib.GetColor32(r, g, b, 0);
					
					HelperLib.SetEntityGlow(Rock, type, 0, 0, color, flash);
					
					return true;
				}
				
				return false;
			}, null, TIMER_REPEAT));
			break;
		}
		default:
		{
			local color = HelperLib.GetColor32(RandomInt(0, 255), RandomInt(0, 255), RandomInt(0, 255), 0);
			
			HelperLib.SetEntityGlow(Rock, type, 0, 0, color, flash);
			break;
		}
	}
}