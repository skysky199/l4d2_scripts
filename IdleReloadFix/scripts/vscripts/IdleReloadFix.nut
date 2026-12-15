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
			if(NetProps.HasProp(weapon, "m_reloadState"))
			{
				NetProps.SetPropInt(weapon, "m_reloadState", 0);
				NetProps.SetPropInt(weapon, "m_bInReload", 0);
				NetProps.SetPropFloat(weapon, "m_reloadQueuedStartTime", 0.0);
				
				local ActiveWeapon = Player.GetActiveWeapon();
				
				NetProps.SetPropEntity(Player, "m_hActiveWeapon", null);
				
				if(ActiveWeapon)
				{
					Player.SwitchToItem(ActiveWeapon.GetClassname());
				}
			}
			else if(NetProps.HasProp(weapon, "m_bInReload"))
			{
				NetProps.SetPropInt(weapon, "m_bInReload", 0);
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
			DoEntFire("!self", "RunScriptCode", "::IdleReloadFix.UnReload(self)", 0.01, null, Player);
    }
}

__CollectEventCallbacks(::IdleReloadFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);