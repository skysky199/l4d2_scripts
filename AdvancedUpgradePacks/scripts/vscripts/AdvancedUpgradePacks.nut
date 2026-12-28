/*
	Advanced Upgrade Packs by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnPlayerRunCmd");

::AdvancedUpgradePacks <-
{
	Settings = 
	{
		Enable = 3
		AllowDeploy = 0
		BotChance = 50
		ForceReload = 3
		SwitchWhenFull = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("AdvancedUpgradePacks/Settings", AdvancedUpgradePacks.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"Enable = 3"
				"AllowDeploy = 0"
				"BotChance = 50"
				"ForceReload = 3"
				"SwitchWhenFull = 0"
			]
			
			HelperLib.SaveTable("AdvancedUpgradePacks/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in AdvancedUpgradePacks.Settings)
				{
					AdvancedUpgradePacks.Settings[setting] = val;
				}
			}
		}
		
		AdvancedUpgradePacks.Settings.Enable = AdvancedUpgradePacks.Settings.Enable.tointeger();
		
		AdvancedUpgradePacks.Settings.AllowDeploy = AdvancedUpgradePacks.Settings.AllowDeploy.tointeger();
		
		local enable = AdvancedUpgradePacks.Settings.Enable & 3;
		if(enable == 1)
			AdvancedUpgradePacks.Settings.AllowDeploy = AdvancedUpgradePacks.Settings.AllowDeploy | 2;
		else if(enable == 2)
			AdvancedUpgradePacks.Settings.AllowDeploy = AdvancedUpgradePacks.Settings.AllowDeploy | 1;
			
		AdvancedUpgradePacks.Settings.BotChance = AdvancedUpgradePacks.Settings.BotChance.tointeger();
		if(AdvancedUpgradePacks.Settings.BotChance < 0)
			AdvancedUpgradePacks.Settings.BotChance = 0;
		else if(AdvancedUpgradePacks.Settings.BotChance > 100)
			AdvancedUpgradePacks.Settings.BotChance = 100;
		
		AdvancedUpgradePacks.Settings.ForceReload = AdvancedUpgradePacks.Settings.ForceReload.tointeger();
		
		AdvancedUpgradePacks.Settings.SwitchWhenFull = AdvancedUpgradePacks.Settings.SwitchWhenFull.tointeger();
		
		delete LoadSettings;
	}
	
	WaitDoubleClick = {}
	IsUpgradeEnable = {}
}

::AdvancedUpgradePacksEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		AdvancedUpgradePacks.LoadSettings();
		
		if((AdvancedUpgradePacks.Settings.Enable & 3) == 0)
		{
			delete ::AdvancedUpgradePacks;
			delete ::AdvancedUpgradePacksEvents;
			delete ::EventLib.OnPlayerRunCmd.Scanner.AdvancedUpgradePacks;
			return;
		}
		
		if((AdvancedUpgradePacks.Settings.AllowDeploy & 3) == 0)
		{
			AdvancedUpgradePacksEvents.OnGameEvent_upgrade_pack_begin = function (params)
			{
				local Player = GetPlayerFromUserID(params.userid);
				if(!Player)
					return;
				
				::HelperLib.StopUsing(Player);
			}
		}
		
		AdvancedUpgradePacksEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	OnGameEvent_upgrade_pack_begin = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		switch(Weapon.GetClassname())
		{
			case "weapon_upgradepack_incendiary":
			{
				if(this.Settings.AllowDeploy & 1)
					return;
				break;
			}
			case "weapon_upgradepack_explosive":
			{
				if(this.Settings.AllowDeploy & 2)
					return;
				break;
			}
		}
		
		::HelperLib.StopUsing(Player);
	}.bindenv(::AdvancedUpgradePacks)
	
	OnGameEvent_weapon_reload = function (params)
	{
		local PlayerID = params.userid;
		local Player = GetPlayerFromUserID(PlayerID);
		if(!Player)
			return;
		
		if(IsPlayerABot(Player))
		{
			if(RandomInt(0, 99) >= this.Settings.BotChance)
				return;
		}
		else if(!(PlayerID in this.IsUpgradeEnable))
			return;
			
		local Inv = {};
		GetInvTable(Player, Inv);
		if(!("slot0" in Inv))
			return;
		
		local Weapon = Inv.slot0;
		if(Weapon != Player.GetActiveWeapon())
			return;
		
		local upgrade = 0;
			
		foreach(slot, wep in Inv)
		{
			switch(wep.GetClassname())
			{
				case "weapon_upgradepack_incendiary":
				{
					if(!(this.Settings.Enable & 1))
						return;
					
					upgrade = 1;
					break;
				}
				case "weapon_upgradepack_explosive":
				{
					if(!(this.Settings.Enable & 2))
						return;
					
					upgrade = 2;
					break;
				}
			}
			if(upgrade)
				break;
		}
		
		if(!upgrade)
			return;
		
		local ammotype = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
		local ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", ammotype) + Weapon.Clip1();
		local maxclip1 = Weapon.GetMaxClip1();
		
		NetProps.SetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded", maxclip1 <= ammo ? maxclip1 : ammo);
		if(upgrade == 1)
			NetProps.SetPropInt(Weapon, "m_upgradeBitVec", (NetProps.GetPropInt(Weapon, "m_upgradeBitVec") & (~2)) | 1);
		else
			NetProps.SetPropInt(Weapon, "m_upgradeBitVec", (NetProps.GetPropInt(Weapon, "m_upgradeBitVec") & (~1)) | 2);
	}.bindenv(::AdvancedUpgradePacks)
}

__CollectEventCallbacks(::AdvancedUpgradePacksEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnPlayerRunCmd.Scanner.AdvancedUpgradePacks <- function(Player, PlayerID, Button)
{
	if(Button & IN_RELOAD)
	{
		if(PlayerID in this.WaitDoubleClick)
		{
			delete this.WaitDoubleClick[PlayerID];
			
			local Inv = {};
			GetInvTable(Player, Inv);
			if(!("slot0" in Inv))
				return;
			
			local Weapon = Inv.slot0;
			if(Weapon != Player.GetActiveWeapon())
				return;
			
			local upgrade = 0;
			
			foreach(slot, wep in Inv)
			{
				switch(wep.GetClassname())
				{
					case "weapon_upgradepack_incendiary":
					{
						if(!(this.Settings.Enable & 1))
							return;
						
						upgrade = 1;
						break;
					}
					case "weapon_upgradepack_explosive":
					{
						if(!(this.Settings.Enable & 2))
							return;
						
						upgrade = 2;
						break;
					}
				}
				if(upgrade)
					break;
			}
			
			if(!upgrade)
				return;
			
			local upgrade_bit = NetProps.GetPropInt(Weapon, "m_upgradeBitVec");
			local clip = Weapon.Clip1();
			local maxclip1 = Weapon.GetMaxClip1();
			
			local IsShotgun = NetProps.HasProp(Weapon, "m_reloadState");
			
			if(((this.Settings.SwitchWhenFull & 1) && IsShotgun) || ((this.Settings.SwitchWhenFull & 2) && !IsShotgun))
			{
				if(clip < maxclip1)
					return;
			}
			
			local TriggerReload;
			if(this.Settings.ForceReload & 3)
				TriggerReload = IsShotgun ? ((this.Settings.ForceReload & 1) != 0) : ((this.Settings.ForceReload & 2) != 0);
			else
				TriggerReload = false;
			
			if((upgrade_bit & 3) || NetProps.GetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded") <= 0)
			{
				
				local ammotype = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
				local ammo = NetProps.GetPropIntArray(Player, "m_iAmmo", ammotype) + clip;
				
				if(TriggerReload)
				{
					if(IsShotgun)
					{
						NetProps.SetPropIntArray(Player, "m_iAmmo", ammo, ammotype);
						Weapon.SetClip1(0);
						if(clip < maxclip1)
						{
							NetProps.SetPropInt(Weapon, "m_reloadNumShells", maxclip1);
							NetProps.SetPropInt(Weapon, "m_shellsInserted", 1);
							NetProps.SetPropFloat(Weapon, "m_reloadStartTime", Time());
						}
					}
					else
					{
						NetProps.SetPropIntArray(Player, "m_iAmmo", ammo, ammotype);
						Weapon.SetClip1(0);
					}
				}
				
				if(PlayerID in this.IsUpgradeEnable)
				{
					NetProps.SetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded", 0);
					NetProps.SetPropInt(Weapon, "m_upgradeBitVec", upgrade_bit & (~3));
					
					delete this.IsUpgradeEnable[PlayerID];
				}
				else
				{
					NetProps.SetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded", maxclip1 <= ammo ? maxclip1 : ammo);
					if(upgrade == 1)
						NetProps.SetPropInt(Weapon, "m_upgradeBitVec", (upgrade_bit & (~2)) | 1);
					else
						NetProps.SetPropInt(Weapon, "m_upgradeBitVec", (upgrade_bit & (~1)) | 2);
					
					this.IsUpgradeEnable[PlayerID] <- true;
				}
			}
			else
			{
				if(PlayerID in this.IsUpgradeEnable)
				{
					delete this.IsUpgradeEnable[PlayerID];
				}
				else
				{
					this.IsUpgradeEnable[PlayerID] <- true;
				}
			}
		}
		else
		{
			this.WaitDoubleClick[PlayerID] <- true;
			::TimerLib.AddTimer(0.2, function(scope)
			{
				if(PlayerID in scope.WaitDoubleClick)
					delete scope.WaitDoubleClick[PlayerID];
				return false;
			}, this);
		}
	}
}.bindenv(::AdvancedUpgradePacks)