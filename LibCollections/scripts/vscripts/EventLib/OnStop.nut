/*
	Event Lib - OnStop by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnStop" in ::EventLib)
	return;

IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnAbilityUse");
IncludeScript("EventLib/OnShoved");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnDeath");
IncludeScript("TimerLib/TimerLib");

::EventLib.OnStop <-
{
	Boomer = {}
	Spitter = {}
	
	_AbilityStartTime = {} //Boomer/Spitter vomit/spit start time
	_ITTable = {}//not yet IT survivors
	_ITCount = {}//IT survivors counter
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._AbilityStartTime.clear();
			this._ITTable.clear();
			this._ITCount.clear();
		}
		
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._AbilityStartTime)
			{
				this._AbilityStartTime[bot] <- this._AbilityStartTime[player];
				delete this._AbilityStartTime[player];
			}
			if (player in this._ITTable)
			{
				this._ITTable[bot] <- this._ITTable[player];
				delete this._ITTable[player];
			}
			if (player in this._ITCount)
			{
				this._ITCount[bot] <- this._ITCount[player];
				delete this._ITCount[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._AbilityStartTime)
			{
				this._AbilityStartTime[player] <- this._AbilityStartTime[bot];
				delete this._AbilityStartTime[bot];
			}
			if (bot in this._ITTable)
			{
				this._ITTable[player] <- this._ITTable[bot];
				delete this._ITTable[bot];
			}
			if (bot in this._ITCount)
			{
				this._ITCount[player] <- this._ITCount[bot];
				delete this._ITCount[bot];
			}
		}
		
		OnGameEvent_player_now_it = function (params)
		{
			local userid = params.userid;
			
			foreach(boo, tbl in this._ITTable)
			{
				if(userid in tbl)
				{
					delete this._ITTable[boo][userid];
					
					if("attacker" in params)
					{
						if(boo == params.attacker)
						{
							if(boo in this._ITCount)
								this._ITCount[boo]++;
							else
								this._ITCount[boo] <- 1;
						}
					}
				}
			}
		}
		
		OnGameEvent_player_no_longer_it = function (params)
		{
			local userid = params.userid;
			local table = clone(this._ITTable);
			
			foreach(boo, tbl in table)
			{
				if(GetPlayerFromUserID(boo))
					this._ITTable[boo][userid] <- true;
				else
					delete this._ITTable[boo];
			}
		}
	}
}//OnStop End

::EventLib.OnStop.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnStop.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnStop);
::EventLib.OnStop.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnStop.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnStop);
::EventLib.OnStop.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnStop.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnStop);
::EventLib.OnStop.GameEvents.OnGameEvent_player_now_it = ::EventLib.OnStop.GameEvents.OnGameEvent_player_now_it.bindenv(::EventLib.OnStop);
::EventLib.OnStop.GameEvents.OnGameEvent_player_no_longer_it = ::EventLib.OnStop.GameEvents.OnGameEvent_player_no_longer_it.bindenv(::EventLib.OnStop);

::EventLib.OnSpawn.Boomer.EventLib_OnStop <- function (player, playerid)
{
	if (playerid in this._AbilityStartTime)
		delete this._AbilityStartTime[playerid];
	if (playerid in this._ITTable)
		delete this._ITTable[playerid];
	if (playerid in this._ITCount)
		delete this._ITCount[playerid];
}.bindenv(::EventLib.OnStop)

::EventLib.OnSpawn.Spitter.EventLib_OnStop <- function (player, playerid)
{
	if (playerid in this._AbilityStartTime)
		delete this._AbilityStartTime[playerid];
	if (playerid in this._ITTable)
		delete this._ITTable[playerid];
}.bindenv(::EventLib.OnStop)

::EventLib.OnAbilityUse.Boomer.EventLib_OnStop <- function (player, playerid)
{
	this._AbilityStartTime[playerid] <- Time();
	this._ITTable[playerid] <- {};
	this._ITCount[playerid] <- 0;
	
	for(local survivor = null; survivor = Entities.FindByClassname(survivor, "player"); )
	{
		if (survivor.IsValid())
		{
			if(survivor.IsSurvivor() && !survivor.IsDead() && !survivor.IsDying() && !survivor.IsIT())
			{
				this._ITTable[playerid][survivor.GetPlayerUserId()] <- true;
			}
		}
	}
	
	::TimerLib.AddTimer(2.3, function(scope)
	{
		if(!player.IsValid())
			return false;
		if(player.IsDead() || player.IsDying())
			return false;
		if (!(playerid in scope._AbilityStartTime))
			return false;
		
		local Duration = Time() - scope._AbilityStartTime[playerid];
		delete scope._AbilityStartTime[playerid];
		
		if(Duration < 0.0)
			Duration = 0.0;
		
		for(local survivor = null; survivor = Entities.FindByClassname(survivor, "player"); )
		{
			if (survivor.IsValid())
			{
				if(survivor.IsSurvivor() && !survivor.IsDead() && !survivor.IsDying())
				{
					if(survivor.IsIT() && survivor.GetPlayerUserId() in scope._ITTable[playerid])
					{
						scope._ITCount[playerid]++;
					}
				}
			}
		}
		
		local c = scope._ITCount[playerid];
		
		foreach(func in scope.Boomer)
			func(player, playerid, null, 0, Duration, c);
		
		return false;
	}, this);
}.bindenv(::EventLib.OnStop)

::EventLib.OnShoved.Boomer.EventLib_OnStop <- function (player, playerid, shover, shoverid)
{
	if (!(playerid in this._AbilityStartTime))
		return;
	
	local Duration = Time() - this._AbilityStartTime[playerid];
	delete this._AbilityStartTime[playerid];
	if(Duration < 0.0)
		Duration = 0.0;
	
	::TimerLib.AddTimer(0.5, function(scope)
	{
		if(!player.IsValid())
			return false;
		if(!shover.IsValid())
		{
			shover = null;
			shoverid = 0;
		}
		
		for(local survivor = null; survivor = Entities.FindByClassname(survivor, "player"); )
		{
			if (survivor.IsValid())
			{
				if(survivor.IsSurvivor() && !survivor.IsDead() && !survivor.IsDying())
				{
					if(survivor.IsIT() && survivor.GetPlayerUserId() in scope._ITTable[playerid])
					{
						scope._ITCount[playerid]++;
					}
				}
			}
		}
		
		local c = scope._ITCount[playerid];
		
		foreach(func in scope.Boomer)
			func(player, playerid, shover, shoverid, Duration, c);
		
		return false;
	}, this);
}.bindenv(::EventLib.OnStop)

::EventLib.OnTakeDamage_Post.Boomer.EventLib_OnStop <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!(VictimID in this._AbilityStartTime))
		return;
	
	if(Victim.IsStaggering())
	{
		local Duration = Time() - this._AbilityStartTime[VictimID];
		delete this._AbilityStartTime[VictimID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		::TimerLib.AddTimer(0.5, function(scope)
		{
			if(!Victim.IsValid())
				return false;
			if(AttackerPlayer && !AttackerPlayer.IsValid())
			{
				AttackerPlayer = null;
				AttackerID = 0;
			}
			
			for(local survivor = null; survivor = Entities.FindByClassname(survivor, "player"); )
			{
				if (survivor.IsValid())
				{
					if(survivor.IsSurvivor() && !survivor.IsDead() && !survivor.IsDying())
					{
						if(survivor.IsIT() && survivor.GetPlayerUserId() in scope._ITTable[VictimID])
						{
							scope._ITCount[VictimID]++;
						}
					}
				}
			}
			
			local c = scope._ITCount[VictimID];
			
			foreach(func in scope.Boomer)
				func(Victim, VictimID, AttackerPlayer, AttackerID, Duration, c);
			
			return false;
		}, this);
	}
}.bindenv(::EventLib.OnStop)

::EventLib.OnDeath.Boomer.EventLib_OnStop <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!(VictimID in this._AbilityStartTime))
		return;
	
	local Duration = Time() - this._AbilityStartTime[VictimID];
	delete this._AbilityStartTime[VictimID];
	if(Duration < 0.0)
		Duration = 0.0;
	
	::TimerLib.AddTimer(0.5, function(scope)
	{
		if(!Victim.IsValid())
			return false;
		if(AttackerPlayer && !AttackerPlayer.IsValid())
		{
			AttackerPlayer = null;
			AttackerID = 0;
		}
		
		for(local survivor = null; survivor = Entities.FindByClassname(survivor, "player"); )
		{
			if (survivor.IsValid())
			{
				if(survivor.IsSurvivor() && !survivor.IsDead() && !survivor.IsDying())
				{
					if(survivor.IsIT() && survivor.GetPlayerUserId() in scope._ITTable[VictimID])
					{
						scope._ITCount[VictimID]++;
					}
				}
			}
		}
		
		local c = scope._ITCount[VictimID];
		
		foreach(func in scope.Boomer)
			func(Victim, VictimID, AttackerPlayer, AttackerID, Duration, c);
		
		return false;
	}, this);
}.bindenv(::EventLib.OnStop)

::EventLib.OnAbilityUse.Spitter.EventLib_OnStop <- function (player, playerid)
{
	this._AbilityStartTime[playerid] <- Time();
	
	::TimerLib.AddTimer(1.5, function(scope)
	{
		if (playerid in scope._AbilityStartTime)
			delete scope._AbilityStartTime[playerid];
		return false;
	}, this);
}.bindenv(::EventLib.OnStop)

::EventLib.OnShoved.Spitter.EventLib_OnStop <- function (player, playerid, shover, shoverid)
{
	if (!(playerid in this._AbilityStartTime))
		return;
		
	local Duration = Time() - this._AbilityStartTime[playerid];
	delete this._AbilityStartTime[playerid];
	if(Duration < 0.0)
		Duration = 0.0;
	
	local HasSpitted = false;
	local spit = null;
	
	while(spit = Entities.FindByClassname(spit, "spitter_projectile"))
	{
		if(NetProps.GetPropEntity(spit, "m_hThrower") == player)
			HasSpitted = true;
	}
	spit = null;
	while(spit = Entities.FindByClassname(spit, "insect_swarm"))
	{
		if(spit.GetOwnerEntity() == player)
			HasSpitted = true;
	}
	
	foreach(func in this.Spitter)
		func(player, playerid, shover, shoverid, Duration, HasSpitted);
}.bindenv(::EventLib.OnStop)

::EventLib.OnTakeDamage_Post.Spitter.EventLib_OnStop <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!(VictimID in this._AbilityStartTime))
		return;
		
	if(Victim.IsStaggering())
	{
		local Duration = Time() - this._AbilityStartTime[VictimID];
		delete this._AbilityStartTime[VictimID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		local HasSpitted = false;
		local spit = null;
		
		while(spit = Entities.FindByClassname(spit, "spitter_projectile"))
		{
			if(NetProps.GetPropEntity(spit, "m_hThrower") == Victim)
			{
				HasSpitted = true;
				break;
			}	
		}
		if(!HasSpitted)
		{
			spit = null;
			while(spit = Entities.FindByClassname(spit, "insect_swarm"))
			{
				if(spit.GetOwnerEntity() == Victim)
				{
					HasSpitted = true;
					break;
				}
			}
		}
		
		foreach(func in this.Spitter)
			func(Victim, VictimID, AttackerPlayer, AttackerID, Duration, HasSpitted);
	}
}.bindenv(::EventLib.OnStop)

::EventLib.OnDeath.Spitter.EventLib_OnStop <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!(VictimID in this._AbilityStartTime))
		return;
		
	local Duration = Time() - this._AbilityStartTime[VictimID];
	delete this._AbilityStartTime[VictimID];
	if(Duration < 0.0)
		Duration = 0.0;
	
	local HasSpitted = false;
	local spit = null;
	
	while(spit = Entities.FindByClassname(spit, "spitter_projectile"))
	{
		if(NetProps.GetPropEntity(spit, "m_hThrower") == Victim)
		{
			HasSpitted = true;
			break;
		}	
	}
	if(!HasSpitted)
	{
		spit = null;
		while(spit = Entities.FindByClassname(spit, "insect_swarm"))
		{
			if(spit.GetOwnerEntity() == Victim)
			{
				HasSpitted = true;
				break;
			}
		}
	}
	
	foreach(func in this.Spitter)
		func(Victim, VictimID, AttackerPlayer, AttackerID, Duration, HasSpitted);
}.bindenv(::EventLib.OnStop)

__CollectEventCallbacks(::EventLib.OnStop.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);