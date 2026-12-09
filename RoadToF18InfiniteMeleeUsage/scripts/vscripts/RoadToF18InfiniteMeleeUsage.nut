/*
	Road To F18 Infinite Melee Usage by skysky199 (STEAM_1:0:56199937)
*/

::RoadToF18InfiniteMeleeUsageEvents <-
{
	OnGameEvent_item_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Inv = {};
		GetInvTable(Player, Inv);
		foreach(s, w in Inv)
		{
			if(w.GetClassname() == "weapon_melee")
			{
				local model = w.GetModelName();
				switch(model)
				{
					case "models/v_models/v_banger.mdl":
					{
						DoEntFire("!self", "RunScriptCode", "fireFrame <- FIRE_ANIM_FRAMES;this.OnStartFiring <- function(){infiniteAmmo <- true;}", 0.123, null, w);
						break;
					}
					case "models/v_models/v_flaregun.mdl":
					{
						DoEntFire("!self", "RunScriptCode", "fireFrame <- FIRE_ANIM_FRAMES;this.OnStartFiring <- function(){infiniteAmmo <- true;}", 0.123, null, w);
						break;
					}
					case "models/v_models/v_pickaxe.mdl":
					{
						DoEntFire("!self", "RunScriptCode", "fireFrame <- FIRE_ANIM_FRAMES;this.OnStartFiring <- function(){infiniteAmmo <- true;}", 0.123, null, w);
						break;
					}
				}
				
				break;
			}
		}
	}
}

__CollectEventCallbacks(::RoadToF18InfiniteMeleeUsageEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);