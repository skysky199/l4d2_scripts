/*
	Allow Witch Break Safe Door by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::AllowWitchBreakSafeDoor <-
{
	Settings = 
	{
		OnlyOpen = false
		UnbreakableDoors = false
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("AllowWitchBreakSafeDoor/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("AllowWitchBreakSafeDoor/Settings", AllowWitchBreakSafeDoor.Settings);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in AllowWitchBreakSafeDoor.Settings)
				{
					AllowWitchBreakSafeDoor.Settings[setting] = val;
				}
			}
		}
		
		if(AllowWitchBreakSafeDoor.Settings.UnbreakableDoors)
		{
			EventLib.OnTakeDamage.Entity.AllowWitchBreakSafeDoor <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
			{
				if(AttackerEntity && DamageType & DMG_SLASH)
				{
					if(!NetProps.HasProp(AttackerEntity, "m_rage")) //Witch
						return;
					
					if(!NetProps.HasProp(Victim, "m_eDoorState")) //CBasePropDoor 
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
					
					if(AllowWitchBreakSafeDoor.Settings.OnlyOpen)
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


::AllowWitchBreakSafeDoorEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowWitchBreakSafeDoor.LoadSettings();
		
		SessionOptions.AllowWitchesInCheckpoints <- true;
		
		AllowWitchBreakSafeDoorEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::AllowWitchBreakSafeDoorEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage::Entity::AllowWitchBreakSafeDoor (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(AttackerEntity && DamageType & DMG_SLASH)
	{
		if(!NetProps.HasProp(AttackerEntity, "m_rage")) //Witch
			return;
		
		if(!NetProps.HasProp(Victim, "m_hasUnlockSequence")) //CPropDoorRotatingCheckpoint 
			return;
		
		local masterdoor = NetProps.GetPropEntity(Victim, "m_hMaster");
		if(masterdoor)
			Victim = masterdoor;
		if(NetProps.GetPropInt(Victim, "m_bLocked"))
			return;
		
		if(AllowWitchBreakSafeDoor.Settings.OnlyOpen)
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