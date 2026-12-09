/*
	Projectile Trail Effects by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnEntitySpawned");
IncludeScript("CacheLib/Beams");

::ProjectileTrailEffects <-
{
	Settings = 
	{
		pipe_bomb_projectile = 
		{
			Texture = "materials/sprites/laserbeam.vmt"
			Width = 1.0
			Tapered = 0.05
			LifeTime = 0.5
			SampleTime = 0.05
			RandomColor = 1
			Color = [255 0 0]
		}
		
		molotov_projectile = 
		{
			Texture = "materials/sprites/laserbeam.vmt"
			Width = 1.0
			Tapered = 0.05
			LifeTime = 0.5
			SampleTime = 0.05
			RandomColor = 1
			Color = [255 0 0]
		}
		
		vomitjar_projectile = 
		{
			Texture = "materials/sprites/laserbeam.vmt"
			Width = 1.0
			Tapered = 0.05
			LifeTime = 0.5
			SampleTime = 0.05
			RandomColor = 1
			Color = [255 0 0]
		}
		
		grenade_launcher_projectile = 
		{
			Texture = "materials/sprites/laserbeam.vmt"
			Width = 1.0
			Tapered = 0.05
			LifeTime = 0.5
			SampleTime = 0.05
			RandomColor = 1
			Color = [255 0 0]
		}
		
		spitter_projectile = 
		{
			Texture = "materials/sprites/laserbeam.vmt"
			Width = 1.0
			Tapered = 0.05
			LifeTime = 0.5
			SampleTime = 0.05
			RandomColor = 1
			Color = [255 0 0]
		}
		
		tank_rock = 
		{
			Texture = "materials/sprites/laserbeam.vmt"
			Width = 1.0
			Tapered = 0.05
			LifeTime = 0.5
			SampleTime = 0.05
			RandomColor = 1
			Color = [255 0 0]
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ProjectileTrailEffects/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"pipe_bomb_projectile = "
				"{"
				"	Texture = \"materials/sprites/laserbeam.vmt\""
				"	Width = 1.0"
				"	Tapered = 0.05"
				"	LifeTime = 0.5"
				"	SampleTime = 0.05"
				"	RandomColor = 1"
				"	Color = [255 0 0]"
				"}"
				""
				"molotov_projectile = "
				"{"
				"	Texture = \"materials/sprites/laserbeam.vmt\""
				"	Width = 1.0"
				"	Tapered = 0.05"
				"	LifeTime = 0.5"
				"	SampleTime = 0.05"
				"	RandomColor = 1"
				"	Color = [255 0 0]"
				"}"
				""
				"vomitjar_projectile = "
				"{"
				"	Texture = \"materials/sprites/laserbeam.vmt\""
				"	Width = 1.0"
				"	Tapered = 0.05"
				"	LifeTime = 0.5"
				"	SampleTime = 0.05"
				"	RandomColor = 1"
				"	Color = [255 0 0]"
				"}"
				""
				"grenade_launcher_projectile = "
				"{"
				"	Texture = \"materials/sprites/laserbeam.vmt\""
				"	Width = 1.0"
				"	Tapered = 0.05"
				"	LifeTime = 0.5"
				"	SampleTime = 0.05"
				"	RandomColor = 1"
				"	Color = [255 0 0]"
				"}"
				""
				"spitter_projectile = "
				"{"
				"	Texture = \"materials/sprites/laserbeam.vmt\""
				"	Width = 1.0"
				"	Tapered = 0.05"
				"	LifeTime = 0.5"
				"	SampleTime = 0.05"
				"	RandomColor = 1"
				"	Color = [255 0 0]"
				"}"
				""
				"tank_rock = "
				"{"
				"	Texture = \"materials/sprites/laserbeam.vmt\""
				"	Width = 1.0"
				"	Tapered = 0.05"
				"	LifeTime = 0.5"
				"	SampleTime = 0.05"
				"	RandomColor = 1"
				"	Color = [255 0 0]"
				"}"
			]
			HelperLib.SaveTable("ProjectileTrailEffects/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ProjectileTrailEffects.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if (n in ProjectileTrailEffects.Settings[name])
								ProjectileTrailEffects.Settings[name][n] = v;
						}
					}
				}
			}
		}
		
		Table = clone(ProjectileTrailEffects.Settings);
		foreach(name, val in Table)
		{
			if(ProjectileTrailEffects.Settings[name].Texture == null)
			{
				delete ProjectileTrailEffects.Settings[name];
				break;
			}
			
			ProjectileTrailEffects.Settings[name].Texture = ProjectileTrailEffects.Settings[name].Texture.tostring();
			
			if(ProjectileTrailEffects.Settings[name].Texture.len() <= 0)
			{
				delete ProjectileTrailEffects.Settings[name];
				break;
			}
			
			ProjectileTrailEffects.Settings[name].Width = ProjectileTrailEffects.Settings[name].Width.tofloat();
			if(ProjectileTrailEffects.Settings[name].Width < 0.1)
				ProjectileTrailEffects.Settings[name].Width = 0.1;
			
			ProjectileTrailEffects.Settings[name].Tapered = ProjectileTrailEffects.Settings[name].Tapered.tofloat();
			if(ProjectileTrailEffects.Settings[name].Tapered < 0.0)
				ProjectileTrailEffects.Settings[name].Tapered = 0.0;
			
			ProjectileTrailEffects.Settings[name].LifeTime = ProjectileTrailEffects.Settings[name].LifeTime.tofloat();
			if(ProjectileTrailEffects.Settings[name].LifeTime < 0.1)
				ProjectileTrailEffects.Settings[name].LifeTime = 0.1;
			
			ProjectileTrailEffects.Settings[name].SampleTime = ProjectileTrailEffects.Settings[name].SampleTime.tofloat();
			if(ProjectileTrailEffects.Settings[name].SampleTime < 0.01)
				ProjectileTrailEffects.Settings[name].SampleTime = 0.01;
			
			ProjectileTrailEffects.Settings[name].RandomColor = ProjectileTrailEffects.Settings[name].RandomColor.tointeger();
			
			try
			{
				ProjectileTrailEffects.Settings[name].Color[2];
				foreach(i, v in ProjectileTrailEffects.Settings[name].Color)
				{
					v = v.tointeger();
					if(v < 0)
						v = 0;
					else if(v > 255)
						v = 255;
					ProjectileTrailEffects.Settings[name].Color[i] = v;
				}
			}
			catch(a)
			{
				ProjectileTrailEffects.Settings[name].Color = [255 0 0];
			}
		}
		
		delete LoadSettings;
	}
}

::ProjectileTrailEffectsEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ProjectileTrailEffects.LoadSettings();
		
		foreach(p, s in ProjectileTrailEffects.Settings)
		{
			if(!IsModelPrecached(ProjectileTrailEffects.Settings[p].Texture))
				PrecacheModel(ProjectileTrailEffects.Settings[p].Texture);
		}
		
		ProjectileTrailEffectsEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::ProjectileTrailEffectsEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnEntitySpawned::Scanner::ProjectileTrailEffects (Entity, EntityIndex, Classname)
{
	if(Classname in ProjectileTrailEffects.Settings)
	{
		local sets = ProjectileTrailEffects.Settings[Classname];
		
		local trail = CacheLib.GetBeam();
		if(!trail)
			return;
		
		local color;
		switch(sets.RandomColor)
		{
			case 0:
			{
				color = sets.Color;
				break;
			}
			case 2:
			{
				local t = RandomFloat(0.0, 6.28319);
				
				TimerLib.TriggerTimer(TimerLib.AddTimer(0.1, function()
				{
					if(Entity.IsValid())
					{
						t += 0.2;
						
						color = 
						[
							((sin(t         ) * 0.5 + 0.5) * 255.0).tointeger() & 255,
							((sin(t + 4.1888) * 0.5 + 0.5) * 255.0).tointeger() & 255,
							((sin(t + 2.0944) * 0.5 + 0.5) * 255.0).tointeger() & 255,
						];
						
						return true;
					}
					
					return false;
				}, null, TIMER_REPEAT));
				
				break;
			}
			default:
			{
				color = [RandomInt(0, 255), RandomInt(0, 255), RandomInt(0, 255)];
				break;
			}
		}
		
		local width = sets.Width;
		local texture = sets.Texture;
		
		local pos = Entity.GetCenter();
		
		trail.SetOrigin(pos);
		trail.SetModel(texture);
		NetProps.SetPropVector(trail, "m_vecEndPos", pos);
		NetProps.SetPropFloat(trail, "m_fWidth", width);
		NetProps.SetPropFloat(trail, "m_fEndWidth", width);
		
		local Ts = sets.SampleTime;
		local life = sets.LifeTime;
		local tapered = sets.Tapered;
		
		TimerLib.AddTimer(Ts, function()
		{
			if(!Entity.IsValid())
			{
				NetProps.SetPropVector(trail, "m_vecEndPos", trail.GetOrigin());
				trail.SetModel("");
				CacheLib.Beams.append(trail);
				
				return false;
			}
			
			local p = Entity.GetCenter();
			local p0 = trail.GetOrigin();
			if((p - p0).LengthSqr() <= 4.0)
				return true;
			
			p = p0 + (p - p0).Scale(0.9);
			
			trail.SetOrigin(p);
			NetProps.SetPropInt(trail, "m_clrRender", color[0] | (color[1] << 8) | (color[2] << 16));
			trail.SetModel(texture);
			
			TimerLib.AddTimer(life, function(old)
			{
				NetProps.SetPropVector(old, "m_vecEndPos", old.GetOrigin());
				old.SetModel("");
				CacheLib.Beams.append(old);
				
				return false;
			}, trail);
			
			if(tapered > 0.0)
			{
				local t = Time();
				local w = width;
				local decay = width / life * tapered;
				TimerLib.AddTimer(0.01, function(old)
				{
					w -= decay;
					if(w < 0.1)
						w = 0.1;
					
					NetProps.SetPropFloat(old, "m_fWidth", w);
					NetProps.SetPropFloat(old, "m_fEndWidth", w);
					
					return (Time() - t) < life;
				}, trail, TIMER_REPEAT);
			}
			
			local new = CacheLib.GetBeam();
			if(new)
			{
				new.SetOrigin(p);
				NetProps.SetPropVector(new, "m_vecEndPos", p);
				NetProps.SetPropFloat(new, "m_fWidth", width);
				NetProps.SetPropFloat(new, "m_fEndWidth", width);
				
				trail = new;
			}
			
			return true;
		}, null, TIMER_REPEAT);
	}
}