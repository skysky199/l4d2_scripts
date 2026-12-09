/*
	Shove Mechanic Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnShoved");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnBash");

::ShoveMechanicModifier <-
{
	Settings = 
	{
		AllowAmbush = true
		Threshold = 
		{
			Smoker = 4
			Boomer = 4
			Hunter = 4
			Spitter = 4
			Jockey = 4
			Charger = -1
			Witch = -1
			Tank = -1
			Survivor = -1
			Common = 4
			Ceda = 4
			Mudman = 4
			Roadcrew = 4
			FallenSurvivor = -1
			Riot = -1
			Clown = 4
			Jimmy = -1
		}
		Interval = 
		{
			Smoker = 5.0
			Boomer = 5.0
			Hunter = 5.0
			Spitter = 5.0
			Jockey = 5.0
			Charger = 5.0
			Witch = 5.0
			Tank = 5.0
			Survivor = 5.0
			Common = 5.0
			Ceda = 5.0
			Mudman = 5.0
			Roadcrew = 5.0
			FallenSurvivor = 5.0
			Riot = 5.0
			Clown = 5.0
			Jimmy = 5.0
		}
		ForceStumble = 
		{
			Charger = false
			Witch = false
			Tank = false
			Survivor = false
		}
		Percentage = false
		Damage = 
		{
			Smoker = 250.0
			Boomer = 250.0
			Hunter = 250.0
			Hunter = 250.0
			Spitter = 250.0
			Jockey = 250.0
			Charger = 250.0
			Witch = 250.0
			Tank = 250.0
			Survivor = 5.0
			Common = 250.0
			Ceda = 250.0
			Mudman = 250.0
			Roadcrew = 250.0
			FallenSurvivor = 250.0
			Riot = 250.0
			Clown = 250.0
			Jimmy = 250.0
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ShoveMechanicModifier/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"AllowAmbush = true"
				"Threshold = "
				"{"
				"	Smoker = 4"
				"	Boomer = 4"
				"	Hunter = 4"
				"	Spitter = 4"
				"	Jockey = 4"
				"	Charger = -1"
				"	Witch = -1"
				"	Tank = -1"
				"	Survivor = -1"
				"	Common = 4"
				"	Ceda = 4"
				"	Mudman = 4"
				"	Roadcrew = 4"
				"	FallenSurvivor = -1"
				"	Riot = -1"
				"	Clown = 4"
				"	Jimmy = -1"
				"}"
				"Interval = "
				"{"
				"	Smoker = 5.0"
				"	Boomer = 5.0"
				"	Hunter = 5.0"
				"	Spitter = 5.0"
				"	Jockey = 5.0"
				"	Charger = 5.0"
				"	Witch = 5.0"
				"	Tank = 5.0"
				"	Survivor = 5.0"
				"	Common = 5.0"
				"	Ceda = 5.0"
				"	Mudman = 5.0"
				"	Roadcrew = 5.0"
				"	FallenSurvivor = 5.0"
				"	Riot = 5.0"
				"	Clown = 5.0"
				"	Jimmy = 5.0"
				"}"
				"ForceStumble = "
				"{"
				"	Charger = false"
				"	Witch = false"
				"	Tank = false"
				"	Survivor = false"
				"}"
				"Percentage = false"
				"Damage = "
				"{"
				"	Smoker = 250.0"
				"	Boomer = 250.0"
				"	Hunter = 250.0"
				"	Spitter = 250.0"
				"	Jockey = 250.0"
				"	Charger = 250.0"
				"	Witch = 250.0"
				"	Tank = 250.0"
				"	Survivor = 5.0"
				"	Common = 250.0"
				"	Ceda = 250.0"
				"	Mudman = 250.0"
				"	Roadcrew = 250.0"
				"	FallenSurvivor = 250.0"
				"	Riot = 250.0"
				"	Clown = 250.0"
				"	Jimmy = 250.0"
				"}"
			]
			
			HelperLib.SaveTable("ShoveMechanicModifier/Settings", {}, Array);
		}
		else
		{
			foreach(setting, val in Table)
			{
				if (setting in ShoveMechanicModifier.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(s, v in val)
						{
							if(s in ShoveMechanicModifier.Settings[setting])
								ShoveMechanicModifier.Settings[setting][s] = v;
						}
					}
					else
					{
						ShoveMechanicModifier.Settings[setting] = val;
					}
				}
			}
		}
		
		ShoveMechanicModifier.Settings.AllowAmbush = !!ShoveMechanicModifier.Settings.AllowAmbush;
		
		foreach(s, v in ShoveMechanicModifier.Settings.Threshold)
		{
			ShoveMechanicModifier.Settings.Threshold[s] = v.tointeger();
			
			if(ShoveMechanicModifier.Settings.Threshold[s] < 0)
			{
				if(s == "Survivor")
				{
					if("ShoveMechanicModifier" in EventLib.OnTakeDamage.Survivor)
						delete EventLib.OnTakeDamage.Survivor.ShoveMechanicModifier;
					if("ShoveMechanicModifier" in EventLib.OnShoved.Survivor)
						delete EventLib.OnShoved.Survivor.ShoveMechanicModifier;
					if("ShoveMechanicModifier" in EventLib.OnTakeDamage.L4D1Survivor)
						delete EventLib.OnTakeDamage.L4D1Survivor.ShoveMechanicModifier;
					if("ShoveMechanicModifier" in EventLib.OnShoved.L4D1Survivor)
						delete EventLib.OnShoved.L4D1Survivor.ShoveMechanicModifier;
				}
				else
				{
					if(s in EventLib.OnTakeDamage && "ShoveMechanicModifier" in EventLib.OnTakeDamage[s])
						delete EventLib.OnTakeDamage[s].ShoveMechanicModifier;
					if(s in EventLib.OnShoved && "ShoveMechanicModifier" in EventLib.OnShoved[s])
						delete EventLib.OnShoved[s].ShoveMechanicModifier;
					
					if(s in ShoveMechanicModifier.AllowedGenderFuncs)
					{
						ShoveMechanicModifier.AllowedGenderFuncs[s] = function(Gender)
						{
							return null;
						}
					}
				}
			}
		}
		
		foreach(s, v in ShoveMechanicModifier.Settings.Interval)
		{
			ShoveMechanicModifier.Settings.Interval[s] = v.tofloat();
		}
		
		foreach(s, v in ShoveMechanicModifier.Settings.ForceStumble)
		{
			ShoveMechanicModifier.Settings.ForceStumble[s] = !!v;
			
			if(!ShoveMechanicModifier.Settings.ForceStumble[s])
			{
				if(s == "Survivor")
				{
					if("ShoveMechanicModifier_ForceStumble" in EventLib.OnShoved.Survivor)
						delete EventLib.OnShoved.Survivor.ShoveMechanicModifier_ForceStumble;
					if("ShoveMechanicModifier_ForceStumble" in EventLib.OnShoved.L4D1Survivor)
						delete EventLib.OnShoved.L4D1Survivor.ShoveMechanicModifier_ForceStumble;
				}
				else
				{
					if(s in EventLib.OnShoved && "ShoveMechanicModifier_ForceStumble" in EventLib.OnShoved[s])
						delete EventLib.OnShoved[s].ShoveMechanicModifier_ForceStumble;
				}
			}
		}
		
		ShoveMechanicModifier.Settings.Percentage = !!ShoveMechanicModifier.Settings.Percentage;
		
		foreach(s, v in ShoveMechanicModifier.Settings.Damage)
		{
			v = v.tofloat();
			if(v < 0.0)
				v = 0.0;
			
			if(ShoveMechanicModifier.Settings.Percentage)
				v = v/100.0;
			
			ShoveMechanicModifier.Settings.Damage[s] = v;
		}
		
		delete LoadSettings;
	}
	
	AllowedGenderFuncs = 
	{
		Common = function(Gender)
		{
			if(Gender >= GENDER_CEDA && Gender <= GENDER_JIMMY)
				return null;
			return "Common";
		}
		Ceda = function(Gender)
		{
			if(Gender == GENDER_CEDA)
				return "Ceda";
			return null;
		}
		Mudman = function(Gender)
		{
			if(Gender == GENDER_MUDMAN)
				return "Mudman";
			return null;
		}
		Roadcrew = function(Gender)
		{
			if(Gender == GENDER_ROADCREW)
				return "Roadcrew";
			return null;
		}
		FallenSurvivor = function(Gender)
		{
			if(Gender == GENDER_FALLENSURVIVOR)
				return "FallenSurvivor";
			return null;
		}
		Riot = function(Gender)
		{
			if(Gender == GENDER_RIOT)
				return "Riot";
			return null;
		}
		Clown = function(Gender)
		{
			if(Gender == GENDER_CLOWN)
				return "Clown";
			return null;
		}
		Jimmy = function(Gender)
		{
			if(Gender == GENDER_JIMMY)
				return "Jimmy";
			return null;
		}
	}
}

::ShoveMechanicModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ShoveMechanicModifier.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", @"
		if(""SessionOptions"" in getroottable())
		{
			local cm_HeadshotOnly = 0;
			if(""DirectorOptions"" in DirectorScript.MapScript.ChallengeScript && ""cm_HeadshotOnly"" in DirectorScript.MapScript.ChallengeScript.DirectorOptions)
				cm_HeadshotOnly = DirectorScript.MapScript.ChallengeScript.DirectorOptions.cm_HeadshotOnly;
			else if(""DirectorOptions"" in DirectorScript.MapScript.LocalScript && ""cm_HeadshotOnly"" in DirectorScript.MapScript.LocalScript.DirectorOptions)
				cm_HeadshotOnly = DirectorScript.MapScript.LocalScript.DirectorOptions.cm_HeadshotOnly;
			else if(""DirectorOptions"" in DirectorScript.MapScript && ""cm_HeadshotOnly"" in DirectorScript.MapScript.DirectorOptions)
				cm_HeadshotOnly = DirectorScript.MapScript.DirectorOptions.cm_HeadshotOnly;
			else if(""DirectorOptions"" in DirectorScript && ""cm_HeadshotOnly"" in DirectorScript.DirectorOptions)
				cm_HeadshotOnly = DirectorScript.DirectorOptions.cm_HeadshotOnly;
			
			if(cm_HeadshotOnly)
				delete ::EventLib.OnBash.Player.ShoveMechanicModifier;
		}
		", 1.0, null, Entities.First());
		
		if(ShoveMechanicModifier.Settings.ForceStumble.Charger)
			Convars.SetValue("z_charger_allow_shove", 1);
		
		ShoveMechanicModifierEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
}

__CollectEventCallbacks(::ShoveMechanicModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier <- function (Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(Damage < 1.0)
		return;
	if(DamageType != DMG_CLUB || !AttackerPlayer || Weapon)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	if(Victim.ValidateScriptScope())
	{
		if(Victim.GetScriptScope().rawin("SMM_AllowDamage"))
			return;
	}
	damagetable.DamageDone = 0.0;
}

::EventLib.OnTakeDamage.Boomer.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
::EventLib.OnTakeDamage.Hunter.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
::EventLib.OnTakeDamage.Spitter.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
::EventLib.OnTakeDamage.Jockey.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
::EventLib.OnTakeDamage.Charger.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
//.EventLib.OnTakeDamage.Witch.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
//.EventLib.OnTakeDamage.Tank.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
//.EventLib.OnTakeDamage.Survivor.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
//.EventLib.OnTakeDamage.L4D1Survivor.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;
//.EventLib.OnTakeDamage.Common.ShoveMechanicModifier <- ::EventLib.OnTakeDamage.Smoker.ShoveMechanicModifier;

::EventLib.OnShoved.Smoker.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
		
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Smoker)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Smoker, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Smoker, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Smoker > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Smoker, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Boomer.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
		
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Boomer)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Boomer, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Boomer, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Boomer > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Boomer, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Hunter.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
			
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Hunter)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Hunter, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Hunter, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Hunter > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Hunter, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Spitter.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
			
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Spitter)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Spitter, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Spitter, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Spitter > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Spitter, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Jockey.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
			
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Jockey)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Jockey, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Jockey, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Jockey > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Jockey, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Charger.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
		
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Charger)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Charger, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Charger, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Charger > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Charger, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Witch.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
		
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Witch)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Witch, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Witch, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Witch > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Witch, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Witch.ShoveMechanicModifier_ForceStumble <- function (Victim, VictimID, Shover, ShoverID)
{
	if("DisableWitchStagger" in EventLib.OnTakeDamage.Witch)
	{
		local func = ::EventLib.OnTakeDamage.Witch.DisableWitchStagger;
		delete ::EventLib.OnTakeDamage.Witch.DisableWitchStagger;
		
		Victim.TakeDamage(0.01, DMG_BLAST, Shover);
		
		::EventLib.OnTakeDamage.Witch.DisableWitchStagger <- func;
	}
	else
		Victim.TakeDamage(0.01, DMG_BLAST, Shover);
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Tank.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
		
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Tank)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Tank, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Tank, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Tank > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Tank, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Tank.ShoveMechanicModifier_ForceStumble <- function (Victim, VictimID, Shover, ShoverID)
{
	Victim.Stagger(Victim.GetOrigin() - Shover.GetForwardVector());
}

::EventLib.OnShoved.Survivor.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
		
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Threshold.Survivor)
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Damage.Survivor, DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Damage.Survivor, DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Interval.Survivor > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Interval.Survivor, null, Victim);
	}
}.bindenv(::ShoveMechanicModifier.Settings)

::EventLib.OnShoved.Survivor.ShoveMechanicModifier_ForceStumble <- function (Victim, VictimID, Shover, ShoverID)
{
	Victim.Stagger(Victim.GetOrigin() - Shover.GetForwardVector());
}

::EventLib.OnShoved.L4D1Survivor.ShoveMechanicModifier <- EventLib.OnShoved.Survivor.ShoveMechanicModifier;
::EventLib.OnShoved.L4D1Survivor.ShoveMechanicModifier_ForceStumble <- EventLib.OnShoved.Survivor.ShoveMechanicModifier_ForceStumble;

::EventLib.OnShoved.Common.ShoveMechanicModifier <- function (Victim, VictimID, Shover, ShoverID)
{
	if(Victim.ValidateScriptScope())
	{
		local Gender = NetProps.GetPropInt(Victim, "m_Gender");
		local Who = null;
		foreach(i, func in this.AllowedGenderFuncs)
		{
			if(Who = func(Gender))
				break;
		}
		
		if(!Who)
			return;
		
		local Scope = Victim.GetScriptScope();
		if(!("SMM_Counter" in Scope))
			Scope.SMM_Counter <- 0;
		
		Scope.SMM_Counter++;
		if(Scope.SMM_Counter > this.Settings.Threshold[Who])
		{
			Scope.SMM_AllowDamage <- true;
			
			if(this.Settings.Percentage)
				Victim.TakeDamage((Victim.GetMaxHealth() + 1.0) * this.Settings.Damage[Who], DMG_CLUB, Shover);
			else
				Victim.TakeDamage(this.Settings.Damage[Who], DMG_CLUB, Shover);
			
			delete Scope.SMM_AllowDamage;
		}
		
		if(this.Settings.Interval[Who] > 0.0)
			DoEntFire("!self", "RunScriptCode", "this.SMM_Counter--;", this.Settings.Interval[Who], null, Victim);
	}
}.bindenv(::ShoveMechanicModifier)

::EventLib.OnBash.Player.ShoveMechanicModifier <- function(Attacker, AttackerID, VictimPlayer, VictimEntity, VictimID)
{
	if(VictimEntity && VictimEntity.GetClassname() == "infected")
	{
		if(this.Settings.AllowAmbush && VictimEntity.ValidateScriptScope())
		{
			if(!("SMM_Counter" in VictimEntity.GetScriptScope()))
				return ALLOW_BASH_ALL;
		}
		
		local Gender = NetProps.GetPropInt(VictimEntity, "m_Gender");
		local Who = null;
		foreach(i, func in this.AllowedGenderFuncs)
		{
			if(Who = func(Gender))
				break;
		}
		
		if(!Who)
			return ALLOW_BASH_ALL;
		return ALLOW_BASH_PUSHONLY;
	}
	
	return ALLOW_BASH_ALL;
}.bindenv(::ShoveMechanicModifier)