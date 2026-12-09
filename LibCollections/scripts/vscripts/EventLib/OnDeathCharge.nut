/*
	Event Lib - OnDeathCharge by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnDeathCharge" in ::EventLib)
	return;

IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnAbilityUse");
IncludeScript("EventLib/OnDeath_Pre_Player");
IncludeScript("TimerLib/TimerLib");

::EventLib.OnDeathCharge <-
{
	Charger_Carry = {}
	Charger_Impact = {}
	
	_IsCarriedOnDeath = {} // Is player carried by charger on death, clear after 1 sec
	_IsFlying = {} // Is player impacted by charger, and flying
	_HighestPos = {} // Player's highest position of flying (vector)
	_LowestPos = {} // Player's lowest position of flying (vector)
	_ChargeStartPosition = {} // Charger's position at charge
	_DamageType = {}
	
	_CalculateDeathCharge = function(Chargerid)
	{
		if(!(Chargerid in this._IsFlying))
			return false;
		
		local table = clone(this._IsFlying[Chargerid]);
		
		foreach(id, victim in table)
		{
			if(!victim.IsValid())
			{
				if(id in this._IsFlying[Chargerid])
					delete this._IsFlying[Chargerid][id];
			}
			else if (victim.IsDead() || victim.IsDying())
			{
				local height = victim.GetOrigin();
				
				if(height.z > this._HighestPos[Chargerid][id].z)
					this._HighestPos[Chargerid][id] = height;
				if(height.z < this._LowestPos[Chargerid][id].z)
					this._LowestPos[Chargerid][id] = height;
				
				local Charger = GetPlayerFromUserID(Chargerid);
				local DamageType = 0;
				if(id in this._DamageType)
				{
					DamageType = this._DamageType[id];
					delete this._DamageType[id];
				}
				
				if(Charger)
				{
					foreach(func in this.Charger_Impact)
						func(Charger, Chargerid, victim, id, this._HighestPos[Chargerid][id], this._LowestPos[Chargerid][id], DamageType, false);
				}
				else
				{
					foreach(func in this.Charger_Impact)
						func(null, 0, victim, id, this._HighestPos[Chargerid][id], this._LowestPos[Chargerid][id], DamageType, false);
				}
				
				if(id in this._IsFlying[Chargerid])
				{
					delete this._IsFlying[Chargerid][id];
					delete this._HighestPos[Chargerid][id];
					delete this._LowestPos[Chargerid][id];
				}
			}
			else if(NetProps.GetPropInt(victim, "m_fFlags") & 1)//FL_ONGROUND
			{
				local height = victim.GetOrigin();
				
				if(height.z > this._HighestPos[Chargerid][id].z)
					this._HighestPos[Chargerid][id] = height;
				if(height.z < this._LowestPos[Chargerid][id].z)
					this._LowestPos[Chargerid][id] = height;
				
				if (victim.IsIncapacitated())
				{
					local Charger = GetPlayerFromUserID(Chargerid);
					local DamageType = 0;
					if(id in this._DamageType)
					{
						DamageType = this._DamageType[id];
						delete this._DamageType[id];
					}
						
					if(Charger)
					{
						foreach(func in this.Charger_Impact)
							func(Charger, Chargerid, victim, id, this._HighestPos[Chargerid][id], this._LowestPos[Chargerid][id], DamageType, true);
					}
					else
					{
						foreach(func in this.Charger_Impact)
							func(null, 0, victim, id, this._HighestPos[Chargerid][id], this._LowestPos[Chargerid][id], DamageType, true);
					}
					
					if(id in this._IsFlying[Chargerid])
					{
						delete this._IsFlying[Chargerid][id];
						delete this._HighestPos[Chargerid][id];
						delete this._LowestPos[Chargerid][id];
					}
				}
				else
				{
					if(id in this._IsFlying[Chargerid])
					{
						delete this._IsFlying[Chargerid][id];
						delete this._HighestPos[Chargerid][id];
						delete this._LowestPos[Chargerid][id];
					}
				}
			}
			else
			{
				local height = victim.GetOrigin();
				
				if(height.z > this._HighestPos[Chargerid][id].z)
					this._HighestPos[Chargerid][id] = height;
				if(height.z < this._LowestPos[Chargerid][id].z)
					this._LowestPos[Chargerid][id] = height;
			}
		}
		
		if(this._IsFlying[Chargerid].len())
			return true;
		else
		{
			delete this._IsFlying[Chargerid];
			delete this._HighestPos[Chargerid];
			delete this._LowestPos[Chargerid];
			return false;
		}
	}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._IsCarriedOnDeath.clear();
			this._IsFlying.clear();
			this._HighestPos.clear();
			this._LowestPos.clear();
			this._ChargeStartPosition.clear();
			this._DamageType.clear();
		}
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._IsCarriedOnDeath)
			{
				this._IsCarriedOnDeath[bot] <- this._IsCarriedOnDeath[player];
				delete this._IsCarriedOnDeath[player];
			}
			if (player in this._IsFlying)
			{
				this._IsFlying[bot] <- this._IsFlying[player];
				delete this._IsFlying[player];
			}
			if (player in this._HighestPos)
			{
				this._HighestPos[bot] <- this._HighestPos[player];
				delete this._HighestPos[player];
			}
			if (player in this._LowestPos)
			{
				this._LowestPos[bot] <- this._LowestPos[player];
				delete this._LowestPos[player];
			}
			if (player in this._ChargeStartPosition)
			{
				this._ChargeStartPosition[bot] <- this._ChargeStartPosition[player];
				delete this._ChargeStartPosition[player];
			}
			if (player in this._DamageType)
			{
				this._DamageType[bot] <- this._DamageType[player];
				delete this._DamageType[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._IsCarriedOnDeath)
			{
				this._IsCarriedOnDeath[player] <- this._IsCarriedOnDeath[bot];
				delete this._IsCarriedOnDeath[bot];
			}
			if (bot in this._IsFlying)
			{
				this._IsFlying[player] <- this._IsFlying[bot];
				delete this._IsFlying[bot];
			}
			if (bot in this._HighestPos)
			{
				this._HighestPos[player] <- this._HighestPos[bot];
				delete this._HighestPos[bot];
			}
			if (bot in this._LowestPos)
			{
				this._LowestPos[player] <- this._LowestPos[bot];
				delete this._LowestPos[bot];
			}
			if (bot in this._ChargeStartPosition)
			{
				this._ChargeStartPosition[player] <- this._ChargeStartPosition[bot];
				delete this._ChargeStartPosition[bot];
			}
			if (bot in this._DamageType)
			{
				this._DamageType[player] <- this._DamageType[bot];
				delete this._DamageType[bot];
			}
		}
		
		OnGameEvent_charger_impact = function (params)
		{
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			local userid = params.userid;
			
			local Pos = Victim.GetOrigin();
			if (userid in this._IsFlying)
			{
				this._IsFlying[userid][victim] <- Victim;
				this._HighestPos[userid][victim] <- Pos;
				this._LowestPos[userid][victim] <- Pos;
			}
			else
			{
				this._IsFlying[userid] <- {[victim] = Victim};
				this._HighestPos[userid] <- {[victim] = Pos};
				this._LowestPos[userid] <- {[victim] = Pos};
			}
			
			::TimerLib.CreateTimerByName("EventLib_OnDeathCharge" + userid.tostring(), 0.01, this._CalculateDeathCharge, userid, 3);//TIMER_REPEAT|TIMER_NO_REPLACE
		}
		
		OnGameEvent_player_incapacitated_start = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			
			local type = "type" in params ? params.type : 0;
			
			local Charger = NetProps.GetPropEntity(Player, "m_carryAttacker");
			if(!Charger)
			{
				this._DamageType[userid] <- type;
				return;
			}
			if (!("weapon" in params))
				return;
			
			//(DMG_DROWN|DMG_FALL)
			if (params.weapon == "charger_claw" || params.type & 16416)
			{			
				local ChargerID = Charger.GetPlayerUserId();
				local StartPosition = ChargerID in this._ChargeStartPosition ? this._ChargeStartPosition[ChargerID] : Vector(0,0,0);
				local EndPosition = Charger.GetOrigin();
				
				foreach(func in this.Charger_Carry)
					func(Charger, ChargerID, Player, userid, StartPosition, EndPosition, type, true);
			}
		}
		
		OnGameEvent_charger_carry_end = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			
			local victim = params.victim;
			local Victim = GetPlayerFromUserID(victim);
			if(!Victim)
				return;
			
			this._IsCarriedOnDeath[userid] <- Victim;
			
			::TimerLib.AddTimer(1.0, function(scope)
			{
				if(userid in scope._IsCarriedOnDeath)
					delete scope._IsCarriedOnDeath[userid];
				return false;
			}, this);
		}
	}
}//OnDeathCharge End

::EventLib.OnDeathCharge._CalculateDeathCharge = ::EventLib.OnDeathCharge._CalculateDeathCharge.bindenv(::EventLib.OnDeathCharge);
::EventLib.OnDeathCharge.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnDeathCharge.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnDeathCharge);
::EventLib.OnDeathCharge.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnDeathCharge.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnDeathCharge);
::EventLib.OnDeathCharge.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnDeathCharge.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnDeathCharge);
::EventLib.OnDeathCharge.GameEvents.OnGameEvent_charger_impact = ::EventLib.OnDeathCharge.GameEvents.OnGameEvent_charger_impact.bindenv(::EventLib.OnDeathCharge);
::EventLib.OnDeathCharge.GameEvents.OnGameEvent_player_incapacitated_start = ::EventLib.OnDeathCharge.GameEvents.OnGameEvent_player_incapacitated_start.bindenv(::EventLib.OnDeathCharge);
::EventLib.OnDeathCharge.GameEvents.OnGameEvent_charger_carry_end = ::EventLib.OnDeathCharge.GameEvents.OnGameEvent_charger_carry_end.bindenv(::EventLib.OnDeathCharge);

::EventLib.OnSpawn.Charger.EventLib_OnDeathCharge <- function (player, playerid)
{
	if (playerid in this._IsFlying)
		delete this._IsFlying[playerid];
	if (playerid in this._IsCarriedOnDeath)
		delete this._IsCarriedOnDeath[playerid];
	if (playerid in this._HighestPos)
		delete this._HighestPos[playerid];
	if (playerid in this._LowestPos)
		delete this._LowestPos[playerid];
	if (playerid in this._ChargeStartPosition)
		delete this._ChargeStartPosition[playerid];
	if (playerid in this._DamageType)
		delete this._DamageType[playerid];
}.bindenv(::EventLib.OnDeathCharge)

::EventLib.OnAbilityUse.Charger.EventLib_OnDeathCharge <- function (player, playerid)
{
	this._ChargeStartPosition[playerid] <- player.GetOrigin();
}.bindenv(::EventLib.OnDeathCharge)

::EventLib.OnDeath_Pre.Survivor.EventLib_OnDeathCharge <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	this._DamageType[VictimID] <- DamageType;
	
	local Charger = NetProps.GetPropEntity(Victim, "m_carryAttacker");
	if(!Charger)
	{
		foreach(atk, vic in this._IsCarriedOnDeath)
		{
			if(vic == Victim)
			{
				Charger = GetPlayerFromUserID(atk);
				delete this._IsCarriedOnDeath[atk];
				break;
			}
		}
	}
	
	if (!Charger)
		return;
	
	local ChargerID = Charger.GetPlayerUserId();
	local StartPosition = ChargerID in this._ChargeStartPosition ? this._ChargeStartPosition[ChargerID] : Vector(0,0,0);
	local EndPosition = Charger.GetOrigin();
	
	foreach(func in this.Charger_Carry)
		func(Charger, ChargerID, Victim, VictimID, StartPosition, EndPosition, DamageType, false);
}.bindenv(::EventLib.OnDeathCharge)

__CollectEventCallbacks(::EventLib.OnDeathCharge.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);