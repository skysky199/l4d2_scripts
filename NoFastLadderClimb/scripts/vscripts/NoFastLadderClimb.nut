/*
	No Fast Ladder Climb by skysky199 (STEAM_1:0:56199937)
*/

::NoFastLadderClimb <-
{
	Humans = {}
	UpdateHumans = function()
	{
		this.Humans.clear();
		local player = null;
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(IsPlayerABot(player))
				continue;
			
			this.Humans[player.GetPlayerUserId()] <- NetProps.GetPropInt(player, "movetype") == 9 && player.GetButtonMask() & 24 ? false : true;
		}
	}
	
	BlockFastClimb = function(world)
	{
		local player;
		foreach(id, isblocking in this.Humans)
		{
			player = GetPlayerFromUserID(id);
			if(!player)
				continue;
			//MOVETYPE_LADDER									//IN_FORWARD|IN_BACK
			if(NetProps.GetPropInt(player, "movetype") == 9 && player.GetButtonMask() & 24)
			{
				if(!isblocking)
				{
					NetProps.SetPropInt(player, "m_afButtonDisabled", NetProps.GetPropInt(player, "m_afButtonDisabled") | 1536); //IN_MOVELEFT|IN_MOVERIGHT
					this.Humans[id] = true;
				}
			}
			else
			{
				if(isblocking)
				{
					NetProps.SetPropInt(player, "m_afButtonDisabled", NetProps.GetPropInt(player, "m_afButtonDisabled") & (~1536)); //IN_MOVELEFT|IN_MOVERIGHT
					this.Humans[id] = false;
				}
			}
		}
		
		DoEntFire("!self", "RunScriptCode", "::NoFastLadderClimb.BlockFastClimb(self)", 0.1, null, world);
	}
}

::NoFastLadderClimbEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", "::NoFastLadderClimb.UpdateHumans()", 1.0, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "::NoFastLadderClimb.BlockFastClimb(self)", 1.0, null, Entities.First());
		
		NoFastLadderClimbEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_team = function (params)
    {
		if(params.isbot)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::NoFastLadderClimb.UpdateHumans()", 0.01, null, Entities.First());
    }
}

__CollectEventCallbacks(::NoFastLadderClimbEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);