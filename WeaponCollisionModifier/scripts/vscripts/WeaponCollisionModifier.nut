/*
	Weapon Collision Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnEntitySpawned");

::WeaponCollisionModifier <-
{
	Settings = 
	{
		RemoveTargets =
		[
			"weapon_smg"
			"weapon_smg_silenced"
			"weapon_smg_mp5"
			"weapon_shotgun_chrome"
			"weapon_pumpshotgun"
			"weapon_shotgun_spas"
			"weapon_autoshotgun"
			"weapon_rifle"
			"weapon_rifle_ak47"
			"weapon_rifle_desert"
			"weapon_rifle_sg552"
			"weapon_hunting_rifle"
			"weapon_sniper_military"
			"weapon_sniper_scout"
			"weapon_sniper_awp"
			"weapon_grenade_launcher"
			"weapon_rifle_m60"
			
			"weapon_pistol"
			"weapon_pistol_magnum"
			"weapon_chainsaw"
			"weapon_melee"
			
			"weapon_pipe_bomb"
			"weapon_molotov"
			"weapon_vomitjar"
			
			"weapon_first_aid_kit"
			"weapon_defibrillator"
			"weapon_upgradepack_explosive"
			"weapon_upgradepack_incendiary"
			
			"weapon_pain_pills"
			"weapon_adrenaline"
			
			"weapon_gascan"
			"weapon_fireworkcrate"
			"weapon_propanetank"
			"weapon_oxygentank"
			"weapon_gnome"
			"weapon_cola_bottles"
		]
		PreventMelee =
		[
			"weapon_gascan"
			"weapon_fireworkcrate"
			//"weapon_propanetank"
			//"weapon_oxygentank"
		]
		AllowPassPlayer = 
		[
			//"weapon_propanetank"
			//"weapon_oxygentank"
			//"weapon_gascan"
			//"weapon_fireworkcrate"
			//"weapon_propanetank"
			//"weapon_oxygentank"
			//"weapon_gnome"
			//"weapon_cola_bottles"
		]
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("WeaponCollisionModifier/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"RemoveTargets ="
				"["
				"	\"weapon_smg\""
				"	\"weapon_smg_silenced\""
				"	\"weapon_smg_mp5\""
				"	\"weapon_shotgun_chrome\""
				"	\"weapon_pumpshotgun\""
				"	\"weapon_shotgun_spas\""
				"	\"weapon_autoshotgun\""
				"	\"weapon_rifle\""
				"	\"weapon_rifle_ak47\""
				"	\"weapon_rifle_desert\""
				"	\"weapon_rifle_sg552\""
				"	\"weapon_hunting_rifle\""
				"	\"weapon_sniper_military\""
				"	\"weapon_sniper_scout\""
				"	\"weapon_sniper_awp\""
				"	\"weapon_grenade_launcher\""
				"	\"weapon_rifle_m60\""
				"	"
				"	\"weapon_pistol\""
				"	\"weapon_pistol_magnum\""
				"	\"weapon_chainsaw\""
				"	\"weapon_melee\""
				"	"
				"	\"weapon_pipe_bomb\""
				"	\"weapon_molotov\""
				"	\"weapon_vomitjar\""
				"	"
				"	\"weapon_first_aid_kit\""
				"	\"weapon_defibrillator\""
				"	\"weapon_upgradepack_explosive\""
				"	\"weapon_upgradepack_incendiary\""
				"	"
				"	\"weapon_pain_pills\""
				"	\"weapon_adrenaline\""
				"	"
				"	\"weapon_gascan\""
				"	\"weapon_fireworkcrate\""
				"	\"weapon_propanetank\""
				"	\"weapon_oxygentank\""
				"	\"weapon_gnome\""
				"	\"weapon_cola_bottles\""
				"]"
				"PreventMelee ="
				"["
				"	\"weapon_gascan\""
				"	\"weapon_fireworkcrate\""
				"	//\"weapon_propanetank\""
				"	//\"weapon_oxygentank\""
				"]"
				"AllowPassPlayer ="
				"["
				"	//\"weapon_gascan\""
				"	//\"weapon_fireworkcrate\""
				"	//\"weapon_propanetank\""
				"	//\"weapon_oxygentank\""
				"	//\"weapon_gnome\""
				"	//\"weapon_cola_bottles\""
				"]"
			]
			
			HelperLib.SaveTable("WeaponCollisionModifier/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					Settings[name] = value;
				}
			}
		}
		
		local temp = clone(WeaponCollisionModifier.ModelIndex);
		foreach(mdlidx, wep in temp)
		{
			if(WeaponCollisionModifier.Settings.PreventMelee.find(wep) == null)
				delete WeaponCollisionModifier.ModelIndex[mdlidx];
		}
		
		if(!WeaponCollisionModifier.ModelIndex.len())
		{
			delete WeaponCollisionModifier.ModelIndex;
			delete EventLib.OnTakeDamage.Entity.WeaponCollisionModifier;
		}
		
		if(WeaponCollisionModifier.Settings.RemoveTargets.len() >= 36) //All weapons
		{
			if(WeaponCollisionModifier.Settings.AllowPassPlayer.len() == 0)
			{
				EventLib.OnEntitySpawned.Scanner.WeaponCollisionModifier <- function(Entity, EntityIndex, Classname)
				{
					switch(Classname[0])
					{
						case 'w':
						{
							if(Classname[1] == 'e')
							{
								NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
							}
							break;
						}
						case 'p':
						{
							if(NetProps.HasProp(Entity, "m_isCarryable") && NetProps.GetPropInt(Entity, "m_isCarryable"))
							{
								NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
							}
							break;
						}
					}
				}
			}
			else if(WeaponCollisionModifier.Settings.AllowPassPlayer.len() >= 36)
			{
				EventLib.OnEntitySpawned.Scanner.WeaponCollisionModifier <- function(Entity, EntityIndex, Classname)
				{
					switch(Classname[0])
					{
						case 'w':
						{
							if(Classname[1] == 'e')
							{
								NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
							}
							break;
						}
						case 'p':
						{
							if(NetProps.HasProp(Entity, "m_isCarryable") && NetProps.GetPropInt(Entity, "m_isCarryable"))
							{
								NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
							}
							break;
						}
					}
				}
			}
			else
			{
				EventLib.OnEntitySpawned.Scanner.WeaponCollisionModifier <- function(Entity, EntityIndex, Classname)
				{
					switch(Classname[0])
					{
						case 'w':
						{
							if(Classname[1] == 'e')
							{
								NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								
								local weaponid = WeaponLib.GetWeaponID(Entity, false);
								if(weaponid != 0)
									Classname = WeaponLib.GetWeaponNameFromID(weaponid);
								
								if(WeaponCollisionModifier.Settings.AllowPassPlayer.find(Classname) != null)
									NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
							}
							break;
						}
						case 'p':
						{
							if(NetProps.HasProp(Entity, "m_isCarryable") && NetProps.GetPropInt(Entity, "m_isCarryable"))
							{
								local name = WeaponLib.GetWeaponNameFromModel(Entity, 5);
								if(!name)
									return;
								
								NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								if(WeaponCollisionModifier.Settings.AllowPassPlayer.find(name) != null)
									NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
							}
							break;
						}
					}
				}
			}
		}
		else
		{
			if(WeaponCollisionModifier.Settings.AllowPassPlayer.len() == 0)
			{
				EventLib.OnEntitySpawned.Scanner.WeaponCollisionModifier <- function(Entity, EntityIndex, Classname)
				{
					switch(Classname[0])
					{
						case 'w':
						{
							if(Classname[1] == 'e')
							{
								local weaponid = WeaponLib.GetWeaponID(Entity, false);
								if(weaponid != 0)
									Classname = WeaponLib.GetWeaponNameFromID(weaponid);
								
								if(WeaponCollisionModifier.Settings.RemoveTargets.find(Classname) != null)
									NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
							}
							break;
						}
						case 'p':
						{
							if(NetProps.HasProp(Entity, "m_isCarryable") && NetProps.GetPropInt(Entity, "m_isCarryable"))
							{
								local name = WeaponLib.GetWeaponNameFromModel(Entity, 5);
								if(!name)
									return;
								
								if(WeaponCollisionModifier.Settings.RemoveTargets.find(name) != null)
									NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
							}
							break;
						}
					}
				}
			}
			else if(WeaponCollisionModifier.Settings.AllowPassPlayer.len() >= 36)
			{
				EventLib.OnEntitySpawned.Scanner.WeaponCollisionModifier <- function(Entity, EntityIndex, Classname)
				{
					switch(Classname[0])
					{
						case 'w':
						{
							if(Classname[1] == 'e')
							{
								local weaponid = WeaponLib.GetWeaponID(Entity, false);
								if(weaponid != 0)
									Classname = WeaponLib.GetWeaponNameFromID(weaponid);
								
								if(WeaponCollisionModifier.Settings.RemoveTargets.find(Classname) != null)
									NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
							}
							break;
						}
						case 'p':
						{
							if(NetProps.HasProp(Entity, "m_isCarryable") && NetProps.GetPropInt(Entity, "m_isCarryable"))
							{
								local name = WeaponLib.GetWeaponNameFromModel(Entity, 5);
								if(!name)
									return;
								
								if(WeaponCollisionModifier.Settings.RemoveTargets.find(name) != null)
									NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
							}
							break;
						}
					}
				}
			}
			else
			{
				EventLib.OnEntitySpawned.Scanner.WeaponCollisionModifier <- function(Entity, EntityIndex, Classname)
				{
					switch(Classname[0])
					{
						case 'w':
						{
							if(Classname[1] == 'e')
							{
								local weaponid = WeaponLib.GetWeaponID(Entity, false);
								if(weaponid != 0)
									Classname = WeaponLib.GetWeaponNameFromID(weaponid);
								
								if(WeaponCollisionModifier.Settings.RemoveTargets.find(Classname) != null)
									NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								if(WeaponCollisionModifier.Settings.AllowPassPlayer.find(Classname) != null)
									NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
							}
							break;
						}
						case 'p':
						{
							if(NetProps.HasProp(Entity, "m_isCarryable") && NetProps.GetPropInt(Entity, "m_isCarryable"))
							{
								local name = WeaponLib.GetWeaponNameFromModel(Entity, 5);
								if(!name)
									return;
								
								if(WeaponCollisionModifier.Settings.RemoveTargets.find(name) != null)
									NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
								if(WeaponCollisionModifier.Settings.AllowPassPlayer.find(name) != null)
									NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
							}
							break;
						}
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	ModelIndex =
	{
		[PrecacheModel("models/props_junk/gascan001a.mdl")] = "weapon_gascan",
		[PrecacheModel("models/props_junk/explosive_box001.mdl")] = "weapon_fireworkcrate",
		[PrecacheModel("models/props_junk/propanecanister001a.mdl")] = "weapon_propanetank",
		[PrecacheModel("models/props_equipment/oxygentank01.mdl")] = "weapon_oxygentank"
	}
	
	RemoveCollision = function()
	{
		local ents = [];
		local entnames = [];
		
		local ent = null;
		local entname = "";
		
		while(ent = Entities.FindByClassname(ent, "weapon_*"))
		{
			entname = WeaponLib.GetWeaponNameFromID(WeaponLib.GetWeaponID(ent));
			if(entname)
			{
				ents.append(ent);
				entnames.append(entname);
			}
		}
		
		ent = null;
		while(ent = Entities.FindByClassname(ent, "prop_physics*"))
		{
			if(NetProps.HasProp(ent, "m_isCarryable") && NetProps.GetPropInt(ent, "m_isCarryable"))
			{
				entname = WeaponLib.GetWeaponNameFromModel(ent, 5);
				if(entname)
				{
					ents.append(ent);
					entnames.append(entname);
				}
			}
		}
		
		local weaponname = "";
		foreach(i, weapon in ents)
		{
			weaponname = entnames[i];
			if(weaponname in WeaponCollisionModifier.Settings)
			{
				if(WeaponCollisionModifier.Settings.RemoveTargets.find(weaponname) != null)
					NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
				if(WeaponCollisionModifier.Settings.AllowPassPlayer.find(weaponname) != null)
					NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
			}
		}
		
		delete WeaponCollisionModifier.RemoveCollision;
	}
}


::WeaponCollisionModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		WeaponCollisionModifier.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "WeaponCollisionModifier.RemoveCollision()", 1.0, null, Entities.First());
		
		WeaponCollisionModifierEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	/*
	OnGameEvent_weapon_drop = function (params)
	{
		if("propid" in params)
		{
			local prop = EntIndexToHScript(params.propid);
			if(!prop)
				return;
			
			local name = "weapon_" + params.item;
			
			if(name in WeaponCollisionModifier.Settings)
			{
				if(WeaponCollisionModifier.Settings.RemoveTargets.find(name) != null)
					NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
				if(WeaponCollisionModifier.Settings.AllowPassPlayer.find(name) != null)
					NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
			}
		}
	}
	
	OnGameEvent_weapon_drop_to_prop = function (params)
	{
		if("propid" in params)
		{
			local prop = EntIndexToHScript(params.propid);
			if(!prop)
				return;
			
			local name = "weapon_" + params.item;
			if(name in WeaponCollisionModifier.Settings)
			{
				if(WeaponCollisionModifier.Settings.RemoveTargets.find(name) != null)
					NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
				if(WeaponCollisionModifier.Settings.AllowPassPlayer.find(name) != null)
					NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
			}
		}
	}
	
	OnGameEvent_entity_visible = function (params)
	{
		if("subject" in params)
		{
			local prop = EntIndexToHScript(params.subject);
			if(!prop)
				return;
			
			if(NetProps.HasProp(prop, "m_isCarryable") && NetProps.GetPropInt(prop, "m_isCarryable") && NetProps.GetPropInt(prop, "m_CollisionGroup") != COLLISION_GROUP_DEBRIS_TRIGGER)
			{
				local name = WeaponLib.GetWeaponNameFromModel(prop, 5);
				if(!name)
					return;
				
				if(name in WeaponCollisionModifier.Settings)
				{
					if(WeaponCollisionModifier.Settings.RemoveTargets.find(name) != null)
						NetProps.SetPropInt(Entity, "m_CollisionGroup", COLLISION_GROUP_DEBRIS_TRIGGER);
					if(WeaponCollisionModifier.Settings.AllowPassPlayer.find(name) != null)
						NetProps.SetPropInt(Entity, "m_Collision.m_nSolidType", 1);
				}
			}
		}
	}
	*/
}

__CollectEventCallbacks(::WeaponCollisionModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage::Entity::WeaponCollisionModifier (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType & DMG_MELEE)
	{
		if(NetProps.GetPropInt(Victim, "m_nModelIndex") in WeaponCollisionModifier.ModelIndex)
			damagetable.DamageDone = 0.0;
	}
}

if("WeaponCollisionModifier" in EventLib.OnEntitySpawned.Scanner)
	delete EventLib.OnEntitySpawned.Scanner.WeaponCollisionModifier;