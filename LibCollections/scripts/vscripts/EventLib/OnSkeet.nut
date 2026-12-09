/*
	Event Lib - OnSkeet by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnSkeet" in ::EventLib)
	return;

IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnAbilityUse");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnDeath");

::EventLib.OnSkeet <-
{
	Hunter = {}
	Jockey = {}
	
	_IsLunging = {} //Is Hunter lunging/Is jockey jumping.
	_DamageLunging = {} //Damage done to the lunging hunter/jockey.
	
	GameEvents =
	{	
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._IsLunging.clear();
			this._DamageLunging.clear();
		}
		
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._IsLunging)
			{
				this._IsLunging[bot] <- this._IsLunging[player];
				delete this._IsLunging[player];
			}
			
			if (player in this._DamageLunging)
			{
				this._DamageLunging[bot] <- this._DamageLunging[player];
				delete this._DamageLunging[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._IsLunging)
			{
				this._IsLunging[player] <- this._IsLunging[bot];
				delete this._IsLunging[bot];
			}
			
			if (bot in this._DamageLunging)
			{
				this._DamageLunging[player] <- this._DamageLunging[bot];
				delete this._DamageLunging[bot];
			}
		}
	}
}//OnSkeet End

::EventLib.OnSkeet.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnSkeet.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnSkeet);
::EventLib.OnSkeet.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnSkeet.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnSkeet);
::EventLib.OnSkeet.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnSkeet.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnSkeet);

::EventLib.OnSpawn.Hunter.EventLib_OnSkeet <- function (player, playerid)
{
	if(playerid in this._IsLunging)
		delete this._IsLunging[playerid];
	this._DamageLunging[playerid] <- {};
}.bindenv(::EventLib.OnSkeet)
::EventLib.OnAbilityUse.Hunter.EventLib_OnSkeet <- function (player, playerid)
{
	this._IsLunging[playerid] <- true;
	this._DamageLunging[playerid] <- {};
}.bindenv(::EventLib.OnSkeet)

::EventLib.OnTakeDamage_Post.Hunter.EventLib_OnSkeet <- function (player, playerid, attackerplayer, attackerentity, attackerid, damage, damagetype, hitgroup)
{
	//FL_ONGROUND, MOVETYPE_LADDER
	if(NetProps.GetPropEntity(player, "m_pounceVictim") || NetProps.GetPropInt(player, "m_fFlags") & 1 || NetProps.GetPropInt(player, "movetype") == 9)
	{
		if(playerid in this._IsLunging)
		{
			delete this._IsLunging[playerid];
			this._DamageLunging[playerid] <- {};
		}
		return;
	}
	
	if(attackerplayer && playerid in this._DamageLunging)
	{
		if(attackerid in this._DamageLunging[playerid])
			this._DamageLunging[playerid][attackerid] += damage;
		else
			this._DamageLunging[playerid][attackerid] <- damage;
	}
}.bindenv(::EventLib.OnSkeet)

::EventLib.OnDeath.Hunter.EventLib_OnSkeet <- function (player, playerid, attackerplayer, attackerentity, attackerid, damage, damagetype, hitgroup)
{
	if(!attackerplayer || !(playerid in this.OnSkeet._IsLunging))
		return;
	
	if(attackerid in this.OnSkeet._DamageLunging[playerid])
		damage = this.OnSkeet._DamageLunging[playerid][attackerid];
	
	local inflictor = playerid in this.Cache._TakeDamage_Inflictor ? this.Cache._TakeDamage_Inflictor[playerid] : null;
	local weapon = playerid in this.Cache._TakeDamage_Weapon ? this.Cache._TakeDamage_Weapon[playerid] : null;
	
	if(playerid in this.OnSkeet._DamageLunging)
	{
		foreach(func in this.OnSkeet.Hunter)
			func(player, playerid, attackerplayer, attackerid, inflictor, damage, damagetype, weapon, hitgroup, this.OnSkeet._DamageLunging[playerid]);
			
		delete this.OnSkeet._DamageLunging[playerid];
	}
	else
	{
		foreach(func in this.OnSkeet.Hunter)
			func(player, playerid, attackerplayer, attackerid, inflictor, damage, damagetype, weapon, hitgroup, {});
	}
}.bindenv(::EventLib)

::EventLib.OnSpawn.Jockey.EventLib_OnSkeet <- ::EventLib.OnSpawn.Hunter.EventLib_OnSkeet;
::EventLib.OnAbilityUse.Jockey.EventLib_OnSkeet <- ::EventLib.OnAbilityUse.Hunter.EventLib_OnSkeet;

::EventLib.OnTakeDamage_Post.Jockey.EventLib_OnSkeet <- function (player, playerid, attackerplayer, attackerentity, attackerid, damage, damagetype, hitgroup)
{
	//FL_ONGROUND, MOVETYPE_LADDER
	if(NetProps.GetPropEntity(player, "m_jockeyVictim") || NetProps.GetPropInt(player, "m_fFlags") & 1 || NetProps.GetPropInt(player, "movetype") == 9)
	{
		if(playerid in this._IsLunging)
		{
			delete this._IsLunging[playerid];
			this._DamageLunging[playerid] <- {};
		}
		return;
	}
	
	if(playerid in this._DamageLunging)
	{
		if(attackerid in this._DamageLunging[playerid])
			this._DamageLunging[playerid][attackerid] += damage;
		else
			this._DamageLunging[playerid][attackerid] <- damage;
	}
}.bindenv(::EventLib.OnSkeet)

::EventLib.OnDeath.Jockey.EventLib_OnSkeet <- function (player, playerid, attackerplayer, attackerentity, attackerid, damage, damagetype, hitgroup)
{
	if(!attackerplayer || !(playerid in this.OnSkeet._IsLunging))
		return;
	
	if(attackerid in this.OnSkeet._DamageLunging[playerid])
		damage = this.OnSkeet._DamageLunging[playerid][attackerid];
	
	local inflictor = playerid in this.Cache._TakeDamage_Inflictor ? this.Cache._TakeDamage_Inflictor[playerid] : null;
	local weapon = playerid in this.Cache._TakeDamage_Weapon ? this.Cache._TakeDamage_Weapon[playerid] : null;
	
	if(playerid in this.OnSkeet._DamageLunging)
	{
		foreach(func in this.OnSkeet.Jockey)
			func(player, playerid, attackerplayer, attackerid, inflictor, damage, damagetype, weapon, hitgroup, this.OnSkeet._DamageLunging[playerid]);
		
		delete this.OnSkeet._DamageLunging[playerid];
	}
	else
	{
		foreach(func in this.OnSkeet.Jockey)
			func(player, playerid, attackerplayer, attackerid, inflictor, damage, damagetype, weapon, hitgroup, {});
	}
}.bindenv(::EventLib)

__CollectEventCallbacks(::EventLib.OnSkeet.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);