/*
	Witch Victim Gibs by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D1/2] Witch Victim Gibs
*	Author	:	Finishlast
*	Descrp	:	Spawns gibs and blood decals when a witch scratches a survivor.
*	Link	:	https://forums.alliedmods.net/showthread.php?p=2838234
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=finishlast
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::WitchVictimGibs <-
{
	Settings = 
	{
		SpawnGibs = 1
		GibsLifetime = 20.0
		GibsIntensity = 4
		SpawnDecals = 1
		DecalsIntensity = 12
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("WitchVictimGibs/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"SpawnGibs = 1"
				"GibsLifetime = 20.0"
				"GibsIntensity = 4"
				"SpawnDecals = 1"
				"DecalsIntensity = 12"
			]
			HelperLib.SaveTable("WitchVictimGibs/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in WitchVictimGibs.Settings)
				{
					WitchVictimGibs.Settings[name] = val;
				}
			}
		}
		
		WitchVictimGibs.Settings.SpawnGibs = !!WitchVictimGibs.Settings.SpawnGibs;
		
		WitchVictimGibs.Settings.GibsLifetime = WitchVictimGibs.Settings.GibsLifetime.tofloat();
		if(WitchVictimGibs.Settings.GibsLifetime < 0.01)
			WitchVictimGibs.Settings.GibsLifetime = 0.01;
		
		WitchVictimGibs.Settings.GibsIntensity = WitchVictimGibs.Settings.GibsIntensity.tointeger();
		
		WitchVictimGibs.Settings.SpawnDecals = !!WitchVictimGibs.Settings.SpawnDecals;
		
		WitchVictimGibs.Settings.DecalsIntensity = WitchVictimGibs.Settings.DecalsIntensity.tointeger();
		
		delete LoadSettings;
	}
	
	SpawnFlyingGibs = function(pos)
	{
		local Intensity = this.Settings.GibsIntensity;
		local Lifetime = this.Settings.GibsLifetime;
		local model;
		local particle;
		
		for(local i = 0; i < Intensity; i++)
		{
			if(this.Removing.count > 32)
			{
				TimerLib.TriggerTimer(this.Removing.timers[0], false, true);
			}
			
			switch(RandomInt(0, 2))
			{
				case 0:
				{
					model = "models/infected/limbs/exploded_boomer_steak1.mdl";
					break;
				}
				case 1:
				{
					model = "models/infected/limbs/exploded_boomer_steak2.mdl";
					break;
				}
				case 2:
				{
					model = "models/infected/limbs/exploded_boomer_steak3.mdl";
					break;
				}
			}
			
			local gib = SpawnEntityFromTable("prop_ragdoll", 
			{
				origin = pos
				angles = Vector(RandomFloat(0.0, 360.0), RandomFloat(0.0, 360.0), RandomFloat(0.0, 360.0))
				model = model
				solid = 0
				disableshadows = 1
				spawnflags = 4
			});
			if(!gib)
				return;
			
			gib.ApplyAbsVelocityImpulse(Vector(0.0, 0.0, 200.0));
			
			particle = SpawnEntityFromTable("info_particle_system", 
			{
				origin = pos
				effect_name = "blood_impact_arterial_spray"
				start_active = 1
			});
			
			if(particle)
				DoEntFire("!self", "SetParent", "!activator", 0.0, gib, particle);
			
			this.Removing.timers.append(
			TimerLib.AddTimer(Lifetime, function(r)
			{
				DoEntFire("!self", "FadeAndRemove", "1.0", 0.0, null, gib);
				r.timers.remove(0);
				r.count--;
				return false;
			}, this.Removing));
			
			this.Removing.count++;
		}
	}
	
	SpawnBlooddecals = function(pos)
	{
		local Intensity = this.Settings.DecalsIntensity;
		local blood;
		for(local i = 0; i < Intensity; i++)
		{
			blood = SpawnEntityFromTable("env_blood", 
			{
				origin = pos
				color = 0
				amount = 255
				spraydir = Vector(0.0, 0.0, 1.0)
				spawnflags = 9 // Random + Spray decals
			});
			
			DoEntFire("!self", "EmitBlood", "", 0.0, null, blood);
			DoEntFire("!self", "Kill", "", 0.0, null, blood);
		}
	}
	
	Removing = {count = 0, timers = []}
}

::WitchVictimGibsEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		WitchVictimGibs.LoadSettings();
		
		PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "blood_impact_arterial_spray"});
		
		if(!IsModelPrecached("models/infected/limbs/exploded_boomer_steak1.mdl"))
			PrecacheModel("models/infected/limbs/exploded_boomer_steak1.mdl");
		if(!IsModelPrecached("models/infected/limbs/exploded_boomer_steak2.mdl"))
			PrecacheModel("models/infected/limbs/exploded_boomer_steak2.mdl");
		if(!IsModelPrecached("models/infected/limbs/exploded_boomer_steak3.mdl"))
			PrecacheModel("models/infected/limbs/exploded_boomer_steak3.mdl");
		
		WitchVictimGibsEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_hurt_concise = function (params)
    {
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		local Witch = EntIndexToHScript(params.attackerentid);
		if(!Witch)
			return;
		if(Witch.GetClassname() != "witch")
			return;
		
		local pos = Player.GetOrigin();
		pos.z += 10.0;
		
		if(this.Settings.SpawnGibs)
			this.SpawnFlyingGibs(pos);
		if(this.Settings.SpawnDecals)
			this.SpawnBlooddecals(pos);
    }.bindenv(::WitchVictimGibs)
}

__CollectEventCallbacks(::WitchVictimGibsEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

