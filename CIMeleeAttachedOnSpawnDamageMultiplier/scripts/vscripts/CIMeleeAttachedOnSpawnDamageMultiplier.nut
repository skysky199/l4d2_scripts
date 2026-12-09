/*
	CI Melee Attached on Spawn - Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnGiveDamage");

::CIMeleeAttachedOnSpawnDamageMultiplier <-
{
	Multiplier = 
	{
		baseball_bat	= 1.0
		cricket_bat		= 1.0
		crowbar			= 1.0
		electric_guitar	= 1.0
		fireaxe			= 1.0
		frying_pan		= 1.0
		golfclub		= 1.0
		katana			= 1.0
		knife			= 1.0
		machete			= 1.0
		pitchfork		= 1.0
		shovel			= 1.0
		tonfa			= 1.0
	}
	
	LoadMultiplier = function()
	{
		local Table = HelperLib.LoadTable("CIMeleeAttachedOnSpawn/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"baseball_bat	= 1.0"
				"cricket_bat		= 1.0"
				"crowbar			= 1.0"
				"electric_guitar	= 1.0"
				"fireaxe			= 1.0"
				"frying_pan		= 1.0"
				"golfclub		= 1.0"
				"katana			= 1.0"
				"knife			= 1.0"
				"machete			= 1.0"
				"pitchfork		= 1.0"
				"shovel			= 1.0"
				"tonfa			= 1.0"
			]
			HelperLib.SaveTable("CIMeleeAttachedOnSpawn/Multiplier", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in CIMeleeAttachedOnSpawnDamageMultiplier.Multiplier)
				{
					CIMeleeAttachedOnSpawnDamageMultiplier.Multiplier[name] = val.tofloat();
				}
			}
		}
		
		Table = clone(CIMeleeAttachedOnSpawnDamageMultiplier.Multiplier);
		foreach(name, val in Table)
		{
			if(val < 0.0 || val == 1.0)
				delete CIMeleeAttachedOnSpawnDamageMultiplier.Multiplier[name];
		}
		
		delete LoadMultiplier;
	}
}

::CIMeleeAttachedOnSpawnDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		CIMeleeAttachedOnSpawnDamageMultiplier.LoadMultiplier();
		
		if(CIMeleeAttachedOnSpawnDamageMultiplier.Multiplier.len() <= 0)
		{
			delete EventLib.OnGiveDamage.Common.CIMeleeAttachedOnSpawn;
			delete ::CIMeleeAttachedOnSpawnDamageMultiplier;
		}
		
		delete ::CIMeleeAttachedOnSpawnDamageMultiplierEvents;
    }
}

__CollectEventCallbacks(::CIMeleeAttachedOnSpawnDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnGiveDamage.Common.CIMeleeAttachedOnSpawn <- function (Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(Attacker.ValidateScriptScope())
	{
		local Scope = Attacker.GetScriptScope();
		if(Scope.rawin("CIMAOS_Attachments"))
		{
			local melee_name = Scope.CIMAOS_Attachments.melee_name;
			if(this.rawin(melee_name))
			{
				damagetable.DamageDone *= this[melee_name];
			}
		}
	}
}.bindenv(::CIMeleeAttachedOnSpawnDamageMultiplier.Multiplier)