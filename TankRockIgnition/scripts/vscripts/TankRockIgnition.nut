/*
	Tank Rock Ignition by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	[L4D1 & L4D2] Tank Rock Ignition
*	Author	:	Mart
*	Descrp	:	Ignites the rock thrown by the Tank when he is on fire.
*	Link	:	https://forums.alliedmods.net/showthread.php?t=315822
*	Plugins	:	https://sourcemod.net/plugins.php?exact=exact&sortby=title&search=1&author=Marttt
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTankRock");
IncludeScript("EventLib/OnTakeDamage");

::TankRockIgnition <-
{
	Settings = 
	{
		Always = 0
		BurnOnAir = 1
		DamageMul = 10.0
		DurationRock = 60.0
		DurationVictim = 2.0
		IgnoreFireDamageRock = 1
		IgniteProps = 0
		IgnitePropsRange = 75.0
		ModelType =
		[
			"models/props_debris/concrete_chunk01a.mdl"
			"models/props_foliage/tree_trunk.mdl"
		]
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("TankRockIgnition/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("TankRockIgnition/Settings", @"
				Always = 0
				BurnOnAir = 1
				DamageMul = 10.0
				DurationRock = 60.0
				DurationVictim = 2.0
				IgnoreFireDamageRock = 1
				IgniteProps = 0
				IgnitePropsRange = 75.0
				ModelType =
				[
					""models/props_debris/concrete_chunk01a.mdl""
					""models/props_foliage/tree_trunk.mdl""
				]
			");
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in TankRockIgnition.Settings)
				{
					TankRockIgnition.Settings[name] = val;
				}
			}
		}
		
		TankRockIgnition.Settings.Always = !!TankRockIgnition.Settings.Always;
		
		TankRockIgnition.Settings.BurnOnAir = !!TankRockIgnition.Settings.BurnOnAir;
		
		TankRockIgnition.Settings.DamageMul = TankRockIgnition.Settings.DamageMul.tofloat();
		if(TankRockIgnition.Settings.DamageMul < 0.0)
			TankRockIgnition.Settings.DamageMul = 0.0;
		
		TankRockIgnition.Settings.DurationRock = TankRockIgnition.Settings.DurationRock.tofloat();
		if(TankRockIgnition.Settings.DurationRock < 0.0)
			TankRockIgnition.Settings.DurationRock = 0.0;
		
		TankRockIgnition.Settings.DurationVictim = TankRockIgnition.Settings.DurationVictim.tofloat();
		if(TankRockIgnition.Settings.DurationVictim < 0.0)
			TankRockIgnition.Settings.DurationVictim = 0.0;
		
		TankRockIgnition.Settings.IgnoreFireDamageRock = !!TankRockIgnition.Settings.IgnoreFireDamageRock;
		
		if(typeof(TankRockIgnition.Settings.ModelType) != "array")
			TankRockIgnition.Settings.ModelType = [];
		
		TankRockIgnition.Settings.IgniteProps = TankRockIgnition.Settings.IgniteProps.tointeger() & 15;
		
		TankRockIgnition.Settings.IgnitePropsRange = TankRockIgnition.Settings.IgnitePropsRange.tofloat();
		if(TankRockIgnition.Settings.IgnitePropsRange <= 0.0)
			TankRockIgnition.Settings.IgniteProps = 0;
		
		delete LoadSettings;
	}
	
	IsRockOnFire = function(rock)
	{
		//No working.
		//return NetProps.GetPropInt(rock, "m_fFlags") & FL_ONFIRE;
		
		local flame = NetProps.GetPropEntity(rock, "m_hEffectEntity");
		if(flame && flame.GetClassname() == "entityflame")
			return true;
		return false;
	}
	
	IgniteNearProps = function(rock)
	{
		if(!this.IsRockOnFire(rock))
			return;
		
		local ent = null;
		while(ent = Entities.FindInSphere(ent, rock.GetCenter(), this.Settings.IgnitePropsRange))
		{
			if(ent.GetOwnerEntity())
				continue;
			
			switch(ent.GetModelName())
			{
				case "models/props_junk/gascan001a.mdl":
				{
					if(this.Settings.IgniteProps & 1)
						DoEntFire("!self", "Ignite", "", 0.0, null, ent);
					
					break;
				}
				case "models/props_junk/propanecanister001a.mdl":
				{
					if(this.Settings.IgniteProps & 2)
						DoEntFire("!self", "Ignite", "", 0.0, null, ent);
					
					break;
				}
				case "models/props_equipment/oxygentank01.mdl":
				{
					if(this.Settings.IgniteProps & 4)
						DoEntFire("!self", "Ignite", "", 0.0, null, ent);
					
					break;
				}
				case "models/props_junk/explosive_box001.mdl":
				{
					if(this.Settings.IgniteProps & 8)
						DoEntFire("!self", "Ignite", "", 0.0, null, ent);
					
					break;
				}
			}
		}
		
		DoEntFire("!self", "RunScriptCode", "::TankRockIgnition.IgniteNearProps(self)", 0.1, null, rock);
	}
}

::TankRockIgnitionEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		TankRockIgnition.LoadSettings();
		
		if(!TankRockIgnition.Settings.BurnOnAir && !TankRockIgnition.Settings.IgnoreFireDamageRock)
		{
			delete ::EventLib.OnTakeDamage.Entity.TankRockIgnition;
		}
		
		if(TankRockIgnition.Settings.DurationVictim <= 0.0 && TankRockIgnition.Settings.DamageMul == 1.0)
		{
			delete ::EventLib.OnTakeDamage.Survivor.TankRockIgnition;
			delete ::EventLib.OnTakeDamage.Specials_Tank.TankRockIgnition;
		}
		
		TankRockIgnitionEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::TankRockIgnitionEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTankRock.Grab.TankRockIgnition <- function(Tank, TankID, Rock, RockIndex, Position)
{
	if(!this.Settings.Always && !Tank.IsOnFire())
		return;
	
	if(this.Settings.DurationRock <= 0.0)
		return;
	
	if(this.Settings.ModelType.find(Rock.GetModelName()) == null)
		return;
	
	if(this.IsRockOnFire(Rock))
		return;
	
	DoEntFire("!self", "Ignite", "", 0.0, null, Rock);
	DoEntFire("!self", "IgniteLifetime", this.Settings.DurationRock.tostring(), 0.0, null, Rock);
	
	if(this.Settings.IgniteProps)
	{
		DoEntFire("!self", "RunScriptCode", "::TankRockIgnition.IgniteNearProps(self)", 0.0, null, Rock);
	}
}.bindenv(::TankRockIgnition)

::EventLib.OnTankRock.Release.TankRockIgnition <- function(Tank, TankID, Rock, RockIndex, Position)
{
	if(!this.Settings.Always && !Tank.IsOnFire())
		return;
	
	if(this.Settings.DurationRock <= 0.0)
		return;
	
	if(this.Settings.ModelType.find(Rock.GetModelName()) == null)
		return;
	
	if(this.IsRockOnFire(Rock))
		return;
	
	DoEntFire("!self", "Ignite", "", 0.0, null, Rock);
	DoEntFire("!self", "IgniteLifetime", this.Settings.DurationRock.tostring(), 0.0, null, Rock);
	
	if(this.Settings.IgniteProps)
	{
		DoEntFire("!self", "RunScriptCode", "::TankRockIgnition.IgniteNearProps(self)", 0.0, null, Rock);
	}
}.bindenv(::TankRockIgnition)

::EventLib.OnTakeDamage.Entity.TankRockIgnition <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(Victim.GetClassname() == "tank_rock")
	{
		if(this.Settings.BurnOnAir && this.Settings.DurationRock > 0.0)
		{
			if(DamageType & DMG_BURN)
			{
				if(!this.IsRockOnFire(Victim))
				{
					DoEntFire("!self", "Ignite", "", 0.0, null, Victim);
					DoEntFire("!self", "IgniteLifetime", this.Settings.DurationRock.tostring(), 0.0, null, Victim);
				}
			}
		}
		
		if(this.Settings.IgnoreFireDamageRock)
		{
			if(AttackerEntity)
			{
				if(AttackerEntity.GetClassname() == "entityflame")
				{
					damagetable.DamageDone = 0.0;
				}
			}
		}
	}
}.bindenv(::TankRockIgnition)

::EventLib.OnTakeDamage.Survivor.TankRockIgnition <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Inflictor)
		return;
	if(Inflictor.GetClassname() != "tank_rock")
		return;
	if(!this.IsRockOnFire(Inflictor))
		return;
	
	damagetable.DamageDone *= this.Settings.DamageMul;
	
	if(this.Settings.DurationVictim > 0.0)
	{
		if(!Victim.IsOnFire())
		{
			DoEntFire("!self", "Ignite", "", 0.0, null, Victim);
			DoEntFire("!self", "IgniteLifetime", this.Settings.DurationVictim.tostring(), 0.0, null, Victim);
		}
	}
}.bindenv(::TankRockIgnition)

::EventLib.OnTakeDamage.Specials_Tank.TankRockIgnition <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Inflictor)
		return;
	if(Inflictor.GetClassname() != "tank_rock")
		return;
	if(!this.IsRockOnFire(Inflictor))
		return;
	
	damagetable.DamageDone *= this.Settings.DamageMul;
	
	if(this.Settings.DurationVictim > 0.0)
	{
		if(!Victim.IsOnFire())
		{
			DoEntFire("!self", "Ignite", "", 0.0, null, Victim);
			DoEntFire("!self", "IgniteLifetime", this.Settings.DurationVictim.tostring(), 0.0, null, Victim);
		}
	}
}.bindenv(::TankRockIgnition)