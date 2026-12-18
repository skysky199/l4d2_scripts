/*
	Event Lib - OnRockKilled by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnRockKilled" in ::EventLib)
	return;
	
IncludeScript("EventLib/OnTakeDamage");

::EventLib.OnRockKilled <-
{
	Tank = {}
	
	_LastHit = {} //Rock last hit by what and the owner tank
	_HasRockKilled = {} //Rock has already been killed, to prevent multiple prints
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._LastHit.clear();
			this._HasRockKilled.clear();
		}
		
		OnGameEvent_tank_rock_killed = function (params)
		{
			if (!("userid" in params))
				return;
			
			local userid = params.userid;
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			if(userid in this._LastHit)
			{
				local HitTable = this._LastHit[userid];
				delete this._LastHit[userid];
				
				local rockindex = HitTable._RockIndex;
				
				this._HasRockKilled[rockindex] <- true;
				
				DoEntFire("!self", "RunScriptCode", format("if(%d in ::EventLib.OnRockKilled._HasRockKilled){delete ::EventLib.OnRockKilled._HasRockKilled[%d];}", rockindex, rockindex), 0.1, null, Entities.First());
				
				local Rock = HitTable._Rock;
				local Owner = HitTable._Owner;
				local DamageType = HitTable._DamageType;
				local Weapon = HitTable._Weapon;
				
				foreach(func in this.Tank)
					func(Player, userid, Rock, Owner, DamageType, Weapon);
			}
			else if(!(userid in this._HasRockKilled))//OnTakeDamage is not called.
			{
				this._HasRockKilled[userid] <- true;
				
				DoEntFire("!self", "RunScriptCode", format("if(%d in ::EventLib.OnRockKilled._HasRockKilled){delete ::EventLib.OnRockKilled._HasRockKilled[%d];}", userid, userid), 0.01, null, Entities.First());
				
				foreach(func in this.Tank)
					func(Player, userid, null, null, 0, null);
			}
		}
	}
}//OnRockKilled End

::EventLib.OnRockKilled.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnRockKilled.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnRockKilled);
::EventLib.OnRockKilled.GameEvents.OnGameEvent_tank_rock_killed = ::EventLib.OnRockKilled.GameEvents.OnGameEvent_tank_rock_killed.bindenv(::EventLib.OnRockKilled);

::EventLib.OnTakeDamage.Entity.EventLib_OnRockKilled <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!AttackerPlayer)
		return;
	
	if (VictimID in this._HasRockKilled)
		return;
	
	local Classname = Victim.GetClassname();
	
	if (Classname != "tank_rock")
		return;
	
	if(!Weapon)
		Weapon = Inflictor;
	
	this._LastHit <-
	{
		[AttackerID] =
		{
			_DamageType = DamageType,
			_Weapon = Weapon,
			_Rock = Victim,
			_RockIndex = VictimID,
			_Owner = NetProps.GetPropEntity(Victim, "m_hThrower")
		}
	}
}.bindenv(::EventLib.OnRockKilled)

__CollectEventCallbacks(::EventLib.OnRockKilled.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);