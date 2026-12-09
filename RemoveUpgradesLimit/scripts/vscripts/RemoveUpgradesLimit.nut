/*
	Remove Upgrades Limit by skysky199 (STEAM_1:0:56199937)
*/
/*
::RemoveUpgradesLimit <-
{	
	
}
*/
::RemoveUpgradesLimitEvents <-
{
	/*OnGameEvent_player_use = function (params)
	{
		local Upgrade = EntIndexToHScript(params.targetid);
		if(!Upgrade)
			return;
		if(NetProps.HasProp(Upgrade, "m_iUsedBySurvivorsMask"))
			NetProps.SetPropInt(Upgrade, "m_iUsedBySurvivorsMask", 0);
	}
	*/
	OnGameEvent_upgrade_pack_added = function (params)
	{
		local Upgrade = EntIndexToHScript(params.upgradeid);
		if(!Upgrade)
			return;
		if(NetProps.HasProp(Upgrade, "m_iUsedBySurvivorsMask"))
		{
			DoEntFire("!self", "RunScriptCode", "NetProps.SetPropInt(self, \"m_iUsedBySurvivorsMask\", 0);", 0.0, null, Upgrade);
			//NetProps.SetPropInt(Upgrade, "m_iUsedBySurvivorsMask", 0);
		}
	}
}

__CollectEventCallbacks(::RemoveUpgradesLimitEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);