/*
	Checkpoint Medkit Reservation by skysky199 (STEAM_1:0:56199937)
*/

if(Director.IsSinglePlayerGame())
	return;
if(Director.GetGameModeBase() != "coop" && Director.GetGameModeBase() != "realism")
	return;

IncludeScript("HelperLib/HelperLib");

::CheckpointMedkitReservation <-
{
	AllowPickUp = function(Player)
	{
		if(IsPlayerABot(Player))
			return true;
		
		if(Player.GetHealth() < CheckpointMedkitReservation.Threshold)
			return true;
		
		foreach(survivor in HelperLib.GetAliveSurvivorHumans())
		{
			if(survivor == Player)
				continue;
			if(!HelperLib.IsSurvivorInStartArea(survivor))
				continue;
			
			if(survivor.IsIncapacitated() || survivor.GetHealth() < CheckpointMedkitReservation.Threshold)
			{
				local kit = false;
				local Inv = {};
				GetInvTable(survivor, Inv);
				foreach(s, w in Inv)
				{
					if(w.GetClassname() == "weapon_first_aid_kit")
					{
						kit = true;
						break;
					}
				}
				
				return kit;
			}
		}
		
		return true;
	}
	
	Threshold = 80
}

::CheckpointMedkitReservationEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", @"
		::CheckpointMedkitReservation.Threshold <- (100.0 * Convars.GetFloat(""first_aid_heal_percent"")).tointeger();
		", 1.0, null, Entities.First());
		
		CheckpointMedkitReservationEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_spawner_give_item = function (params)
	{
		local Spawner = EntIndexToHScript(params.spawner);
		if(!Spawner)
			return;
		
		local weaponid = NetProps.GetPropInt(Spawner, "m_weaponID");
		if(weaponid != 12)
			return;
		if(!HelperLib.IsEntityInCheckpointArea(Spawner))
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!CheckpointMedkitReservation.AllowPickUp(Player))
		{
			local count = NetProps.GetPropInt(Spawner, "m_itemCount");
			if(count > 0)
				NetProps.SetPropInt(Spawner, "m_itemCount", count + 1);
			
			local Inv = {};
			GetInvTable(Player, Inv);
			foreach(s, w in Inv)
			{
				if(w.GetClassname() == "weapon_first_aid_kit")
				{
					w.Kill();
					break;
				}
			}
		}
	}
}

__CollectEventCallbacks(::CheckpointMedkitReservationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);