/*
	Adrenaline Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::AdrenalineDamageMultiplier <-
{
	Multiplier = 
	{
		Bot = 1.0
		Human = 1.0
	}
	
	LoadMultiplier = function()
	{
		local Table = HelperLib.LoadTable("AdrenalineDamageMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"Bot = 1.0"
				"Human = 1.0"
			]
			HelperLib.SaveTable("AdrenalineDamageMultiplier/Multiplier", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in AdrenalineDamageMultiplier.Multiplier)
				{
					AdrenalineDamageMultiplier.Multiplier[name] = val;
				}
			}
		}
		
		Table = clone(AdrenalineDamageMultiplier.Multiplier);
		foreach(name, val in Table)
		{
			val = val.tofloat();
			if(val < 0.0)
			{
				val = 1.0;
			}
			
			AdrenalineDamageMultiplier.Multiplier[name] = val;
		}
		
		delete LoadMultiplier;
	}
}

::AdrenalineDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		AdrenalineDamageMultiplier.LoadMultiplier();
		
		AdrenalineDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::AdrenalineDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.AdrenalineDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	local mul = IsPlayerABot(Victim) ? this.Bot : this.Human;
	if(mul == 1.0)
		return;
	
	if(!Victim.IsAdrenalineActive())
		return;
	
	damagetable.DamageDone *= mul;
}.bindenv(::AdrenalineDamageMultiplier.Multiplier)