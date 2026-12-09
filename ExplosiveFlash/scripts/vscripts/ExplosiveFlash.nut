/*
	Explosive Flash by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D & L4D2] Explosive Flash
*	Author	:	SilverShot
*	Descrp	:	Creates a dynamic light flash on various explosions.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2812567
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=Silvers
*/

IncludeScript("HelperLib/HelperLib");
//IncludeScript("TimerLib/TimerLib");

::ExplosiveFlash <-
{
	Settings = 
	{
		FlashMax = 16
		
		GrenadeLauncher = 
		{
			Distance = 500.0
			Speed = 0.4
			RandomColor = 0
			Color = [255 50 0]
		}
		PipeBomb = 
		{
			Distance = 500.0
			Speed = 0.4
			RandomColor = 0
			Color = [255 50 0]
		}
		PropaneTank = 
		{
			Distance = 500.0
			Speed = 0.4
			RandomColor = 0
			Color = [255 50 0]
		}
		OxygenTank = 
		{
			Distance = 500.0
			Speed = 0.4
			RandomColor = 0
			Color = [255 50 0]
		}
		Barrel = 
		{
			Distance = 500.0
			Speed = 0.4
			RandomColor = 0
			Color = [255 50 0]
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ExplosiveFlash/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"FlashMax = 16"
				""
				"GrenadeLauncher = "
				"{"
				"    Distance = 500.0"
				"    Speed = 0.4"
				"    RandomColor = 0"
				"    Color = [255 50 0]"
				"}"
				"PipeBomb = "
				"{"
				"    Distance = 500.0"
				"    Speed = 0.4"
				"    RandomColor = 0"
				"    Color = [255 50 0]"
				"}"
				"PropaneTank = "
				"{"
				"    Distance = 500.0"
				"    Speed = 0.4"
				"    RandomColor = 0"
				"    Color = [255 50 0]"
				"}"
				"OxygenTank = "
				"{"
				"    Distance = 500.0"
				"    Speed = 0.4"
				"    RandomColor = 0"
				"    Color = [255 50 0]"
				"}"
				"Barrel = "
				"{"
				"    Distance = 500.0"
				"    Speed = 0.4"
				"    RandomColor = 0"
				"    Color = [255 50 0]"
				"}"
			]
			HelperLib.SaveTable("ExplosiveFlash/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ExplosiveFlash.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if(n in ExplosiveFlash.Settings[name])
							{
								ExplosiveFlash.Settings[name][n] = v;
							}
						}
					}
					else
					{
						ExplosiveFlash.Settings[name] = val;
					}
				}
			}
		}
		
		ExplosiveFlash.Settings.FlashMax = ExplosiveFlash.Settings.FlashMax.tointeger();
		if(ExplosiveFlash.Settings.FlashMax > 32)
			ExplosiveFlash.Settings.FlashMax = 32;
		
		local names = 
		[
			"GrenadeLauncher",
			"PipeBomb",
			"PropaneTank",
			"OxygenTank",
			"Barrel",
		];
		
		foreach(idx, name in names)
		{
			ExplosiveFlash.Settings[name].Distance = ExplosiveFlash.Settings[name].Distance.tofloat();
			ExplosiveFlash.Settings[name].Speed = ExplosiveFlash.Settings[name].Speed.tofloat();
			ExplosiveFlash.Settings[name].RandomColor = ExplosiveFlash.Settings[name].RandomColor.tointeger();
			
			try
			{
				ExplosiveFlash.Settings[name].Color[0] = ExplosiveFlash.Settings[name].Color[0].tointeger() & 255;
				ExplosiveFlash.Settings[name].Color[1] = ExplosiveFlash.Settings[name].Color[1].tointeger() & 255;
				ExplosiveFlash.Settings[name].Color[2] = ExplosiveFlash.Settings[name].Color[2].tointeger() & 255;
			}
			catch(a)
			{
				ExplosiveFlash.Settings[name].Color = [255 50 0];
			}
		}
		
		delete LoadSettings;
	}
	
	CreateFlash = function(Position, Distance = 500.0, Speed = 0.4, RandomColor = 0, Color = [255 50 0])
	{
		if(this.Count >= this.Settings.FlashMax)
			return;
		
		local light = SpawnEntityFromTable("light_dynamic", 
		{
			origin = Position
			//_light = "255 0 0"
			brightness = 2
			spotlight_radius = Distance
			distance = Distance
			style = 6
		});
		
		if(!light)
			return;
		if(!light.ValidateScriptScope())
		{
			light.Kill();
			return;
		}
		
		this.Count++;
		
		local scope = light.GetScriptScope();
		scope.Dist <- Distance;
		scope.TickRate <- 30.0;
		scope.Tick <- 20 - ((30 * Speed) + 0.5).tointeger();
		scope.FadeOut <- function()
		{
			local dist = Dist * (1 - Tick / TickRate);
			Tick++;
			if(dist > 0.0)
			{
				NetProps.SetPropFloat(light, "m_Radius", dist);
				DoEntFire("!self", "RunScriptCode", "this.FadeOut()", 0.01, null, self);
			}
			else
			{
				self.Kill();
				
				::ExplosiveFlash.Count--;
			}
		}
		
		DoEntFire("!self", "RunScriptCode", format("this.TickRate = 1.0/(Time() - %f)", Time()), 0.01, null, light); //There's a slight margin of error, but it's sufficient.
		DoEntFire("!self", "RunScriptCode", "this.FadeOut()", 0.01, null, light);
		
		switch(RandomColor)
		{
			case 1:
			{
				NetProps.SetPropInt(light, "m_clrRender", RandomInt(0, 255) | (RandomInt(0, 255) << 8) | (RandomInt(0, 255) << 16));
				break;
			}
			case 2:
			{
				scope.t <- RandomFloat(0.0, 6.28319);
				scope.Rainbow <- function()
				{
					t += 0.2;
					
					NetProps.SetPropInt(self, "m_clrRender", 
					 (((sin(t         ) * 0.5 + 0.5) * 255.0).tointeger() & 255)       | 
					((((sin(t + 4.1888) * 0.5 + 0.5) * 255.0).tointeger() & 255) << 8) | 
					((((sin(t + 2.0944) * 0.5 + 0.5) * 255.0).tointeger() & 255) << 16));
					
					DoEntFire("!self", "RunScriptCode", "this.Rainbow()", 0.1, null, self);
				}
				
				DoEntFire("!self", "RunScriptCode", "this.Rainbow()", 0.0, null, light);
				break;
			}
			default:
			{
				NetProps.SetPropInt(light, "m_clrRender", Color[0] | (Color[1] << 8) | (Color[2] << 16));
				break;
			}
		}
	}
	
	LastBreakTime = 0.0
	Count = 0
}

