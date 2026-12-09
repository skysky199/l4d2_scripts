/*
	M60 Drop Patch by skysky199 (STEAM_1:0:56199937)
*/

/*
::M60DropPatch <-
{
	
}
*/

::M60DropPatchEvents <-
{
	OnGameEvent_weapon_fire = function (params)
	{
		if(params.weaponid != 37)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		if(Weapon.Clip1() == 1)
		{
			Weapon.SetClip1(2);
			DoEntFire("!self", "RunScriptCode", "self.SetClip1(0)", 0.0, null, Weapon);
		}
	}
	
	OnGameEvent_weapon_drop = function (params)
	{
		if("propid" in params && "item" in params)//There is a chance that only one of them exists. ╚(•⌂•)╝
		{
			if(params.item == "rifle_m60")
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				
				local Weapon = EntIndexToHScript(params.propid);
				if(!Weapon)
					return;
				if(!Weapon.ValidateScriptScope())
					return;
				
				local scope = Weapon.GetScriptScope();
				local ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType"));
				
				if(Weapon.Clip1() > 0)
				{
					scope.M60DP_ReserveAmmo <- ammo;
				}
				else
				{
					Weapon.SetClip1(-1);
					scope.M60DP_ZeroClip <- true;
					scope.M60DP_ReserveAmmo <- ammo;
				}
			}
		}
	}
	
	OnGameEvent_player_use = function (params)
	{
		if("targetid" in params)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local Weapon = EntIndexToHScript(params.targetid);
			if(!Weapon)
				return;
			
			local scope = Weapon.GetScriptScope();
			if(!scope)
				return;
			
			if("M60DP_ZeroClip" in scope)
			{
				Weapon.SetClip1(0);
				delete scope.M60DP_ZeroClip;
			}
			if("M60DP_ReserveAmmo" in scope)
			{
				NetProps.SetPropIntArray(Player, "m_iAmmo", scope.M60DP_ReserveAmmo, NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType"));
				delete scope.M60DP_ReserveAmmo;
			}
		}
	}
}

__CollectEventCallbacks(::M60DropPatchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);