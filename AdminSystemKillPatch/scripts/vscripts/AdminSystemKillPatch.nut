/*
	Admin System Kill Patch by skysky199 (STEAM_1:0:56199937)
*/
::AdminSystemKillPatch <-
{
	IsMelee = function (name)
	{
		local Melee =
		[
			"baseball_bat"
			"cricket_bat"
			"crowbar"
			"electric_guitar"
			"fireaxe"
			"frying_pan"
			"golfclub"
			"katana"
			"knife"
			"machete"
			"pitchfork"
			"shovel"
			"tonfa"
		]
		for (local i = 0; i < Melee.len(); i++)
		{
			if (name == Melee[i])
				return true;
		}
		return false;
	}
}

::AdminSystemKillPatchEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if ("AdminSystem" in getroottable())
		{
			AdminSystem.KillCmd <- function ( player, args )
			{
				local Entity = GetArgument(1);
				local Target = Utils.GetPlayerFromName(GetArgument(1));

				if (!AdminSystem.IsPrivileged( player ))
					return;
				
				if ( Entity )
					Entity = Entity.tolower();
				
				if ( Entity == "all" )
				{
					foreach(survivor in Players.AliveSurvivors())
					{
						if (survivor.HasNetProp("m_takedamage"))
							survivor.SetNetPropInt("m_takedamage", DAMAGE_YES);
						if (survivor.HasNetProp("movetype"))
							survivor.SetNetProp("movetype", 2);
						
						if ( Convars.GetFloat("god") == 0 )
						{
							local ID = AdminSystem.GetID( survivor );
							if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
								AdminSystem.Vars.IsGodEnabled[ID] <- false;
							if ( ID in ::AdminSystem.Vars.IsNoclipEnabled && ::AdminSystem.Vars.IsNoclipEnabled[ID] )
								AdminSystem.Vars.IsNoclipEnabled[ID] <- false;
							survivor.Kill();
						}
					}
				}
				else if ( Entity == "bots" )
				{
					foreach(survivor in Players.AliveSurvivorBots())
					{
						if (survivor.HasNetProp("m_takedamage"))
							survivor.SetNetPropInt("m_takedamage", DAMAGE_YES);
						if (survivor.HasNetProp("movetype"))
							survivor.SetNetProp("movetype", 2);
							
						if ( Convars.GetFloat("god") == 0 )
						{
							local ID = AdminSystem.GetID( survivor );
							if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
								AdminSystem.Vars.IsGodEnabled[ID] <- false;
							if ( ID in ::AdminSystem.Vars.IsNoclipEnabled && ::AdminSystem.Vars.IsNoclipEnabled[ID] )
								AdminSystem.Vars.IsNoclipEnabled[ID] <- false;
							survivor.Kill();
						}
					}
				}
				else if ( Entity == "boomer" )
				{
					foreach(boomer in Players.OfType(Z_BOOMER))
					{
						local ID = AdminSystem.GetID( boomer );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						boomer.Kill();
					}
				}
				else if ( Entity == "charger" )
				{
					foreach(charger in Players.OfType(Z_CHARGER))
					{
						local ID = AdminSystem.GetID( charger );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						charger.Kill();
					}
				}
				else if ( Entity == "infected" )
				{
					foreach(infected in Objects.OfClassname("infected"))
					{
						local ID = AdminSystem.GetID( infected );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						infected.Kill();
					}
				}
				else if ( Entity == "hunter" )
				{
					foreach(hunter in Players.OfType(Z_HUNTER))
					{
						local ID = AdminSystem.GetID( hunter );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						hunter.Kill();
					}
				}
				else if ( Entity == "jockey" )
				{
					foreach(jockey in Players.OfType(Z_JOCKEY))
					{
						local ID = AdminSystem.GetID( jockey );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						jockey.Kill();
					}
				}
				else if ( Entity == "smoker" )
				{
					foreach(smoker in Players.OfType(Z_SMOKER))
					{
						local ID = AdminSystem.GetID( smoker );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						smoker.Kill();
					}
				}
				else if ( Entity == "spitter" )
				{
					foreach(spitter in Players.OfType(Z_SPITTER))
					{
						local ID = AdminSystem.GetID( spitter );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						spitter.Kill();
					}
				}
				else if ( Entity == "tank" )
				{
					foreach(tank in Players.OfType(Z_TANK))
					{
						local ID = AdminSystem.GetID( tank );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						tank.Kill();
					}
				}
				else if ( Entity == "witch" )
				{
					foreach(witch in Objects.OfClassname("witch"))
					{
						local ID = AdminSystem.GetID( witch );
						if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
							AdminSystem.Vars.IsGodEnabled[ID] <- false;
						witch.Kill();
					}
				}
				else
				{
					if ( Entity )
					{
						if ( !Target )
						{
							if (Entity == "slot0")
							{
								local Table = 
								[
									"weapon_smg",
									"weapon_smg_silenced",
									"weapon_smg_mp5",
									"weapon_shotgun_chrome",
									"weapon_pumpshotgun",
									"weapon_shotgun_spas",
									"weapon_autoshotgun",
									"weapon_rifle",
									"weapon_rifle_ak47",
									"weapon_rifle_desert",
									"weapon_rifle_sg552",
									"weapon_hunting_rifle",
									"weapon_sniper_military",
									"weapon_sniper_scout",
									"weapon_sniper_awp",
									"weapon_grenade_launcher",
									"weapon_rifle_m60"
								]
								
								foreach(i, name in Table)
								{
									foreach(ent in Objects.OfClassname(name))
									{
										if (!ent.GetOwnerEntity())
											ent.Kill();
									}
								}
							}
							else if (Entity == "slot1")
							{
								local Table = 
								[
									"weapon_pistol",
									"weapon_pistol_magnum",
									"weapon_chainsaw",
									"weapon_melee"
								]
								
								foreach(i, name in Table)
								{
									foreach(ent in Objects.OfClassname(name))
									{
										if (!ent.GetOwnerEntity())
											ent.Kill();
									}
								}
							}
							else if (Entity == "slot2")
							{
								local Table = 
								[
									"weapon_pipe_bomb",
									"weapon_molotov",
									"weapon_vomitjar"
								]
								
								foreach(i, name in Table)
								{
									foreach(ent in Objects.OfClassname(name))
									{
										if (!ent.GetOwnerEntity())
											ent.Kill();
									}
								}
							}
							else if (Entity == "slot3")
							{
								local Table = 
								[
									"weapon_first_aid_kit",
									"weapon_defibrillator",
									"weapon_upgradepack_explosive",
									"weapon_upgradepack_incendiary"
								]
								
								foreach(i, name in Table)
								{
									foreach(ent in Objects.OfClassname(name))
									{
										if (!ent.GetOwnerEntity())
											ent.Kill();
									}
								}
							}
							else if (Entity == "slot4")
							{
								local Table = 
								[
									"weapon_pain_pills",
									"weapon_adrenaline"
								]
								
								foreach(i, name in Table)
								{
									foreach(ent in Objects.OfClassname(name))
									{
										if (!ent.GetOwnerEntity())
											ent.Kill();
									}
								}
							}
							else if (Entity == "slot5")
							{
								local Table = 
								[
									"weapon_gascan",
									"weapon_fireworkcrate",
									"weapon_propanetank",
									"weapon_oxygentank",
									"weapon_gnome",
									"weapon_cola_bottles"
								]
								
								foreach(i, name in Table)
								{
									foreach(ent in Objects.OfClassname(name))
									{
										if (!ent.GetOwnerEntity())
											ent.Kill();
									}
								}
							}
							else if (Entity == "allslot")
							{
								local Table = 
								[
									"weapon_smg",
									"weapon_smg_silenced",
									"weapon_smg_mp5",
									"weapon_shotgun_chrome",
									"weapon_pumpshotgun",
									"weapon_shotgun_spas",
									"weapon_autoshotgun",
									"weapon_rifle",
									"weapon_rifle_ak47",
									"weapon_rifle_desert",
									"weapon_rifle_sg552",
									"weapon_hunting_rifle",
									"weapon_sniper_military",
									"weapon_sniper_scout",
									"weapon_sniper_awp",
									"weapon_grenade_launcher",
									"weapon_rifle_m60",
									"weapon_pistol",
									"weapon_pistol_magnum",
									"weapon_chainsaw",
									"weapon_melee",
									"weapon_pipe_bomb",
									"weapon_molotov",
									"weapon_vomitjar",
									"weapon_first_aid_kit",
									"weapon_defibrillator",
									"weapon_upgradepack_explosive",
									"weapon_upgradepack_incendiary",
									"weapon_pain_pills",
									"weapon_adrenaline",
									"weapon_gascan",
									"weapon_fireworkcrate",
									"weapon_propanetank",
									"weapon_oxygentank",
									"weapon_gnome",
									"weapon_cola_bottles"
								]
								
								foreach(i, name in Table)
								{
									foreach(ent in Objects.OfClassname(name))
									{
										if (!ent.GetOwnerEntity())
											ent.Kill();
									}
								}
							}
							else
							{
								if (AdminSystemKillPatch.IsMelee(Entity))
								{
									local NameToModel =
									{
										baseball_bat			= "models/weapons/melee/w_bat.mdl"
										cricket_bat				= "models/weapons/melee/w_cricket_bat.mdl"
										crowbar					= "models/weapons/melee/w_crowbar.mdl"
										electric_guitar			= "models/weapons/melee/w_electric_guitar.mdl"
										fireaxe					= "models/weapons/melee/w_fireaxe.mdl"
										frying_pan				= "models/weapons/melee/w_frying_pan.mdl"
										golfclub				= "models/weapons/melee/w_golfclub.mdl"
										katana					= "models/weapons/melee/w_katana.mdl"
										knife					= "models/w_models/weapons/w_knife_t.mdl"
										machete					= "models/weapons/melee/w_machete.mdl"
										pitchfork				= "models/weapons/melee/w_pitchfork.mdl"
										shovel					= "models/weapons/melee/w_shovel.mdl"
										tonfa					= "models/weapons/melee/w_tonfa.mdl"
									}
									
									local Model = NameToModel[Entity];
									foreach(ent in Objects.OfClassname("weapon_melee"))
									{
										if (!ent.GetOwnerEntity() && (Model == ent.GetModel()))
											ent.Kill();
									}
								}
								else
								{
									if (Entity[0] != 'w')
									{
										foreach(ent in Objects.OfClassname("weapon_" + Entity))
										{
											if (!ent.GetOwnerEntity())
												ent.Kill();
										}
									}
									
									foreach(ent in Objects.OfClassname(Entity))
									{
										ent.Kill();
									}
								}
							}
						}
						else if ( Convars.GetFloat("god") == 0 )
						{
							if (Target.HasNetProp("m_takedamage"))
								Target.SetNetPropInt("m_takedamage", DAMAGE_YES);
							if (Target.HasNetProp("movetype"))
								Target.SetNetProp("movetype", 2);
								
							local ID = AdminSystem.GetID( Target );
							if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
								AdminSystem.Vars.IsGodEnabled[ID] <- false;
							if ( ID in ::AdminSystem.Vars.IsNoclipEnabled && ::AdminSystem.Vars.IsNoclipEnabled[ID] )
								AdminSystem.Vars.IsNoclipEnabled[ID] <- false;
							Target.Kill();
						}
					}
					else
					{
						if ( player.GetTeam() == SURVIVORS )
						{
							if ( Convars.GetFloat("god") == 0 )
							{
								if (player.HasNetProp("m_takedamage"))
									player.SetNetPropInt("m_takedamage", DAMAGE_YES);
								if (player.HasNetProp("movetype"))
									player.SetNetProp("movetype", 2);
									
								local ID = AdminSystem.GetID( player );
								if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
									AdminSystem.Vars.IsGodEnabled[ID] <- false;
								if ( ID in ::AdminSystem.Vars.IsNoclipEnabled && ::AdminSystem.Vars.IsNoclipEnabled[ID] )
									AdminSystem.Vars.IsNoclipEnabled[ID] <- false;
								player.Kill();
							}
						}
						else
						{
							local ID = AdminSystem.GetID( player );
							if ( ID in ::AdminSystem.Vars.IsGodEnabled && ::AdminSystem.Vars.IsGodEnabled[ID] )
								AdminSystem.Vars.IsGodEnabled[ID] <- false;
							player.Kill();
						}
					}
				}
			}
		}
	}
}

__CollectEventCallbacks(::AdminSystemKillPatchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);