/*
	Melee Damage Modifier by skysky199 (STEAM_1:0:56199937)
*/

/*
HitGroup Test (per hit): Damage/MaxHealth
Group Num	0		1		2		3		4		5		6		7	
Smoker:	 			4.0		1.0		1.25	1.0		1.0		0.75	0.75
Boomer:	 			4.0		1.0		1.25	1.0		1.0		0.75	0.75
Hunter:	 			4.0		1.0		1.25	1.0		1.0		0.75	0.75
Spitter:	1.0		4.0		1.0		1.25	1.0		1.0		
Jockey:	 	1.0		4.0		1.0		1.25	1.0		1.0
Charger:	0.65	2.6		0.65	0.8125	0.65	0.65					/3 (or *0.33...) while charging (AI controlled) ※I guess official is *0.33..., since 390/3 is 129.
Witch:				1.0		1.0		1.0		1.0		1.0		1.0		1.0
Tank:				1.0		1.0		1.0		1.0		1.0		1.0		1.0
CI:					1.0		1.0		1.0		1.0		1.0		1.0		1.0
Survivor:			1.0		1.0		1.0		1.0		1.0		1.0		1.0
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnTakeDamage");

::MeleeDamageModifier <-
{
	Settings = 
	{
		IsHitMode = true
		IsSimpleMode = false
	}
	
	Modifier = 
	{
		weapon_melee    = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		baseball_bat    = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		cricket_bat     = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		crowbar         = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		electric_guitar = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		fireaxe         = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		frying_pan      = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		golfclub        = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		katana          = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		knife           = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		machete         = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		pitchfork       = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		shovel          = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
		tonfa           = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
	}
	
	HitGroupFactor =
	{
		CI       = {           [1] = 1.0, [2] = 1.0, [3] = 1.0,   [4] = 1.0,  [5] = 1.0, [6] = 1.0,  [7] = 1.0 }
		Smoker   = {           [1] = 4.0, [2] = 1.0, [3] = 1.25,  [4] = 1.0,  [5] = 1.0, [6] = 0.75, [7] = 0.75}
		Boomer   = {           [1] = 4.0, [2] = 1.0, [3] = 1.25,  [4] = 1.0,  [5] = 1.0, [6] = 0.75, [7] = 0.75}
		Hunter   = {           [1] = 4.0, [2] = 1.0, [3] = 1.25,  [4] = 1.0,  [5] = 1.0, [6] = 0.75, [7] = 0.75}
		Spitter  = {[0] = 1.0, [1] = 4.0, [2] = 1.0, [3] = 1.25,  [4] = 1.0,  [5] = 1.0                        }
		Jockey   = {[0] = 1.0, [1] = 4.0, [2] = 1.0, [3] = 1.25,  [4] = 1.0,  [5] = 1.0                        }
		Charger  = {[0] = 1.3, [1] = 5.2, [2] = 1.3, [3] = 1.625, [4] = 1.3,  [5] = 1.3                        }
		Witch    = {           [1] = 1.0, [2] = 1.0, [3] = 1.0,   [4] = 1.0,  [5] = 1.0, [6] = 1.0,  [7] = 1.0 }
		Tank     = {           [1] = 1.0, [2] = 1.0, [3] = 1.0,   [4] = 1.0,  [5] = 1.0, [6] = 1.0,  [7] = 1.0 }
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("MeleeDamageModifier/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("MeleeDamageModifier/Settings", MeleeDamageModifier.Settings);
		}
		else 
		{
			foreach (name, value in Table)
			{
				if(name in MeleeDamageModifier.Settings)
					MeleeDamageModifier.Settings[name] = value;
			}
		}
		
		delete LoadSettings;
	}
	
	function LoadHitGroupTable()
	{
		local Table = HelperLib.LoadTable("MeleeDamageModifier/HitGroup");
		
		if (Table == null)
		{
			local Array =
			[
				"Smoker	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}"
				"Boomer	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}"
				"Hunter	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}"
				"Spitter	= {G0 = 1.0, G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0                      }"
				"Jockey	= {G0 = 1.0, G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0                      }"
				"Charger	= {G0 = 1.3, G1 = 5.2, G2 = 1.3, G3 = 1.625, G4 = 1.3, G5 = 1.3                      }"
				"Witch	= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }"
				"Tank	= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }"
				"CI		= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }"
			]
			
			HelperLib.SaveTable("MeleeDamageModifier/HitGroup", {}, Array);
		}
		else 
		{
			foreach (special, hitgroups in Table)
			{
				if (special in MeleeDamageModifier.HitGroupFactor)
				{
					foreach (hitgroup, factor in hitgroups)
					{
						factor = factor.tofloat();
						hitgroup = hitgroup.slice(1, hitgroup.len()).tointeger();
						MeleeDamageModifier.HitGroupFactor[special][hitgroup] <- factor;
					}
				}
			}
		}
		
		Table = clone(MeleeDamageModifier.HitGroupFactor);
		foreach (special, hitgroups in Table)
		{
			local h = clone(hitgroups);
			foreach (hitgroup, factor in h)
			{
				if (factor == 1.0 || factor < 0.0)
					delete MeleeDamageModifier.HitGroupFactor[special][hitgroup];
			}
		}
		
		delete LoadHitGroupTable;
	}
	
	function LoadModifyTable()
	{
		local Table;
		local IsHitMode = MeleeDamageModifier.Settings.IsHitMode;
		if (IsHitMode)
			Table = HelperLib.LoadTable("MeleeDamageModifier/Hit");
		else
			Table = HelperLib.LoadTable("MeleeDamageModifier/Damage");
		
		if (Table == null)
		{
			local Array = 
			[
				"weapon_melee    = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"baseball_bat    = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"cricket_bat     = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"crowbar         = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"electric_guitar = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"fireaxe         = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"frying_pan      = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"golfclub        = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"katana          = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"knife           = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"machete         = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"pitchfork       = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"shovel          = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
				"tonfa           = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}"
			]
			
			HelperLib.SaveTable("MeleeDamageModifier/Hit", {}, Array);
			
			Array = 
			[
				"weapon_melee    = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"baseball_bat    = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"cricket_bat     = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"crowbar         = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"electric_guitar = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"fireaxe         = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"frying_pan      = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"golfclub        = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"katana          = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"knife           = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"machete         = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"pitchfork       = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"shovel          = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
				"tonfa           = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}"
			]
			
			HelperLib.SaveTable("MeleeDamageModifier/Damage", {}, Array);
		}
		else
		{
			local temp = clone(Table)
			foreach(melee, specials in temp)
			{
				local s = clone(specials);
				foreach (special, val in s)
				{
					val = val.tofloat();
					if (IsHitMode ? (val > 0.0) : (val >= 0.0))
						Table[melee][special] <- val;
					else 
						delete Table[melee][special];
				}
				
				if (!Table[melee].len())
					delete Table[melee];
			}
			
			MeleeDamageModifier.Modifier = Table;
		}
		
		MeleeDamageModifier.OnlyOne = MeleeDamageModifier.Modifier.len() == 1 && "weapon_melee" in MeleeDamageModifier.Modifier;
		
		delete LoadModifyTable;
	}
	
	OnlyOne = true
}

::MeleeDamageModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		MeleeDamageModifier.LoadSettings();
		
		if(!MeleeDamageModifier.Settings.IsSimpleMode)
			MeleeDamageModifier.LoadHitGroupTable();
		
		MeleeDamageModifier.LoadModifyTable();
		
		MeleeDamageModifierEvents.OnGameEvent_round_start_post_nav = function (params){}
	}
}

__CollectEventCallbacks(::MeleeDamageModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Smoker.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor())
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("Smoker"))
		return;
	
	Mod = Mod.Smoker;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.Smoker) ? this.HitGroupFactor.Smoker[HitGroup] : 1.0;
	
	if (this.Settings.IsHitMode)
	{
		local Health = Victim.GetHealth().tofloat();
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = (Health < MaxHealth ? MaxHealth : Health) / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)

::EventLib.OnTakeDamage.Boomer.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor())
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("Boomer"))
		return;
	
	Mod = Mod.Boomer;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.Boomer) ? this.HitGroupFactor.Boomer[HitGroup] : 1.0;
	
	if (this.Settings.IsHitMode)
	{
		local Health = Victim.GetHealth().tofloat();
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = (Health < MaxHealth ? MaxHealth : Health) / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)

::EventLib.OnTakeDamage.Hunter.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor())
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("Hunter"))
		return;
	
	Mod = Mod.Hunter;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.Hunter) ? this.HitGroupFactor.Hunter[HitGroup] : 1.0;
	
	if (this.Settings.IsHitMode)
	{
		local Health = Victim.GetHealth().tofloat();
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = (Health < MaxHealth ? MaxHealth : Health) / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)

::EventLib.OnTakeDamage.Spitter.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor())
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("Spitter"))
		return;
	
	Mod = Mod.Spitter;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.Spitter) ? this.HitGroupFactor.Spitter[HitGroup] : 1.0;
	
	if (this.Settings.IsHitMode)
	{
		local Health = Victim.GetHealth().tofloat();
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = (Health < MaxHealth ? MaxHealth : Health) / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)

::EventLib.OnTakeDamage.Jockey.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor())
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("Jockey"))
		return;
	
	Mod = Mod.Jockey;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.Jockey) ? this.HitGroupFactor.Jockey[HitGroup] : 1.0;
	
	if (this.Settings.IsHitMode)
	{
		local Health = Victim.GetHealth().tofloat();
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = (Health < MaxHealth ? MaxHealth : Health) / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)

::EventLib.OnTakeDamage.Charger.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor())
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("Charger"))
		return;
	
	Mod = Mod.Charger;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.Charger) ? this.HitGroupFactor.Charger[HitGroup] : 1.3;
	
	if (this.Settings.IsHitMode)
	{
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = MaxHealth / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)

::EventLib.OnTakeDamage.Witch.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor())
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("Witch"))
		return;
	
	Mod = Mod.Witch;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.Witch) ? this.HitGroupFactor.Witch[HitGroup] : 1.0;
	
	if (this.Settings.IsHitMode)
	{
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = MaxHealth / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)

::EventLib.OnTakeDamage.Tank.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor() || Victim.IsIncapacitated())
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("Tank"))
		return;
	
	Mod = Mod.Tank;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.Tank) ? this.HitGroupFactor.Tank[HitGroup] : 1.0;
	
	if (this.Settings.IsHitMode)
	{
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = MaxHealth / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)

::EventLib.OnTakeDamage.Common.MeleeDamageModifier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Damage < 1.0 || !(DamageType & DMG_SLOWBURN) || !AttackerPlayer || !Weapon || !AttackerPlayer.IsSurvivor())
		return;
	if(NetProps.GetPropInt(Victim, "m_Gender") == 15)//Ineffective for riot.
		return;
	
	local Mod;
	if(this.OnlyOne)
	{
		if(!this.Modifier.rawin("weapon_melee"))
			return;
		
		Mod = this.Modifier.weapon_melee;
	}
	else
	{
		local Name = ::WeaponLib.GetMeleeName(Weapon);
		
		if(this.Modifier.rawin(Name))
			Mod = this.Modifier[Name];
		else if(this.Modifier.rawin("weapon_melee"))
			Mod = this.Modifier.weapon_melee;
		else
			return;
	}
	
	if(!Mod.rawin("CI"))
		return;
	
	Mod = Mod.CI;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	local Factor = (HitGroup in this.HitGroupFactor.CI) ? this.HitGroupFactor.CI[HitGroup] : 1.0;
	
	if (this.Settings.IsHitMode)
	{
		local Health = Victim.GetHealth().tofloat();
		local MaxHealth = Victim.GetMaxHealth().tofloat();
		
		Damage = (Health < MaxHealth ? MaxHealth : Health) / Mod * Factor;
	}
	else
	{
		Damage = Mod * Factor;
	}
	
	damagetable.DamageDone = ceil(Damage).tofloat();
}.bindenv(::MeleeDamageModifier)