/*
	Idle Reload Fix by skysky199 (STEAM_1:0:56199937)
*/

::IdleReloadFix <-
{
	UnReload = function (Player)
	{
		if (!Player.IsSurvivor())
			return;
		
		local Inventory = {};
		GetInvTable(Player, Inventory);
		
		foreach(slot, weapon in Inventory)
		{
			if(NetProps.HasProp(weapon, "m_bInReload"))
				NetProps.SetPropInt(weapon, "m_bInReload", 0);
			
			if(NetProps.HasProp(weapon, "m_reloadState"))
			{
				NetProps.SetPropInt(weapon, "m_reloadState", 0);
				
				if(Player.GetActiveWeapon() == weapon)
				{
					if(slot != "slot1" && "slot1" in Inventory)
						Player.SwitchToItem(Inventory.slot1.GetClassname());
					else if(slot != "slot2" && "slot2" in Inventory)
						Player.SwitchToItem(Inventory.slot2.GetClassname());
					else if(slot != "slot3" && "slot3" in Inventory)
						Player.SwitchToItem(Inventory.slot3.GetClassname());
					else if(slot != "slot4" && "slot4" in Inventory)
						Player.SwitchToItem(Inventory.slot4.GetClassname());
					else if(slot != "slot0" && "slot0" in Inventory)
						Player.SwitchToItem(Inventory.slot0.GetClassname());
					else
					{
						NetProps.SetPropEntity(Player, "m_hActiveWeapon", null);
						DoEntFire("!self", "RunScriptCode", @"
						local ActiveWeapon = self.GetActiveWeapon();
						if(ActiveWeapon)
						{
							NetProps.SetPropEntity(self, ""m_hActiveWeapon"", null);
						}", 0.1, null, Player);
					}
				}
			}
		}
	}
}

::IdleReloadFixEvents <-
{
    OnGameEvent_player_team = function (params)
    {
		if(params.disconnect || params.team != 2)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
			DoEntFire("!self", "RunScriptCode", "DirectorScript.IdleReloadFix.UnReload(self)", 0.01, null, Player);
    }
}

__CollectEventCallbacks(::IdleReloadFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);