::ExplosiveFlash.CreateFlash = ::ExplosiveFlash.CreateFlash.bindenv(::ExplosiveFlash)

::ExplosiveFlashEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ExplosiveFlash.LoadSettings();
		
		ExplosiveFlashEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_grenade_bounce = function (params)
	{
		local settings = this.Settings.GrenadeLauncher;
		if(settings.Distance <= 0.0)
			return;
		
		local ent = null;
		while(ent = Entities.FindByClassname(ent, "grenade_launcher_projectile"))
		{
			if(ent.GetVelocity().LengthSqr() <= 0.01)
			{
				//grenade launcher
				this.CreateFlash(
				ent.GetOrigin(),
				settings.Distance,
				settings.Speed,
				settings.RandomColor,
				settings.Color);
			}
		}
	}.bindenv(::ExplosiveFlash)
	
	OnGameEvent_hegrenade_detonate = function (params)
    {
		local settings = this.Settings.PipeBomb;
		if(settings.Distance <= 0.0)
			return;
		
		if((Time() - this.LastBreakTime) < 0.01)
			return;
		
		local pos = Vector(params.x, params.y, params.z);
		//pipe bomb
		if(Entities.FindByClassnameNearest("pipe_bomb_projectile", pos, 10.0) == null)
			return;
		
		this.CreateFlash(
		pos,
		settings.Distance,
		settings.Speed,
		settings.RandomColor,
		settings.Color);
    }.bindenv(::ExplosiveFlash)
	
	OnGameEvent_break_prop = function (params)
    {
		local ent = EntIndexToHScript(params.entindex);
		if(ent)
		{
			switch(ent.GetModelName())
			{
				case "models/props_junk/propanecanister001a.mdl": //propane tank
				{
					local settings = this.Settings.PropaneTank;
					
					this.LastBreakTime = Time();
					
					if(settings.Distance <= 0.0)
						break;
					
					this.CreateFlash(
					ent.GetOrigin(),
					settings.Distance,
					settings.Speed,
					settings.RandomColor,
					settings.Color);
					break;
				}
				case "models/props_equipment/oxygentank01.mdl": //oxygen tank
				{
					local settings = this.Settings.OxygenTank;
					
					this.LastBreakTime = Time();
					
					if(settings.Distance <= 0.0)
						break;
					
					this.CreateFlash(
					ent.GetOrigin(),
					settings.Distance,
					settings.Speed,
					settings.RandomColor,
					settings.Color);
					break;
				}
				case "models/props_industrial/barrel_fuel.mdl": //barrel
				{
					local settings = this.Settings.Barrel;
					
					this.LastBreakTime = Time();
					
					if(settings.Distance <= 0.0)
						break;
					
					this.CreateFlash(
					ent.GetOrigin(),
					settings.Distance,
					settings.Speed,
					settings.RandomColor,
					settings.Color);
					break;
				}
			}
		}
    }.bindenv(::ExplosiveFlash)
}

__CollectEventCallbacks(::ExplosiveFlashEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);