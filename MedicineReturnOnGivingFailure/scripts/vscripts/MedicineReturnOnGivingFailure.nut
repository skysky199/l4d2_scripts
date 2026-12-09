/*
	Medicine Return on Giving Failure by skysky199 (STEAM_1:0:56199937)
*/

::MedicineReturnOnGivingFailureEvents <-
{
	OnGameEvent_weapon_drop = function (params)
	{
		if(params.rawin("item") && params.rawin("propid"))
		{
			local item = params.item;
			if(item != "pain_pills" && item != "adrenaline")
				return;
			
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			if(!Player.ValidateScriptScope())
				return;
			local Weapon = EntIndexToHScript(params.propid);
			if(!Weapon)
				return;
			
			DoEntFire("!activator", "RunScriptCode", @"
			if(!caller)
				return;
				
			local Scene = self.GetCurrentScene();
			if(!Scene)
				return;
			if(NetProps.GetPropString(Scene, ""m_iszSceneFile"").find(""alertgiveitem"") == null)
				return;
			
			DoEntFire(""!activator"", ""RunScriptCode"", @""
				if(!caller)
					return;
				if(caller.GetOwnerEntity())
					return;
				
				DoEntFire(""""!self"""", """"Use"""", """""""", 0.0, self, caller);
			"", 3.0, self, caller);
			", 0.01, Player, Weapon);
		}
	}
}

__CollectEventCallbacks(::MedicineReturnOnGivingFailureEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);