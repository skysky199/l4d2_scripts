/*
	Stagger on Tongue Failure by skysky199 (STEAM_1:0:56199937)
*/

::StaggerOnTongueFailure <-
{
	_StaggerNoTarget = 1
	_StaggerOnBroke = 1
	
	CheckTongue = function(Smoker, Tongue)
	{
		if(!Tongue)
			return;
		if(Smoker.IsStaggering())
			return;
		if(Smoker.IsDead() || Smoker.IsDying())
			return;
		
		switch(NetProps.GetPropInt(Tongue, "m_tongueState"))
		{
			case 0: case 4:
			{
				Smoker.Stagger(Smoker.GetOrigin() + Smoker.GetForwardVector());
				break;
			}
			case 1: case 2:
			{
				DoEntFire("!activator", "RunScriptCode", "::StaggerOnTongueFailure.CheckTongue(self, caller)", 0.01, Smoker, Tongue);
				break;
			}
		}
	}
}

::StaggerOnTongueFailureEvents <-
{
	OnGameEvent_ability_use = function (params)
	{
		if(!this._StaggerNoTarget)
			return;
		
		if(params.ability != "ability_tongue")
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Tongue = NetProps.GetPropEntity(Player, "m_customAbility");
		if(!Tongue)
			return;
		
		if(Player.ValidateScriptScope())
			DoEntFire("!activator", "RunScriptCode", "::StaggerOnTongueFailure.CheckTongue(self, caller)", 0.1, Player, Tongue);
	}.bindenv(::StaggerOnTongueFailure)
	
	OnGameEvent_tongue_pull_stopped = function (params)
    {
		if(!this._StaggerOnBroke)
			return;
		
		local Player = GetPlayerFromUserID(params.smoker);
		if(!Player)
			return;
		if(Player.IsStaggering())
			return;
		if(Player.GetHealth() <= 0)
			return;
		
		local vec = Player.GetOrigin() + Player.GetForwardVector();
		
		//Game crashes without a delay.
		DoEntFire("!self", "RunScriptCode", format("self.Stagger(Vector(%f,%f,%f));", vec.x, vec.y, vec.z), 0.01, null, Player);
    }.bindenv(::StaggerOnTongueFailure)
}

__CollectEventCallbacks(::StaggerOnTongueFailureEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);