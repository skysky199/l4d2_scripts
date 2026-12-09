/*
	Event Lib - OnWitchDeathEx by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/EventLib");

if ("OnWitchDeathEx" in ::EventLib)
	return;

IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Infected");
IncludeScript("EventLib/OnDeath");

::EventLib.OnWitchDeathEx <- 
{
	Witch = {}
	
	_IsSolo = {}
	_IsMeleeOnly = {}
	_LastAttacker = {}
	_LastHealth = {}
	_LastDamageTime = {}
	_FirstDamageTime = {}
	_IsRaging = {}
	_Weapon = {}
	_Inflictor = {}
	
	GameEvents =
	{
		OnGameEvent_round_start_post_nav = function(params)
		{
			this._IsSolo.clear();
			this._IsMeleeOnly.clear();
			this._LastAttacker.clear();
			this._LastHealth.clear();
			this._LastDamageTime.clear();
			this._FirstDamageTime.clear();
			this._IsRaging.clear();
		}
		
		OnGameEvent_witch_harasser_set = function (params)
		{
			this._IsRaging[params.witchid] <- true;
		}
	}
	
}//OnWitchDeathEx End

::EventLib.OnWitchDeathEx.GameEvents.OnGameEvent_round_start_post_nav = ::EventLib.OnWitchDeathEx.GameEvents.OnGameEvent_round_start_post_nav.bindenv(::EventLib.OnWitchDeathEx);
::EventLib.OnWitchDeathEx.GameEvents.OnGameEvent_witch_harasser_set = ::EventLib.OnWitchDeathEx.GameEvents.OnGameEvent_witch_harasser_set.bindenv(::EventLib.OnWitchDeathEx);

::EventLib.OnSpawn.Witch.EventLib_OnWitchDeathEx <- function (witch, witchindex)
{
	this._IsSolo[witchindex] <- true;
	this._IsMeleeOnly[witchindex] <- true;
	this._LastAttacker[witchindex] <- null;
	this._LastHealth[witchindex] <- 0;
	this._LastDamageTime[witchindex] <- 0.0;
	this._FirstDamageTime[witchindex] <- 0.0;
	this._IsRaging[witchindex] <- false;
}.bindenv(::EventLib.OnWitchDeathEx)

::EventLib.OnTakeDamage_Post.Witch.EventLib_OnWitchDeathEx <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(Damage < 1.0)
		return;
	
	if(!(VictimID in this._IsSolo))
		return;
	
	local CurTime = Time();
	
	if(this._FirstDamageTime[VictimID] == 0.0)
		this._FirstDamageTime[VictimID] = CurTime;
	
	if(this._IsSolo[VictimID])
	{
		if(this._LastAttacker[VictimID])
		{
			if(this._LastAttacker[VictimID] != AttackerPlayer)
				this._IsSolo[VictimID] = false;
		}
	}
	
	if(this._IsMeleeOnly[VictimID])
	{
		//DMG_MELEE
		if (!(DamageType & 2097152))
		{
			this._IsMeleeOnly[VictimID] = false;
		}
	}
	
	if(this._LastDamageTime[VictimID] != CurTime)
	{
		this._LastDamageTime[VictimID] = CurTime;
		this._LastHealth[VictimID] = Victim.GetHealth();
	}
	
	this._LastAttacker[VictimID] = AttackerPlayer;
}.bindenv(::EventLib.OnWitchDeathEx)

::EventLib.OnTakeDamage.Witch.EventLib_OnWitchDeathEx <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	this._Weapon[VictimID] <- Weapon;
	this._Inflictor[VictimID] <- Inflictor;
}.bindenv(::EventLib.OnWitchDeathEx)

::EventLib.OnDeath.Witch.EventLib_OnWitchDeathEx <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!(VictimID in this._IsSolo))
		return;
		
	local IsSolo = this._IsSolo[VictimID];
	local IsMeleeOnly = this._IsMeleeOnly[VictimID];
	local IsInstaKill = (this._LastDamageTime[VictimID] - this._FirstDamageTime[VictimID]) <= 1.0;
	local IsDrawKill = false;
	
	if(AttackerPlayer)
	{
		local dist = (AttackerPlayer.GetOrigin() - Victim.GetOrigin()).LengthSqr();
		IsDrawKill = this._IsRaging[VictimID] && dist <= 10000.0 && this._LastHealth[VictimID] >= ((Victim.GetMaxHealth() << 2) / 5);
	}
	
	local Inflictor = VictimID in this._Inflictor ? this._Inflictor[VictimID] : null;
	local Weapon = VictimID in this._Weapon ? this._Weapon[VictimID] : null;
	
	foreach(func in this.Witch)
		func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, HitGroup, IsSolo, IsMeleeOnly, IsInstaKill, IsDrawKill);
	
	delete this._IsSolo[VictimID];
	delete this._IsMeleeOnly[VictimID];
	delete this._LastAttacker[VictimID];
	delete this._LastHealth[VictimID];
	delete this._LastDamageTime[VictimID];
	delete this._FirstDamageTime[VictimID];
	delete this._IsRaging[VictimID];
}.bindenv(::EventLib.OnWitchDeathEx)

__CollectEventCallbacks(::EventLib.OnWitchDeathEx.GameEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);