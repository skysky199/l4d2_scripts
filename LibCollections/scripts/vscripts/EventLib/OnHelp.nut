/*
	Event Lib - OnHelp by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnHelp" in ::EventLib)
	return;

//IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnDeath");
//IncludeScript("EventLib/OnDeath_Pre_Player");
IncludeScript("EventLib/OnPounce");
IncludeScript("EventLib/OnTongueRelease");

::EventLib.OnHelp <-
{
	Smoker = {}
	Hunter = {}
	Jockey = {}
	Charger = {}
	
	_PinTime = {} //Time of a player got pinned by an SI
	_LastShovePlayer = 0 //Player (userid) who shoved last time
	_PouncedVictim = {} //Player who got pounced
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._PinTime.clear();
			this._LastShovePlayer = 0;
			this._PouncedVictim.clear();
		}
		
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._PinTime)
			{
				this._PinTime[bot] <- this._PinTime[player];
				delete this._PinTime[player];
			}
			if (player == this._LastShovePlayer)
			{
				this._LastShovePlayer = bot;
			}
			if (player in this._PouncedVictim)
			{
				this._PouncedVictim[bot] <- this._PouncedVictim[player];
				delete this._PouncedVictim[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._PinTime)
			{
				this._PinTime[player] <- this._PinTime[bot];
				delete this._PinTime[bot];
			}
			if (bot == this._LastShovePlayer)
			{
				this._LastShovePlayer = player;
			}
			if (bot in this._PouncedVictim)
			{
				this._PouncedVictim[player] <- this._PouncedVictim[bot];
				delete this._PouncedVictim[bot];
			}
		}
		
		OnGameEvent_tongue_grab = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(Player)
				this._PinTime[userid] <- Time();
		}
		OnGameEvent_charger_carry_start = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(Player)
				this._PinTime[userid] <- Time();
		}
		
		OnGameEvent_charger_pummel_end = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			local rescuer = params.rescuer;
			local Helper = GetPlayerFromUserID(rescuer);
			if(!Helper)
				return;
			
			if(userid in this._PinTime)
			{
				local Duration = Time() - this._PinTime[userid];
				delete this._PinTime[userid];
				
				foreach(func in this.Charger)
					func(Player, userid, Victim, victim, Helper, rescuer, Duration, false);
			}
		}
		OnGameEvent_pounce_stopped = function (params)
		{
			if (!("victim" in params))
				return;
			
			local userid = params.userid;
			local Helper = GetPlayerFromUserID(userid);
			if(!Helper)
				return;
			
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			local Hunter = NetProps.GetPropEntity(Victim, "m_pounceAttacker");
			if(!Hunter)
				return;
				
			if (!(Hunter.IsDead() || Hunter.IsDying() || Hunter.IsStaggering()))
				return;
			
			local HunterID = Hunter.GetPlayerUserId();
			if(HunterID in this._PinTime)
			{
				local Duration = Time() - this._PinTime[HunterID];
				delete this._PinTime[HunterID];
				
				foreach(func in this.Hunter)
					func(Hunter, HunterID, Victim, victim, Helper, userid, Duration);
			}
		}
		OnGameEvent_jockey_ride_end = function (params)
		{
			local rescuer = params.rescuer;
			local Helper = GetPlayerFromUserID(rescuer);
			if(!Helper)
			{
				if(this._LastShovePlayer)
				{
					rescuer = this._LastShovePlayer;
					Helper = GetPlayerFromUserID(rescuer);
				}
			}
			
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			
			if (!(Player.IsDead() || Player.IsDying() || Player.IsStaggering()))
				return;
				
			if(userid in this._PinTime)
			{
				local Duration = Time() - this._PinTime[userid];
				delete this._PinTime[userid];
				
				foreach(func in this.Jockey)
					func(Player, userid, Victim, victim, Helper, rescuer, Duration);
			}
		}
		
		OnGameEvent_player_shoved = function (params)
		{
			local attacker = params.attacker;
			local Attacker = GetPlayerFromUserID(attacker);
			if(!Attacker)
				this._LastShovePlayer = 0;
			else
				this._LastShovePlayer = attacker;
			/*
			if (!("userid" in params))
				return;
			
			local Victim = GetPlayerFromUserID(params.userid);
			if(!Victim)
				return;
			if(Victim.GetZombieType() != 5)
				return;
			
			local Attacker = GetPlayerFromUserID(params.attacker);
			if(!Attacker)
				return;
				
			if(params.userid in this._PinTime)
			{
				local PinnedPlayer = NetProps.GetPropEntity(Victim, "m_jockeyVictim");
				if(!PinnedPlayer)
					return;
					
				local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
					
				local Duration = Time() - this._PinTime[params.userid];
				delete this._PinTime[params.userid];
				
				foreach(func in this.Jockey)
					func(Victim, params.userid, PinnedPlayer, PinnedPlayerID, Attacker, params.attacker, Duration);
			}
			*/
		}
	}
}//OnHelp End

