/*
	SI Stagger Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::SIStaggerDamageMultiplier <-
{
	Settings = 
	{
		Smoker = 1.0
		Boomer = 1.0
		Hunter = 1.0
		Spitter = 1.0
		Jockey = 1.0
		Charger = 1.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("SIStaggerDamageMultiplier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Smoker = 1.0"
				"Boomer = 1.0"
				"Hunter = 1.0"
				"Spitter = 1.0"
				"Jockey = 1.0"
				"Charger = 1.0"
			]
			HelperLib.SaveTable("SIStaggerDamageMultiplier/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in SIStaggerDamageMultiplier.Settings)
				{
					SIStaggerDamageMultiplier.Settings[name] = val;
				}
			}
		}
		
		Table = clone(SIStaggerDamageMultiplier.Settings);
		foreach(n, v in Table)
		{
			v = v.tofloat();
			if(v < 0.0 || v == 1.0)
				delete SIStaggerDamageMultiplier.Settings[n];
		}
		
		delete LoadSettings;
	}
}

::SIStaggerDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		SIStaggerDamageMultiplier.LoadSettings();
		
		SIStaggerDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::SIStaggerDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.SIStaggerDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(Damage > 0 && DamageType & DMG_CLUB && AttackerPlayer && Victim.GetSpecialInfectedDominatingMe() != AttackerPlayer)
	{
		if(AttackerPlayer.IsStaggering() || !(NetProps.GetPropInt(AttackerPlayer, "m_fFlags") & FL_ONGROUND))
		{
			switch(AttackerPlayer.GetZombieType())
			{
				case 1:
				{
					if("Smoker" in this)
						damagetable.DamageDone *= this.Smoker;
					break;
				}
				case 2:
				{
					if("Boomer" in this)
						damagetable.DamageDone *= this.Boomer;
					break;
				}
				case 3:
				{
					if("Hunter" in this)
						damagetable.DamageDone *= this.Hunter;
					break;
				}
				case 4:
				{
					if("Spitter" in this)
						damagetable.DamageDone *= this.Spitter;
					break;
				}
				case 5:
				{
					if("Jockey" in this)
						damagetable.DamageDone *= this.Jockey;
					break;
				}
				case 6:
				{
					if("Charger" in this)
						damagetable.DamageDone *= this.Charger;
					break;
				}
			}
		}
	}
}.bindenv(::SIStaggerDamageMultiplier.Settings)