/*
	Allow Bot Hunter Pounce Interruption by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnAbilityUse");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Player");

::AllowBotHunterPounceInterruption <-
{
	z_pounce_damage_interrupt = 150
}

::AllowBotHunterPounceInterruptionEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		DoEntFire("!self", "RunScriptCode", @"
		::AllowBotHunterPounceInterruption.z_pounce_damage_interrupt <- Convars.GetFloat(""z_pounce_damage_interrupt"").tointeger();"
		, 1.0, null, Entities.First());
    }
}

__CollectEventCallbacks(::AllowBotHunterPounceInterruptionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnAbilityUse.Hunter.AllowBotHunterPounceInterruption <- function(Player, PlayerID)
{
	if(!IsPlayerABot(Player))
		return;
	
	local Scope = Player.ValidateScriptScope() ? Player.GetScriptScope() : null;
	if(!Scope)
		return;
	
	Scope.AllowBotHunterPounceInterruption <-
	{
		DamageAccumulation = 0.0
		LastHealth = Player.GetHealth()
		Weapon = null
		Inflictor = null
		DamagePosition = Vector(0.0,0.0,0.0)
	}
}

::EventLib.OnTakeDamage.Hunter.AllowBotHunterPounceInterruption <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!IsPlayerABot(Victim))
		return;
	if(!NetProps.GetPropInt(Victim, "m_isAttemptingToPounce"))
		return;
	
	local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : null;
	if(!Scope)
		return;
	if(!("AllowBotHunterPounceInterruption" in Scope))
		return;
	
	local s = Scope.AllowBotHunterPounceInterruption;
	s.LastHealth = Victim.GetHealth();
	s.Weapon = Weapon;
	s.Inflictor = Inflictor;
	s.DamagePosition = DamagePosition;
}

::EventLib.OnTakeDamage_Post.Hunter.AllowBotHunterPounceInterruption <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!IsPlayerABot(Victim))
		return;
	if(!NetProps.GetPropInt(Victim, "m_isAttemptingToPounce"))
		return;
	
	local Scope = Victim.ValidateScriptScope() ? Victim.GetScriptScope() : null;
	if(!Scope)
		return;
	if(!("AllowBotHunterPounceInterruption" in Scope))
		return;
	
	local s = Scope.AllowBotHunterPounceInterruption;
	
	local health = Victim.GetHealth();
	if(health <= 0)
		return;
	
	local dmg = s.LastHealth - health;
	if(Damage > dmg)
		dmg = Damage;
	if(dmg <= 0)
		return;
	
	s.DamageAccumulation += dmg;
	
	if(s.DamageAccumulation >= this.z_pounce_damage_interrupt)
	{
		local Weapon = s.Weapon;
		local Inflictor = s.Inflictor;
		local DamagePosition = s.DamagePosition;
		delete Scope.AllowBotHunterPounceInterruption;
		
		Victim.TakeDamageEx(Inflictor, (AttackerPlayer ? AttackerPlayer : AttackerEntity), Weapon, Vector(0.0,0.0,0.0), DamagePosition, (health + 0.5), DamageType);
	}
}.bindenv(::AllowBotHunterPounceInterruption)