::EventLib.OnHelp.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnHelp.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnHelp);
::EventLib.OnHelp.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnHelp.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnHelp);
::EventLib.OnHelp.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnHelp.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnHelp);
::EventLib.OnHelp.GameEvents.OnGameEvent_tongue_grab = ::EventLib.OnHelp.GameEvents.OnGameEvent_tongue_grab.bindenv(::EventLib.OnHelp);
::EventLib.OnHelp.GameEvents.OnGameEvent_charger_carry_start = ::EventLib.OnHelp.GameEvents.OnGameEvent_charger_carry_start.bindenv(::EventLib.OnHelp);
::EventLib.OnHelp.GameEvents.OnGameEvent_charger_pummel_end = ::EventLib.OnHelp.GameEvents.OnGameEvent_charger_pummel_end.bindenv(::EventLib.OnHelp);
::EventLib.OnHelp.GameEvents.OnGameEvent_pounce_stopped = ::EventLib.OnHelp.GameEvents.OnGameEvent_pounce_stopped.bindenv(::EventLib.OnHelp);
::EventLib.OnHelp.GameEvents.OnGameEvent_jockey_ride_end = ::EventLib.OnHelp.GameEvents.OnGameEvent_jockey_ride_end.bindenv(::EventLib.OnHelp);
::EventLib.OnHelp.GameEvents.OnGameEvent_player_shoved = ::EventLib.OnHelp.GameEvents.OnGameEvent_player_shoved.bindenv(::EventLib.OnHelp);

::EventLib.OnSpawn.Specials.EventLib_OnHelp <- function (Player, PlayerID)
{
	if(PlayerID in this._PinTime)
		delete this._PinTime[PlayerID];
	if(PlayerID in this._PouncedVictim)
		delete this._PouncedVictim[PlayerID];
}.bindenv(::EventLib.OnHelp)

::EventLib.OnPounce.Hunter.EventLib_OnHelp <- function (Player, PlayerID, Victim, VictimID, StartPosition, PouncePosition, Damage)
{
	this._PinTime[PlayerID] <- Time();
	this._PouncedVictim[PlayerID] <- Victim;
}.bindenv(::EventLib.OnHelp)

::EventLib.OnPounce.Jockey.EventLib_OnHelp <- EventLib.OnPounce.Hunter.EventLib_OnHelp;

