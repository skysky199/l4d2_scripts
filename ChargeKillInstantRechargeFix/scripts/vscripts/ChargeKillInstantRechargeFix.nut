/*
	Charge Kill Instant Recharge Fix by skysky199 (STEAM_1:0:56199937)
*/

::ChargeKillInstantRechargeFix <-
{
	CheckChargeEnd = function(charger, ability, scope)
	{
		if(!ability || charger.IsDead() || charger.IsDying())
		{
			return;
		}
		
		if(charger.IsStaggering())
		{
			DoEntFire("!self", "RunScriptCode", "::ChargeKillInstantRechargeFix.CheckChargeEnd(self, activator, this)", 0.01, ability, charger);
		}
		else
		{
			NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_timestamp", scope.ChargeKillInstantRechargeFix_ChargeEndTime + this.z_charge_interval);
			NetProps.SetPropFloat(ability, "m_nextActivationTimer.m_duration", this.z_charge_interval);
		}
	}
	
	z_charge_interval = 12.0
}

::ChargeKillInstantRechargeFixEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", @"
		::ChargeKillInstantRechargeFix.z_charge_interval <- Convars.GetFloat(""z_charge_interval"");
		", 1.0, null, Entities.First());
    }
	
	OnGameEvent_charger_charge_end = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Scope = Player.ValidateScriptScope() ? Player.GetScriptScope() : null;
		if(!Scope)
			return;
		
		Scope.ChargeKillInstantRechargeFix_ChargeEndTime <- Time();
		
		local Ability = NetProps.GetPropEntity(Player, "m_customAbility");
		if(!Ability)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::ChargeKillInstantRechargeFix.CheckChargeEnd(self, activator, this)", 0.01, Ability, Player);
	}.bindenv(::ChargeKillInstantRechargeFix)
	
	OnGameEvent_charger_pummel_end = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Scope = Player.ValidateScriptScope() ? Player.GetScriptScope() : null;
		if(!Scope)
			return;
		
		Scope.ChargeKillInstantRechargeFix_ChargeEndTime <- Time();
		
		local Ability = NetProps.GetPropEntity(Player, "m_customAbility");
		if(!Ability)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::ChargeKillInstantRechargeFix.CheckChargeEnd(self, activator, this)", 0.01, Ability, Player);
	}.bindenv(::ChargeKillInstantRechargeFix)
}

__CollectEventCallbacks(::ChargeKillInstantRechargeFixEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);