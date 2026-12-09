/*
	Force Tank to Turn Around by skysky199 (STEAM_1:0:56199937)
*/

::ForceTankToTurnAround <-
{
	Survivors = []
	
	UpdateSurvivors = function()
	{
		this.Survivors.clear();
		
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsValid() && player.IsSurvivor())
			{
				this.Survivors.append(player);
			}
		}
	}
	
	ForceSnap = function(tank)
	{
		if(tank.IsDead() || tank.IsDying() || tank.IsIncapacitated() || tank.GetZombieType() != 8)
			return;
		
		local nearest = 
		{
			vec = null
			dist = null
		}
		
		local vec, dist;
		
		foreach(idx, survivor in this.Survivors)
		{
			if(survivor.IsValid() && survivor.IsSurvivor() && !survivor.IsDead() && !survivor.IsDying() && !survivor.IsIncapacitated())
			{
				vec = survivor.GetOrigin() - tank.GetOrigin();
				dist = vec.LengthSqr();
				if(dist <= 22500.0)
				{
					if(nearest.vec == null)
					{
						nearest.vec = vec;
						nearest.dist = dist;
					}
					else if(nearest.dist > dist)
					{
						nearest.vec = vec;
						nearest.dist = dist;
					}
				}
			}
		}
		
		if(nearest.vec)
		{
			local ang = tank.EyeAngles();
			ang.y = atan2(nearest.vec.y, nearest.vec.x) * 57.2957795;

			tank.SnapEyeAngles(ang);
		}
		
		DoEntFire("!self", "RunScriptCode", "this.ForceSnap(self)", 0.01, null, tank);
	}
}

::ForceTankToTurnAround.UpdateSurvivors = ::ForceTankToTurnAround.UpdateSurvivors.bindenv(::ForceTankToTurnAround);

::ForceTankToTurnAroundEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "::ForceTankToTurnAround.UpdateSurvivors()", 0.1, null, Entities.First());
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.team == 2 || params.team == 4)
			DoEntFire("!self", "RunScriptCode", "::ForceTankToTurnAround.UpdateSurvivors()", 0.01, null, Entities.First());
	}
	
	OnGameEvent_tank_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!IsPlayerABot(Player))
			return;
		
		if(Player.ValidateScriptScope())
		{
			local Scope = Player.GetScriptScope();
			Scope.ForceSnap <- ::ForceTankToTurnAround.ForceSnap;
			Scope.Survivors <- ::ForceTankToTurnAround.Survivors;
			DoEntFire("!self", "RunScriptCode", "this.ForceSnap(self)", 0.1, null, Player);
		}
	}
}

__CollectEventCallbacks(::ForceTankToTurnAroundEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);