/*
	Event Lib - OnTriggerCarAlarm by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnTriggerCarAlarm" in ::EventLib)
	return;

IncludeScript("EventLib/OnTakeDamage");

::EventLib.OnTriggerCarAlarm <-
{
	Smoker = {}
	Hunter = {}
	Jockey = {}
	Charger = {}
	Boomer = {}
	Bomb = {}
	Shove = {}
	Bullet = {}
	Melee = {}
	Other = {}
	
	_LastHitTable = {} //Who hit a car with alarm, including damagetype, inflictor, and weapon.
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._LastHitTable.clear();
		}
		
		OnGameEvent_player_bot_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (player in this._LastHitTable)
			{
				this._LastHitTable[bot] <- this._LastHitTable[player];
				delete this._LastHitTable[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this._LastHitTable)
			{
				this._LastHitTable[player] <- this._LastHitTable[bot];
				delete this._LastHitTable[bot];
			}
		}
		
		OnGameEvent_triggered_car_alarm = function (params)
		{
			local userid = params.userid;
			local Player = GetPlayerFromUserID(userid);
			if(!Player)
				return;
			
			local Attacker;
			local AttackerID = 0;
			
			Attacker = NetProps.GetPropEntity(Player, "m_carryAttacker");
			if(Attacker)
			{
				AttackerID = Attacker.GetPlayerUserId();
				foreach(func in this.Charger)
					func(Player, userid, Attacker, AttackerID);
				return;
			}
			
			Attacker = NetProps.GetPropEntity(Player, "m_pummelAttacker");
			if(Attacker)
			{
				AttackerID = Attacker.GetPlayerUserId();
				foreach(func in this.Charger)
					func(Player, userid, Attacker, AttackerID);
				return;
			}
			
			Attacker = NetProps.GetPropEntity(Player, "m_pounceAttacker");
			if(Attacker)
			{
				AttackerID = Attacker.GetPlayerUserId();
				foreach(func in this.Hunter)
					func(Player, userid, Attacker, AttackerID);
				return;
			}
			
			Attacker = NetProps.GetPropEntity(Player, "m_tongueOwner");
			if(Attacker)
			{
				AttackerID = Attacker.GetPlayerUserId();
				foreach(func in this.Smoker)
					func(Player, userid, Attacker, AttackerID);
				return;
			}
			
			Attacker = NetProps.GetPropEntity(Player, "m_jockeyAttacker");
			if(Attacker)
			{
				AttackerID = Attacker.GetPlayerUserId();
				foreach(func in this.Jockey)
					func(Player, userid, Attacker, AttackerID);
				return;
			}
			
			if(userid in this._LastHitTable)
			{
				local HitTable = this._LastHitTable[userid];
				
				local t = HitTable._Time
				if(Time() - t > 0.05)
				{
					delete this._LastHitTable[userid];
					
					foreach(func in this.Other)
						func(Player, userid, Player, userid, null, 0);
					
					return;
				}
				
				local Inflictor = HitTable._Inflictor;
				
				if(Inflictor.IsValid())
				{
					local Weapon = HitTable._Weapon;
					local DamageType = HitTable._DamageType;
					
					local IsBoomer = false;
					local AttackerID = 0;
					if(Inflictor.IsPlayer())
					{
						if(Inflictor.GetZombieType() == 2)
							IsBoomer = true;
						AttackerID = Inflictor.GetPlayerUserId();
					}
					else
					{
						AttackerID = Inflictor.GetEntityIndex();
					}
		
					if(IsBoomer)
					{
						foreach(func in this.Boomer)
							func(Player, userid, Inflictor, AttackerID, Weapon, DamageType);
					}//DMG_BLAST, DMG_BULLET
					else if (DamageType & 64 && !(DamageType & 2))//any bomb, incluging GL
					{
						foreach(func in this.Bomb)
							func(Player, userid, Inflictor, AttackerID, Weapon, DamageType);
					}//DMG_BULLET
					else if (DamageType & 2)
					{
						foreach(func in this.Bullet)
							func(Player, userid, Inflictor, AttackerID, Weapon, DamageType);
					}//(DMG_MELEE|DMG_DISSOLVE)
					else if (DamageType & 69206016)
					{
						foreach(func in this.Melee)
							func(Player, userid, Inflictor, AttackerID, Weapon, DamageType);
					}//DMG_CLUB
					else if (DamageType & 128)
					{
						foreach(func in this.Shove)
							func(Player, userid, Inflictor, AttackerID, Weapon, DamageType);
					}
					else
					{
						foreach(func in this.Other)
							func(Player, userid, Inflictor, AttackerID, Weapon, DamageType);
					}
					delete this._LastHitTable[userid];
					return;
				}
			}
			
			foreach(func in this.Other)
				func(Player, userid, Player, userid, null, 0);
		}
	}
}//OnTriggerCarAlarm End

::EventLib.OnTriggerCarAlarm.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnTriggerCarAlarm.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnTriggerCarAlarm);
::EventLib.OnTriggerCarAlarm.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnTriggerCarAlarm.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib.OnTriggerCarAlarm);
::EventLib.OnTriggerCarAlarm.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnTriggerCarAlarm.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib.OnTriggerCarAlarm);
::EventLib.OnTriggerCarAlarm.GameEvents.OnGameEvent_triggered_car_alarm = ::EventLib.OnTriggerCarAlarm.GameEvents.OnGameEvent_triggered_car_alarm.bindenv(::EventLib.OnTriggerCarAlarm);

::EventLib.OnTakeDamage.Entity.EventLib_OnTriggerCarAlarm <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!AttackerPlayer || !Inflictor)
		return;
	if (!AttackerPlayer.IsSurvivor())
		return;
	
	local Classname = Victim.GetClassname();
	
	if (Classname.find("_car_") == null) // prop_car_glass and prop_car_alarm
		return;
		
	this._LastHitTable <-
	{
		[AttackerID] =
		{
			_DamageType = DamageType,
			_Inflictor = Inflictor,
			_Weapon = Weapon,
			_Time = Time()
		}
	}
}.bindenv(::EventLib.OnTriggerCarAlarm)

__CollectEventCallbacks(::EventLib.OnTriggerCarAlarm.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);