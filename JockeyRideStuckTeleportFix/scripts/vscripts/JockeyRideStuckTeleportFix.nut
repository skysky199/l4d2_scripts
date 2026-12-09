/*
	Jockey Ride Stuck and Teleport Fix by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	Jockey Ride Stuck Fix
*	Author	:	sorallll
*	Descrp	:	When the survivor bot controlled by jockey is kicked out of the game, jockey will get stuck in the air, this plugin fixes it.
*	Link	:	https://forums.alliedmods.net/showthread.php?t=334127
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=sorallll
*
*	Name	:	Jockey Ride Team Switch Teleport Fix
*	Author	:	HarryPotter (fbef0102)
*	Descrp	:	Fixed Teleport bug if jockey player switches team while ridding the survivor.
*	Link	:	https://github.com/fbef0102/L4D1_2-Plugins/tree/master/jockey_ride_team_switch_teleport_fix
*	Plugins	:	https://github.com/fbef0102/L4D1_2-Plugins/tree/master
*/

::JockeyRideStuckTeleportFixEvents <-
{
	OnGameEvent_player_bot_replace = function (params)
	{
		local Player = GetPlayerFromUserID(params.player);
		if(!Player)
			return;
		
		if(Player.GetZombieType() == 5)
		{
			Player.TakeDamage(Player.GetHealth() + 1.0, 0, Entities.First());
		}
	}
	
	OnGameEvent_player_disconnect = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(!Player.IsSurvivor() || !IsPlayerABot(Player))
			return;
		
		local Jockey = NetProps.GetPropEntity(Player, "m_jockeyAttacker");
		if(!Jockey)
			return;
		
		Jockey.Stagger(Vector(0,0,0));
		NetProps.SetPropFloat(Jockey, "m_staggerTimer.m_timestamp", Time());
	}
}

__CollectEventCallbacks(::JockeyRideStuckTeleportFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);