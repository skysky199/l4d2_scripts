/*
	Event Lib - OnPounce by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");
	
if ("OnPounce" in ::EventLib)
	return;

IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnAbilityUse");

::EventLib.OnPounce <-
{
	Hunter = {}
	Jockey = {}
	
	_JumpStartPosition = {} // Jockey's position at jump.
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._JumpStartPosition.clear();
		}
		
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._JumpStartPosition)
			{
				this._JumpStartPosition[bot] <- this._JumpStartPosition[player];
				delete this._JumpStartPosition[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._JumpStartPosition)
			{
				this._JumpStartPosition[player] <- this._JumpStartPosition[bot];
				delete this._JumpStartPosition[bot];
			}
		}
		
		OnGameEvent_lunge_pounce = function (params)
		{
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			local userid = params.userid;
			local Attacker = GetPlayerFromUserID(userid);
			if(!Attacker)
				return;
			
			local StartPosition = NetProps.GetPropVector(Attacker, "m_pounceStartPosition");
			local EndPosition = Attacker.GetOrigin();
			local Damage = "damage" in params ? params.damage : 0;
				
			foreach(func in this.Hunter)
				func(Attacker, userid, Victim, victim, StartPosition, EndPosition, Damage);
		}
		
		OnGameEvent_jockey_ride = function (params)
		{
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			local userid = params.userid;
			local Attacker = GetPlayerFromUserID(userid);
			if(!Attacker)
				return;
			
			local StartPosition = userid in this._JumpStartPosition ? this._JumpStartPosition[userid] : Vector(0,0,0);
			local EndPosition = Attacker.GetOrigin();
			
			foreach(func in this.Jockey)
				func(Attacker, userid, Victim, victim, StartPosition, EndPosition, 0);
		}
	}
}//OnPounce End

::EventLib.OnPounce.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnPounce.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnPounce);
::EventLib.OnPounce.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnPounce.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnPounce);
::EventLib.OnPounce.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnPounce.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnPounce);
::EventLib.OnPounce.GameEvents.OnGameEvent_lunge_pounce = ::EventLib.OnPounce.GameEvents.OnGameEvent_lunge_pounce.bindenv(::EventLib.OnPounce);
::EventLib.OnPounce.GameEvents.OnGameEvent_jockey_ride = ::EventLib.OnPounce.GameEvents.OnGameEvent_jockey_ride.bindenv(::EventLib.OnPounce);

::EventLib.OnSpawn.Jockey.EventLib_OnPounce <- function (player, playerid)
{
	if (playerid in this._JumpStartPosition)
		delete this._JumpStartPosition[playerid];
}.bindenv(::EventLib.OnPounce)

::EventLib.OnAbilityUse.Jockey.EventLib_OnPounce <- function (player, playerid)
{
	this._JumpStartPosition[playerid] <- player.GetOrigin();
}.bindenv(::EventLib.OnPounce)

__CollectEventCallbacks(::EventLib.OnPounce.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);