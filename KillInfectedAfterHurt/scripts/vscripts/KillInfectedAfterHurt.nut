/*
	Kill Infected After Hurt by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnDeath");

::KillInfectedAfterHurt <-
{
	/*
		1 = incap
		2 = death
		4 = hurt
		8 = hurt but no damage
	*/
	Settings = 
	{
		Smoker	= 1
		Boomer	= 1
		Hunter	= 1
		Spitter	= 1
		Jockey	= 1
		Charger	= 1
		Witch	= 0
		Tank	= 0
		Common	= 0
	}
	
	Incap = {}
	Death = {}
	Hurt = {}
	NoDamage = {}
	
	KillPlayer = function (Player)
	{
		if(Player.IsValid())
		{
			HelperLib.KillPlayer(Player);
			if(HelperLib.IsPlayerAlive(Player))
				TimerLib.AddTimer(0.1, KillInfectedAfterHurt.KillPlayer, Player);
		}
		return false;
	}
	KillEntity = function (Entity)
	{
		if(Entity.IsValid())
		{
			HelperLib.KillInfected(Entity);
			if(HelperLib.IsAlive(Entity))
				TimerLib.AddTimer(0.1, KillInfectedAfterHurt.KillEntity, Entity);
		}
		return false;
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("KillInfectedAfterHurt/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Smoker	= 1"
				"Boomer	= 1"
				"Hunter	= 1"
				"Spitter	= 1"
				"Jockey	= 1"
				"Charger	= 1"
				"Witch	= 0"
				"Tank	= 0"
				"Common	= 0"
			]
			
			HelperLib.SaveTable("KillInfectedAfterHurt/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in KillInfectedAfterHurt.Settings)
				{
					KillInfectedAfterHurt.Settings[setting] <- value;
				}
			}
		}
		
		if(KillInfectedAfterHurt.Settings.Smoker & 1)
		{
			KillInfectedAfterHurt.Incap.Smoker <- function(Attacker, ZClass)
			{
				if(ZClass == 1)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Smoker & 2)
		{
			KillInfectedAfterHurt.Death.Smoker <- function(Attacker, ZClass)
			{
				if(ZClass == 1)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Smoker & 4)
		{
			KillInfectedAfterHurt.Hurt.Smoker <- function(Attacker, ZClass)
			{
				if(ZClass == 1)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Smoker & 8)
		{
			KillInfectedAfterHurt.NoDamage.Smoker <- function(Attacker, ZClass)
			{
				if(ZClass == 1)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(KillInfectedAfterHurt.Settings.Boomer & 1)
		{
			KillInfectedAfterHurt.Incap.Boomer <- function(Attacker, ZClass)
			{
				if(ZClass == 2)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Boomer & 2)
		{
			KillInfectedAfterHurt.Death.Boomer <- function(Attacker, ZClass)
			{
				if(ZClass == 2)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Boomer & 4)
		{
			KillInfectedAfterHurt.Hurt.Boomer <- function(Attacker, ZClass)
			{
				if(ZClass == 2)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Boomer & 8)
		{
			KillInfectedAfterHurt.NoDamage.Boomer <- function(Attacker, ZClass)
			{
				if(ZClass == 2)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(KillInfectedAfterHurt.Settings.Hunter & 1)
		{
			KillInfectedAfterHurt.Incap.Hunter <- function(Attacker, ZClass)
			{
				if(ZClass == 3)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Hunter & 2)
		{
			KillInfectedAfterHurt.Death.Hunter <- function(Attacker, ZClass)
			{
				if(ZClass == 3)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Hunter & 4)
		{
			KillInfectedAfterHurt.Hurt.Hunter <- function(Attacker, ZClass)
			{
				if(ZClass == 3)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Hunter & 8)
		{
			KillInfectedAfterHurt.NoDamage.Hunter <- function(Attacker, ZClass)
			{
				if(ZClass == 3)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(KillInfectedAfterHurt.Settings.Spitter & 1)
		{
			KillInfectedAfterHurt.Incap.Spitter <- function(Attacker, ZClass)
			{
				if(ZClass == 4)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Spitter & 2)
		{
			KillInfectedAfterHurt.Death.Spitter <- function(Attacker, ZClass)
			{
				if(ZClass == 4)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Spitter & 4)
		{
			KillInfectedAfterHurt.Hurt.Spitter <- function(Attacker, ZClass)
			{
				if(ZClass == 4)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Spitter & 8)
		{
			KillInfectedAfterHurt.NoDamage.Spitter <- function(Attacker, ZClass)
			{
				if(ZClass == 4)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(KillInfectedAfterHurt.Settings.Jockey & 1)
		{
			KillInfectedAfterHurt.Incap.Jockey <- function(Attacker, ZClass)
			{
				if(ZClass == 5)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Jockey & 2)
		{
			KillInfectedAfterHurt.Death.Jockey <- function(Attacker, ZClass)
			{
				if(ZClass == 5)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Jockey & 4)
		{
			KillInfectedAfterHurt.Hurt.Jockey <- function(Attacker, ZClass)
			{
				if(ZClass == 5)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Jockey & 8)
		{
			KillInfectedAfterHurt.NoDamage.Jockey <- function(Attacker, ZClass)
			{
				if(ZClass == 5)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(KillInfectedAfterHurt.Settings.Charger & 1)
		{
			KillInfectedAfterHurt.Incap.Charger <- function(Attacker, ZClass)
			{
				if(ZClass == 6)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Charger & 2)
		{
			KillInfectedAfterHurt.Death.Charger <- function(Attacker, ZClass)
			{
				if(ZClass == 6)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Charger & 4)
		{
			KillInfectedAfterHurt.Hurt.Charger <- function(Attacker, ZClass)
			{
				if(ZClass == 6)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Charger & 8)
		{
			KillInfectedAfterHurt.NoDamage.Charger <- function(Attacker, ZClass)
			{
				if(ZClass == 6)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(KillInfectedAfterHurt.Settings.Witch & 1)
		{
			KillInfectedAfterHurt.Incap.Witch <- function(Attacker, ZClass)
			{
				if(ZClass == 7)
				{
					HelperLib.KillInfected(Attacker);
					
					if(HelperLib.IsAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillEntity, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Witch & 2)
		{
			KillInfectedAfterHurt.Death.Witch <- function(Attacker, ZClass)
			{
				if(ZClass == 7)
				{
					HelperLib.KillInfected(Attacker);
					
					if(HelperLib.IsAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillEntity, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Witch & 4)
		{
			KillInfectedAfterHurt.Hurt.Witch <- function(Attacker, ZClass)
			{
				if(ZClass == 7)
				{
					HelperLib.KillInfected(Attacker);
					
					if(HelperLib.IsAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillEntity, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Witch & 8)
		{
			KillInfectedAfterHurt.NoDamage.Witch <- function(Attacker, ZClass)
			{
				if(ZClass == 7)
				{
					HelperLib.KillInfected(Attacker);
					
					if(HelperLib.IsAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillEntity, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(KillInfectedAfterHurt.Settings.Tank & 1)
		{
			KillInfectedAfterHurt.Incap.Tank <- function(Attacker, ZClass)
			{
				if(ZClass == 8)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Tank & 2)
		{
			KillInfectedAfterHurt.Death.Tank <- function(Attacker, ZClass)
			{
				if(ZClass == 8)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Tank & 4)
		{
			KillInfectedAfterHurt.Hurt.Tank <- function(Attacker, ZClass)
			{
				if(ZClass == 8)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Tank & 8)
		{
			KillInfectedAfterHurt.NoDamage.Tank <- function(Attacker, ZClass)
			{
				if(ZClass == 8)
				{
					HelperLib.KillPlayer(Attacker);
					
					if(HelperLib.IsPlayerAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillPlayer, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(KillInfectedAfterHurt.Settings.Common & 1)
		{
			KillInfectedAfterHurt.Incap.Common <- function(Attacker, ZClass)
			{
				if(ZClass == 0)
				{
					HelperLib.KillInfected(Attacker);
					
					if(HelperLib.IsAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillEntity, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Common & 2)
		{
			KillInfectedAfterHurt.Death.Common <- function(Attacker, ZClass)
			{
				if(ZClass == 0)
				{
					HelperLib.KillInfected(Attacker);
					
					if(HelperLib.IsAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillEntity, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Common & 4)
		{
			KillInfectedAfterHurt.Hurt.Common <- function(Attacker, ZClass)
			{
				if(ZClass == 0)
				{
					HelperLib.KillInfected(Attacker);
					
					if(HelperLib.IsAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillEntity, Attacker);
				}
			}.bindenv(::KillInfectedAfterHurt)
		}
		if(KillInfectedAfterHurt.Settings.Common & 8)
		{
			KillInfectedAfterHurt.NoDamage.Common <- function(Attacker, ZClass)
			{
				if(ZClass == 0)
				{
					HelperLib.KillInfected(Attacker);
					
					if(HelperLib.IsAlive(Attacker))
						TimerLib.AddTimer(0.1, this.KillEntity, Attacker);
					return true;
				}
				return false;
			}.bindenv(::KillInfectedAfterHurt)
		}
		
		if(!KillInfectedAfterHurt.Incap.len())
			::KillInfectedAfterHurtEvents.OnGameEvent_player_incapacitated = function (params){};
		if(!KillInfectedAfterHurt.Death.len())
			delete ::EventLib.OnDeath.Survivor.KillInfectedAfterHurt;
		if(!KillInfectedAfterHurt.Hurt.len())
			delete ::EventLib.OnTakeDamage_Post.Survivor.KillInfectedAfterHurt;
		if(!KillInfectedAfterHurt.NoDamage.len())
			delete ::EventLib.OnTakeDamage.Survivor.KillInfectedAfterHurt;
			
		delete LoadSettings;
	}
}

::KillInfectedAfterHurtEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		KillInfectedAfterHurt.LoadSettings();
		
		KillInfectedAfterHurtEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_incapacitated = function (params)
	{
		if (!("userid" in params))
			return;
		
		local Victim = GetPlayerFromUserID(params.userid);
		if (!Victim)
			return;
		if (!Victim.IsSurvivor())
			return;
		
		local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		if (!Attacker)
		{
			Attacker = "attackerentid" in params ? EntIndexToHScript(params.attackerentid) : null;
			if (!Attacker)
				return;
				
			local AttackerName = Attacker.GetClassname();
			
			if(AttackerName == "witch")
			{
				foreach(func in this)
					func(Attacker, 7);
			}
			else if(AttackerName == "infected")
			{
				foreach(func in this)
					func(Attacker, 0);
			}
			
			return;
		}
		
		if(Attacker.IsPlayer())
		{
			local ZClass = Attacker.GetZombieType();
			
			foreach(func in this)
				func(Attacker, ZClass)
		}
	}.bindenv(::KillInfectedAfterHurt.Incap)
}

__CollectEventCallbacks(::KillInfectedAfterHurtEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.KillInfectedAfterHurt <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!AttackerPlayer)
	{
		if(!Inflictor)
			return;
		local AttackerName = Inflictor.GetClassname();
		
		if(AttackerName == "witch")
		{
			foreach(func in this)
			{
				if(func(Inflictor, 7))
					damagetable.DamageDone = 0;
			}
		}
		else if(AttackerName == "infected")
		{
			foreach(func in this)
			{
				if(func(Inflictor, 0))
					damagetable.DamageDone = 0.0;
			}
		}
		
		return;
	}
	
	local ZClass = AttackerPlayer.GetZombieType();
	
	foreach(func in this)
	{
		if(func(AttackerPlayer, ZClass))
			damagetable.DamageDone = 0.0;
	}
}.bindenv(::KillInfectedAfterHurt.NoDamage)

::EventLib.OnTakeDamage_Post.Survivor.KillInfectedAfterHurt <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!AttackerPlayer)
	{
		if(!AttackerEntity)
			return;
		local AttackerName = AttackerEntity.GetClassname();
		
		if(AttackerName == "witch")
		{
			foreach(func in this)
				func(AttackerEntity, 7);
		}
		else if(AttackerName == "infected")
		{
			foreach(func in this)
				func(AttackerEntity, 0);
		}
		
		return;
	}
	
	local ZClass = AttackerPlayer.GetZombieType();
	
	foreach(func in this)
	{
		func(AttackerPlayer, ZClass);
	}
}.bindenv(::KillInfectedAfterHurt.Hurt)

::EventLib.OnDeath.Survivor.KillInfectedAfterHurt <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!AttackerPlayer)
	{
		if(!AttackerEntity)
			return;
		local AttackerName = AttackerEntity.GetClassname();
		
		if(AttackerName == "witch")
		{
			foreach(func in this)
				func(AttackerEntity, 7);
		}
		else if(AttackerName == "infected")
		{
			foreach(func in this)
				func(AttackerEntity, 0);
		}
		
		return;
	}
	
	local ZClass = AttackerPlayer.GetZombieType();
	
	foreach(func in this)
	{
		func(AttackerPlayer, ZClass);
	}
}.bindenv(::KillInfectedAfterHurt.Death)