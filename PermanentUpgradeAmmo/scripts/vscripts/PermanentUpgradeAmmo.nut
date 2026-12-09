/*
	Permanent Upgrade Ammo by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::PermanentUpgradeAmmo <-
{	
	CheckReloadEnd = function(tbl)
	{
		if(!tbl.weapon.IsValid())
			return false;
		
		local Player = GetPlayerFromUserID(tbl.userid);
		
		if(!Player)
			return false;
		if(Player.GetActiveWeapon() != tbl.weapon)
			return false;
		
		local clip = tbl.weapon.Clip1();
		
		if(clip && tbl.pre_clip != clip)
		{
			tbl.pre_clip = clip;
			
			HelperLib.SetUpgrade(tbl.weapon, ((HelperLib.GetUpgrade(tbl.weapon) & ~3) | tbl.upgrade));
			HelperLib.SetUpgradeAmmoLoaded(tbl.weapon, clip);
		}
		
		if(NetProps.GetPropInt(tbl.weapon, "m_bInReload"))
			return true;
		else
			return false;
	}
}

::PermanentUpgradeAmmoEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		local UpdateUpgrade = function()
		{
			local ent = null;
			while(ent = Entities.FindByClassname(ent, "weapon_*"))
			{
				local upgrade = HelperLib.GetUpgrade(ent) & 3;
				if(upgrade)
				{
					if(!ent.ValidateScriptScope())
						continue;
						
					local scope = ent.GetScriptScope();
					scope.PUA_upgrade <- upgrade;
				}
			}
		}
		
		TimerLib.AddTimerByName("PUA_UpdateUpgrade", 0.6, UpdateUpgrade);
		
		PermanentUpgradeAmmoEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_transitioned = function (params)
	{
		local UpdateUpgrade = function()
		{
			local ent = null;
			while(ent = Entities.FindByClassname(ent, "weapon_*"))
			{
				local upgrade = HelperLib.GetUpgrade(ent) & 3;
				if(upgrade)
				{
					if(!ent.ValidateScriptScope())
						continue;
						
					local scope = ent.GetScriptScope();
					scope.PUA_upgrade <- upgrade;
				}
			}
		}
		
		TimerLib.AddTimerByName("PUA_UpdateUpgrade", 0.6, UpdateUpgrade);
	}
	
	OnGameEvent_map_transition = function (params)
    {
		local ent = null;
		while(ent = Entities.FindByClassname(ent, "weapon_*"))
		{
			if(!ent.ValidateScriptScope())
				continue;
				
			local scope = ent.GetScriptScope();
			if(!("PUA_upgrade" in scope))
				continue;
			
			HelperLib.SetUpgrade(ent, ((HelperLib.GetUpgrade(ent) & ~3) | scope.PUA_upgrade));
		}
	}
	
	OnGameEvent_weapon_reload = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		
		if(!Player)
			return;
		
		local inv = {}
		GetInvTable(Player, inv);
		
		if(!("slot0" in inv))
			return;
		
		if(Player.GetActiveWeapon() != inv.slot0)
			return;
		
		if(!inv.slot0.ValidateScriptScope())
			return;
			
		local scope = inv.slot0.GetScriptScope();
		
		if(!("PUA_upgrade" in scope))
			return;
		
		local defaultclip = inv.slot0.GetDefaultClip1();
		HelperLib.SetUpgrade(inv.slot0, (HelperLib.GetUpgrade(inv.slot0) | scope.PUA_upgrade));
		if(defaultclip)
			HelperLib.SetUpgradeAmmoLoaded(inv.slot0, 100 + HelperLib.GetReserveAmmo(inv.slot0, Player) / defaultclip);
		
		TimerLib.CreateTimerByName("PUA_CheckReloadEnd" + params.userid.tostring(), 0.01, PermanentUpgradeAmmo.CheckReloadEnd, {userid = params.userid, weapon = inv.slot0, upgrade = scope.PUA_upgrade, pre_clip = 0}, TIMER_REPEAT);
	}
	
	OnGameEvent_receive_upgrade = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		
		if(!Player)
			return;
		
		local inv = {}
		GetInvTable(Player, inv);
		
		if(!("slot0" in inv))
			return;
		
		if(!("upgrade" in params))
			return;
		
		local upgrade_type = params.upgrade.tolower();
		
		if(!inv.slot0.ValidateScriptScope())
			return;
			
		local scope = inv.slot0.GetScriptScope();
		
		if(upgrade_type == "incendiary_ammo")
			scope.PUA_upgrade <- 1;
		else if(upgrade_type == "explosive_ammo")
			scope.PUA_upgrade <- 2;
		
		if(NetProps.GetPropInt(inv.slot0, "m_bInReload"))
			TimerLib.CreateTimerByName("PUA_CheckReloadEnd" + params.userid.tostring(), 0.01, PermanentUpgradeAmmo.CheckReloadEnd, {userid = params.userid, weapon = inv.slot0, upgrade = scope.PUA_upgrade, pre_clip = inv.slot0.Clip1()}, TIMER_REPEAT);
	}
	
	OnGameEvent_ammo_pickup = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		
		if(!Player)
			return;
		
		local inv = {}
		GetInvTable(Player, inv);
		
		if(!("slot0" in inv))
			return;
		
		if(Player.GetActiveWeapon() != inv.slot0)
			return;
		
		if(!inv.slot0.ValidateScriptScope())
			return;
			
		local scope = inv.slot0.GetScriptScope();
		
		if(!("PUA_upgrade" in scope))
			return;
		
		if(NetProps.GetPropInt(inv.slot0, "m_bInReload"))
		{
			local reserve = HelperLib.GetReserveAmmo(inv.slot0, Player);
			local defaultclip = inv.slot0.GetDefaultClip1();
			local new = reserve - HelperLib.GetUpgradeAmmoLoaded(inv.slot0) + defaultclip;
			if(new >= 0)
			{
				HelperLib.SetReserveAmmo(inv.slot0, new, Player);
				if(defaultclip)
					HelperLib.SetUpgradeAmmoLoaded(inv.slot0, 100 + new / defaultclip);
			}
		}
	}
}

__CollectEventCallbacks(::PermanentUpgradeAmmoEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);