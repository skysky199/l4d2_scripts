/*
	Door Resistance Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnFinaleStart");

::DoorResistanceModifier <-
{
	Settings = 
	{
		RealismWitch = false
		Situation = 0
		Bullet = 0
		Burn = 0
		Explosion = 0
		Shove = 0
		Melee = 0
		Smoker = 0
		Boomer = 0
		Hunter = 0
		Spitter = 0
		Jockey = 0
		Charger = 0
		Witch = 0
		Tank = 0
		Common = 0
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("DoorResistanceModifier/Settings");
		
		if(table == null)
		{
			local Array = 
			[
				"RealismWitch = false"
				"Situation = 0"
				"Bullet = 0"
				"Burn = 0"
				"Explosion = 0"
				"Shove = 0"
				"Melee = 0"
				"Smoker = 0"
				"Boomer = 0"
				"Hunter = 0"
				"Spitter = 0"
				"Jockey = 0"
				"Charger = 0"
				"Witch = 0"
				"Tank = 0"
				"Common = 0"
			]
			
			HelperLib.SaveTable("DoorResistanceModifier/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in table)
			{
				if (setting in DoorResistanceModifier.Settings)
					DoorResistanceModifier.Settings[setting] = val;
			}
		}
			
		if(DoorResistanceModifier.Settings.Burn > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(DamageType & DMG_BURN)
					return this.Burn;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Explosion > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(DamageType & DMG_BLAST)
					return this.Explosion;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Shove > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.IsSurvivor())
					return this.Shove;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Bullet > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(DamageType & DMG_BULLET)
					return this.Bullet;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Melee > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(DamageType & DMG_MELEE)
					return this.Melee;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Smoker > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 1)
					return this.Smoker;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Boomer > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 2)
					return this.Boomer;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Hunter > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 3)
					return this.Hunter;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Spitter > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 4)
					return this.Spitter;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Jockey > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 5)
					return this.Jockey;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Charger > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 6)
					return this.Charger;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		if(DoorResistanceModifier.Settings.Tank > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 8)
					return this.Tank;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		
		if(DoorResistanceModifier.Settings.Common > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerEntity)
					return 0;
					
				if(AttackerEntity.GetClassname() == "infected")
					return this.Common;
				return 0;
			}.bindenv(::DoorResistanceModifier.Settings)
			
			Funcs.append(func);
		}
		
		if(DoorResistanceModifier.Settings.Witch > 0)
		{
			local func = null;
			
			if(DoorResistanceModifier.Settings.Witch == 2)
			{
				func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
				{
					if(!AttackerEntity)
						return 0;
					
					if(AttackerEntity.GetClassname() == "witch")
						return 2;
					return 0;
				}
			}
			else if(Director.GetGameModeBase() == "realism")
			{
				if (DoorResistanceModifier.Settings.RealismWitch)
				{
					func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
					{
						if(!AttackerEntity)
							return 0;
						
						if(AttackerEntity.GetClassname() == "witch")
						{
							Victim.TakeDamage(Victim.GetMaxHealth(), 0, null);
							return 1;
						}
						return 0;
					}
				}
				else
				{
					func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
					{
						if(!AttackerEntity)
							return 0;
						
						if(AttackerEntity.GetClassname() == "witch" && GetDifficulty() == 0)
							return 1;
						return 0;
					}
				}
			}
			
			if(func == null)
			{
				func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
				{
					if(!AttackerEntity)
						return 0;
					
					if(AttackerEntity.GetClassname() == "witch")
						return 1;
					return 0;
				}
			}
			
			Funcs.append(func);
		}
		else if (DoorResistanceModifier.Settings.RealismWitch && Director.GetGameModeBase() == "realism")
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerEntity)
					return 0;
				
				if(AttackerEntity.GetClassname() == "witch")
				{
					Victim.TakeDamage(Victim.GetMaxHealth(), 0, null);
					return 1;
				}
				return 0;
			}
			
			Funcs.append(func);
		}
		
		delete LoadSettings;
	}
	
	Funcs = []
}

::DoorResistanceModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DoorResistanceModifier.LoadSettings();
		
		if("DoorResistanceModifier" in EventLib.OnFinaleStart.Scanner)
			delete EventLib.OnFinaleStart.Scanner.DoorResistanceModifier;
		
		if("DoorResistanceModifier" in EventLib.OnTakeDamage.Entity)
			delete EventLib.OnTakeDamage.Entity.DoorResistanceModifier;
		
		if(DoorResistanceModifier.Funcs.len())
		{
			switch (DoorResistanceModifier.Settings.Situation)
			{
				case 1:
				{
					EventLib.OnTakeDamage.Entity.DoorResistanceModifier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
					{
						if(!DamageType || !Damage)
							return;
						
						local classname = Victim.GetClassname();
						if(classname != "prop_door_rotating")
							return;
						if(Victim.GetHealth() <= 0)
							return;
						
						foreach(idx, func in this.Funcs)
						{
							switch (func(Victim, AttackerPlayer, AttackerEntity, DamageType))
							{
								case 1:
								{
									damagetable.DamageDone = Victim.GetMaxHealth();
									break;
								}
								case 2:
								{
									damagetable.DamageDone = -1.0;
									break;
								}
							}
						}
					}.bindenv(::DoorResistanceModifier)
					
					EventLib.OnFinaleStart.Scanner.DoorResistanceModifier <- function()
					{
						if("DoorResistanceModifier" in EventLib.OnTakeDamage.Entity)
							delete EventLib.OnTakeDamage.Entity.DoorResistanceModifier;
						delete ::DoorResistanceModifier;
					}
					
					break;
				}
				case 2:
				{
					EventLib.OnFinaleStart.Scanner.DoorResistanceModifier <- function()
					{
						EventLib.OnTakeDamage.Entity.DoorResistanceModifier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
						{
							if(!DamageType || !Damage)
								return;
							
							local classname = Victim.GetClassname();
							if(classname != "prop_door_rotating")
								return;
							if(Victim.GetHealth() <= 0)
								return;
							
							foreach(idx, func in this.Funcs)
							{
								switch (func(Victim, AttackerPlayer, AttackerEntity, DamageType))
								{
									case 1:
									{
										damagetable.DamageDone = Victim.GetMaxHealth();
										break;
									}
									case 2:
									{
										damagetable.DamageDone = -1.0;
										break;
									}
								}
							}
						}.bindenv(::DoorResistanceModifier)
					}
					
					if("DoorResistanceModifier" in EventLib.OnTakeDamage.Entity)
						delete EventLib.OnTakeDamage.Entity.DoorResistanceModifier;
					
					break;
				}
				default:
				{
					EventLib.OnTakeDamage.Entity.DoorResistanceModifier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
					{
						if(!DamageType || !Damage)
							return;
						
						local classname = Victim.GetClassname();
						if(classname != "prop_door_rotating")
							return;
						if(Victim.GetHealth() <= 0)
							return;
						
						foreach(idx, func in this.Funcs)
						{
							switch (func(Victim, AttackerPlayer, AttackerEntity, DamageType))
							{
								case 1:
								{
									damagetable.DamageDone = Victim.GetMaxHealth();
									break;
								}
								case 2:
								{
									damagetable.DamageDone = -1.0;
									break;
								}
							}
						}
					}.bindenv(::DoorResistanceModifier)
				}
			}
		}
		else
		{
			delete ::DoorResistanceModifier;
		}
		
		delete ::DoorResistanceModifierEvents;
	}
}

__CollectEventCallbacks(::DoorResistanceModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);