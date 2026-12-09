/*
	M60 Upgrade Patch by skysky199 (STEAM_1:0:56199937)
*/

/*
::M60UpgradePatch <-
{
	
}
*/

::M60UpgradePatchEvents <-
{
	OnGameEvent_receive_upgrade = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = null;
		local Inv = {}
		GetInvTable(Player, Inv);
		if("slot0" in Inv)
			Weapon = Inv.slot0;
		else
			return;
		
		if(NetProps.GetPropInt(Weapon, "m_upgradeBitVec") & 3)
		{
			if(Weapon.GetClassname() != "weapon_rifle_m60")
				return;
			
			local ammotype = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
			local clip = Weapon.Clip1();
			local maxclip = Weapon.GetMaxClip1();
			local ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", ammotype) + clip;
			
			NetProps.SetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded", maxclip);
			Weapon.SetClip1(maxclip);
			NetProps.SetPropIntArray(Player, "m_iAmmo", ammo, ammotype);
		}
	}
}

__CollectEventCallbacks(::M60UpgradePatchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);