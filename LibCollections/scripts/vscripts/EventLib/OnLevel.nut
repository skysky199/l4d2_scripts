/*
	Event Lib - OnLevel by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");
	
if ("OnLevel" in ::EventLib)
	return;

IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnAbilityUse");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnDeath");

::EventLib.OnLevel <-
{
	Charger = {}
	
	_IsCharging = {} //Is charger charging.
	_DamageCharging = {} //Accumulate damage done to the charging charger.
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._IsCharging.clear();
			this._DamageCharging.clear();
		}
		
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._IsCharging)
			{
				this._IsCharging[bot] <- this._IsCharging[player];
				delete this._IsCharging[player];
			}
			if (player in this._DamageCharging)
			{
				this._DamageCharging[bot] <- this._DamageCharging[player];
				delete this._DamageCharging[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._IsCharging)
			{
				this._IsCharging[player] <- this._IsCharging[bot];
				delete this._IsCharging[bot];
			}
			if (bot in this._DamageCharging)
			{
				this._DamageCharging[player] <- this._DamageCharging[bot];
				delete this._DamageCharging[bot];
			}
		}
		
		OnGameEvent_charger_charge_end = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(Player)
			{
				if(Player.GetHealth() > 0)
				{
					if(userid in this._IsCharging)
						delete this._IsCharging[userid];
				}
			}
		}
	}
}//OnLevel End

::EventLib.OnLevel.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnLevel.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnLevel);
::EventLib.OnLevel.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnLevel.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnLevel);
::EventLib.OnLevel.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnLevel.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnLevel);
::EventLib.OnLevel.GameEvents.OnGameEvent_charger_charge_end = ::EventLib.OnLevel.GameEvents.OnGameEvent_charger_charge_end.bindenv(::EventLib.OnLevel);

::EventLib.OnSpawn.Charger.EventLib_OnLevel <- function (player, playerid)
{
	if(playerid in this._IsCharging)
		delete this._IsCharging[playerid];
	if(playerid in this._DamageCharging)
		delete this._DamageCharging[playerid];
}.bindenv(::EventLib.OnLevel)

::EventLib.OnAbilityUse.Charger.EventLib_OnLevel <- function (player, playerid)
{
	this._IsCharging[playerid] <- true;
	this._DamageCharging[playerid] <- {};
}.bindenv(::EventLib.OnLevel)

::EventLib.OnTakeDamage_Post.Charger.EventLib_OnLevel <- function (player, playerid, attackerplayer, attackerentity, attackerid, damage, damagetype, hitgroup)
{
	if(attackerplayer && playerid in this._DamageCharging)
	{
		if(attackerid in this._DamageCharging[playerid])
			this._DamageCharging[playerid][attackerid] += damage;
		else
			this._DamageCharging[playerid][attackerid] <- damage;
	}
}.bindenv(::EventLib.OnLevel)

::EventLib.OnDeath.Charger.EventLib_OnLevel <- function (player, playerid, attackerplayer, attackerentity, attackerid, damage, damagetype, hitgroup)
{
	if(attackerplayer && playerid in this.OnLevel._IsCharging)
	{
		delete this.OnLevel._IsCharging[playerid];
		
		//DMG_MELEE
		if(damagetype & 2097152)
		{
			if(attackerid in this.OnLevel._DamageCharging[playerid])
				damage = this.OnLevel._DamageCharging[playerid][attackerid];
			
			local inflictor = playerid in this.Cache._TakeDamage_Inflictor ? this.Cache._TakeDamage_Inflictor[playerid] : null;
			local weapon = playerid in this.Cache._TakeDamage_Weapon ? this.Cache._TakeDamage_Weapon[playerid] : null;
			local damagetable = this.OnLevel._DamageCharging[playerid];
				
			foreach(func in this.OnLevel.Charger)
				func(player, playerid, attackerplayer, attackerid, inflictor, damage, damagetype, weapon, hitgroup, damagetable);
			
			delete this.OnLevel._DamageCharging[playerid];
		}
	}
}.bindenv(::EventLib)

__CollectEventCallbacks(::EventLib.OnLevel.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);