/*
	Explosive Knockback by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	L4D2 Detonation Force
*	Author	:	OIRV
*	Descrp	:	Explosions throws survivors and SI in the air.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=1759636
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=oirv
*/

IncludeScript("HelperLib/HelperLib");

::ExplosiveKnockback <-
{
	Settings = 
	{
		GrenadeLauncher = 
		{
			Immunity = 0
			Force = 250.0
		}
		PipeBomb = 
		{
			Immunity = 0
			Force = 250.0
		}
		PropaneTank = 
		{
			Immunity = 0
			Force = 250.0
		}
		OxygenTank = 
		{
			Immunity = 0
			Force = 250.0
		}
		Barrel = 
		{
			Immunity = 0
			Force = 250.0
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ExplosiveKnockback/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"GrenadeLauncher ="
				"{"
				"	Immunity = 0"
				"	Force = 250.0"
				"}"
				"PipeBomb ="
				"{"
				"	Immunity = 0"
				"	Force = 250.0"
				"}"
				"PropaneTank ="
				"{"
				"	Immunity = 0"
				"	Force = 250.0"
				"}"
				"OxygenTank ="
				"{"
				"	Immunity = 0"
				"	Force = 250.0"
				"}"
				"Barrel ="
				"{"
				"	Immunity = 0"
				"	Force = 250.0"
				"}"
			]
			HelperLib.SaveTable("ExplosiveKnockback/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if(name in ExplosiveKnockback.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if(n in ExplosiveKnockback.Settings[name])
							{
								ExplosiveKnockback.Settings[name][n] = v;
							}
						}
					}
					else
					{
						ExplosiveKnockback.Settings[name] = val;
					}
				}
			}
		}
		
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
			ExplosiveKnockback.Settings[name].Immunity = ExplosiveKnockback.Settings[name].Immunity.tointeger();
			ExplosiveKnockback.Settings[name].Force = ExplosiveKnockback.Settings[name].Force.tofloat();
		}
		
		delete LoadSettings;
	}
	
	LastBreakTime = 0.0
	
	FlyNear = function(pos, immunity, force)
	{
		local power;
		local TraceLineEx = ::HelperLib.TraceLineEx.bindenv(::HelperLib);
		local trace = {};
		local pos_player;
		local vec;
		foreach(player in HelperLib.GetPlayers())
		{
			if(player.IsDead() || player.IsDying() || player.IsGhost())
				continue;
			
			if(immunity)
			{
				if(immunity & 1)
				{
					if(player.IsSurvivor())
						continue;
				}
				if(immunity & 2)
				{
					if(!player.IsSurvivor())
						continue;
				}
			}
			
			pos_player = player.GetCenter();
			vec = pos_player - pos;
			power = force - vec.Length();
			if(power < 1.0)
				continue;
			
			trace = 
			{
				start = pos_player
				end = pos
				mask = TRACE_MASK_SHOT
				filter = function(ent)
				{
					return ent == Entities.First();
				}
			}
			
			if(!TraceLineEx(trace))
				continue;
			if(trace.fraction < 0.95)
				continue;
			
			vec.z = 0.0;
			vec.Norm();
			vec.z = 1.5;
			vec = vec.Scale(power);
			player.ApplyAbsVelocityImpulse(vec);
		}
	}
}

::ExplosiveKnockbackEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ExplosiveKnockback.LoadSettings();
		
		ExplosiveKnockbackEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_grenade_bounce = function (params)
	{
		local settings = this.Settings.GrenadeLauncher;
		if(settings.Force <= 0.0)
			return;
		
		local ent = null;
		while(ent = Entities.FindByClassname(ent, "grenade_launcher_projectile"))
		{
			if(ent.GetVelocity().LengthSqr() <= 0.01)
			{
				//grenade launcher
				this.FlyNear(
				ent.GetOrigin(),
				settings.Immunity,
				settings.Force);
			}
		}
	}.bindenv(::ExplosiveKnockback)
	
	OnGameEvent_hegrenade_detonate = function (params)
    {
		local settings = this.Settings.PipeBomb;
		if(settings.Force <= 0.0)
			return;
		
		if((Time() - this.LastBreakTime) < 0.01)
			return;
		
		local pos = Vector(params.x, params.y, params.z);
		//pipe bomb
		if(Entities.FindByClassnameNearest("pipe_bomb_projectile", pos, 10.0) == null)
			return;
		
		this.FlyNear(
		pos,
		settings.Immunity,
		settings.Force);
    }.bindenv(::ExplosiveKnockback)
	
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
					
					if(settings.Force <= 0.0)
						break;
					
					this.FlyNear(
					ent.GetOrigin(),
					settings.Immunity,
					settings.Force);
					break;
				}
				case "models/props_equipment/oxygentank01.mdl": //oxygen tank
				{
					local settings = this.Settings.OxygenTank;
					
					this.LastBreakTime = Time();
					
					if(settings.Force <= 0.0)
						break;
					
					this.FlyNear(
					ent.GetOrigin(),
					settings.Immunity,
					settings.Force);
					break;
				}
				case "models/props_industrial/barrel_fuel.mdl": //barrel
				{
					local settings = this.Settings.Barrel;
					
					this.LastBreakTime = Time();
					
					if(settings.Force <= 0.0)
						break;
					
					this.FlyNear(
					ent.GetOrigin(),
					settings.Immunity,
					settings.Force);
					break;
				}
			}
		}
    }.bindenv(::ExplosiveKnockback)
}

__CollectEventCallbacks(::ExplosiveKnockbackEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);