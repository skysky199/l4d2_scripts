/*
	Charging Charger Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage2");

::ChargingChargerDamageMultiplier <-
{
	Multiplier = 
	{
		Bot = 1.0
		Human = 1.0
	}
	
	LoadMultiplier = function()
	{
		local Table = HelperLib.LoadTable("ChargingChargerDamageMultiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"Bot = 1.0"
				"Human = 1.0"
			]
			HelperLib.SaveTable("ChargingChargerDamageMultiplier/Multiplier", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ChargingChargerDamageMultiplier.Multiplier)
				{
					ChargingChargerDamageMultiplier.Multiplier[name] = val;
				}
			}
		}
		
		Table = clone(ChargingChargerDamageMultiplier.Multiplier);
		foreach(name, val in Table)
		{
			val = val.tofloat();
			if(val < 0.0)
			{
				val = 1.0;
			}
			
			ChargingChargerDamageMultiplier.Multiplier[name] = val;
		}
		
		delete LoadMultiplier;
	}
}

::ChargingChargerDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ChargingChargerDamageMultiplier.LoadMultiplier();
		
		ChargingChargerDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::ChargingChargerDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Charger2.ChargingChargerDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	local mul = IsPlayerABot(Victim) ? this.Bot : this.Human;
	if(mul == 1.0)
		return;
	
	local Ability = NetProps.GetPropEntity(Victim, "m_customAbility");
	if(!Ability)
		return;
	if(!NetProps.GetPropInt(Ability, "m_isCharging"))
		return;
	
	damagetable.DamageDone *= mul;
}.bindenv(::ChargingChargerDamageMultiplier.Multiplier)