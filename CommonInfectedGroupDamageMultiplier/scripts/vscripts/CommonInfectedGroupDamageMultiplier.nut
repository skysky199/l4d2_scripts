/*
	Common Infected Group Damage Multiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");

::CommonInfectedGroupDamageMultiplier <-
{
	Settings = 
	{
		Step = 0.1
		Range = 200.0
		Threshold = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("CommonInfectedGroupDamageMultiplier/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("CommonInfectedGroupDamageMultiplier/Settings", @"
			Step = 0.1
			Range = 200.0
			Threshold = 0
			");
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in CommonInfectedGroupDamageMultiplier.Settings)
				{
					CommonInfectedGroupDamageMultiplier.Settings[name] = val;
				}
			}
		}
		
		CommonInfectedGroupDamageMultiplier.Settings.Step = CommonInfectedGroupDamageMultiplier.Settings.Step.tofloat();
		
		CommonInfectedGroupDamageMultiplier.Settings.Range = CommonInfectedGroupDamageMultiplier.Settings.Range.tofloat();
		
		CommonInfectedGroupDamageMultiplier.Settings.Threshold = CommonInfectedGroupDamageMultiplier.Settings.Threshold.tointeger();
		
		CommonInfectedGroupDamageMultiplier.RangeSqr = CommonInfectedGroupDamageMultiplier.Settings.Range*CommonInfectedGroupDamageMultiplier.Settings.Range;
		
		delete LoadSettings;
	}
	
	UpdateInfecteds = function()
	{
		local inf = null;
		for(local i = this.InfectedCount-1; i >= 0; i--)
		{
			inf = this.Infecteds[i];
			if(inf == null || !inf.IsValid() || inf.GetHealth() <= 0)
			{
				this.Infecteds.remove(i);
				this.InfectedCount--;
			}
		}
		
		if(this.InfectedCount <= 0)
			inf = null
		else
			inf = this.Infecteds[this.InfectedCount-1];
		
		while(inf = Entities.FindByClassname(inf, "infected"))
		{
			if(inf.GetHealth() <= 0)
				continue;
			
			this.Infecteds.append(inf.weakref());
			this.InfectedCount++;
		}
	}
	
	Infecteds = []
	InfectedCount = 0
	RangeSqr = 40000.0
}

::CommonInfectedGroupDamageMultiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		CommonInfectedGroupDamageMultiplier.LoadSettings();
		
		CommonInfectedGroupDamageMultiplierEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::CommonInfectedGroupDamageMultiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.CommonInfectedGroupDamageMultiplier <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!AttackerEntity)
		return;
	if(AttackerEntity.GetClassname() != "infected")
		return;
	
	this.UpdateInfecteds();
	
	local pos = Victim.GetOrigin();
	local counter = 0 - this.Settings.Threshold;
	
	foreach(idx, inf in this.Infecteds)
	{
		if(inf == AttackerEntity)
			continue;
		
		if((inf.GetOrigin() - pos).LengthSqr() <= this.RangeSqr)
		{
			counter++;
		}
	}
	
	if(counter > 0)
	{
		local mul = 1.0 + (counter * this.Settings.Step);
		if(mul < 0.0)
			mul = 0.0;
		
		damagetable.DamageDone *= mul;
	}
}.bindenv(::CommonInfectedGroupDamageMultiplier)