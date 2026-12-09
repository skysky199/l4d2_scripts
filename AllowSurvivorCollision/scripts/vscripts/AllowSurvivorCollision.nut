/*
	Allow Survivor Collision by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D2] Survivor Collision & ladder
*	Author	:	LinLinLin
*	Descrp	:	Allow survivor collision and make human ladder.
*	Link	:	https://forums.alliedmods.net/showthread.php?t=350163
*/

Convars.SetValue("z_avoidteammates", 0);

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnThink");

::AllowSurvivorCollision <-
{
	Survivors = []
	
	UpdateSurvivors = function()
	{
		AllowSurvivorCollision.Survivors.clear();
		
		local player = null
		while(player = Entities.FindByClassname(player, "player"))
		{
			if(player.IsValid())
			{
				if(player.IsSurvivor() && !IsPlayerABot(player))
					AllowSurvivorCollision.Survivors.append(player.GetPlayerUserId());
			}
		}
	}
}

::AllowSurvivorCollisionEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "DirectorScript.AllowSurvivorCollision.UpdateSurvivors()", 1.0, null, Entities.First());
	}
	
	OnGameEvent_player_team = function (params)
	{
		DoEntFire("!self", "RunScriptCode", "DirectorScript.AllowSurvivorCollision.UpdateSurvivors()", 0.01, null, Entities.First());
	}
}

__CollectEventCallbacks(::AllowSurvivorCollisionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnThink::Scanner::AllowSurvivorCollision ()
{
	foreach(userid in AllowSurvivorCollision.Survivors)
	{
		local player = GetPlayerFromUserID(userid);
		if(!player)
		{
			AllowSurvivorCollision.UpdateSurvivors();
			break;
		}
		
		local ent = NetProps.GetPropEntity(player, "m_hGroundEntity");
		
		if(!ent)
			continue;
		if(!ent.IsPlayer())
			continue;
		if(!ent.IsSurvivor())
			continue;
		
		NetProps.SetPropEntity(player, "m_hGroundEntity", Entities.First());
	}
}