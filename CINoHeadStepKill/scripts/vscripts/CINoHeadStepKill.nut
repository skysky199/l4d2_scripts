/*
	CI No Head-Step Kill by skysky199 (STEAM_1:0:56199937)
*/

/*
::CINoHeadStepKill <- function()
{
	
}
*/

::CINoHeadStepKillEvents <-
{
	//Since AllowTakeDamage doesn't fire for some reason, use infected_hurt instead.
	OnGameEvent_infected_hurt = function (params)
    {
		local type = "type" in params ? params.type : 0;
		if(type == 128)//DMG_CLUB
		{
			local player = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
			if(!player)
				return;
			if(!player.IsSurvivor())
				return;
			
			local infected = EntIndexToHScript(params.entityid);
			if(!infected)
				return;
			if(infected.GetClassname() != "infected")
				return;
			if(!infected.ValidateScriptScope())
				return;
			
			local scope = infected.GetScriptScope();
			if("CINHSK_ShoveTime" in scope)
			{
				if((Time() - scope.CINHSK_ShoveTime) < 0.01)
					return;
			}
			
			local ground = NetProps.GetPropEntity(player, "m_hGroundEntity");
			
			if(ground != Entities.First())
			{
				infected.SetHealth(infected.GetHealth() + params.amount);
				NetProps.SetPropEntity(player, "m_hGroundEntity", null);
			}
		}
    }
	
	OnGameEvent_entity_shoved = function (params)
	{
		local infected = EntIndexToHScript(params.entityid);
		if(!infected)
			return;
		if(infected.GetClassname() != "infected")
			return;
		
		if(infected.ValidateScriptScope())
		{
			infected.GetScriptScope().CINHSK_ShoveTime <- Time();
		}
	}
}

__CollectEventCallbacks(::CINoHeadStepKillEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);