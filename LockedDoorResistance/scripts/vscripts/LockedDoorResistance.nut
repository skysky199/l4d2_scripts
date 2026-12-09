/*
	Locked Door Resistance by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::LockedDoorResistance <-
{
	Settings =
	{
		IncludeCheckpoint = true
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("LockedDoorResistance/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"IncludeCheckpoint = true"
			]
			
			HelperLib.SaveTable("LockedDoorResistance/Settings", {}, Array);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in LockedDoorResistance.Settings)
				{
					LockedDoorResistance.Settings[name] = value;
				}
			}
		}
		
		delete LoadSettings;
	}
}

::LockedDoorResistanceEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		LockedDoorResistance.LoadSettings();
		
		LockedDoorResistanceEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::LockedDoorResistanceEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

EventLib.OnTakeDamage.Entity.LockedDoorResistance <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Damage)
		return;
	if(AttackerPlayer)
	{
		if(AttackerPlayer.IsSurvivor())
			return;
	}
	else if (AttackerEntity && (DamageType & (DMG_CLUB|DMG_PARALYZE)))
	{
		switch(AttackerEntity.GetClassname())
		{
			case "infected": case "witch":
			{
				AttackerPlayer = AttackerEntity;
				break;
			}
			default:
			{
				return;
			}
		}
	}
	else
		return;
	
	if(!NetProps.HasProp(Victim, "m_bLocked"))
		return;
	
	if(!LockedDoorResistance.Settings.IncludeCheckpoint)
	{
		if(Victim.GetClassname() == "prop_door_rotating_checkpoint")
			return;
	}
	
	if(NetProps.GetPropInt(Victim, "m_bLocked"))
	{
		local MasterDoor = NetProps.GetPropEntity(Victim, "m_hMaster")
		if(MasterDoor)
			Victim = MasterDoor;
		
		NetProps.SetPropInt(Victim, "m_bLocked", 0);
		if(NetProps.GetPropInt(Victim, "m_eDoorState") == DOOR_STATE_CLOSED)
			DoEntFire("!self", "Close", "", 0.01, null, Victim);
		DoEntFire("!self", "Lock", "", 0.01, null, Victim);
	}
	else
	{
		if(NetProps.GetPropInt(Victim, "m_eDoorState") == DOOR_STATE_CLOSED)
		{
			local MasterDoor = NetProps.GetPropEntity(Victim, "m_hMaster")
			if(MasterDoor)
				Victim = MasterDoor;
				
			DoEntFire("!self", "OpenAwayFrom", "!activator", 0.0, AttackerPlayer, Victim);
		}
	}
}