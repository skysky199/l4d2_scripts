/*
	Event Lib - OnDeath_Pre_Player by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("EventLib/OnDeath_Pre")
IncludeScript("EventLib/OnTakeDamage_Post_Player")
	
if ("EventLib_OnDeath_Pre" in ::EventLib.OnTakeDamage_Post.Smoker)
	return;

::EventLib.OnTakeDamage_Post.Smoker.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= 0)
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Specials_Tank)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
			
		foreach(func in this.Specials)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
		
		foreach(func in this.Smoker)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)

::EventLib.OnTakeDamage_Post.Boomer.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= 0)
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Specials_Tank)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
			
		foreach(func in this.Specials)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
		
		foreach(func in this.Boomer)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)

::EventLib.OnTakeDamage_Post.Hunter.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= 0)
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Specials_Tank)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
			
		foreach(func in this.Specials)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
		
		foreach(func in this.Hunter)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)

::EventLib.OnTakeDamage_Post.Spitter.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= 0)
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Specials_Tank)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
			
		foreach(func in this.Specials)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
		
		foreach(func in this.Spitter)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)

::EventLib.OnTakeDamage_Post.Jockey.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= 0)
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Specials_Tank)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
			
		foreach(func in this.Specials)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
		
		foreach(func in this.Jockey)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)

::EventLib.OnTakeDamage_Post.Charger.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= 0)
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Specials_Tank)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
			
		foreach(func in this.Specials)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
		
		foreach(func in this.Charger)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)

::EventLib.OnTakeDamage_Post.Tank.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= 0 || Victim.IsIncapacitated())
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Specials_Tank)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
		
		foreach(func in this.Tank)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)

::EventLib.OnTakeDamage_Post.Survivor.EventLib_OnDeath_Pre <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (VictimID in this._IsAboutToDie)
		return;
	
	if(Victim.GetHealth() <= 0)
	{
		this._IsAboutToDie[VictimID] <- true;
		
		foreach(func in this.Survivor)
			func(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup);
	}
}.bindenv(::EventLib.OnDeath_Pre)