/*
	Allow Infected Break Safe Door by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::AllowInfectedBreakSafeDoor <-
{
	Settings = 
	{
		OnlyOpen = false
		UnbreakableDoors = false
		Chance = 1
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("AllowInfectedBreakSafeDoor/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("AllowInfectedBreakSafeDoor/Settings", AllowInfectedBreakSafeDoor.Settings);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in AllowInfectedBreakSafeDoor.Settings)
				{
					AllowInfectedBreakSafeDoor.Settings[setting] = val;
				}
			}
		}
		
		AllowInfectedBreakSafeDoor.Settings.Chance = AllowInfectedBreakSafeDoor.Settings.Chance.tointeger();
		if(AllowInfectedBreakSafeDoor.Settings.Chance > 100)
			AllowInfectedBreakSafeDoor.Settings.Chance = 100;
		else if(AllowInfectedBreakSafeDoor.Settings.Chance < 0)
			AllowInfectedBreakSafeDoor.Settings.Chance = 0;
			
		if(AllowInfectedBreakSafeDoor.Settings.UnbreakableDoors)
		{
			EventLib.OnTakeDamage.Entity.AllowInfectedBreakSafeDoor <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				if(AttackerEntity && DamageType & DMG_CLUB)
				{
					if(AttackerEntity.GetClassname() != "infected")
						return;
					
					if(!NetProps.HasProp(Victim, "m_eDoorState")) //CBasePropDoor 
						return;
					
					if(AllowInfectedBreakSafeDoor.Settings.Chance < RandomInt(1, 100))
						return;
					
					switch(Victim.GetClassname().len())
					{
						case 18: //prop_door_rotating
						{
							switch(Victim.GetModelName())
							{
								case "models/props_vehicles/ceda_door_rotating.mdl": case "models/props_doors/doorfreezer01.mdl":
								{
									break;
								}
								default:
								{
									return;
								}
							}
						}
						case 29://prop_door_rotating_checkpoint
						{
							break;
						}
						default://prop_wall_breakable
						{
							return;
						}
					}
					
					local masterdoor = NetProps.GetPropEntity(Victim, "m_hMaster");
					if(masterdoor)
						Victim = masterdoor;
					if(NetProps.GetPropInt(Victim, "m_bLocked"))
						return;
					
					if(AllowInfectedBreakSafeDoor.Settings.OnlyOpen)
					{
						DoEntFire("!self", "SetSpeed", "200.0", 0.0, null, Victim);
						DoEntFire("!self", "OpenAwayFrom", "!activator", 0.0, AttackerEntity, Victim);
					}
					else
					{
						local keyvalues = 
						{
							origin = Victim.GetOrigin()
							angles = Victim.GetAngles().ToKVString()
							model = Victim.GetModelName()
							spawnflags = "4"
						}
						local fakedoor = SpawnEntityFromTable("prop_physics", keyvalues);
						if(fakedoor)
						{
							local angles = AttackerEntity.GetAngles();
							angles.x = 0.0;
							fakedoor.ApplyAbsVelocityImpulse(angles.Forward()*1800.0);
						}
						
						Victim.SetOrigin(Vector(0,0,0));
						NetProps.SetPropInt(Victim, "m_CollisionGroup", COLLISION_GROUP_DEBRIS);
						HelperLib.SetRenderMode(Victim, RENDER_NONE);
						DoEntFire("!self", "StopGlowing", "", 0.0, null, Victim);
						DoEntFire("!self", "SetSpeed", "200.0", 0.0, null, Victim);
						DoEntFire("!self", "Close", "", 0.0, null, Victim);
					}
				}
			}
		}
		
		delete LoadSettings;
	}
}

::AllowInfectedBreakSafeDoorEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowInfectedBreakSafeDoor.LoadSettings();
		
		AllowInfectedBreakSafeDoorEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::AllowInfectedBreakSafeDoorEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage::Entity::AllowInfectedBreakSafeDoor (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(AttackerEntity && DamageType & DMG_CLUB)
	{
		if(AttackerEntity.GetClassname() != "infected")
			return;
		
		if(!NetProps.HasProp(Victim, "m_hasUnlockSequence")) //CPropDoorRotatingCheckpoint 
			return;
		
		if(AllowInfectedBreakSafeDoor.Settings.Chance < RandomInt(1, 100))
			return;
		
		local masterdoor = NetProps.GetPropEntity(Victim, "m_hMaster");
		if(masterdoor)
			Victim = masterdoor;
		if(NetProps.GetPropInt(Victim, "m_bLocked"))
			return;
		
		if(AllowInfectedBreakSafeDoor.Settings.OnlyOpen)
		{
			DoEntFire("!self", "SetSpeed", "200.0", 0.0, null, Victim);
			DoEntFire("!self", "OpenAwayFrom", "!activator", 0.0, AttackerEntity, Victim);
		}
		else
		{
			local keyvalues = 
			{
				origin = Victim.GetOrigin()
				angles = Victim.GetAngles().ToKVString()
				model = Victim.GetModelName()
				spawnflags = "4"
			}
			local fakedoor = SpawnEntityFromTable("prop_physics", keyvalues);
			if(fakedoor)
			{
				local angles = AttackerEntity.GetAngles();
				angles.x = 0.0;
				fakedoor.ApplyAbsVelocityImpulse(angles.Forward()*1800.0);
			}
			
			Victim.SetOrigin(Vector(0,0,0));
			NetProps.SetPropInt(Victim, "m_CollisionGroup", COLLISION_GROUP_DEBRIS);
			HelperLib.SetRenderMode(Victim, RENDER_NONE);
			DoEntFire("!self", "StopGlowing", "", 0.0, null, Victim);
			DoEntFire("!self", "SetSpeed", "200.0", 0.0, null, Victim);
			DoEntFire("!self", "Close", "", 0.0, null, Victim);
		}
	}
}