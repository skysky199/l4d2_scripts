/*
	Upgrade Packs Ladder Stuck Fix by skysky199 (STEAM_1:0:56199937)
*/

/*
::UpgradePacksLadderStuckFix <-
{	
	
}
*/
::UpgradePacksLadderStuckFixEvents <-
{
	OnGameEvent_upgrade_pack_used = function (params)
	{
		local ent = EntIndexToHScript(params.upgradeid);
		
		if(ent)
			NetProps.SetPropInt(ent, "m_CollisionGroup", 1); //COLLISION_GROUP_DEBRIS
	}
}

__CollectEventCallbacks(::UpgradePacksLadderStuckFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);