::EventLib.OnTongueRelease.Smoker_Shoved.EventLib_OnHelp <- function (Smoker, SmokerID, Victim, VictimID, Helper, HelperID, IsChoking)
{
	if(SmokerID in this._PinTime)
	{
		local Duration = Time() - this._PinTime[SmokerID];
		delete this._PinTime[SmokerID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Smoker)
			func(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, Duration, 0);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnTongueRelease.Smoker_ShovedByTeam.EventLib_OnHelp <- function (Smoker, SmokerID, Victim, VictimID, Helper, HelperID, IsChoking)
{
	if(SmokerID in this._PinTime)
	{
		local Duration = Time() - this._PinTime[SmokerID];
		delete this._PinTime[SmokerID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Smoker)
			func(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, Duration, 1);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnTongueRelease.Smoker_Clear.EventLib_OnHelp <- function (Smoker, SmokerID, Victim, VictimID, Helper, HelperID, IsChoking)
{
	if(SmokerID in this._PinTime)
	{
		local Duration = Time() - this._PinTime[SmokerID];
		delete this._PinTime[SmokerID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Smoker)
			func(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, Duration, 2);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnTongueRelease.Smoker_MeleeCut.EventLib_OnHelp <- function (Smoker, SmokerID, Victim, VictimID, Helper, HelperID, IsChainsaw)
{
	if(SmokerID in this._PinTime)
	{
		local Duration = Time() - this._PinTime[SmokerID];
		delete this._PinTime[SmokerID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Smoker)
			func(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, Duration, 3);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnTongueRelease.Smoker_ShootCut.EventLib_OnHelp <- function (Smoker, SmokerID, Victim, VictimID, Helper, HelperID)
{
	if(SmokerID in this._PinTime)
	{
		local Duration = Time() - this._PinTime[SmokerID];
		delete this._PinTime[SmokerID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Smoker)
			func(Smoker, SmokerID, Victim, VictimID, Helper, HelperID, Duration, 4);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnTakeDamage_Post.Charger.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		//DMG_BLAST
		if((DamageType & 64 && Victim.IsStaggering()))
		{
			local IsCarrying = true;
			local PinnedPlayer = NetProps.GetPropEntity(Victim, "m_carryVictim");
			if(!PinnedPlayer)
			{
				IsCarrying = false;
				PinnedPlayer = NetProps.GetPropEntity(Victim, "m_pummelVictim");
			}
			
			if(!PinnedPlayer)
				return;
			
			local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
			local Duration = Time() - this._PinTime[VictimID];
			delete this._PinTime[VictimID];
			if(Duration < 0.0)
				Duration = 0.0;
			
			foreach(func in this.Charger)
				func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration, IsCarrying);
		}
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnTakeDamage_Post.Hunter.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		if(Victim.IsStaggering())
		{
			local PinnedPlayer = this._PouncedVictim[VictimID];
			local PinnedTime = this._PinTime[VictimID];
			delete this._PouncedVictim[VictimID];
			delete this._PinTime[VictimID];
			if(!PinnedPlayer)
				return;
			if(!PinnedPlayer.IsValid())
				return;
			
			local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
			local Duration = Time() - PinnedTime;
			if(Duration < 0.0)
				Duration = 0.0;
			
			foreach(func in this.Hunter)
				func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration);
		}
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnTakeDamage_Post.Jockey.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		if(Victim.IsStaggering())
		{
			local PinnedPlayer = this._PouncedVictim[VictimID];
			local PinnedTime = this._PinTime[VictimID];
			delete this._PouncedVictim[VictimID];
			delete this._PinTime[VictimID];
			if(!PinnedPlayer)
				return;
			if(!PinnedPlayer.IsValid())
				return;
			
			local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
			local Duration = Time() - PinnedTime;
			if(Duration < 0.0)
				Duration = 0.0;
				
			foreach(func in this.Jockey)
				func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration);
		}
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnDeath_Pre.Charger.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		//DMG_DROWN
		if(DamageType & 16384)
			return;
			
		local IsCarrying = true;
		local PinnedPlayer = NetProps.GetPropEntity(Victim, "m_carryVictim");
		if(!PinnedPlayer)
		{
			IsCarrying = false;
			PinnedPlayer = NetProps.GetPropEntity(Victim, "m_pummelVictim");
		}
		
		if(!PinnedPlayer)
			return;
		
		local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
		local Duration = Time() - this._PinTime[VictimID];
		delete this._PinTime[VictimID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Charger)
			func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration, IsCarrying);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnDeath_Pre.Hunter.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		local PinnedPlayer = this._PouncedVictim[VictimID];
		local PinnedTime = this._PinTime[VictimID];
		delete this._PouncedVictim[VictimID];
		delete this._PinTime[VictimID];
		if(!PinnedPlayer)
			return;
		if(!PinnedPlayer.IsValid())
			return;
		
		local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
		local Duration = Time() - PinnedTime;
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Hunter)
			func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnDeath_Pre.Jockey.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		local PinnedPlayer = this._PouncedVictim[VictimID];
		local PinnedTime = this._PinTime[VictimID];
		delete this._PouncedVictim[VictimID];
		delete this._PinTime[VictimID];
		if(!PinnedPlayer)
			return;
		if(!PinnedPlayer.IsValid())
			return;
		
		local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
		local Duration = Time() - PinnedTime;
		if(Duration < 0.0)
			Duration = 0.0;
			
		foreach(func in this.Jockey)
			func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnDeath.Charger.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		//DMG_DROWN
		if(DamageType & 16384)
			return;
			
		local IsCarrying = true;
		local PinnedPlayer = NetProps.GetPropEntity(Victim, "m_carryVictim");
		if(!PinnedPlayer)
		{
			IsCarrying = false;
			PinnedPlayer = NetProps.GetPropEntity(Victim, "m_pummelVictim");
		}
		
		if(!PinnedPlayer)
			return;
		
		local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
		local Duration = Time() - this._PinTime[VictimID];
		delete this._PinTime[VictimID];
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Charger)
			func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration, IsCarrying);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnDeath.Hunter.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		local PinnedPlayer = this._PouncedVictim[VictimID];
		local PinnedTime = this._PinTime[VictimID];
		delete this._PouncedVictim[VictimID];
		delete this._PinTime[VictimID];
		if(!PinnedPlayer)
			return;
		if(!PinnedPlayer.IsValid())
			return;
		
		local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
		local Duration = Time() - PinnedTime;
		if(Duration < 0.0)
			Duration = 0.0;
		
		foreach(func in this.Hunter)
			func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration);
	}
}.bindenv(::EventLib.OnHelp)

::EventLib.OnDeath.Jockey.EventLib_OnHelp <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(VictimID in this._PinTime)
	{
		local PinnedPlayer = this._PouncedVictim[VictimID];
		local PinnedTime = this._PinTime[VictimID];
		delete this._PouncedVictim[VictimID];
		delete this._PinTime[VictimID];
		if(!PinnedPlayer)
			return;
		if(!PinnedPlayer.IsValid())
			return;
		
		local PinnedPlayerID = PinnedPlayer.GetPlayerUserId();
		local Duration = Time() - PinnedTime;
		if(Duration < 0.0)
			Duration = 0.0;
			
		foreach(func in this.Jockey)
			func(Victim, VictimID, PinnedPlayer, PinnedPlayerID, AttackerPlayer, AttackerID, Duration);
	}
}.bindenv(::EventLib.OnHelp)

__CollectEventCallbacks(::EventLib.OnHelp.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);