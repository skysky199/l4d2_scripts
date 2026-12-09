/*
	Specials Headshot Instant Kill - Alternative by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::SpecialsHeadshot <-
{
	Settings = 
	{
		Types = 63 //Smoker = 1, Boomer = 2, Hunter = 4, Spitter = 8, Jockey = 16, Charger = 32, Witch = 64, Tank = 128
		BotsOnly = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("SpecialsHeadshot/Settings", SpecialsHeadshot.Settings.len());
		
		if (Table == null)
		{
			HelperLib.SaveTable("SpecialsHeadshot/Settings", SpecialsHeadshot.Settings);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in Settings)
				{
					SpecialsHeadshot.Settings[name] = value.tointeger();
				}
			}
		}
		
		if("EventLib" in getroottable() && "OnTakeDamage_Post" in EventLib)
		{
			if("SpecialsHeadshot" in EventLib.OnTakeDamage_Post.Smoker)
				delete EventLib.OnTakeDamage_Post.Smoker.SpecialsHeadshot;
			if("SpecialsHeadshot" in EventLib.OnTakeDamage_Post.Boomer)
				delete EventLib.OnTakeDamage_Post.Boomer.SpecialsHeadshot;
			if("SpecialsHeadshot" in EventLib.OnTakeDamage_Post.Hunter)
				delete EventLib.OnTakeDamage_Post.Hunter.SpecialsHeadshot;
			if("SpecialsHeadshot" in EventLib.OnTakeDamage_Post.Spitter)
				delete EventLib.OnTakeDamage_Post.Spitter.SpecialsHeadshot;
			if("SpecialsHeadshot" in EventLib.OnTakeDamage_Post.Jockey)
				delete EventLib.OnTakeDamage_Post.Jockey.SpecialsHeadshot;
			if("SpecialsHeadshot" in EventLib.OnTakeDamage_Post.Charger)
				delete EventLib.OnTakeDamage_Post.Charger.SpecialsHeadshot;
			if("SpecialsHeadshot" in EventLib.OnTakeDamage_Post.Witch)
				delete EventLib.OnTakeDamage_Post.Witch.SpecialsHeadshot;
			if("SpecialsHeadshot" in EventLib.OnTakeDamage_Post.Tank)
				delete EventLib.OnTakeDamage_Post.Tank.SpecialsHeadshot;
		}
		
		if(SpecialsHeadshot.Settings.BotsOnly)
		{
			if(SpecialsHeadshot.Settings.Types & 191)
			{
				IncludeScript("EventLib/OnTakeDamage_Post_Player");
				
				if(SpecialsHeadshot.Settings.Types & 1)
				{
					EventLib.OnTakeDamage_Post.Smoker.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(AttackerPlayer && IsPlayerABot(AttackerPlayer) && (DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1)))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Smoker)
				}
				if(SpecialsHeadshot.Settings.Types & 2)
				{
					EventLib.OnTakeDamage_Post.Boomer.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(AttackerPlayer && IsPlayerABot(AttackerPlayer) && (DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1)))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Boomer)
				}
				if(SpecialsHeadshot.Settings.Types & 4)
				{
					EventLib.OnTakeDamage_Post.Hunter.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(AttackerPlayer && IsPlayerABot(AttackerPlayer) && (DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1)))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Hunter)
				}
				if(SpecialsHeadshot.Settings.Types & 8)
				{
					EventLib.OnTakeDamage_Post.Spitter.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(AttackerPlayer && IsPlayerABot(AttackerPlayer) && (DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1)))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Spitter)
				}
				if(SpecialsHeadshot.Settings.Types & 16)
				{
					EventLib.OnTakeDamage_Post.Jockey.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(AttackerPlayer && IsPlayerABot(AttackerPlayer) && (DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1)))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Jockey)
				}
				if(SpecialsHeadshot.Settings.Types & 32)
				{
					EventLib.OnTakeDamage_Post.Charger.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(AttackerPlayer && IsPlayerABot(AttackerPlayer) && (DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1)))
						{
							local ischarging = 0;
							local ability = NetProps.GetPropEntity(Victim, "m_customAbility");
							if(ability)
								ischarging = NetProps.GetPropInt(ability, "m_isCharging");
							
							if(ischarging)
							{
								NetProps.SetPropInt(ability, "m_isCharging", 0);
								
								local func = this.SpecialsHeadshot;
								this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
								Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
								this.SpecialsHeadshot = func;
								
								if(Victim.GetHealth() > 0)
									NetProps.SetPropInt(ability, "m_isCharging", ischarging);
							}
							else
							{
								local func = this.SpecialsHeadshot;
								this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
								Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
								this.SpecialsHeadshot = func;
							}
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Charger)
				}
				if(SpecialsHeadshot.Settings.Types & 128)
				{
					EventLib.OnTakeDamage_Post.Tank.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(AttackerPlayer && IsPlayerABot(AttackerPlayer) && (DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1)))
						{
							if(Victim.IsIncapacitated())
								return;
							
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Tank)
				}
			}
			if(SpecialsHeadshot.Settings.Types & 64)
			{
				IncludeScript("EventLib/OnTakeDamage_Post_Infected");
				
				EventLib.OnTakeDamage_Post.Witch.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
				{
					if(AttackerPlayer && IsPlayerABot(AttackerPlayer) && DamageType & DMG_HEADSHOT)
					{
						local func = this.SpecialsHeadshot;
						this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
						Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
						this.SpecialsHeadshot = func;
					}
				}.bindenv(::EventLib.OnTakeDamage_Post.Witch)
			}
		}
		else
		{
			if(SpecialsHeadshot.Settings.Types & 191)
			{
				IncludeScript("EventLib/OnTakeDamage_Post_Player");
				
				if(SpecialsHeadshot.Settings.Types & 1)
				{
					EventLib.OnTakeDamage_Post.Smoker.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Smoker)
				}
				if(SpecialsHeadshot.Settings.Types & 2)
				{
					EventLib.OnTakeDamage_Post.Boomer.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Boomer)
				}
				if(SpecialsHeadshot.Settings.Types & 4)
				{
					EventLib.OnTakeDamage_Post.Hunter.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Hunter)
				}
				if(SpecialsHeadshot.Settings.Types & 8)
				{
					EventLib.OnTakeDamage_Post.Spitter.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Spitter)
				}
				if(SpecialsHeadshot.Settings.Types & 16)
				{
					EventLib.OnTakeDamage_Post.Jockey.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1))
						{
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Jockey)
				}
				if(SpecialsHeadshot.Settings.Types & 32)
				{
					EventLib.OnTakeDamage_Post.Charger.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1))
						{
							local ischarging = 0;
							local ability = NetProps.GetPropEntity(Victim, "m_customAbility");
							if(ability)
								ischarging = NetProps.GetPropInt(ability, "m_isCharging");
							
							if(ischarging)
							{
								NetProps.SetPropInt(ability, "m_isCharging", 0);
								
								local func = this.SpecialsHeadshot;
								this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
								Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
								this.SpecialsHeadshot = func;
								
								if(Victim.GetHealth() > 0)
									NetProps.SetPropInt(ability, "m_isCharging", ischarging);
							}
							else
							{
								local func = this.SpecialsHeadshot;
								this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
								Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
								this.SpecialsHeadshot = func;
							}
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Charger)
				}
				if(SpecialsHeadshot.Settings.Types & 128)
				{
					EventLib.OnTakeDamage_Post.Tank.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
					{
						if(DamageType & DMG_HEADSHOT || (DamageType & DMG_BUCKSHOT && !(DamageType & DMG_BLAST) && NetProps.GetPropInt(Victim, "m_LastHitGroup") == 1))
						{
							if(Victim.IsIncapacitated())
								return;
							
							local func = this.SpecialsHeadshot;
							this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
							Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
							this.SpecialsHeadshot = func;
						}
					}.bindenv(::EventLib.OnTakeDamage_Post.Tank)
				}
			}
			if(SpecialsHeadshot.Settings.Types & 64)
			{
				IncludeScript("EventLib/OnTakeDamage_Post_Infected");
				
				EventLib.OnTakeDamage_Post.Witch.SpecialsHeadshot <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
				{
					if(DamageType & DMG_HEADSHOT)
					{
						local func = this.SpecialsHeadshot;
						this.SpecialsHeadshot = function(a,b,c,d,e,f,g,h){};
						Victim.TakeDamage(Victim.GetHealth()+1, DamageType, AttackerPlayer);
						this.SpecialsHeadshot = func;
					}
				}.bindenv(::EventLib.OnTakeDamage_Post.Witch)
			}
		}
		
		delete LoadSettings;
	}
}

::SpecialsHeadshotEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		SpecialsHeadshot.LoadSettings();
		
		delete ::SpecialsHeadshotEvents;
	}
}

__CollectEventCallbacks(::SpecialsHeadshotEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

if("OnTakeDamage" in EventLib)
{
	if("SpecialsHeadshot" in EventLib.OnTakeDamage.Smoker)
		delete EventLib.OnTakeDamage.Smoker.SpecialsHeadshot;
	
	if("SpecialsHeadshot" in EventLib.OnTakeDamage.Boomer)
		delete EventLib.OnTakeDamage.Boomer.SpecialsHeadshot;
	
	if("SpecialsHeadshot" in EventLib.OnTakeDamage.Hunter)
		delete EventLib.OnTakeDamage.Hunter.SpecialsHeadshot;
	
	if("SpecialsHeadshot" in EventLib.OnTakeDamage.Spitter)
		delete EventLib.OnTakeDamage.Spitter.SpecialsHeadshot;
	
	if("SpecialsHeadshot" in EventLib.OnTakeDamage.Jockey)
		delete EventLib.OnTakeDamage.Jockey.SpecialsHeadshot;
	
	if("SpecialsHeadshot" in EventLib.OnTakeDamage.Charger)
		delete EventLib.OnTakeDamage.Charger.SpecialsHeadshot;
	
	if("SpecialsHeadshot" in EventLib.OnTakeDamage.Witch)
		delete EventLib.OnTakeDamage.Witch.SpecialsHeadshot;
	
	if("SpecialsHeadshot" in EventLib.OnTakeDamage.Tank)
		delete EventLib.OnTakeDamage.Tank.SpecialsHeadshot;
}