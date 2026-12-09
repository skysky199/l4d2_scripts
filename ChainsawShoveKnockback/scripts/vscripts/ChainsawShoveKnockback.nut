/*
	Chainsaw Shove Knockback by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("EventLib/OnShoved");

::ChainsawShoveKnockback <-
{
	Settings = 
	{
		StumbleWitch = 1
		StumbleTank = 0
		StumbleCharger = 0
		
		Force = 
		{
			Smoker = 800.0
			Hunter = 800.0
			Boomer = 800.0
			Spitter = 800.0
			Jockey = 800.0
			Charger = 800.0
			Tank = 800.0
		}
		Damage = 
		{
			Smoker = 100.0
			Hunter = 100.0
			Boomer = 100.0
			Spitter = 100.0
			Jockey = 100.0
			Charger = 100.0
			Tank = 100.0
			Witch = 100.0
			Common = 100.0
		}
		Sound = 
		{
			Smoker = "weapons/knife/melee_knife_01.wav"
			Hunter = "weapons/knife/melee_knife_01.wav"
			Boomer = "weapons/knife/melee_knife_01.wav"
			Spitter = "weapons/knife/melee_knife_01.wav"
			Jockey = "weapons/knife/melee_knife_01.wav"
			Charger = "weapons/knife/melee_knife_01.wav"
			Tank = "weapons/knife/melee_knife_01.wav"
			Witch = "weapons/knife/melee_knife_01.wav"
			Common = "weapons/knife/melee_knife_01.wav"
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ChainsawShoveKnockback/Settings", ChainsawShoveKnockback.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"StumbleWitch = 1"
				"StumbleTank = 0"
				"StumbleCharger = 0"
				"Force = "
				"{"
				"	Smoker = 800.0"
				"	Hunter = 800.0"
				"	Boomer = 800.0"
				"	Spitter = 800.0"
				"	Jockey = 800.0"
				"	Charger = 800.0"
				"	Tank = 800.0"
				"}"
				"Damage = "
				"{"
				"	Smoker = 100.0"
				"	Hunter = 100.0"
				"	Boomer = 100.0"
				"	Spitter = 100.0"
				"	Jockey = 100.0"
				"	Charger = 100.0"
				"	Tank = 100.0"
				"	Witch = 100.0"
				"	Common = 100.0"
				"}"
				"Sound = "
				"{"
				"	Smoker = \"weapons/knife/melee_knife_01.wav\""
				"	Hunter = \"weapons/knife/melee_knife_01.wav\""
				"	Boomer = \"weapons/knife/melee_knife_01.wav\""
				"	Spitter = \"weapons/knife/melee_knife_01.wav\""
				"	Jockey = \"weapons/knife/melee_knife_01.wav\""
				"	Charger = \"weapons/knife/melee_knife_01.wav\""
				"	Tank = \"weapons/knife/melee_knife_01.wav\""
				"	Witch = \"weapons/knife/melee_knife_01.wav\""
				"	Common = \"weapons/knife/melee_knife_01.wav\""
				"}"
			]
			HelperLib.SaveTable("ChainsawShoveKnockback/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ChainsawShoveKnockback.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if(n in ChainsawShoveKnockback.Settings[name])
							{
								ChainsawShoveKnockback.Settings[name][n] = v;
							}
						}
					}
					else
					{
						ChainsawShoveKnockback.Settings[name] = val;
					}
				}
			}
		}
		
		ChainsawShoveKnockback.Settings.StumbleWitch = !!ChainsawShoveKnockback.Settings.StumbleWitch;
		ChainsawShoveKnockback.Settings.StumbleTank = !!ChainsawShoveKnockback.Settings.StumbleTank;
		ChainsawShoveKnockback.Settings.StumbleCharger = !!ChainsawShoveKnockback.Settings.StumbleCharger;
		
		foreach(n, v in ChainsawShoveKnockback.Settings.Force)
		{
			v = v.tofloat();
			if(v < 0.0)
				v = 0.0;
			
			ChainsawShoveKnockback.Settings.Force[n] = v;
		}
		
		foreach(n, v in ChainsawShoveKnockback.Settings.Damage)
		{
			v = v.tofloat();
			if(v < 0.0)
				v = 0.0;
			
			ChainsawShoveKnockback.Settings.Damage[n] = v;
		}
		
		foreach(n, v in ChainsawShoveKnockback.Settings.Sound)
		{
			if(v == null)
				v = "";
			else
				v = v.tostring();
			
			ChainsawShoveKnockback.Settings.Sound[n] = v;
		}
		
		delete LoadSettings;
	}
	
	Knockback = function(args)
	{
		local Target = args.target;
		local Velocity = args.velocity;
		
		TimerLib.AddTimer(0.0, function()
		{
			if(Target.IsValid())
			{
				if(Target.IsStaggering())
				{
					NetProps.SetPropFloat(Target, "m_staggerTimer.m_timestamp", 0.0);
					HelperLib.RequestFrame(::ChainsawShoveKnockback.Knockback, {target = Target, velocity = Velocity});
				}
				else
				{
					Target.ApplyAbsVelocityImpulse(Velocity);
				}
			}
			
			return false;
		});
	}
}

::ChainsawShoveKnockbackEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ChainsawShoveKnockback.LoadSettings();
		
		foreach(n, s in ChainsawShoveKnockback.Settings.Sound)
		{
			if(s == "")
				continue;
			if(!IsSoundPrecached(s))
				PrecacheSound(s);
		}
		
		foreach(Player in HelperLib.GetPlayers())
		{
			foreach(n, s in ChainsawShoveKnockback.Settings.Sound)
			{
				if(s == "")
					continue;
				Player.PrecacheScriptSound(s);
			}
		}
		
		ChainsawShoveKnockbackEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
}

__CollectEventCallbacks(::ChainsawShoveKnockbackEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnShoved.Smoker.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local force = this.Settings.Force.Smoker;
	local damage = this.Settings.Damage.Smoker;
	local sound = this.Settings.Sound.Smoker;
	
	if(force > 0.0)
	{
		local vec = Victim.GetOrigin() - Shover.GetOrigin();
		local len = vec.Length();
		if(len <= 0.0)
		{
			vec = Victim.GetForwardVector();
			len = 1.0;
		}
		
		local vel = (vec.Scale(force/len));
		
		vel.z = 270.0;
		
		this.Knockback({target = Victim, velocity = vel});
	}
	
	if(damage > 0.0)
	{
		Victim.TakeDamage(damage, 83886080, Shover);//DMG_DISSOLVE|DMG_PLASMA
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)

::EventLib.OnShoved.Hunter.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local force = this.Settings.Force.Hunter;
	local damage = this.Settings.Damage.Hunter;
	local sound = this.Settings.Sound.Hunter;
	
	if(force > 0.0)
	{
		local vec = Victim.GetOrigin() - Shover.GetOrigin();
		local len = vec.Length();
		if(len <= 0.0)
		{
			vec = Victim.GetForwardVector();
			len = 1.0;
		}
		
		local vel = (vec.Scale(force/len));
		
		vel.z = 270.0;
		
		this.Knockback({target = Victim, velocity = vel});
	}
	
	if(damage > 0.0)
	{
		Victim.TakeDamage(damage, 83886080, Shover);//DMG_DISSOLVE|DMG_PLASMA
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)

::EventLib.OnShoved.Boomer.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local force = this.Settings.Force.Boomer;
	local damage = this.Settings.Damage.Boomer;
	local sound = this.Settings.Sound.Boomer;
	
	if(force > 0.0)
	{
		local vec = Victim.GetOrigin() - Shover.GetOrigin();
		local len = vec.Length();
		if(len <= 0.0)
		{
			vec = Victim.GetForwardVector();
			len = 1.0;
		}
		
		local vel = (vec.Scale(force/len));
		
		vel.z = 270.0;
		
		this.Knockback({target = Victim, velocity = vel});
	}
	
	if(damage > 0.0)
	{
		Victim.TakeDamage(damage, 83886080, Shover);//DMG_DISSOLVE|DMG_PLASMA
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)

::EventLib.OnShoved.Spitter.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local force = this.Settings.Force.Spitter;
	local damage = this.Settings.Damage.Spitter;
	local sound = this.Settings.Sound.Spitter;
	
	if(force > 0.0)
	{
		local vec = Victim.GetOrigin() - Shover.GetOrigin();
		local len = vec.Length();
		if(len <= 0.0)
		{
			vec = Victim.GetForwardVector();
			len = 1.0;
		}
		
		local vel = (vec.Scale(force/len));
		
		vel.z = 270.0;
		
		this.Knockback({target = Victim, velocity = vel});
	}
	
	if(damage > 0.0)
	{
		Victim.TakeDamage(damage, 83886080, Shover);//DMG_DISSOLVE|DMG_PLASMA
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)

::EventLib.OnShoved.Jockey.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local force = this.Settings.Force.Jockey;
	local damage = this.Settings.Damage.Jockey;
	local sound = this.Settings.Sound.Jockey;
	
	if(force > 0.0)
	{
		local vec = Victim.GetOrigin() - Shover.GetOrigin();
		local len = vec.Length();
		if(len <= 0.0)
		{
			vec = Victim.GetForwardVector();
			len = 1.0;
		}
		
		local vel = (vec.Scale(force/len));
		
		vel.z = 270.0;
		
		this.Knockback({target = Victim, velocity = vel});
	}
	
	if(damage > 0.0)
	{
		Victim.TakeDamage(damage, 83886080, Shover);//DMG_DISSOLVE|DMG_PLASMA
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)

::EventLib.OnShoved.Charger.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local stumble = this.Settings.StumbleCharger;
	local force = this.Settings.Force.Charger;
	local damage = this.Settings.Damage.Charger;
	local sound = this.Settings.Sound.Charger;
	
	if(stumble)
	{
		Victim.Stagger(Victim.GetOrigin() - Shover.GetForwardVector());
		
		NetProps.SetPropInt(Victim, "m_afButtonDisabled", NetProps.GetPropInt(Victim, "m_afButtonDisabled") | IN_ATTACK2);
		TimerLib.AddTimer(0.01, function()
		{
			if(Victim.IsValid())
			{
				if(Victim.IsStaggering())
				{
					return true;
				}
				else
				{
					NetProps.SetPropInt(Victim, "m_afButtonDisabled", NetProps.GetPropInt(Victim, "m_afButtonDisabled") & (~IN_ATTACK2));
				}
			}
			
			return false;
		}, null, TIMER_REPEAT);
	}
	else if(force > 0.0)
	{
		local vec = Victim.GetOrigin() - Shover.GetOrigin();
		local len = vec.Length();
		if(len <= 0.0)
		{
			vec = Victim.GetForwardVector();
			len = 1.0;
		}
		
		local vel = (vec.Scale(force/len));
		
		vel.z = 270.0;
		
		this.Knockback({target = Victim, velocity = vel});
	}
	
	if(damage > 0.0)
	{
		Victim.TakeDamage(damage, 83886080, Shover);//DMG_DISSOLVE|DMG_PLASMA
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)

::EventLib.OnShoved.Tank.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local stumble = this.Settings.StumbleTank;
	local force = this.Settings.Force.Tank;
	local damage = this.Settings.Damage.Tank;
	local sound = this.Settings.Sound.Tank;
	
	if(stumble)
	{
		Victim.Stagger(Victim.GetOrigin() - Shover.GetForwardVector());
		
		NetProps.SetPropInt(Victim, "m_afButtonDisabled", NetProps.GetPropInt(Victim, "m_afButtonDisabled") | IN_ATTACK2);
		TimerLib.AddTimer(0.01, function()
		{
			if(Victim.IsValid())
			{
				if(Victim.IsStaggering())
				{
					return true;
				}
				else
				{
					NetProps.SetPropInt(Victim, "m_afButtonDisabled", NetProps.GetPropInt(Victim, "m_afButtonDisabled") & (~IN_ATTACK2));
				}
			}
			
			return false;
		}, null, TIMER_REPEAT);
	}
	else if(force > 0.0)
	{
		local vec = Victim.GetOrigin() - Shover.GetOrigin();
		local len = vec.Length();
		if(len <= 0.0)
		{
			vec = Victim.GetForwardVector();
			len = 1.0;
		}
		
		local vel = (vec.Scale(force/len));
		
		vel.z = 270.0;
		
		this.Knockback({target = Victim, velocity = vel});
	}
	
	if(damage > 0.0)
	{
		Victim.TakeDamage(damage, 83886080, Shover);//DMG_DISSOLVE|DMG_PLASMA
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)

::EventLib.OnShoved.Witch.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local stumble = this.Settings.StumbleWitch;
	local damage = this.Settings.Damage.Witch;
	local sound = this.Settings.Sound.Witch;
	
	if(stumble)
	{
		//DMG_BLAST|DMG_HEADSHOT
		Victim.TakeDamage(0.01, 1073741888, Shover);
	}
	
	if(damage > 0.0)
	{
		//DMG_DISSOLVE|DMG_PLASMA
		Victim.TakeDamage(damage, 83886080, Shover);
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)

::EventLib.OnShoved.Common.ChainsawShoveKnockback <- function(Victim, VictimID, Shover, ShoverID)
{
	local Weapon = Shover.GetActiveWeapon();
	if(!Weapon)
		return;
	if(Weapon.GetClassname() != "weapon_chainsaw")
		return;
	
	local damage = this.Settings.Damage.Common;
	local sound = this.Settings.Sound.Common;
	
	if(damage > 0.0)
	{
		Victim.TakeDamage(damage, 83886080, Shover);//DMG_DISSOLVE|DMG_PLASMA
	}
	
	if(sound != "")
	{
		EmitSoundOn(sound, Victim);
	}
}.bindenv(::ChainsawShoveKnockback)