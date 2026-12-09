/*
	Event Lib - OnGiveDamage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnGiveDamage" in ::EventLib)
	return;

::EventLib.OnGiveDamage <- 
{
	_HasAnyFunction = true
	
	Smoker = {}
	Boomer = {}
	Hunter = {}
	Spitter = {}
	Jockey = {}
	Charger = {}
	Witch = {}
	Tank = {}
	Common = {}
	Survivor = {}
	L4D1Survivor = {}
	Entity = {}
	
	Specials_Tank = {} //Smoker, Boomer, Hunter, Spitter, Jockey, Charger, and Tank
	Specials = {} //Smoker, Boomer, Hunter, Spitter, Jockey, and Charger
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this.Cache._GiveDamage_Weapon.clear();
			this.Cache._GiveDamage_DamagePosition.clear();
			
			DoEntFire("!self", "RunScriptCode", @"
			local scope = ::EventLib.OnGiveDamage;
			local groups = 
			[
				scope.Smoker, scope.Boomer, scope.Hunter, scope.Spitter, scope.Jockey, scope.Charger,
				scope.Witch, scope.Tank, scope.Common, scope.Survivor, scope.L4D1Survivor, scope.Entity,
				scope.Specials_Tank, scope.Specials,
			];
			
			scope._HasAnyFunction <- false;
			foreach (group in groups)
			{
				if (group.len() > 0)
				{
					scope._HasAnyFunction = true;
					break;
				}
			}
			", 2.0, null, Entities.First());
		}
		
		OnGameEvent_player_spawn = function (params)
		{
			if(!this.OnGiveDamage._HasAnyFunction)
				return;
			
			local userid = params.userid;
			
			this.Cache._GiveDamage_Weapon[userid] <- null;
			this.Cache._GiveDamage_DamagePosition[userid] <- Vector(0,0,0);
		}
		OnGameEvent_player_bot_replace = function (params)
		{
			if(!this.OnGiveDamage._HasAnyFunction)
				return;
			
			local player = params.player;
			local bot = params.bot;
			
			if (player in this.Cache._GiveDamage_Weapon)
			{
				this.Cache._GiveDamage_Weapon[bot] <- this.Cache._GiveDamage_Weapon[player];
				delete this.Cache._GiveDamage_Weapon[player];
			}
			if (player in this.Cache._GiveDamage_DamagePosition)
			{
				this.Cache._GiveDamage_DamagePosition[bot] <- this.Cache._GiveDamage_DamagePosition[player];
				delete this.Cache._GiveDamage_DamagePosition[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			if(!this.OnGiveDamage._HasAnyFunction)
				return;
			
			local player = params.player;
			local bot = params.bot;
			
			if (bot in this.Cache._GiveDamage_Weapon)
			{
				this.Cache._GiveDamage_Weapon[player] <- this.Cache._GiveDamage_Weapon[bot];
				delete this.Cache._GiveDamage_Weapon[bot];
			}
			if (bot in this.Cache._GiveDamage_DamagePosition)
			{
				this.Cache._GiveDamage_DamagePosition[player] <- this.Cache._GiveDamage_DamagePosition[bot];
				delete this.Cache._GiveDamage_DamagePosition[bot];
			}
		}
	}
	
	RootFunc = function (damageTable)
	{
		if(!this.OnGiveDamage._HasAnyFunction)
			return;
		
		local Attacker = damageTable.Attacker;
		
		if (!Attacker)
			return true;
		
		local Victim = damageTable.Victim;
		local Inflictor = damageTable.Inflictor;
		local DamageDone = damageTable.DamageDone;
		local DamageType = damageTable.DamageType;
		local Weapon = damageTable.Weapon;
		local Location = damageTable.Location;
		
		local VictimID = 0;
		if(Victim)
		{
			if(Victim.IsPlayer())
				VictimID = Victim.GetPlayerUserId();
			else
				VictimID = Victim.GetEntityIndex();
		}
		
		local Classname = Attacker.GetClassname();
		
		switch(Classname)
		{
			case "player":
			{
				local AttackerID = Attacker.GetPlayerUserId();
					
				this.Cache._GiveDamage_Weapon[AttackerID] <- Weapon;
				this.Cache._GiveDamage_DamagePosition[AttackerID] <- Location;
				
				switch(Attacker.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
				{
					case 1:
					{
						foreach(func in this.OnGiveDamage.Specials_Tank)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Specials)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Smoker)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 2:
					{
						foreach(func in this.OnGiveDamage.Specials_Tank)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Specials)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Boomer)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 3:
					{
						foreach(func in this.OnGiveDamage.Specials_Tank)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Specials)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Hunter)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 4:
					{
						foreach(func in this.OnGiveDamage.Specials_Tank)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Specials)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Spitter)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 5:
					{
						foreach(func in this.OnGiveDamage.Specials_Tank)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Specials)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Jockey)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 6:
					{
						foreach(func in this.OnGiveDamage.Specials_Tank)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Specials)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Charger)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 8:
					{
						foreach(func in this.OnGiveDamage.Specials_Tank)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnGiveDamage.Tank)
							func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 9:
					{
						if (NetProps.GetPropInt(Attacker, "m_iTeamNum") == 2)
						{
							foreach(func in this.OnGiveDamage.Survivor)
								func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						}
						else
						{
							foreach(func in this.OnGiveDamage.L4D1Survivor)
								func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						}
						break;
					}
					default:
						return true;
				}
				
				break;
			}
			case "infected":
			{
				local AttackerID = Attacker.GetEntityIndex();
				
				foreach(func in this.OnGiveDamage.Common)
					func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
				break;
			}
			case "witch":
			{
				local AttackerID = Attacker.GetEntityIndex();
				
				foreach(func in this.OnGiveDamage.Witch)
					func(Attacker, AttackerID, Victim, VictimID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
				break;
			}
		}
		
		if (damageTable.DamageDone < 0.0)
		{
			damageTable.DamageDone = 0.0;
			return false;
		}
		return true;
	}
}//OnGiveDamage End

::EventLib.OnGiveDamage.RootFunc = ::EventLib.OnGiveDamage.RootFunc.bindenv(::EventLib);
::EventLib.OnGiveDamage.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnGiveDamage.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib);
::EventLib.OnGiveDamage.GameEvents.OnGameEvent_player_spawn = ::EventLib.OnGiveDamage.GameEvents.OnGameEvent_player_spawn.bindenv(::EventLib);
::EventLib.OnGiveDamage.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnGiveDamage.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib);
::EventLib.OnGiveDamage.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnGiveDamage.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib);

__CollectEventCallbacks(::EventLib.OnGiveDamage.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);