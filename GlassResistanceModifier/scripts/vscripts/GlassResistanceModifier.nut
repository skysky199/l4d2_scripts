/*
	Glass Resistance Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage");

::GlassResistanceModifier <-
{
	Settings = 
	{
		ForceBreak = false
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
		local table = HelperLib.LoadTable("GlassResistanceModifier/Settings");
		
		if(table == null)
		{
			local Array = 
			[
				"ForceBreak = false"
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
			
			HelperLib.SaveTable("GlassResistanceModifier/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in table)
			{
				if (setting in GlassResistanceModifier.Settings)
					GlassResistanceModifier.Settings[setting] = val;
			}
		}
		
		GlassResistanceModifier.Settings.ForceBreak = !!GlassResistanceModifier.Settings.ForceBreak;
		
		
		if(GlassResistanceModifier.Settings.Burn > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(DamageType & DMG_BURN)
					return GlassResistanceModifier.Settings.Burn;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Explosion > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(DamageType & (DMG_BLAST|DMG_STUMBLE))
					return GlassResistanceModifier.Settings.Explosion;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Shove > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.IsSurvivor())
					return GlassResistanceModifier.Settings.Shove;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Bullet > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(DamageType & DMG_BULLET)
					return GlassResistanceModifier.Settings.Bullet;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Melee > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(DamageType & DMG_MELEE)
					return GlassResistanceModifier.Settings.Melee;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Smoker > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 1)
					return GlassResistanceModifier.Settings.Smoker;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Boomer > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 2)
					return GlassResistanceModifier.Settings.Boomer;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Hunter > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 3)
					return GlassResistanceModifier.Settings.Hunter;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Spitter > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 4)
					return GlassResistanceModifier.Settings.Spitter;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Jockey > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 5)
					return GlassResistanceModifier.Settings.Jockey;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Charger > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 6)
					return GlassResistanceModifier.Settings.Charger;
				return 0;
			}
			
			Funcs.append(func);
		}
		if(GlassResistanceModifier.Settings.Tank > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerPlayer)
					return 0;
					
				if(DamageType == DMG_CLUB && AttackerPlayer.GetZombieType() == 8)
					return GlassResistanceModifier.Settings.Tank;
				return 0;
			}
			
			Funcs.append(func);
		}
		
		if(GlassResistanceModifier.Settings.Common > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerEntity)
					return 0;
					
				if(AttackerEntity.GetClassname() == "infected")
					return GlassResistanceModifier.Settings.Common;
				return 0;
			}
			
			Funcs.append(func);
		}
		
		if(GlassResistanceModifier.Settings.Witch > 0)
		{
			local func = function(Victim, AttackerPlayer, AttackerEntity, DamageType)
			{
				if(!AttackerEntity)
					return 0;
				
				if(AttackerEntity.GetClassname() == "witch")
					return GlassResistanceModifier.Settings.Witch;
				return 0;
			};
			
			Funcs.append(func);
		}
		
		delete LoadSettings;
	}
	
	Funcs = []
}


::GlassResistanceModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		GlassResistanceModifier.LoadSettings();
		
		GlassResistanceModifierEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
}

__CollectEventCallbacks(::GlassResistanceModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnTakeDamage::Entity::GlassResistanceModifier (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(Victim.GetClassname() == "func_breakable")
	{
		local Health = Victim.GetHealth();
		if(Health <= 0)
			return;
		if(NetProps.GetPropInt(Victim, "m_Material") != 0)
			return;
		
		foreach(idx, func in GlassResistanceModifier.Funcs)
		{
			switch (func(Victim, AttackerPlayer, AttackerEntity, DamageType))
			{
				case 1:
				{
					damagetable.DamageDone = Health;
					
					if(GlassResistanceModifier.Settings.ForceBreak)
						DoEntFire("!self", "Break", "", 0.01, null, Victim);
					break;
				}
				case 2:
				{
					damagetable.DamageDone = -1.0;
					break;
				}
			}
		}
	}
}