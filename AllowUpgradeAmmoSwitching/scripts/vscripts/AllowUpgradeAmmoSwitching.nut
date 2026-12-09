/*
	Allow Upgrade Ammo Switching by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::AllowUpgradeAmmoSwitching <-
{
	WaitDoubleClick = {}
}

::AllowUpgradeAmmoSwitchingEvents <-
{
	/*
	OnGameEvent_round_start_post_nav = function (params)
	{
		
		AllowUpgradeAmmoSwitchingEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	*/
	OnGameEvent_map_transition = function (params)
	{
		foreach(player in HelperLib.GetAliveSurvivors())
		{
			local inv = {}
			GetInvTable(player, inv);
			
			foreach(slot, weapon in inv)
			{
				if(NetProps.HasProp(weapon, "m_upgradeBitVec"))
				{
					if(weapon.ValidateScriptScope())
					{
						local scope = weapon.GetScriptScope();
						if("AUAS_SavedUpgrade" in scope)
						{
							local upgrade = scope.AUAS_SavedUpgrade.upgrade;
							local upgrade_ammo = scope.AUAS_SavedUpgrade.upgrade_ammo;
							local exceed_ammo = scope.AUAS_SavedUpgrade.exceed_ammo;
							delete scope.AUAS_SavedUpgrade;
							
							local ammo = HelperLib.GetReserveAmmo(weapon, player);
							local clip1 = weapon.Clip1();
							ammo += clip1 + upgrade_ammo - exceed_ammo;
							if(ammo < 0)
								ammo = 0;
							
							weapon.SetClip1(0);
							HelperLib.SetReserveAmmo(weapon, ammo, player);
							HelperLib.SetUpgradeAmmoLoaded(weapon, upgrade_ammo);
							HelperLib.SetUpgrade(weapon, HelperLib.GetUpgrade(weapon) | upgrade);
						}
					}
				}
			}
		}
	}
}

__CollectEventCallbacks(::AllowUpgradeAmmoSwitchingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnPlayerRunCmd::Scanner::AllowUpgradeAmmoSwitching (Player, PlayerID, Button)
{
	if(Button & IN_RELOAD)
	{
		if(PlayerID in AllowUpgradeAmmoSwitching.WaitDoubleClick)
		{
			delete AllowUpgradeAmmoSwitching.WaitDoubleClick[PlayerID];
			
			local Weapon = Player.GetActiveWeapon();
			if(!Weapon)
				return;
			if(!Weapon.ValidateScriptScope())
				return;
			
			local Scope = Weapon.GetScriptScope();
			
			local current_upgrade = HelperLib.GetUpgrade(Weapon);
			if (current_upgrade & 3)
			{
				local upgrade_ammo = HelperLib.GetUpgradeAmmoLoaded(Weapon);
				if(upgrade_ammo <= 0)
					return;
				
				local exceed_ammo = 0;
				
				local ammo = HelperLib.GetReserveAmmo(Weapon, Player);
				local clip1 = Weapon.Clip1();
				ammo += clip1 - upgrade_ammo;
				if(ammo < 0)
				{
					exceed_ammo = -ammo;
					ammo = 0;
				}
				
				Weapon.SetClip1(0);
				HelperLib.SetReserveAmmo(Weapon, ammo, Player);
				HelperLib.SetUpgradeAmmoLoaded(Weapon, 0);
				HelperLib.SetUpgrade(Weapon, current_upgrade & (~3));
				
				Scope.AUAS_SavedUpgrade <- {upgrade = current_upgrade & 3, upgrade_ammo = upgrade_ammo, exceed_ammo = exceed_ammo};
			}
			else if("AUAS_SavedUpgrade" in Scope)
			{
				local upgrade = Scope.AUAS_SavedUpgrade.upgrade;
				local upgrade_ammo = Scope.AUAS_SavedUpgrade.upgrade_ammo;
				local exceed_ammo = Scope.AUAS_SavedUpgrade.exceed_ammo;
				delete Scope.AUAS_SavedUpgrade;
				
				local ammo = HelperLib.GetReserveAmmo(Weapon, Player);
				local clip1 = Weapon.Clip1();
				ammo += clip1 + upgrade_ammo - exceed_ammo;
				if(ammo < 0)
					ammo = 0;
				
				Weapon.SetClip1(0);
				HelperLib.SetReserveAmmo(Weapon, ammo, Player);
				HelperLib.SetUpgradeAmmoLoaded(Weapon, upgrade_ammo);
				HelperLib.SetUpgrade(Weapon, current_upgrade | upgrade);
			}
		}
		else
		{
			AllowUpgradeAmmoSwitching.WaitDoubleClick[PlayerID] <- true;
			TimerLib.AddTimer(0.2, function()
			{
				if(PlayerID in AllowUpgradeAmmoSwitching.WaitDoubleClick)
					delete AllowUpgradeAmmoSwitching.WaitDoubleClick[PlayerID];
				return false;
			});
		}
	}
}