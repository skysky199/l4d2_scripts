/*
	Force Third-Person View on Ladder by skysky199 (STEAM_1:0:56199937)
*/

::ForceThirdPersonViewOnLadder <-
{
	Humans = []
	UpdateHumans = function()
	{
		this.Humans.clear();
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(IsPlayerABot(player))
				continue;
			this.Humans.append(player);
		}
	}
	
	ForceThird = function(world)
	{
		foreach(idx, player in this.Humans)
		{
			if(!player.IsValid())
				continue;
			
			if(NetProps.GetPropInt(player, "movetype") == 9)//MOVETYPE_LADDER
			{
				NetProps.SetPropFloat(player, "m_TimeForceExternalView", Time() + 0.2);
			}
		}
		
		DoEntFire("!self", "RunScriptCode", "::ForceThirdPersonViewOnLadder.ForceThird(self)", 0.1, null, world);
	}
}

::ForceThirdPersonViewOnLadderEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", "::ForceThirdPersonViewOnLadder.UpdateHumans()", 1.0, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "::ForceThirdPersonViewOnLadder.ForceThird(self)", 1.0, null, Entities.First());
		
		ForceThirdPersonViewOnLadderEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
    {
		if(params.isbot)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::ForceThirdPersonViewOnLadder.UpdateHumans()", 0.01, null, Entities.First());
    }
}

__CollectEventCallbacks(::ForceThirdPersonViewOnLadderEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);