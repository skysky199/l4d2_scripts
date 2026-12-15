/*
	Explodable Cars by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnTakeDamage");

::ExplodableCars <-
{
	Phrases = 
	{
		Explosion = 
		{
			english = "{orange}[Explodable Cars]{default} A car was blown up by {lightgreen}{1} ({2}){default}"
			tchinese = "{orange}[Explodable Cars]{default} {lightgreen}{1} ({2}){default} 引爆了一台車"
			schinese = "{orange}[Explodable Cars]{default} {lightgreen}{1} ({2}){default} 引爆了一台车"
		}
		Explosion_Bot = 
		{
			english = "{orange}[Explodable Cars]{default} A car was blown up by {lightgreen}{1}{default}"
			tchinese = "{orange}[Explodable Cars]{default} {lightgreen}{1}{default} 引爆了一台車"
			schinese = "{orange}[Explodable Cars]{default} {lightgreen}{1}{default} 引爆了一台车"
		}
		Panic = 
		{
			english = "{orange}[Explodable Cars]{default} A car exploded and the infected heard the noise!"
			tchinese = "{orange}[Explodable Cars]{default} 一台車爆炸並引來了感染者!"
			schinese = "{orange}[Explodable Cars]{default} 一台车爆炸并引来了感染者!"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/ExplodableCars");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/ExplodableCars", ExplodableCars.Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if(name in ExplodableCars.Phrases)
				{
					ExplodableCars.Phrases[name].clear();
					
					foreach(lang, phrase in lan)
					{
						if(phrase == "")
							continue;
						else
							ExplodableCars.Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
		
		foreach(name, lan in ExplodableCars.Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = StringReplace(phrase, "{default}", "\x01");
				phrase = StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = StringReplace(phrase, "{orange}", "\x04");
				phrase = StringReplace(phrase, "{olive}", "\x05");
				lan[lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings = 
	{
		Enable = 1
		PerformanceMode = 0
		HealthMin = 2500
		HealthMax = 2500
		ExplosionRadius = 420
		ExplosionMagnitude = 100
		AutoExplosion = 1
		AutoExplosionTime = 30.0
		ExtinguishTime = 60.0
		RemoveTime = 90.0
		SpawnFire = 1
		FireLifeTime = 0.0
		StaggerTargets = 3
		StaggerRange = 300.0
		PanicType = 0
		PanicChance = 100
		Glow = 1
		GlowRange = 500
		Hint = 0
		CarImpulseVecMin = [50.0, 50.0, 75.0]
		CarImpulseVecMax = [150.0, 150.0, 250.0]
		CarImpulseAngMin = [25.0, 25.0, 38.0]
		CarImpulseAngMax = [75.0, 75.0, 125.0]
		WreckedCar = 1
		DamageMul =
		{
			burn = 20.0
			shove = 1.0
			
			smoker = 1.0
			boomer = 1.0
			hunter = 1.0
			spitter = 1.0
			jockey = 1.0
			charger = 1.0
			
			weapon_tank_claw = 1.0
			tank_rock = 1.0
			
			incendiary_ammo = 2.0
			explosive_ammo = 4.0
			
			weapon_melee = 0.1
			weapon_chainsaw = 0.1
			
			weapon_pistol = 1.0
			weapon_pistol_magnum = 1.0
			
			weapon_smg = 1.0
			weapon_smg_silenced = 1.0
			weapon_smg_mp5 = 1.0
			
			weapon_pumpshotgun = 1.0
			weapon_shotgun_chrome = 1.0
			weapon_autoshotgun = 1.0
			weapon_shotgun_spas = 1.0
			
			weapon_rifle = 1.0
			weapon_rifle_ak47 = 1.0
			weapon_rifle_desert = 1.0
			weapon_rifle_sg552 = 1.0
			weapon_rifle_m60 = 1.5
			
			weapon_hunting_rifle = 1.0
			weapon_sniper_military = 1.0
			weapon_sniper_scout = 1.0
			weapon_sniper_awp = 1.5
			
			prop_minigun = 4.0
			prop_minigun_l4d1 = 1.0
			
			grenade_launcher_projectile = 10.0
			pipe_bomb_projectile = 50.0
			env_explosion = 50.0
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ExplodableCars/maps/" + Director.GetMapName());
		if(Table == null)
			Table = HelperLib.LoadTable("ExplodableCars/Settings");
		
		if(Table == null)
		{
			HelperLib.SaveTable("ExplodableCars/Settings", @"
				Enable = 1
				PerformanceMode = 0
				HealthMin = 2500
				HealthMax = 2500
				ExplosionRadius = 420
				ExplosionMagnitude = 100
				AutoExplosion = 1
				AutoExplosionTime = 30.0
				ExtinguishTime = 60.0
				RemoveTime = 90.0
				SpawnFire = 1
				FireLifeTime = 0.0
				StaggerTargets = 3
				StaggerRange = 300.0
				PanicType = 0
				PanicChance = 100
				Glow = 1
				GlowRange = 500
				Hint = 0
				CarImpulseVecMin = [50.0, 50.0, 75.0]
				CarImpulseVecMax = [150.0, 150.0, 250.0]
				CarImpulseAngMin = [25.0, 25.0, 38.0]
				CarImpulseAngMax = [75.0, 75.0, 125.0]
				WreckedCar = 1
				DamageMul =
				{
					burn = 20.0
					shove = 1.0
					
					smoker = 1.0
					boomer = 1.0
					hunter = 1.0
					spitter = 1.0
					jockey = 1.0
					charger = 1.0
					
					weapon_tank_claw = 1.0
					tank_rock = 1.0
					
					incendiary_ammo = 2.0
					explosive_ammo = 4.0
					
					weapon_melee = 0.1
					weapon_chainsaw = 0.1
					
					weapon_pistol = 1.0
					weapon_pistol_magnum = 1.0
					
					weapon_smg = 1.0
					weapon_smg_silenced = 1.0
					weapon_smg_mp5 = 1.0
					
					weapon_pumpshotgun = 1.0
					weapon_shotgun_chrome = 1.0
					weapon_autoshotgun = 1.0
					weapon_shotgun_spas = 1.0
					
					weapon_rifle = 1.0
					weapon_rifle_ak47 = 1.0
					weapon_rifle_desert = 1.0
					weapon_rifle_sg552 = 1.0
					weapon_rifle_m60 = 1.5
					
					weapon_hunting_rifle = 1.0
					weapon_sniper_military = 1.0
					weapon_sniper_scout = 1.0
					weapon_sniper_awp = 1.5
					
					prop_minigun = 4.0
					prop_minigun_l4d1 = 1.0
					
					grenade_launcher_projectile = 10.0
					pipe_bomb_projectile = 50.0
					env_explosion = 50.0
				}
			");
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ExplodableCars.Settings)
				{
					ExplodableCars.Settings[name] = val;
				}
			}
		}
		
		ExplodableCars.Settings.Enable = !!ExplodableCars.Settings.Enable;
		if(!ExplodableCars.Settings.Enable)
		{
			delete LoadSettings;
			return;
		}
		
		ExplodableCars.Settings.PerformanceMode = ExplodableCars.Settings.PerformanceMode.tointeger();
		
		ExplodableCars.Settings.HealthMax = ExplodableCars.Settings.HealthMax.tointeger();
		ExplodableCars.Settings.HealthMin = ExplodableCars.Settings.HealthMin.tointeger();
		if(ExplodableCars.Settings.HealthMax < ExplodableCars.Settings.HealthMin)
		{
			local temp = ExplodableCars.Settings.HealthMax;
			ExplodableCars.Settings.HealthMax = ExplodableCars.Settings.HealthMin;
			ExplodableCars.Settings.HealthMin = ExplodableCars.Settings.HealthMax;
		}
		
		if(ExplodableCars.Settings.PerformanceMode & 4)
		{
			ExplodableCars.Settings.ExplosionRadius = ExplodableCars.Settings.ExplosionRadius.tofloat();
			if(ExplodableCars.Settings.ExplosionRadius < 0.0)
				ExplodableCars.Settings.ExplosionRadius = 0.0;
			ExplodableCars.Settings.ExplosionMagnitude = ExplodableCars.Settings.ExplosionMagnitude.tofloat();
			if(ExplodableCars.Settings.ExplosionMagnitude < 0.0)
				ExplodableCars.Settings.ExplosionMagnitude = 0.0;
		}
		else
		{
			ExplodableCars.Settings.ExplosionRadius = ExplodableCars.Settings.ExplosionRadius.tointeger();
			if(ExplodableCars.Settings.ExplosionRadius < 0)
				ExplodableCars.Settings.ExplosionRadius = 0;
			ExplodableCars.Settings.ExplosionMagnitude = ExplodableCars.Settings.ExplosionMagnitude.tointeger();
			if(ExplodableCars.Settings.ExplosionMagnitude < 0)
				ExplodableCars.Settings.ExplosionMagnitude = 0;
		}
		
		ExplodableCars.Settings.AutoExplosion = !!ExplodableCars.Settings.AutoExplosion;
		
		ExplodableCars.Settings.AutoExplosionTime = ExplodableCars.Settings.AutoExplosionTime.tofloat();
		if(ExplodableCars.Settings.AutoExplosionTime < 0.0)
			ExplodableCars.Settings.AutoExplosionTime = 0.0;
		
		ExplodableCars.Settings.ExtinguishTime = ExplodableCars.Settings.ExtinguishTime.tofloat();
		
		ExplodableCars.Settings.RemoveTime = ExplodableCars.Settings.RemoveTime.tofloat();
		
		ExplodableCars.Settings.SpawnFire = !!ExplodableCars.Settings.SpawnFire;
		
		ExplodableCars.Settings.FireLifeTime = ExplodableCars.Settings.FireLifeTime.tofloat();
		
		ExplodableCars.Settings.StaggerTargets = ExplodableCars.Settings.StaggerTargets.tointeger() & 3;
		
		ExplodableCars.Settings.StaggerRange = ExplodableCars.Settings.StaggerRange.tofloat();
		if(ExplodableCars.Settings.StaggerRange <= 0.0)
			ExplodableCars.Settings.StaggerTargets = 0;
		
		ExplodableCars.Settings.PanicType = ExplodableCars.Settings.PanicType.tointeger();
		
		ExplodableCars.Settings.PanicChance = ExplodableCars.Settings.PanicChance.tointeger();
		
		ExplodableCars.Settings.Glow = !!ExplodableCars.Settings.Glow;
		
		ExplodableCars.Settings.GlowRange = ExplodableCars.Settings.GlowRange.tointeger();
		if(ExplodableCars.Settings.GlowRange <= 0)
			ExplodableCars.Settings.Glow = false;
		
		ExplodableCars.Settings.Hint = ExplodableCars.Settings.Hint.tointeger() & 3;
		
		try
		{
			ExplodableCars.Settings.CarImpulseVecMax[0] = ExplodableCars.Settings.CarImpulseVecMax[0].tofloat();
			ExplodableCars.Settings.CarImpulseVecMax[1] = ExplodableCars.Settings.CarImpulseVecMax[1].tofloat();
			ExplodableCars.Settings.CarImpulseVecMax[2] = ExplodableCars.Settings.CarImpulseVecMax[2].tofloat();
		}
		catch(a)
		{
			ExplodableCars.Settings.CarImpulseVecMax = [150.0, 150.0, 250.0];
		}
		
		try
		{
			ExplodableCars.Settings.CarImpulseVecMin[0] = ExplodableCars.Settings.CarImpulseVecMin[0].tofloat();
			ExplodableCars.Settings.CarImpulseVecMin[1] = ExplodableCars.Settings.CarImpulseVecMin[1].tofloat();
			ExplodableCars.Settings.CarImpulseVecMin[2] = ExplodableCars.Settings.CarImpulseVecMin[2].tofloat();
		}
		catch(a)
		{
			ExplodableCars.Settings.CarImpulseVecMin = [50.0, 50.0, 75.0];
		}
		
		try
		{
			ExplodableCars.Settings.CarImpulseAngMax[0] = ExplodableCars.Settings.CarImpulseAngMax[0].tofloat();
			ExplodableCars.Settings.CarImpulseAngMax[1] = ExplodableCars.Settings.CarImpulseAngMax[1].tofloat();
			ExplodableCars.Settings.CarImpulseAngMax[2] = ExplodableCars.Settings.CarImpulseAngMax[2].tofloat();
		}
		catch(a)
		{
			ExplodableCars.Settings.CarImpulseAngMax = [75.0, 75.0, 125.0];
		}
		
		try
		{
			ExplodableCars.Settings.CarImpulseAngMin[0] = ExplodableCars.Settings.CarImpulseAngMin[0].tofloat();
			ExplodableCars.Settings.CarImpulseAngMin[1] = ExplodableCars.Settings.CarImpulseAngMin[1].tofloat();
			ExplodableCars.Settings.CarImpulseAngMin[2] = ExplodableCars.Settings.CarImpulseAngMin[2].tofloat();
		}
		catch(a)
		{
			ExplodableCars.Settings.CarImpulseAngMin = [25.0, 25.0, 38.0];
		}
		
		for(local i = 0; i < 3; i++)
		{
			if(ExplodableCars.Settings.CarImpulseVecMax[i] < ExplodableCars.Settings.CarImpulseVecMin[i])
			{
				local temp = ExplodableCars.Settings.CarImpulseVecMax[i];
				ExplodableCars.Settings.CarImpulseVecMax[i] = ExplodableCars.Settings.CarImpulseVecMin[i];
				ExplodableCars.Settings.CarImpulseVecMin[i] = temp;
			}
			
			if(ExplodableCars.Settings.CarImpulseAngMax[i] < ExplodableCars.Settings.CarImpulseAngMin[i])
			{
				local temp = ExplodableCars.Settings.CarImpulseAngMax[i];
				ExplodableCars.Settings.CarImpulseAngMax[i] = ExplodableCars.Settings.CarImpulseAngMin[i];
				ExplodableCars.Settings.CarImpulseAngMin[i] = temp;
			}
		}
		
		ExplodableCars.Settings.WreckedCar = !!ExplodableCars.Settings.WreckedCar;
		
		try
		{
			foreach(w, v in ExplodableCars.Settings.DamageMul)
			{
				v = v.tofloat();
				if(v < 0.0)
					v = 0.0;
				
				ExplodableCars.Settings.DamageMul[w] = v;
			}
		}
		catch(a)
		{
			ExplodableCars.Settings.DamageMul = {};
		}
		
		delete LoadSettings;
	}
	
	AttachParticle = function(car, scope)
	{
		if(this.Settings.PerformanceMode & 2)
			return;
		
		local effect;
		switch(scope._level)
		{
			case 3:
			{
				effect = "minigun_overheat_smoke";
				break;
			}
			case 2:
			{
				effect = "smoke_burning_engine_01";
				break;
			}
			case 1:
			{
				effect = "burning_engine_01";
				break;
			}
			case 0:	case -1:
			{
				effect = "fire_window_hotel2";
				break;
			}
			default:
			{
				return;
			}
		}
		
		local particle = scope._particle;
		if(particle && particle.IsValid())
		{
			//Should not happen before exploding but just in case.
			//Nothing would break in theory even without this check, though.
			if(effect == NetProps.GetPropString(particle, "m_iszEffectName"))
				return;
			
			particle.Kill();
			
			/*
			//No working.
			NetProps.SetPropString(particle, "m_iszEffectName", effect);
			
			DoEntFire("!self", "Stop", "", 0.0, null, particle);
			DoEntFire("!self", "Start", "", 0.01, null, particle);
			*/
		}
		
		particle = SpawnEntityFromTable("info_particle_system", 
		{ 
			origin = car.GetOrigin()
			start_active = 1
			effect_name = effect
		});
		
		if(!particle)
			return;
		
		scope._particle = particle;
		
		DoEntFire("!self", "SetParent", "!activator", 0.0, car, particle);
		DoEntFire("!self", "Start", "", 0.0, null, particle);
	}
	
	PlaySound = function(car, scope)
	{
		switch(scope._level)
		{
			case 1:
			{
				if(!scope._no_fire_sound)
				{
					EmitAmbientSoundOn("ambient/fire/fire_med_loop1.wav", 1.0, 70, 100, car);
				}
				
				break;
			}
			case 0:
			{
				if(!scope._no_fire_sound)
				{
					StopAmbientSoundOn("ambient/fire/fire_med_loop1.wav", car);
					EmitAmbientSoundOn("ambient/fire/fire_big_loop1.wav", 1.0, 85, 100, car);
				}
				
				break;
			}
			case -1:
			{
				switch(RandomInt(1,3))
				{
					case 1:
					{
						EmitAmbientSoundOn("ambient/explosions/explode_1.wav", 1.0, 120, 100, car);
						break;
					}
					case 2:
					{
						EmitAmbientSoundOn("ambient/explosions/explode_2.wav", 1.0, 120, 100, car);
						break;
					}
					case 3:
					{
						EmitAmbientSoundOn("ambient/explosions/explode_3.wav", 1.0, 120, 100, car);
						break;
					}
				}
				
				StopAmbientSoundOn("ambient/fire/fire_med_loop1.wav", car);
				StopAmbientSoundOn("ambient/fire/fire_big_loop1.wav", car);
				
				if(!scope._no_fire_sound)
				{
					EmitAmbientSoundOn("ambient/fire/fire_big_loop1.wav", 1.0, 85, 100, car);
				}
				
				break;
			}
		}
	}
	
	GlowCar = function(car, level)
	{
		switch(level)
		{
			case 3:
			{
				NetProps.SetPropInt(car, "m_Glow.m_iGlowType", 3);
				NetProps.SetPropInt(car, "m_Glow.m_glowColorOverride", 65535); // 80(dark red), 255(red), 65280(green), 65535(yellow), 16711680(blue) , 16777215(white), 13260(orange)
				NetProps.SetPropInt(car, "m_Glow.m_nGlowRange", this.Settings.GlowRange);
				NetProps.SetPropInt(car, "m_Glow.m_bFlashing", 0);
				break;
			}
			case 2:
			{
				NetProps.SetPropInt(car, "m_Glow.m_iGlowType", 3);
				NetProps.SetPropInt(car, "m_Glow.m_glowColorOverride", 13260); // 80(dark red), 255(red), 65280(green), 65535(yellow), 16711680(blue) , 16777215(white), 13260(orange)
				NetProps.SetPropInt(car, "m_Glow.m_nGlowRange", this.Settings.GlowRange);
				NetProps.SetPropInt(car, "m_Glow.m_bFlashing", 0);
				break;
			}
			case 1:
			{
				NetProps.SetPropInt(car, "m_Glow.m_iGlowType", 3);
				NetProps.SetPropInt(car, "m_Glow.m_glowColorOverride", 225); // 80(dark red), 255(red), 65280(green), 65535(yellow), 16711680(blue) , 16777215(white), 13260(orange)
				NetProps.SetPropInt(car, "m_Glow.m_nGlowRange", this.Settings.GlowRange);
				NetProps.SetPropInt(car, "m_Glow.m_bFlashing", 0);
				break;
			}
			case 0:
			{
				NetProps.SetPropInt(car, "m_Glow.m_iGlowType", 3);
				NetProps.SetPropInt(car, "m_Glow.m_glowColorOverride", 255); // 80(dark red), 255(red), 65280(green), 65535(yellow), 16711680(blue) , 16777215(white), 13260(orange)
				NetProps.SetPropInt(car, "m_Glow.m_nGlowRange", this.Settings.GlowRange);
				NetProps.SetPropInt(car, "m_Glow.m_bFlashing", 1);
				break;
			}
			default:
			{
				NetProps.SetPropInt(car, "m_Glow.m_iGlowType", 0);
				NetProps.SetPropInt(car, "m_Glow.m_glowColorOverride", 0);
				NetProps.SetPropInt(car, "m_Glow.m_nGlowRange", 0);
				NetProps.SetPropInt(car, "m_Glow.m_bFlashing", 0);
				break;
			}
		}
	}
	
	LaunchCar = function(car)
	{
		local min = this.Settings.CarImpulseVecMin;
		local max = this.Settings.CarImpulseVecMax;
		local vec = Vector(RandomFloat(min[0], max[0]), RandomFloat(min[1], max[1]), RandomFloat(min[2], max[2]));
		car.ApplyAbsVelocityImpulse(vec);
		min = this.Settings.CarImpulseAngMin;
		max = this.Settings.CarImpulseAngMax;
		vec = Vector(RandomFloat(min[0], max[0]), RandomFloat(min[1], max[1]), RandomFloat(min[2], max[2]));
		car.ApplyLocalAngularVelocityImpulse(vec);
	}
	
	Particles = []
	
	CreateExplosion = function(car, causer)
	{
		if(!causer)
			causer = Entities.First();
		
		local pos = car.GetOrigin();
		
		if(!(this.Settings.PerformanceMode & 4))
		{
			DoEntFire("!self", "RunScriptCode", @"
			local explosion = SpawnEntityFromTable(""env_explosion"", 
			{
				origin = self.GetOrigin()
				fireballsprite = ""sprites/muzzleflash4.vmt""
				iMagnitude = ::ExplodableCars.Settings.ExplosionMagnitude
				iRadiusOverride = ::ExplodableCars.Settings.ExplosionRadius
				spawnflags = 828
				start_active = 0
			});
			
			if(explosion)
			{
				NetProps.SetPropEntity(explosion, ""m_hOwnerEntity"", activator);
				
				DoEntFire(""!self"", ""Explode"", """", 0.0, null, explosion);
			}
			", 0.3, causer, car);
		}
		else
		{
			DoEntFire("!self", "RunScriptCode", @"
			local explosion = SpawnEntityFromTable(""pipe_bomb_projectile"", 
			{
				origin = self.GetOrigin()
				effects = 32
				solid = 0
			});
			
			if(explosion)
			{
				NetProps.SetPropInt(explosion, ""m_takedamage"", 2);
				NetProps.SetPropEntity(explosion, ""m_hThrower"", activator);
				NetProps.SetPropFloat(explosion, ""m_DmgRadius"", ::ExplodableCars.Settings.ExplosionRadius);
				NetProps.SetPropFloat(explosion, ""m_flDamage"", ::ExplodableCars.Settings.ExplosionMagnitude);
				explosion.TakeDamage(9999.9, 0, activator);
				
				DoEntFire(""!self"", ""Kill"", """", 0.01, null, explosion);
			}
			", 0.3, causer, car);
		}
		
		if(!(this.Settings.PerformanceMode & 1))
		{
			local new = [];
			local ent;
			local count = 0;
			for(local i = this.Particles.len()-1; i >= 0; i--)
			{
				ent = this.Particles[i];
				if(ent && ent.IsValid())
				{
					if(count < 3)
					{
						new.append(ent.weakref());
						count++;
					}
					else
					{
						ent.Kill();
					}
				}
			}
			
			new.reverse();
			
			local particle1 = SpawnEntityFromTable("info_particle_system", 
			{ 
				origin = pos
				start_active = 1
				effect_name = "weapon_pipebomb"
			});
			local particle2 = SpawnEntityFromTable("info_particle_system", 
			{ 
				origin = pos
				start_active = 1
				effect_name = "weapon_grenade_explosion"
			});
			local particle3 = SpawnEntityFromTable("info_particle_system", 
			{ 
				origin = pos
				start_active = 1
				effect_name = "explosion_huge_b"
			});
			
			if(particle1)
			{
				DoEntFire("!self", "Start", "", 0.1, null, particle1);
				DoEntFire("!self", "Kill", "", 10.0, null, particle1);
				
				new.append(particle1.weakref());
			}
			if(particle2)
			{
				DoEntFire("!self", "Start", "", 0.2, null, particle2);
				DoEntFire("!self", "Kill", "", 10.0, null, particle2);
				
				new.append(particle2.weakref());
			}
			if(particle3)
			{
				DoEntFire("!self", "Start", "", 0.3, null, particle3);
				DoEntFire("!self", "Kill", "", 10.0, null, particle3);
				
				new.append(particle3.weakref());
			}
			
			this.Particles = new;
		}
		
		local propane_tank = SpawnEntityFromTable("prop_physics", 
		{
			origin = pos
			model = "models/props_junk/propanecanister001a.mdl"
			effects = 32
			spawnflags = 8204
		});
		
		if(propane_tank)
		{
			DoEntFire("!self", "SetParent", "!activator", 0.0, car, propane_tank);
			
			propane_tank.ValidateScriptScope();
			DoEntFire("!self", "RunScriptCode", "self.TakeDamage(9999.9, 0, activator)", 0.01, causer, propane_tank);
			DoEntFire("!self", "Break", "", 0.01, null, propane_tank); //In case somehow not explode.
		}
		
		if(this.Settings.SpawnFire)
		{
			if(!(this.Settings.PerformanceMode & 1))
			{
				local particle4 = SpawnEntityFromTable("info_particle_system", 
				{ 
					origin = pos
					start_active = 1
					effect_name = "gas_explosion_ground_fire"
				});
				
				if(particle4)
				{
					DoEntFire("!self", "Start", "", 0.0, null, particle4);
					DoEntFire("!self", "Kill", "", 1.5, null, particle4);
				}
			}
			
			DoEntFire("!self", "RunScriptCode", @"
			local gascan = SpawnEntityFromTable(""prop_physics"", 
			{
				origin = self.GetOrigin()
				model = ""models/props_junk/gascan001a.mdl""
				effects = 32
				spawnflags = 8204
			});
			
			if(gascan)
			{
				DoEntFire(""!self"", ""SetParent"", ""!activator"", 0.0, self, gascan);
				
				gascan.ValidateScriptScope();
				DoEntFire(""!self"", ""RunScriptCode"", ""self.TakeDamage(9999.9, 0, activator)"", 0.01, activator, gascan);
				DoEntFire(""!self"", ""Break"", """", 0.01, null, gascan); //In case somehow not explode.
				
				if(::ExplodableCars.Settings.FireLifeTime > 0.0)
				{
					EntityOutputs.AddOutput(gascan, ""OnBreak"", ""!self"", ""RunScriptCode"", @""
					local inferno = self;
					while(inferno = Entities.FindByClassname(inferno, """"inferno""""))
					{
						if(inferno)
						{
							DoEntFire(""""!self"""", """"Kill"""", """""""", ::ExplodableCars.Settings.FireLifeTime, null, inferno);
						}
					}
					"", 0.0, 1);
				}
			}
			", 0.1, causer, car);
		}
	}
	
	EditCar = function(car)
	{
		NetProps.SetPropInt(car, "m_clrRender", 3355443);//(51 | (51 << 8) | (51 << 16))
		
		switch(car.GetModelName())
		{
			case "models/props_vehicles/cara_82hatchback.mdl":
			{
				car.SetModel("models/props_vehicles/cara_82hatchback_wrecked.mdl");
				break;
			}
			case "models/props_vehicles/cara_95sedan.mdl":
			{
				car.SetModel("models/props_vehicles/cara_95sedan_wrecked.mdl");
				break;
			}
		}
	}
	
	StaggerNear = function(car, attacker)
	{
		if(!attacker)
			attacker = Entities.First();
		
		local range = this.Settings.StaggerRange;
		local pos = car.GetOrigin();
		local pos_player;
		
		foreach(player in ::HelperLib.GetPlayers())
		{
			if(player.IsDead() || player.IsDying() || player.IsIncapacitated())
				continue;
			
			pos_player = player.GetOrigin();
			if((pos_player - pos).Length() > range)
				continue;
			
			if(player.IsSurvivor())
			{
				if(this.Settings.StaggerTargets & 1)
				{
					player.Stagger(pos);
				}
			}
			else
			{
				if(this.Settings.StaggerTargets & 2)
				{
					player.Stagger(pos);
				}
			}
		}
		
		if(this.Settings.StaggerTargets & 2)
		{
			local witch = null;
			while(witch = Entities.FindByClassnameWithin(witch, "witch", pos, range))
			{
				witch.TakeDamage(1.0, DMG_BLAST, attacker);
			}
		}
	}
	
	CallPanicEvent = function()
	{
		if(this.Settings.Hint & 2)
		{
			::PrintLib.TPrintToChatAll(this.Phrases.Panic);
		}
		
		if(this.Settings.PanicType == 1)
		{
			ZSpawn({type = 10, pos = Vector(0.0,0.0,0.0)});
		}
		else
		{
			local info_director = Entities.FindByClassname(null, "info_director");
			if(info_director)
			{
				DoEntFire("!self", "ForcePanicEvent", "", 0.1, null, info_director);
			}
			else
			{
				info_director = SpawnEntityFromTable("info_director", {});
				if(info_director)
				{
					DoEntFire("!self", "ForcePanicEvent", "", 0.1, null, info_director);
					DoEntFire("!self", "Kill", "", 0.2, null, info_director);
				}
			}
		}
	}
	
	ExtinguishCar = function(car, scope)
	{
		StopAmbientSoundOn("ambient/fire/fire_big_loop1.wav", car);
		StopAmbientSoundOn("ambient/fire/fire_med_loop1.wav", car);
		
		if(scope._particle && scope._particle.IsValid())
			scope._particle.Kill();
		
		scope._particle = null;
	}
	
	RemoveCar = function(car, scope)
	{
		StopAmbientSoundOn("ambient/fire/fire_big_loop1.wav", car);
		StopAmbientSoundOn("ambient/fire/fire_med_loop1.wav", car);
		
		if(scope._particle && scope._particle.IsValid())
			scope._particle.Kill();
		
		car.Kill();
	}
	
	OnTakeDamagePost = function(car, scope)
	{
		local last_level = scope._level;
		scope._level = scope._health > 0 ? (scope._health * 5 / scope._maxhealth) : -1;
		
		if(last_level != scope._level)
		{
			this.AttachParticle(car, scope);
			this.PlaySound(car, scope);
			
			if(this.Settings.AutoExplosion)
			{
				if(scope._level == 0)
				{
					DoEntFire("!self", "RunScriptCode", "self.TakeDamage((this.ExplodableCars._maxhealth).tofloat(), 0, self)", this.Settings.AutoExplosionTime, null, car);
				}
			}
			
			if(this.Settings.Glow)
			{
				this.GlowCar(car, scope._level);
			}
		}
		
		if(scope._health < 0)
		{
			scope._OnTakeDamagePost = function(a){};
			
			EntityOutputs.RemoveOutput(car, "OnTakeDamage", "!self", "RunScriptCode", "this.ExplodableCars._OnTakeDamagePost(self)");
			
			NetProps.SetPropInt(car, "m_takedamage", 1);
			car.SetMaxHealth(1);
			car.SetHealth(1);
			
			if(this.Settings.Hint & 1)
			{
				if(scope._attacker && scope._attacker.IsSurvivor())
				{
					local text, UserLan;
					
					local is_bot = IsPlayerABot(scope._attacker);
					local name = scope._attacker.GetPlayerName();
					local char_name = GetCharacterDisplayName(scope._attacker);
					
					foreach(survivor in ::HelperLib.GetHumanSurvivors())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", survivor.GetEntityIndex());
						text = ::PrintLib.FormatPhraseEx(UserLan, is_bot ? this.Phrases.Explosion_Bot : this.Phrases.Explosion, name, char_name);
						
						if(text)
						{
							ClientPrint(survivor, HUD_PRINTTALK, text);
						}
					}
				}
			}
			
			this.LaunchCar(car);
			
			this.CreateExplosion(car, scope._attacker);
			
			if(this.Settings.WreckedCar)
			{
				this.EditCar(car);
			}
			
			if(this.Settings.StaggerTargets)
			{
				this.StaggerNear(car, scope._attacker);
			}
			
			if(RandomInt(0,99) < this.Settings.PanicChance)
			{
				this.CallPanicEvent();
			}
			
			if(this.Settings.ExtinguishTime >= 0.0)
			{
				DoEntFire("!self", "RunScriptCode", "::ExplodableCars.ExtinguishCar(self, this.ExplodableCars)", this.Settings.ExtinguishTime, null, car);
			}
			
			if(this.Settings.RemoveTime >= 0.0)
			{
				DoEntFire("!self", "RunScriptCode", "::ExplodableCars.RemoveCar(self, this.ExplodableCars);", this.Settings.RemoveTime, null, car);
			}
			
			scope._attacker = null;
		}
	}
}

::ExplodableCarsEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ExplodableCars.LoadSettings();
		
		if(ExplodableCars.Settings.Hint)
		{
			ExplodableCars.LoadPhrases();
		}
		else
		{
			delete ::ExplodableCars.LoadPhrases;
			delete ::ExplodableCars.Phrases;
		}
		
		if(!ExplodableCars.Settings.Enable)
		{
			delete ::ExplodableCars;
			delete ::ExplodableCarsEvents;
			delete ::EventLib.OnTakeDamage.Entity.ExplodableCars;
			return;
		}
		
		if(!("ExplodableCarsCache" in getroottable()))
		{
			::ExplodableCarsCache <- true;
			
			PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "gas_explosion_ground_fire"});
			PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "weapon_pipebomb"});
			PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "weapon_grenade_explosion"});
			PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "explosion_huge_b"});
			PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "minigun_overheat_smoke"});
			PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "smoke_burning_engine_01"});
			PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "burning_engine_01"});
			PrecacheEntityFromTable({classname = "info_particle_system", effect_name = "fire_window_hotel2"});
			
			PrecacheSound("ambient/explosions/explode_1.wav");
			PrecacheSound("ambient/explosions/explode_2.wav");
			PrecacheSound("ambient/explosions/explode_3.wav");
			PrecacheSound("ambient/fire/fire_med_loop1.wav");
			PrecacheSound("ambient/fire/fire_big_loop1.wav");
			PrecacheSound("physics/metal/metal_box_break1.wav");
			PrecacheSound("physics/metal/metal_box_break2.wav");
			
			Entities.First().PrecacheScriptSound("explode_1");
			Entities.First().PrecacheScriptSound("explode_2");
			Entities.First().PrecacheScriptSound("explode_3");
			Entities.First().PrecacheScriptSound("fire_medium");
			Entities.First().PrecacheScriptSound("fire_large");
			Entities.First().PrecacheScriptSound("Breakable.Metal");
			
			PrecacheModel("sprites/muzzleflash4.vmt");
			PrecacheModel("models/props_vehicles/cara_82hatchback_wrecked.mdl");
			PrecacheModel("models/props_vehicles/cara_95sedan_wrecked.mdl");
		}
		
		ExplodableCarsEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::ExplodableCarsEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Entity.ExplodableCars <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	local Classname = Victim.GetClassname();
	if(Classname != "prop_physics" && Classname != "prop_car_alarm")
		return;
	
	local Model = Victim.GetModelName();
	if(Model.find("vehicle") == null)
		return;
	
	if(!Victim.ValidateScriptScope())
		return;
	
	local Scope = Victim.GetScriptScope();
	if(!("ExplodableCars" in Scope))
	{
		local health = RandomInt(this.Settings.HealthMin, this.Settings.HealthMax);
		Scope.ExplodableCars <-
		{
			_maxhealth = health
			_health = health
			_attacker = null
			_level = 5
			_particle = null
			_no_fire_sound = false
			_scope = this
			_OnTakeDamagePost = function(car)
			{
				this._health -= 999999999 - car.GetHealth();
				
				car.SetHealth(999999999);
				
				_scope.OnTakeDamagePost(car, this);
			}
		}
		
		EntityOutputs.AddOutput(Victim, "OnTakeDamage", "!self", "RunScriptCode", "this.ExplodableCars._OnTakeDamagePost(self)", 0.0, -1);
		
		Victim.SetMaxHealth(999999999);
		Victim.SetHealth(999999999);
		NetProps.SetPropInt(Victim, "m_takedamage", 2);
	}
	
	Scope.ExplodableCars._attacker = AttackerPlayer;
	if(Scope.ExplodableCars._health <= 0)
		return;
	
	if(DamageType & DMG_BULLET)
	{
		if(DamageType & DMG_BURN)
		{
			if("incendiary_ammo" in this.Settings.DamageMul)
				damagetable.DamageDone *= this.Settings.DamageMul.incendiary_ammo;
		}
		else if(DamageType & DMG_BLAST)
		{
			if("explosive_ammo" in this.Settings.DamageMul)
				damagetable.DamageDone *= this.Settings.DamageMul.explosive_ammo;
		}
	}
	else if(DamageType & DMG_BURN)
	{
		if("burn" in this.Settings.DamageMul)
			damagetable.DamageDone *= this.Settings.DamageMul.burn;
	}
	
	if(DamageType & DMG_CLUB && !Weapon && AttackerPlayer && AttackerPlayer.IsSurvivor())
	{
		if("shove" in this.Settings.DamageMul)
			damagetable.DamageDone *= this.Settings.DamageMul.shove;
	}
	
	local WeaponName = Weapon ? Weapon.GetClassname() : null;
	if(WeaponName)
	{
		if(WeaponName == "weapon_melee")
		{
			local melee = ::WeaponLib.GetMeleeName(Weapon);
			if(melee && melee in this.Settings.DamageMul)
			{
				damagetable.DamageDone *= this.Settings.DamageMul[melee];
			}
			else if("weapon_melee" in this.Settings.DamageMul)
			{
				damagetable.DamageDone *= this.Settings.DamageMul.weapon_melee;
			}
		}
		else if(WeaponName in this.Settings.DamageMul)
		{
			damagetable.DamageDone *= this.Settings.DamageMul[WeaponName];
		}
		
		if(WeaponName == "weapon_tank_claw")
		{
			if(RandomInt(0, 1))
			{
				EmitAmbientSoundOn("physics/metal/metal_box_break1.wav", 1.0, 80, 100, Victim);
			}
			else
			{
				EmitAmbientSoundOn("physics/metal/metal_box_break2.wav", 1.0, 80, 100, Victim);
			}
			
			if(!Scope.ExplodableCars._no_fire_sound)
			{
				Scope.ExplodableCars._no_fire_sound = true;
				StopAmbientSoundOn("ambient/fire/fire_big_loop1.wav", Victim);
				StopAmbientSoundOn("ambient/fire/fire_med_loop1.wav", Victim);
			}
		}
	}
	else
	{
		WeaponName = Inflictor ? Inflictor.GetClassname() : null;
		
		if(WeaponName)
		{
			if(WeaponName == "player")
			{
				switch(Inflictor.GetZombieType())
				{
					case 1:
					{
						if("smoker" in this.Settings.DamageMul)
						{
							damagetable.DamageDone *= this.Settings.DamageMul.smoker;
						}
						break;
					}
					case 2:
					{
						if("boomer" in this.Settings.DamageMul)
						{
							damagetable.DamageDone *= this.Settings.DamageMul.boomer;
						}
						break;
					}
					case 3:
					{
						if("hunter" in this.Settings.DamageMul)
						{
							damagetable.DamageDone *= this.Settings.DamageMul.hunter;
						}
						break;
					}
					case 4:
					{
						if("spitter" in this.Settings.DamageMul)
						{
							damagetable.DamageDone *= this.Settings.DamageMul.spitter;
						}
						break;
					}
					case 5:
					{
						if("jockey" in this.Settings.DamageMul)
						{
							damagetable.DamageDone *= this.Settings.DamageMul.jockey;
						}
						break;
					}
					case 6:
					{
						if("charger" in this.Settings.DamageMul)
						{
							damagetable.DamageDone *= this.Settings.DamageMul.charger;
						}
						break;
					}
				}
			}
			else if(WeaponName in this.Settings.DamageMul)
			{
				damagetable.DamageDone *= this.Settings.DamageMul[WeaponName];
			}
			
			if(WeaponName == "tank_rock")
			{
				if(RandomInt(0, 1))
				{
					EmitAmbientSoundOn("physics/metal/metal_box_break1.wav", 1.0, 80, 100, Victim);
				}
				else
				{
					EmitAmbientSoundOn("physics/metal/metal_box_break2.wav", 1.0, 80, 100, Victim);
				}
				
				if(!Scope.ExplodableCars._no_fire_sound)
				{
					Scope.ExplodableCars._no_fire_sound = true;
					StopAmbientSoundOn("ambient/fire/fire_big_loop1.wav", Victim);
					StopAmbientSoundOn("ambient/fire/fire_med_loop1.wav", Victim);
				}
			}
		}
	}
}.bindenv(::ExplodableCars)