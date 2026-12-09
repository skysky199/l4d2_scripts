/*
	Allow Tank Break Safe Door by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::AllowTankBreakSafeDoor <-
{
	Settings = 
	{
		OnlyOpen = false
		UnbreakableDoors = false
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("AllowTankBreakSafeDoor/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("AllowTankBreakSafeDoor/Settings", AllowTankBreakSafeDoor.Settings);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in AllowTankBreakSafeDoor.Settings)
				{
					AllowTankBreakSafeDoor.Settings[setting] = val;
				}
			}
		}
		
		delete LoadSettings;
	}
}

::AllowTankBreakSafeDoorEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AllowTankBreakSafeDoor.LoadSettings();
		
		AllowTankBreakSafeDoorEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_weapon_fire = function (params)
	{
		if(params.weaponid != 38) //WeaponID_TankClaw
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		
		if(Player.GetZombieType() != 8)//Double check
			return;
		
		local player_pos = Player.GetOrigin();
		local player_vec = Player.GetForwardVector();
		local ent = null;
		local doors = [];
		
		if(AllowTankBreakSafeDoor.Settings.UnbreakableDoors)
		{
			while(ent = Entities.FindByClassnameWithin(ent, "prop_door_rotating*", player_pos, 100.0))
			{
				if(ent.GetClassname().len() == 18)
				{
					switch(ent.GetModelName())
					{
						case "models/props_vehicles/ceda_door_rotating.mdl": case "models/props_doors/doorfreezer01.mdl":
						{
							break;
						}
						default:
						{
							continue;
						}
					}
				}
				
				local door_pos = ent.GetOrigin();
				local door_vec = door_pos - player_pos;
				if((door_vec.x*player_vec.x + door_vec.y*player_vec.y) < 0.0)
					continue;
				
				doors.append(ent);
			}
		}
		else
		{
			while(ent = Entities.FindByClassnameWithin(ent, "prop_door_rotating_checkpoint", player_pos, 100.0))
			{
				local door_pos = ent.GetOrigin();
				local door_vec = door_pos - player_pos;
				if((door_vec.x*player_vec.x + door_vec.y*player_vec.y) < 0.0)
					continue;
				
				doors.append(ent);
			}
		}
		
		foreach(idx, door in doors)
		{
			local masterdoor = NetProps.GetPropEntity(door, "m_hMaster");
			if(masterdoor)
				door = masterdoor;
			if(NetProps.GetPropInt(door, "m_bLocked"))
				return;
			
			if(AllowTankBreakSafeDoor.Settings.OnlyOpen)
			{
				DoEntFire("!self", "SetSpeed", "200.0", 0.0, null, door);
				DoEntFire("!self", "OpenAwayFrom", "!activator", 0.0, Player, door);
			}
			else
			{
				local keyvalues = 
				{
					origin = door.GetOrigin()
					angles = door.GetAngles().ToKVString()
					model = door.GetModelName()
					spawnflags = "4"
				}
				local fakedoor = SpawnEntityFromTable("prop_physics", keyvalues);
				if(fakedoor)
					fakedoor.ApplyAbsVelocityImpulse(Player.EyeAngles().Forward()*900.0);
				
				door.SetOrigin(Vector(0,0,0));
				NetProps.SetPropInt(door, "m_CollisionGroup", COLLISION_GROUP_DEBRIS);
				HelperLib.SetRenderMode(door, RENDER_NONE);
				DoEntFire("!self", "StopGlowing", "", 0.0, null, door);
				DoEntFire("!self", "SetSpeed", "200.0", 0.0, null, door);
				DoEntFire("!self", "Close", "", 0.0, null, door);
			}
		}
	}
}

__CollectEventCallbacks(::AllowTankBreakSafeDoorEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);