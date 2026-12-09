/*
	Armless Infected Damage Mutiplier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnGiveDamage");

::ArmlessInfectedDamageMutiplier <-
{
	Multiplier = 
	{
		SingleHalfArm = 1.0
		SingleArm = 1.0
		ArmHalfArm = 1.0
		BothHalfArm = 1.0
		BothArm = 1.0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ArmlessInfectedDamageMutiplier/Multiplier");
		
		if (Table == null)
		{
			local Array = 
			[
				"SingleHalfArm = 1.0"
				"SingleArm = 1.0"
				"ArmHalfArm = 1.0"
				"BothHalfArm = 1.0"
				"BothArm = 1.0"
			]
			HelperLib.SaveTable("ArmlessInfectedDamageMutiplier/Multiplier", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ArmlessInfectedDamageMutiplier.Multiplier)
				{
					ArmlessInfectedDamageMutiplier.Multiplier[name] = val.tofloat();
				}
			}
		}
		
		if(ArmlessInfectedDamageMutiplier.Multiplier.SingleHalfArm >= 0.0 && ArmlessInfectedDamageMutiplier.Multiplier.SingleHalfArm != 1.0)
		{
			ArmlessInfectedDamageMutiplier.MulFuncs.append(function(halfarm, arm)
			{
				if(halfarm == 1 && arm == 0)
					return this.SingleHalfArm;
				return -1.0;
			}.bindenv(::ArmlessInfectedDamageMutiplier.Multiplier));
		}
		else
		{
			delete ArmlessInfectedDamageMutiplier.Multiplier.SingleHalfArm;
		}
		
		if(ArmlessInfectedDamageMutiplier.Multiplier.SingleArm >= 0.0 && ArmlessInfectedDamageMutiplier.Multiplier.SingleArm != 1.0)
		{
			ArmlessInfectedDamageMutiplier.MulFuncs.append(function(halfarm, arm)
			{
				if(halfarm == 0 && arm == 1)
					return this.SingleArm;
				return -1.0;
			}.bindenv(::ArmlessInfectedDamageMutiplier.Multiplier));
		}
		else
		{
			delete ArmlessInfectedDamageMutiplier.Multiplier.SingleArm;
		}
		
		if(ArmlessInfectedDamageMutiplier.Multiplier.ArmHalfArm >= 0.0 && ArmlessInfectedDamageMutiplier.Multiplier.ArmHalfArm != 1.0)
		{
			ArmlessInfectedDamageMutiplier.MulFuncs.append(function(halfarm, arm)
			{
				if(halfarm == 1 && arm == 1)
					return this.ArmHalfArm;
				return -1.0;
			}.bindenv(::ArmlessInfectedDamageMutiplier.Multiplier));
		}
		else
		{
			delete ArmlessInfectedDamageMutiplier.Multiplier.ArmHalfArm;
		}
		
		if(ArmlessInfectedDamageMutiplier.Multiplier.BothHalfArm >= 0.0 && ArmlessInfectedDamageMutiplier.Multiplier.BothHalfArm != 1.0)
		{
			ArmlessInfectedDamageMutiplier.MulFuncs.append(function(halfarm, arm)
			{
				if(halfarm == 2)
					return this.BothHalfArm;
				return -1.0;
			}.bindenv(::ArmlessInfectedDamageMutiplier.Multiplier));
		}
		else
		{
			delete ArmlessInfectedDamageMutiplier.Multiplier.BothHalfArm;
		}
		
		if(ArmlessInfectedDamageMutiplier.Multiplier.BothArm >= 0.0 && ArmlessInfectedDamageMutiplier.Multiplier.BothArm != 1.0)
		{
			ArmlessInfectedDamageMutiplier.MulFuncs.append(function(halfarm, arm)
			{
				if(arm == 2)
					return this.BothArm;
				return -1.0;
			}.bindenv(::ArmlessInfectedDamageMutiplier.Multiplier));
		}
		else
		{
			delete ArmlessInfectedDamageMutiplier.Multiplier.BothArm;
		}
		
		delete LoadSettings;
	}
	
	MulFuncs = []
}

::ArmlessInfectedDamageMutiplierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ArmlessInfectedDamageMutiplier.LoadSettings();
		
		if(ArmlessInfectedDamageMutiplier.MulFuncs.len() <= 0)
		{
			delete EventLib.OnGiveDamage.Common.ArmlessInfectedDamageMutiplier;
			delete ::ArmlessInfectedDamageMutiplier;
		}
		
		delete ::ArmlessInfectedDamageMutiplierEvents;
    }
}

__CollectEventCallbacks(::ArmlessInfectedDamageMutiplierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnGiveDamage.Common.ArmlessInfectedDamageMutiplier <- function (Attacker, AttackerID, Victim, VictimID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	local Gender = NetProps.GetPropInt(Attacker, "m_Gender");
	switch(Gender)
	{
		case GENDER_FEMALE: case GENDER_FEMALE_L4D1: 
		{
			local Wound1 = NetProps.GetPropInt(Attacker, "m_iRequestedWound1");
			local Wound2 = NetProps.GetPropInt(Attacker, "m_iRequestedWound2");
			local halfarm = 0;
			local arm = 0
			
			switch(Wound1)
			{
				case 12: case 18:
				{
					halfarm++;
					break;
				}
				case 9: case 10: case 11: case 17:
				{
					arm++;
					break;
				}
			}
			
			switch(Wound2)
			{
				case 12: case 18:
				{
					halfarm++;
					break;
				}
				case 9: case 10: case 11: case 17:
				{
					arm++;
					break;
				}
			}
			
			if(halfarm || arm)
			{
				local mul;
				foreach(idx, func in this.MulFuncs)
				{
					mul = func(halfarm, arm);
					if(mul >= 0.0)
					{
						damagetable.DamageDone *= mul;
						break;
					}
				}
			}
			
			break;
		}
		case GENDER_MALE: case GENDER_MALE_L4D1: case GENDER_POLICE_L4D1:
		case GENDER_MUDMAN: case GENDER_ROADCREW: case GENDER_CLOWN: case GENDER_FALLENSURVIVOR: 
		{
			local Wound1 = NetProps.GetPropInt(Attacker, "m_iRequestedWound1");
			local Wound2 = NetProps.GetPropInt(Attacker, "m_iRequestedWound2");
			local halfarm = 0;
			local arm = 0
			
			switch(Wound1)
			{
				case 13: case 19:
				{
					halfarm++;
					break;
				}
				case 10: case 11: case 12: case 18:
				{
					arm++;
					break;
				}
			}
			
			switch(Wound2)
			{
				case 13: case 19:
				{
					halfarm++;
					break;
				}
				case 10: case 11: case 12: case 18:
				{
					arm++;
					break;
				}
			}
			
			if(halfarm || arm)
			{
				local mul;
				foreach(idx, func in this.MulFuncs)
				{
					mul = func(halfarm, arm);
					if(mul >= 0.0)
					{
						damagetable.DamageDone *= mul;
						break;
					}
				}
			}
			
			break;
		}
		case GENDER_CEDA:
		{
			local Wound1 = NetProps.GetPropInt(Attacker, "m_iRequestedWound1");
			local Wound2 = NetProps.GetPropInt(Attacker, "m_iRequestedWound2");
			local halfarm = 0;
			local arm = 0
			
			switch(Wound1)
			{
				case 3: case 7:
				{
					halfarm++;
					break;
				}
				case 2: case 6:
				{
					arm++;
					break;
				}
			}
			
			switch(Wound2)
			{
				case 3: case 7:
				{
					halfarm++;
					break;
				}
				case 2: case 6:
				{
					arm++;
					break;
				}
			}
			
			if(halfarm || arm)
			{
				local mul;
				foreach(idx, func in this.MulFuncs)
				{
					mul = func(halfarm, arm);
					if(mul >= 0.0)
					{
						damagetable.DamageDone *= mul;
						break;
					}
				}
			}
			
			break;
		}
		default:
		{
			break;
		}
	}
}.bindenv(::ArmlessInfectedDamageMutiplier)