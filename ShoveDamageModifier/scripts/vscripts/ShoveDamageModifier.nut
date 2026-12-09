/*
	Shove Damage Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Infected");
IncludeScript("EventLib/OnShoved");

::ShoveDamageModifier <-
{
	Settings = 
	{
		Smoker = -1
		Boomer = -1
		Hunter = -1
		Spitter = -1
		Jockey = -1
		Charger = -1
		Witch = -1
		Tank = -1
		Common = -1
		Survivor = -1
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ShoveDamageModifier/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("ShoveDamageModifier/Settings", ShoveDamageModifier.Settings);
		}
		else 
		{
			foreach(SI, damage in Table)
			{
				if (SI in ShoveDamageModifier.Settings)
				{
					ShoveDamageModifier.Settings[SI] <- damage.tointeger();
				}
			}
		}
		
		if(ShoveDamageModifier.Settings.Smoker < 0)
			delete EventLib.OnTakeDamage.Smoker.ShoveDamageModifier;
		if(ShoveDamageModifier.Settings.Boomer < 0)
			delete EventLib.OnTakeDamage.Boomer.ShoveDamageModifier;
		if(ShoveDamageModifier.Settings.Hunter < 0)
			delete EventLib.OnTakeDamage.Hunter.ShoveDamageModifier;
		if(ShoveDamageModifier.Settings.Spitter < 0)
			delete EventLib.OnTakeDamage.Spitter.ShoveDamageModifier;
		if(ShoveDamageModifier.Settings.Jockey < 0)
			delete EventLib.OnTakeDamage.Jockey.ShoveDamageModifier;
		if(ShoveDamageModifier.Settings.Charger < 0)
			delete EventLib.OnTakeDamage.Charger.ShoveDamageModifier;
		if(ShoveDamageModifier.Settings.Witch < 0)
		{
			delete EventLib.OnTakeDamage_Post.Witch.ShoveDamageModifier;
			delete EventLib.OnShoved.Witch.ShoveDamageModifier;
		}
		if(ShoveDamageModifier.Settings.Tank < 0)
			delete EventLib.OnTakeDamage.Tank.ShoveDamageModifier;
		if(ShoveDamageModifier.Settings.Common < 0)
		{
			delete EventLib.OnTakeDamage_Post.Common.ShoveDamageModifier;
			delete EventLib.OnShoved.Common.ShoveDamageModifier;
		}
		if(ShoveDamageModifier.Settings.Survivor < 0)
			delete EventLib.OnTakeDamage.Survivor.ShoveDamageModifier;
	}
	
	IsHurtByShove = {}//To distinguish shoving and stepping
}

::ShoveDamageModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ShoveDamageModifier.LoadSettings();
		
		ShoveDamageModifierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::ShoveDamageModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Smoker.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	damagetable.DamageDone = this.Smoker;
}.bindenv(::ShoveDamageModifier.Settings);

::EventLib.OnTakeDamage.Boomer.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	damagetable.DamageDone = this.Boomer;
}.bindenv(::ShoveDamageModifier.Settings);

::EventLib.OnTakeDamage.Hunter.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	damagetable.DamageDone = this.Hunter;
}.bindenv(::ShoveDamageModifier.Settings);

::EventLib.OnTakeDamage.Spitter.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	damagetable.DamageDone = this.Spitter;
}.bindenv(::ShoveDamageModifier.Settings);

::EventLib.OnTakeDamage.Jockey.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	damagetable.DamageDone = this.Jockey;
}.bindenv(::ShoveDamageModifier.Settings);

::EventLib.OnTakeDamage.Charger.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	damagetable.DamageDone = this.Charger;
}.bindenv(::ShoveDamageModifier.Settings);

::EventLib.OnTakeDamage.Tank.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	damagetable.DamageDone = this.Tank;
}.bindenv(::ShoveDamageModifier.Settings);

::EventLib.OnTakeDamage.Survivor.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	damagetable.DamageDone = this.Survivor;
}.bindenv(::ShoveDamageModifier.Settings);

::EventLib.OnTakeDamage_Post.Witch.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	if (this.IsHurtByShove.rawin(VictimID))
	{
		delete this.IsHurtByShove[VictimID];
		
		if(Damage != this.Settings.Witch)
		{
			Victim.SetHealth(Victim.GetHealth() + Damage);
			Victim.TakeDamage(this.Settings.Witch, DamageType, AttackerPlayer);
		}
	}
}.bindenv(::ShoveDamageModifier)

::EventLib.OnTakeDamage_Post.Common.ShoveDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (Damage < 1.0 || DamageType != DMG_CLUB || !AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	if (this.IsHurtByShove.rawin(VictimID))
	{
		delete this.IsHurtByShove[VictimID];
		
		if(Damage != this.Settings.Common)
		{
			Victim.SetHealth(Victim.GetHealth() + Damage);
			Victim.TakeDamage(this.Settings.Common, DamageType, AttackerPlayer);
		}
	}
}.bindenv(::ShoveDamageModifier)

::EventLib.OnShoved.Witch.ShoveDamageModifier <- function(Victim, VictimID, Shover, ShoverID)
{
	this.IsHurtByShove[VictimID] <- true;
}.bindenv(::ShoveDamageModifier)

::EventLib.OnShoved.Common.ShoveDamageModifier <- ::EventLib.OnShoved.Witch.ShoveDamageModifier;