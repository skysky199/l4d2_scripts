/*
	Auto Pickup Nearby Ammo by skysky199 (STEAM_1:0:56199937)
*/

::AutoPickupNearbyAmmo <-
{
	Survivors = []
	
	UpdateSurvivors = function()
	{
		AutoPickupNearbyAmmo.Survivors.clear();
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsSurvivor())
				AutoPickupNearbyAmmo.Survivors.append(player.GetPlayerUserId());
		}
	}
	
	IsVisible = function(player, ammo)
	{
		local trace = 
		{
			start = player.EyePosition()
			end = ammo.GetCenter()
			ignore = player
			mask = 1174421507//TRACE_MASK_SHOT
		}
		
		if (!TraceLine(trace))
			return false;
		
		if ((trace.hit && trace.enthit == ammo) || trace.fraction >= 0.99)
			return true;
		
		return false;
	}
	
	CheckDistance = function(world)
	{
		foreach(idx, userid in AutoPickupNearbyAmmo.Survivors)
		{
			local player = GetPlayerFromUserID(userid);
			if(!player)
				continue;
			if(!player.IsSurvivor() || player.IsDead() || player.IsDying())
				continue;
			
			local pos = player.GetOrigin();
			
			local ammopile = Entities.FindByClassnameWithin(null, "weapon_ammo_spawn", pos, 150.0);
			if(ammopile)
			{
				if(AutoPickupNearbyAmmo.IsVisible(player, ammopile))
				{
					DoEntFire("!self", "Use", "", 0.0, player, ammopile);
					DoEntFire("!self", "RunScriptCode", format("FireGameEvent(\"player_use\", {userid = %d, targetid = %d})", userid, ammopile.GetEntityIndex()), 0.0, null, ammopile);
				}
			}
		}
		
		DoEntFire("!self", "RunScriptCode", "::AutoPickupNearbyAmmo.CheckDistance(self)", 1.0, null, world);
	}
}

::AutoPickupNearbyAmmoEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "::AutoPickupNearbyAmmo.UpdateSurvivors()", 1.0, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "::AutoPickupNearbyAmmo.CheckDistance(self)", 1.0, null, Entities.First());
		
		AutoPickupNearbyAmmoEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team == 2)
		{
			DoEntFire("!self", "RunScriptCode", "::AutoPickupNearbyAmmo.UpdateSurvivors()", 0.01, null, Entities.First());
		}
	}
}

__CollectEventCallbacks(::AutoPickupNearbyAmmoEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);