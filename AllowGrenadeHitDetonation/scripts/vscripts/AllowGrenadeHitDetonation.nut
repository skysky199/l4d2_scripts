/*
	Allow Grenade Hit Detonation by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnEntitySpawned");
IncludeScript("EventLib/OnTakeDamage");

::AllowGrenadeHitDetonation <-
{
	Settings = 
	{
		Targets = 
		{
			molotov_projectile = 1
			pipe_bomb_projectile = 1
			vomitjar_projectile = 1
			spitter_projectile = 1
			grenade_launcher_projectile = 1
			
			weapon_molotov = 0
			weapon_pipe_bomb = 0
			weapon_vomitjar = 0
		}
		ValidWeapons = 3
		ValidDamages = 1
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("AllowGrenadeHitDetonation/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Targets ="
				"{"
				"	molotov_projectile = 1"
				"	pipe_bomb_projectile = 1"
				"	vomitjar_projectile = 1"
				"	spitter_projectile = 1"
				"	grenade_launcher_projectile = 1"
				"	"
				"	weapon_molotov = 0"
				"	weapon_pipe_bomb = 0"
				"	weapon_vomitjar = 0"
				"}"
				"ValidWeapons = 3"
				"ValidDamages = 1"
			]
			HelperLib.SaveTable("AllowGrenadeHitDetonation/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in AllowGrenadeHitDetonation.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if (n in AllowGrenadeHitDetonation.Settings[name])
							{
								AllowGrenadeHitDetonation.Settings[name][n] = v;
							}
						}
					}
					else
					{
						AllowGrenadeHitDetonation.Settings[name] = val;
					}
				}
			}
		}
		
		AllowGrenadeHitDetonation.Settings.Targets.molotov_projectile = AllowGrenadeHitDetonation.Settings.Targets.molotov_projectile.tointeger();
		AllowGrenadeHitDetonation.Settings.Targets.pipe_bomb_projectile = AllowGrenadeHitDetonation.Settings.Targets.pipe_bomb_projectile.tointeger();
		AllowGrenadeHitDetonation.Settings.Targets.vomitjar_projectile = AllowGrenadeHitDetonation.Settings.Targets.vomitjar_projectile.tointeger();
		AllowGrenadeHitDetonation.Settings.Targets.spitter_projectile = AllowGrenadeHitDetonation.Settings.Targets.spitter_projectile.tointeger();
		AllowGrenadeHitDetonation.Settings.Targets.grenade_launcher_projectile = AllowGrenadeHitDetonation.Settings.Targets.grenade_launcher_projectile.tointeger();
		AllowGrenadeHitDetonation.Settings.Targets.weapon_molotov = AllowGrenadeHitDetonation.Settings.Targets.weapon_molotov.tointeger();
		AllowGrenadeHitDetonation.Settings.Targets.weapon_pipe_bomb = AllowGrenadeHitDetonation.Settings.Targets.weapon_pipe_bomb.tointeger();
		AllowGrenadeHitDetonation.Settings.Targets.weapon_vomitjar = AllowGrenadeHitDetonation.Settings.Targets.weapon_vomitjar.tointeger();
		AllowGrenadeHitDetonation.Settings.ValidWeapons = AllowGrenadeHitDetonation.Settings.ValidWeapons.tointeger();
		AllowGrenadeHitDetonation.Settings.ValidDamages = AllowGrenadeHitDetonation.Settings.ValidDamages.tointeger();
		
		AllowGrenadeHitDetonation.IsAnyWeapon <- (AllowGrenadeHitDetonation.Settings.Targets.weapon_molotov > 0) || (AllowGrenadeHitDetonation.Settings.Targets.weapon_pipe_bomb > 0) || (AllowGrenadeHitDetonation.Settings.Targets.weapon_vomitjar > 0);
		
		delete LoadSettings;
	}
	
	IsAnyWeapon = false
	
	vomitjar_radius = 110.0
	vomitjar_radius_survivors = 0.0
	sv_disable_glow_survivors = false
}

::AllowGrenadeHitDetonationEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		AllowGrenadeHitDetonation.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		::AllowGrenadeHitDetonation.vomitjar_radius <- Convars.GetFloat(""vomitjar_radius"")
		::AllowGrenadeHitDetonation.vomitjar_radius_survivors <- Convars.GetFloat(""vomitjar_radius_survivors"")
		::AllowGrenadeHitDetonation.sv_disable_glow_survivors <- !!Convars.GetFloat(""sv_disable_glow_survivors"")
		", 1.0, null, Entities.First());
		
		DoEntFire("weapon_*", "RunScriptCode", "::EventLib.OnEntitySpawned.Scanner.AllowGrenadeHitDetonation(self, self.GetEntityIndex(), self.GetClassname())", 0.0, null, null);
		
		delete ::AllowGrenadeHitDetonationEvents;
    }
}

__CollectEventCallbacks(::AllowGrenadeHitDetonationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnEntitySpawned.Scanner.AllowGrenadeHitDetonation <- function(Entity, EntityIndex, Classname)
{
	if(this.IsAnyWeapon)
	{
		local Scope = Entity.GetScriptScope();
		if(Scope != null && Scope.rawin("AllowGrenadeHitDetonation_SkipThis"))
			return;
		
		local IsSpawner = NetProps.HasProp(Entity, "m_weaponID");
		
		if(IsSpawner)
		{
			if(!(this.Settings.ValidWeapons & 2))
				return;
			
			switch(NetProps.GetPropInt(Entity, "m_weaponID"))
			{
				case 13: 
				{
					Classname = "weapon_molotov";
					break;
				}
				case 14:
				{
					Classname = "weapon_pipe_bomb";
					break;
				}
				case 25:
				{
					Classname = "weapon_vomitjar";
					break;
				}
				default:
				{
					return;
				}
			}
		}
		
		if(this.Settings.Targets.rawin(Classname))
		{
			local IsWeapon = (Classname[0] == 'w');
			if(!IsSpawner && IsWeapon && !(this.Settings.ValidWeapons & 1))
				return;
			
			local type = this.Settings.Targets[Classname];
			if(type > 0)
			{
				Entity.SetHealth(1);
				NetProps.SetPropInt(Entity, "m_takedamage", DAMAGE_YES);
				
				if(Entity.ValidateScriptScope())
				{
					local Scope = Entity.GetScriptScope();
					
					Scope.AllowGrenadeHitDetonation_Type <- type;
					Scope.AllowGrenadeHitDetonation_IsSpawner <- IsSpawner;
					
					if(IsWeapon)
					{
						Scope.AllowGrenadeHitDetonation_IsWeapon <- true;
						Scope.AllowGrenadeHitDetonation_WeaponName <- Classname;
					}
					else
					{
						Scope.AllowGrenadeHitDetonation_IsWeapon <- false;
					}
				}
			}
		}
	}
	else
	{
		if(this.Settings.Targets.rawin(Classname))
		{
			local type = this.Settings.Targets[Classname];
			if(type > 0)
			{
				Entity.SetHealth(1);
				NetProps.SetPropInt(Entity, "m_takedamage", 2);
				
				if(Entity.ValidateScriptScope())
				{
					local Scope = Entity.GetScriptScope();
					Scope.AllowGrenadeHitDetonation_Type <- type;
					Scope.AllowGrenadeHitDetonation_IsWeapon <- false;
				}
			}
		}
	}
}.bindenv(::AllowGrenadeHitDetonation)

::EventLib.OnTakeDamage.Entity.AllowGrenadeHitDetonation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType == 0)
		return;
	
	local Scope = Victim.GetScriptScope();
	if(Scope == null)
		return;
	if(!Scope.rawin("AllowGrenadeHitDetonation_IsWeapon"))
		return;
	
	if(Damage < 1.0)
	{
		damagetable.DamageDone = -1.0;
		return;
	}
	
	local valid_dmg = this.Settings.ValidDamages;
	local allowed = false;
	if((valid_dmg & 1) && (DamageType & DMG_BULLET))
	{
		allowed = true;
	}
	else if((valid_dmg & 2) && (DamageType & DMG_BURN) && !(DamageType & DMG_BULLET))
	{
		allowed = true;
	}
	else if((valid_dmg & 4) && (DamageType & DMG_BLAST) && !(DamageType & DMG_BULLET))
	{
		allowed = true;
	}
	else if((valid_dmg & 8) && (DamageType == DMG_CLUB) && AttackerPlayer && AttackerPlayer.IsSurvivor())
	{
		allowed = true;
	}
	
	if(!allowed)
	{
		damagetable.DamageDone = -1.0;
		return;
	}
	
	if(Scope.AllowGrenadeHitDetonation_IsWeapon)
	{
		if(Victim.GetOwnerEntity())
		{
			damagetable.DamageDone = -1.0;
			return;
		}
		
		if(Scope.AllowGrenadeHitDetonation_IsSpawner)
		{
			if(!(NetProps.GetPropInt(Victim, "m_spawnflags") & 8))
			{
				if(NetProps.GetPropInt(Victim, "m_itemCount") <= 0)
				{
					damagetable.DamageDone = -1.0;
					return;
				}
			}
		}
		
		delete Scope.AllowGrenadeHitDetonation_IsWeapon;
		
		switch(Scope.AllowGrenadeHitDetonation_Type)
		{
			case 1:
			{
				local pos = Victim.GetOrigin();
				pos.z += 5.0;
				
				switch(Scope.AllowGrenadeHitDetonation_WeaponName)
				{
					case "weapon_molotov":
					{
						local molo = SpawnEntityFromTable("molotov_projectile", 
						{
							origin = pos
							angles = Victim.GetAngles().ToKVString()
						});
						
						if(!molo)
							break;
							
						if(molo.ValidateScriptScope())
							molo.GetScriptScope().AllowGrenadeHitDetonation_SkipThis <- true;
						
						NetProps.SetPropEntity(molo, "m_hThrower", AttackerPlayer);
						NetProps.SetPropInt(molo, "m_takedamage", DAMAGE_YES);
						molo.TakeDamage(9999.9, 0, AttackerPlayer);
						
						break;
					}
					case "weapon_pipe_bomb":
					{
						local pipe = SpawnEntityFromTable("pipe_bomb_projectile", 
						{
							origin = pos
							angles = Victim.GetAngles().ToKVString()
						});
						
						if(!pipe)
							break;
						
						if(pipe.ValidateScriptScope())
							pipe.GetScriptScope().AllowGrenadeHitDetonation_SkipThis <- true;
						
						NetProps.SetPropFloat(pipe, "m_flDamage", 25.0);
						NetProps.SetPropFloat(pipe, "m_DmgRadius", 400.0);
						NetProps.SetPropEntity(pipe, "m_hThrower", AttackerPlayer);
						NetProps.SetPropInt(pipe, "m_takedamage", DAMAGE_YES);
						pipe.TakeDamage(9999.9, 0, AttackerPlayer);
						
						break;
					}
					case "weapon_vomitjar":
					{
						local vomit = SpawnEntityFromTable("vomitjar_projectile", 
						{
							origin = pos
						});
						
						if(!vomit)
							break;
							
						if(vomit.ValidateScriptScope())
							vomit.GetScriptScope().AllowGrenadeHitDetonation_SkipThis <- true;
						
						NetProps.SetPropInt(vomit, "m_takedamage", DAMAGE_YES);
						vomit.TakeDamage(9999.9, 0, AttackerPlayer);
						
						local chase = Entities.FindByClassname(vomit, "info_goal_infected_chase");
						if(chase)
						{
							chase.SetOrigin(pos);
						}
						else
						{
							chase = SpawnEntityFromTable("info_goal_infected_chase",
							{
								origin = pos
							});
							
							DoEntFire("!self", "Enable", "", 0.0, null, chase);
							DoEntFire("!self", "Kill", "", 20.0, null, chase);
						}
						
						local particle1 = SpawnEntityFromTable("info_particle_system",
						{
							origin = pos
							effect_name = "vomit_jar"
							start_active = 1
						});
						local particle2 = SpawnEntityFromTable("info_particle_system",
						{
							origin = pos
							effect_name = "vomit_jar_b"
							start_active = 1
						});
						
						if(chase)
						{
							if(particle1)
								DoEntFire("!self", "SetParent", "!activator", 0.0, chase, particle1);
							if(particle2)
								DoEntFire("!self", "SetParent", "!activator", 0.0, chase, particle2);
						}
						else
						{
							if(particle1)
								particle1.Kill();
							if(particle2)
								particle2.Kill();
						}
						
						local range = this.vomitjar_radius;
						local range_surv = this.vomitjar_radius_survivors;
						
						local entity = null;
						while(entity = Entities.FindByClassname(entity, "player"))
						{
							if(entity.IsDead() || entity.IsDying())
								continue;
							if(entity.IsSurvivor())
							{
								if(range_surv > 0.0 && (entity.GetOrigin() - pos).Length() <= range_surv)
								{
									entity.HitWithVomit();
								}
							}
							else
							{
								if(range > 0.0 && (entity.GetOrigin() - pos).Length() <= range)
								{
									entity.HitWithVomit();
								}
							}
						}
						
						local glow = !this.sv_disable_glow_survivors;
						local FakeVomitHit = ::HelperLib.FakeVomitHit.bindenv(::HelperLib);
						
						entity = null;
						while(entity = Entities.FindByClassnameWithin(entity, "infected", pos, range))
						{
							if(NetProps.GetPropInt(entity, "m_lifeState") == 0)
							{
								FakeVomitHit(entity, glow);
							}
						}
						
						entity = null;
						if(AttackerPlayer && AttackerPlayer.IsSurvivor())
						{
							local ForceWitchAttack = ::HelperLib.ForceWitchAttack.bindenv(::HelperLib);
							
							while(entity = Entities.FindByClassnameWithin(entity, "witch", pos, range))
							{
								if(NetProps.GetPropInt(entity, "m_lifeState") == 0)
								{
									FakeVomitHit(entity, glow);
									ForceWitchAttack(entity, AttackerPlayer);
								}
							}
						}
						else
						{
							while(entity = Entities.FindByClassnameWithin(entity, "witch", pos, range))
							{
								if(NetProps.GetPropInt(entity, "m_lifeState") == 0)
								{
									FakeVomitHit(entity, glow);
								}
							}
						}
						
						break;
					}
				}
				
				break;
			}
			/*
			case 2:
			{
				break;
			}
			*/
		}
		
		Victim.Kill();
	}
	else 
	{
		delete Scope.AllowGrenadeHitDetonation_IsWeapon;
		
		switch(Scope.AllowGrenadeHitDetonation_Type)
		{
			/*
			case 1:
			{
				break;
			}
			*/
			case 2:
			{
				Victim.Kill();
				damagetable.DamageDone = -1.0;
				
				break;
			}
		}
	}
}.bindenv(::AllowGrenadeHitDetonation)