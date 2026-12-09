/*
	Event Lib - OnTakeDamage by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnTakeDamage" in ::EventLib)
	return;

::EventLib.OnTakeDamage <- 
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
			this.Cache._TakeDamage_Weapon.clear();
			this.Cache._TakeDamage_Inflictor.clear();
			this.Cache._TakeDamage_Health.clear();
			this.Cache._TakeDamage_TempHealth.clear();
			this.Cache._TakeDamage_DamagePosition.clear();
			
			DoEntFire("!self", "RunScriptCode", @"
			local scope = ::EventLib.OnTakeDamage;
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
			if(!this.OnTakeDamage._HasAnyFunction)
				return;
			
			local userid = params.userid;
			
			this.Cache._TakeDamage_Weapon[userid] <- null;
			this.Cache._TakeDamage_Inflictor[userid] <- null;
			this.Cache._TakeDamage_Health[userid] <- 0;
			this.Cache._TakeDamage_TempHealth[userid] <- 0.0;
			this.Cache._TakeDamage_DamagePosition[userid] <- Vector(0,0,0);
		}
		OnGameEvent_player_bot_replace = function (params)
		{
			if(!this.OnTakeDamage._HasAnyFunction)
				return;
			
			local bot = params.bot;
			local player = params.player;
			
			if (player in this.Cache._TakeDamage_Weapon)
			{
				this.Cache._TakeDamage_Weapon[bot] <- this.Cache._TakeDamage_Weapon[player];
				delete this.Cache._TakeDamage_Weapon[player];
			}
			if (player in this.Cache._TakeDamage_Inflictor)
			{
				this.Cache._TakeDamage_Inflictor[bot] <- this.Cache._TakeDamage_Inflictor[player];
				delete this.Cache._TakeDamage_Inflictor[player];
			}
			if (player in this.Cache._TakeDamage_Health)
			{
				this.Cache._TakeDamage_Health[bot] <- this.Cache._TakeDamage_Health[player];
				delete this.Cache._TakeDamage_Health[player];
			}
			if (player in this.Cache._TakeDamage_TempHealth)
			{
				this.Cache._TakeDamage_TempHealth[bot] <- this.Cache._TakeDamage_TempHealth[player];
				delete this.Cache._TakeDamage_TempHealth[player];
			}
			if (player in this.Cache._TakeDamage_DamagePosition)
			{
				this.Cache._TakeDamage_DamagePosition[bot] <- this.Cache._TakeDamage_DamagePosition[player];
				delete this.Cache._TakeDamage_DamagePosition[player];
			}
		}
		OnGameEvent_bot_player_replace = function (params)
		{
			if(!this.OnTakeDamage._HasAnyFunction)
				return;
			
			local bot = params.bot;
			local player = params.player;
			
			if (bot in this.Cache._TakeDamage_Weapon)
			{
				this.Cache._TakeDamage_Weapon[player] <- this.Cache._TakeDamage_Weapon[bot];
				delete this.Cache._TakeDamage_Weapon[bot];
			}
			if (bot in this.Cache._TakeDamage_Inflictor)
			{
				this.Cache._TakeDamage_Inflictor[player] <- this.Cache._TakeDamage_Inflictor[bot];
				delete this.Cache._TakeDamage_Inflictor[bot];
			}
			if (bot in this.Cache._TakeDamage_Health)
			{
				this.Cache._TakeDamage_Health[player] <- this.Cache._TakeDamage_Health[bot];
				delete this.Cache._TakeDamage_Health[bot];
			}
			if (bot in this.Cache._TakeDamage_TempHealth)
			{
				this.Cache._TakeDamage_TempHealth[player] <- this.Cache._TakeDamage_TempHealth[bot];
				delete this.Cache._TakeDamage_TempHealth[bot];
			}
			if (bot in this.Cache._TakeDamage_DamagePosition)
			{
				this.Cache._TakeDamage_DamagePosition[player] <- this.Cache._TakeDamage_DamagePosition[bot];
				delete this.Cache._TakeDamage_DamagePosition[bot];
			}
		}
	}
	
	RootFunc = function (damageTable)
	{
		if(!this.OnTakeDamage._HasAnyFunction)
			return true;
		
		local Victim = damageTable.Victim;
		
		if (!Victim)
			return true;
			
		local Inflictor = damageTable.Inflictor;
		local DamageDone = damageTable.DamageDone;
		local DamageType = damageTable.DamageType;
		local Weapon = damageTable.Weapon;
		local Location = damageTable.Location;
		
		local Attacker = damageTable.Attacker
		local AttackerPlayer = null;
		local AttackerEntity = null;
		local AttackerID = 0;
		if(Attacker)
		{
			if(Attacker.IsPlayer())
			{
				AttackerPlayer = Attacker;
				AttackerID = Attacker.GetPlayerUserId();
			}
			else
			{
				AttackerEntity = Attacker;
				AttackerID = Attacker.GetEntityIndex();
			}
		}
		
		local Classname = Victim.GetClassname();
		
		switch(Classname)
		{
			case "player":
			{
				local VictimID = Victim.GetPlayerUserId();
				
				this.Cache._TakeDamage_Weapon[VictimID] <- Weapon;
				this.Cache._TakeDamage_Inflictor[VictimID] <- Inflictor;
				this.Cache._TakeDamage_DamagePosition[VictimID] <- Location;
				
				switch(Victim.GetZombieType())//Smoker = 1, Boomer = 2, Hunter = 3, Spitter = 4, Jockey = 5, Charger = 6, Witch = 7, Tank = 8, Survivor = 9
				{
					case 1:
					{
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						
						foreach(func in this.OnTakeDamage.Specials_Tank)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Specials)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Smoker)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 2:
					{
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						
						foreach(func in this.OnTakeDamage.Specials_Tank)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Specials)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Boomer)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 3:
					{
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						
						foreach(func in this.OnTakeDamage.Specials_Tank)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Specials)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Hunter)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 4:
					{
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						
						foreach(func in this.OnTakeDamage.Specials_Tank)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Specials)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Spitter)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 5:
					{
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						
						foreach(func in this.OnTakeDamage.Specials_Tank)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Specials)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Jockey)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 6:
					{
						this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
						
						foreach(func in this.OnTakeDamage.Specials_Tank)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Specials)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Charger)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 8:
					{
						if(!Victim.IsIncapacitated())
							this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
							
						foreach(func in this.OnTakeDamage.Specials_Tank)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						
						foreach(func in this.OnTakeDamage.Tank)
							func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						break;
					}
					case 9:
					{
						if (NetProps.GetPropInt(Victim, "m_iTeamNum") == 2)
						{
							this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
							if("GetHealthBuffer" in Victim)
								this.Cache._TakeDamage_TempHealth[VictimID] <- Victim.GetHealthBuffer();
							else
								this.Cache._TakeDamage_TempHealth[VictimID] <- 0.0;
							
							foreach(func in this.OnTakeDamage.Survivor)
								func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
						}
						else
						{
							this.Cache._TakeDamage_Health[VictimID] <- Victim.GetHealth();
							if("GetHealthBuffer" in Victim)
								this.Cache._TakeDamage_TempHealth[VictimID] <- Victim.GetHealthBuffer();
							else
								this.Cache._TakeDamage_TempHealth[VictimID] <- 0.0;
							
							foreach(func in this.OnTakeDamage.L4D1Survivor)
								func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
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
				local VictimID = Victim.GetEntityIndex();
				
				foreach(func in this.OnTakeDamage.Common)
					func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
				break;
			}
			case "witch":
			{
				local VictimID = Victim.GetEntityIndex();
				
				foreach(func in this.OnTakeDamage.Witch)
					func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
				break;
			}
			default:
			{
				local VictimID = Victim.GetEntityIndex();
				
				foreach(func in this.OnTakeDamage.Entity)
					func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, DamageDone, DamageType, Weapon, Location, damageTable);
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
}//OnTakeDamage End

::EventLib.OnTakeDamage.RootFunc = ::EventLib.OnTakeDamage.RootFunc.bindenv(::EventLib);
::EventLib.OnTakeDamage.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnTakeDamage.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib);
::EventLib.OnTakeDamage.GameEvents.OnGameEvent_player_spawn = ::EventLib.OnTakeDamage.GameEvents.OnGameEvent_player_spawn.bindenv(::EventLib);
::EventLib.OnTakeDamage.GameEvents.OnGameEvent_player_bot_replace = ::EventLib.OnTakeDamage.GameEvents.OnGameEvent_player_bot_replace.bindenv(::EventLib);
::EventLib.OnTakeDamage.GameEvents.OnGameEvent_bot_player_replace = ::EventLib.OnTakeDamage.GameEvents.OnGameEvent_bot_player_replace.bindenv(::EventLib);

__CollectEventCallbacks(::EventLib.OnTakeDamage.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);