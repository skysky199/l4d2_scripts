/*
	Event Lib - OnTongueRelease by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnTongueRelease" in ::EventLib)
	return;

IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnDeath_Pre_Player");

getconsttable().TougueReleaseType_None 			<- 0
getconsttable().TougueReleaseType_ShoveSmoker	<- 1
getconsttable().TougueReleaseType_Shoved		<- 1
getconsttable().TougueReleaseType_Kill			<- 3
getconsttable().TougueReleaseType_Cut			<- 4

::EventLib.OnTongueRelease <-
{
	Smoker_SelfShove = {}
	Smoker_SelfClear = {}
	Smoker_SelfMeleeCut = {}
	
	Smoker_Shoved = {}
	Smoker_ShovedByTeam = {}
	Smoker_Clear = {}
	Smoker_ShootCut = {}
	Smoker_MeleeCut = {}
	
	_IsChoking = {} //Is the smoker making somone choke
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._IsChoking.clear();
		}
		
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._IsChoking)
			{
				this._IsChoking[bot] <- this._IsChoking[player];
				delete this._IsChoking[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._IsChoking)
			{
				this._IsChoking[player] <- this._IsChoking[bot];
				delete this._IsChoking[bot];
			}
		}
		
		OnGameEvent_choke_start = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			this._IsChoking[userid] <- true;
		}
		OnGameEvent_choke_stopped = function (params)
		{
			local smoker = params.smoker;
			local Smoker = GetPlayerFromUserID(smoker);
			if(!Smoker)
				return;
				
			if(smoker in this._IsChoking)
				delete this._IsChoking[smoker];
			
			if (!("userid" in params))
				return;
			
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			local userid = params.userid;
			local Helper = GetPlayerFromUserID(userid);
			
			if(Victim == Helper)
			{
				switch(params.release_type)
				{
					case 1: //In case you somehow shove the smoker when you are choked.
					{
						foreach(func in this.Smoker_SelfShove)
							func(Smoker,smoker, Victim, victim, true);
						break;
					}
					case 2: //In case you somehow shove yourself.
					{
						foreach(func in this.Smoker_ShovedByTeam)
							func(Smoker, smoker, Victim, victim, Helper, userid, true);
						break;
					}
					case 3:
					{
						foreach(func in this.Smoker_SelfClear)
							func(Smoker, smoker, Victim, victim, true);
						break;
					}
				}
			}
			else
			{
				switch(params.release_type)
				{
					case 1:
					{
						foreach(func in this.Smoker_Shoved)
							func(Smoker, smoker, Victim, victim, Helper, userid, true);
						break;
					}
					case 2:
					{
						foreach(func in this.Smoker_ShovedByTeam)
							func(Smoker, smoker, Victim, victim, Helper, userid, true);
						break;
					}
					case 3:
					{
						foreach(func in this.Smoker_Clear)
							func(Smoker, smoker, Victim, victim, Helper, userid, true);
						break;
					}
				}
			}
		}
		
		OnGameEvent_tongue_pull_stopped = function (params)
		{
			if (!("userid" in params))
				return;
			
			local smoker = params.smoker;
			local Smoker = GetPlayerFromUserID(smoker);
			if(!Smoker)
				return;
			
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			local userid = params.userid;
			local Helper = GetPlayerFromUserID(userid);
			
			if(Victim == Helper)
			{
				switch(params.release_type)
				{
					case 1: 
					{
						foreach(func in this.Smoker_SelfShove)
							func(Smoker, smoker, Victim, victim, false);
						break;
					}
					case 2: //In case you somehow shove yourself.
					{
						foreach(func in this.Smoker_ShovedByTeam)
							func(Smoker, smoker, Victim, victim, Helper, userid, false);
						break;
					}
					case 3:
					{
						foreach(func in this.Smoker_SelfClear)
							func(Smoker, smoker, Victim, victim, false);
						break;
					}
					case 4:
					{
						local damage_type = "damage_type" in params ? params.damage_type : 0;
						//DMG_BULLET
						if(damage_type & 2) //In case you somehow broke the tongue by bullets yourself.
						{
							foreach(func in this.Smoker_ShootCut)
								func(Smoker, smoker, Victim, victim);
						}
						else
						{
							//DMG_DISSOLVE
							local IsChainsaw = !!(damage_type & 67108864);
							foreach(func in this.Smoker_SelfMeleeCut)
								func(Smoker, smoker, Victim, victim, IsChainsaw);
						}
						
						break;
					}
				}
			}
			else
			{
				switch(params.release_type)
				{
					case 1:
					{
						foreach(func in this.Smoker_Shoved)
							func(Smoker, smoker, Victim, victim, Helper, userid, false);
						break;
					}
					case 2:
					{
						foreach(func in this.Smoker_ShovedByTeam)
							func(Smoker, smoker, Victim, victim, Helper, userid, false);
						break;
					}
					case 3:
					{
						foreach(func in this.Smoker_Clear)
							func(Smoker, smoker, Victim, victim, Helper, userid, false);
						break;
					}
					case 4:
					{
						local damage_type = "damage_type" in params ? params.damage_type : 0;
						//DMG_BULLET
						if(damage_type & 2)
						{
							foreach(func in this.Smoker_ShootCut)
								func(Smoker, smoker, Victim, victim, Helper, userid);
						}
						else
						{
							//DMG_DISSOLVE
							local IsChainsaw = !!(damage_type & 67108864);
							foreach(func in this.Smoker_MeleeCut)
								func(Smoker, smoker, Victim, victim, Helper, userid, IsChainsaw);
						}
						
						break;
					}
				}
			}
		}
	}
}//OnTongueRelease End

::EventLib.OnTongueRelease.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnTongueRelease.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnTongueRelease);
::EventLib.OnTongueRelease.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnTongueRelease.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnTongueRelease);
::EventLib.OnTongueRelease.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnTongueRelease.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnTongueRelease);
::EventLib.OnTongueRelease.GameEvents.OnGameEvent_choke_start = ::EventLib.OnTongueRelease.GameEvents.OnGameEvent_choke_start.bindenv(::EventLib.OnTongueRelease);
::EventLib.OnTongueRelease.GameEvents.OnGameEvent_choke_stopped = ::EventLib.OnTongueRelease.GameEvents.OnGameEvent_choke_stopped.bindenv(::EventLib.OnTongueRelease);
::EventLib.OnTongueRelease.GameEvents.OnGameEvent_tongue_pull_stopped = ::EventLib.OnTongueRelease.GameEvents.OnGameEvent_tongue_pull_stopped.bindenv(::EventLib.OnTongueRelease);

::EventLib.OnSpawn.Smoker.EventLib_OnTongueRelease <- function (player, playerid)
{
	if(playerid in this._IsChoking)
		delete this._IsChoking[playerid];
}.bindenv(::EventLib.OnTongueRelease)

::EventLib.OnDeath_Pre.Smoker.EventLib_OnTongueRelease <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	local PinnedPlayer = NetProps.GetPropEntity(Victim, "m_tongueVictim");
	if(!PinnedPlayer)
		return;
	
	local IsChoking = VictimID in this._IsChoking ? true : false;
	
	if(PinnedPlayer == AttackerPlayer)
	{
		foreach(func in this.Smoker_SelfClear)
			func(Victim, VictimID, PinnedPlayer, AttackerID, IsChoking);
	}
	else
	{
		local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
		
		foreach(func in this.Smoker_Clear)
			func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, IsChoking);
	}
}.bindenv(::EventLib.OnTongueRelease)

__CollectEventCallbacks(::EventLib.OnTongueRelease.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);