/*
	Stagger Infected After Hurt by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnDeath");

::StaggerInfectedAfterHurt <-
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
	
	StaggerPlayer = function (Player)
	{
		if(Player.IsValid())
		{
			if(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)
				Player.Stagger(Vector(0,0,0));
			else
				TimerLib.AddTimer(0.1, StaggerInfectedAfterHurt.StaggerPlayer, Player);
		}
		return false;
	}
	StaggerEntity = function (Entity)
	{
		if(Entity.IsValid())
		{
			if(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND)
				Attacker.TakeDamage(0.0, DMG_STUMBLE, null);
			else
				TimerLib.AddTimer(0.1, StaggerInfectedAfterHurt.StaggerEntity, Attacker);
		}
		return false;
	}
	
	CheckStagger = function(Player)
	{
		if(Player.IsValid())
		{
			if(Player.IsStaggering() || (!(NetProps.GetPropInt(Player, "m_fFlags") & FL_ONGROUND)))
				return true;
			
			NetProps.SetPropInt(Player, "m_afButtonDisabled", NetProps.GetPropInt(Player, "m_afButtonDisabled") & (~(IN_ATTACK|IN_ATTACK2)));
		}
		
		return false;
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("StaggerInfectedAfterHurt/Settings");
		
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
			
			HelperLib.SaveTable("StaggerInfectedAfterHurt/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in StaggerInfectedAfterHurt.Settings)
				{
					StaggerInfectedAfterHurt.Settings[setting] <- value;
				}
			}
		}
		
		if(StaggerInfectedAfterHurt.Settings.Smoker & 1)
		{
			StaggerInfectedAfterHurt.Incap.Smoker <- function(Attacker, ZClass)
			{
				if(ZClass == 1)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Smoker & 2)
		{
			StaggerInfectedAfterHurt.Death.Smoker <- function(Attacker, ZClass)
			{
				if(ZClass == 1)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Smoker & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Smoker <- function(Attacker, ZClass)
			{
				if(ZClass == 1)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Smoker & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Smoker <- function(Attacker, ZClass)
			{
				if(ZClass == 1)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
					
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(StaggerInfectedAfterHurt.Settings.Boomer & 1)
		{
			StaggerInfectedAfterHurt.Incap.Boomer <- function(Attacker, ZClass)
			{
				if(ZClass == 2)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Boomer & 2)
		{
			StaggerInfectedAfterHurt.Death.Boomer <- function(Attacker, ZClass)
			{
				if(ZClass == 2)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Boomer & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Boomer <- function(Attacker, ZClass)
			{
				if(ZClass == 2)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Boomer & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Boomer <- function(Attacker, ZClass)
			{
				if(ZClass == 2)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
						
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(StaggerInfectedAfterHurt.Settings.Hunter & 1)
		{
			StaggerInfectedAfterHurt.Incap.Hunter <- function(Attacker, ZClass)
			{
				if(ZClass == 3)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Hunter & 2)
		{
			StaggerInfectedAfterHurt.Death.Hunter <- function(Attacker, ZClass)
			{
				if(ZClass == 3)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Hunter & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Hunter <- function(Attacker, ZClass)
			{
				if(ZClass == 3)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Hunter & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Hunter <- function(Attacker, ZClass)
			{
				if(ZClass == 3)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
						
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(StaggerInfectedAfterHurt.Settings.Spitter & 1)
		{
			StaggerInfectedAfterHurt.Incap.Spitter <- function(Attacker, ZClass)
			{
				if(ZClass == 4)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Spitter & 2)
		{
			StaggerInfectedAfterHurt.Death.Spitter <- function(Attacker, ZClass)
			{
				if(ZClass == 4)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Spitter & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Spitter <- function(Attacker, ZClass)
			{
				if(ZClass == 4)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Spitter & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Spitter <- function(Attacker, ZClass)
			{
				if(ZClass == 4)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
					
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(StaggerInfectedAfterHurt.Settings.Jockey & 1)
		{
			StaggerInfectedAfterHurt.Incap.Jockey <- function(Attacker, ZClass)
			{
				if(ZClass == 5)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Jockey & 2)
		{
			StaggerInfectedAfterHurt.Death.Jockey <- function(Attacker, ZClass)
			{
				if(ZClass == 5)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Jockey & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Jockey <- function(Attacker, ZClass)
			{
				if(ZClass == 5)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Jockey & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Jockey <- function(Attacker, ZClass)
			{
				if(ZClass == 5)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
						
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(StaggerInfectedAfterHurt.Settings.Charger & 1)
		{
			StaggerInfectedAfterHurt.Incap.Charger <- function(Attacker, ZClass)
			{
				if(ZClass == 6)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Charger & 2)
		{
			StaggerInfectedAfterHurt.Death.Charger <- function(Attacker, ZClass)
			{
				if(ZClass == 6)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Charger & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Charger <- function(Attacker, ZClass)
			{
				if(ZClass == 6)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Charger & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Charger <- function(Attacker, ZClass)
			{
				if(ZClass == 6)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(StaggerInfectedAfterHurt.Settings.Witch & 1)
		{
			StaggerInfectedAfterHurt.Incap.Witch <- function(Attacker, ZClass)
			{
				if(ZClass == 7)
				{
					Attacker.TakeDamage(1.0, DMG_BLAST|DMG_HEADSHOT, null);
					Attacker.SetHealth(Attacker.GetHealth()+1);
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerEntity, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Witch & 2)
		{
			StaggerInfectedAfterHurt.Death.Witch <- function(Attacker, ZClass)
			{
				if(ZClass == 7)
				{
					Attacker.TakeDamage(1.0, DMG_BLAST|DMG_HEADSHOT, null);
					Attacker.SetHealth(Attacker.GetHealth()+1);
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerEntity, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Witch & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Witch <- function(Attacker, ZClass)
			{
				if(ZClass == 7)
				{
					Attacker.TakeDamage(1.0, DMG_BLAST|DMG_HEADSHOT, null);
					Attacker.SetHealth(Attacker.GetHealth()+1);
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerEntity, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Witch & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Witch <- function(Attacker, ZClass)
			{
				if(ZClass == 7)
				{
					Attacker.TakeDamage(1.0, DMG_BLAST|DMG_HEADSHOT, null);
					Attacker.SetHealth(Attacker.GetHealth()+1);
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerEntity, Attacker);
					
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(StaggerInfectedAfterHurt.Settings.Tank & 1)
		{
			StaggerInfectedAfterHurt.Incap.Tank <- function(Attacker, ZClass)
			{
				if(ZClass == 8)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Tank & 2)
		{
			StaggerInfectedAfterHurt.Death.Tank <- function(Attacker, ZClass)
			{
				if(ZClass == 8)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Tank & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Tank <- function(Attacker, ZClass)
			{
				if(ZClass == 8)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Tank & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Tank <- function(Attacker, ZClass)
			{
				if(ZClass == 8)
				{
					Attacker.Stagger(Vector(0,0,0));
					if(IsPlayerABot(Attacker))
					{
						NetProps.SetPropInt(Attacker, "m_afButtonDisabled", NetProps.GetPropInt(Attacker, "m_afButtonDisabled") | (IN_ATTACK|IN_ATTACK2));
						TimerLib.AddTimer(0.1, this.CheckStagger, Attacker, TIMER_REPEAT);
					}
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerPlayer, Attacker);
					
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(StaggerInfectedAfterHurt.Settings.Common & 1)
		{
			StaggerInfectedAfterHurt.Incap.Common <- function(Attacker, ZClass)
			{
				if(ZClass == 0)
				{
					Attacker.TakeDamage(0.0, DMG_STUMBLE, null);
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerEntity, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Common & 2)
		{
			StaggerInfectedAfterHurt.Death.Common <- function(Attacker, ZClass)
			{
				if(ZClass == 0)
				{
					Attacker.TakeDamage(0.0, DMG_STUMBLE, null);
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerEntity, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Common & 4)
		{
			StaggerInfectedAfterHurt.Hurt.Common <- function(Attacker, ZClass)
			{
				if(ZClass == 0)
				{
					Attacker.TakeDamage(0.0, DMG_STUMBLE, null);
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerEntity, Attacker);
				}
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		if(StaggerInfectedAfterHurt.Settings.Common & 8)
		{
			StaggerInfectedAfterHurt.NoDamage.Common <- function(Attacker, ZClass)
			{
				if(ZClass == 0)
				{
					Attacker.TakeDamage(0.0, DMG_STUMBLE, null);
					if(!(NetProps.GetPropInt(Attacker, "m_fFlags") & FL_ONGROUND))
						TimerLib.AddTimer(0.1, this.StaggerEntity, Attacker);
						
					return true;
				}
				return false;
			}.bindenv(::StaggerInfectedAfterHurt)
		}
		
		if(!StaggerInfectedAfterHurt.Incap.len())
			::StaggerInfectedAfterHurtEvents.OnGameEvent_player_incapacitated = function (params){};
		if(!StaggerInfectedAfterHurt.Death.len())
			delete ::EventLib.OnDeath.Survivor.StaggerInfectedAfterHurt;
		if(!StaggerInfectedAfterHurt.Hurt.len())
			delete ::EventLib.OnTakeDamage_Post.Survivor.StaggerInfectedAfterHurt;
		if(!StaggerInfectedAfterHurt.NoDamage.len())
			delete ::EventLib.OnTakeDamage.Survivor.StaggerInfectedAfterHurt;
			
		delete LoadSettings;
	}
}

::StaggerInfectedAfterHurtEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		StaggerInfectedAfterHurt.LoadSettings();
		
		StaggerInfectedAfterHurtEvents.OnGameEvent_round_start_post_nav = function (params) {}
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
	}.bindenv(::StaggerInfectedAfterHurt.Incap)
}

__CollectEventCallbacks(::StaggerInfectedAfterHurtEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.StaggerInfectedAfterHurt <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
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
}.bindenv(::StaggerInfectedAfterHurt.NoDamage)

::EventLib.OnTakeDamage_Post.Survivor.StaggerInfectedAfterHurt <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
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
}.bindenv(::StaggerInfectedAfterHurt.Hurt)

::EventLib.OnDeath.Survivor.StaggerInfectedAfterHurt <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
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
}.bindenv(::StaggerInfectedAfterHurt.Death)