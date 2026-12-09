/*
	Passive Reloading by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");

::PassiveReloading <-
{
	Settings =
	{
		weapon_smg               = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/smg/gunother/smg_slideforward_1.wav", stepsound = ""}
		weapon_smg_silenced      = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/smg_silenced/gunother/smg_fullautobutton_1.wav", stepsound = ""}
		weapon_smg_mp5           = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/mp5navy/gunother/mp5_slideback.wav", stepsound = ""}
		
		weapon_shotgun_chrome    = {duration = 1.0, stepload = 1, playsounds = 3, sound = "weapons/shotgun_chrome/gunother/shotgun_pump_1.wav", stepsound = "weapons/shotgun_chrome/gunother/shotgun_load_shell_2.wav"}
		weapon_pumpshotgun       = {duration = 1.0, stepload = 1, playsounds = 3, sound = "weapons/shotgun/gunother/shotgun_pump_1.wav", stepsound = "weapons/shotgun/gunother/shotgun_load_shell_2.wav"}
		weapon_shotgun_spas      = {duration = 1.0, stepload = 1, playsounds = 3, sound = "weapons/auto_shotgun_spas/gunother/autoshotgun_boltforward.wav", stepsound = "weapons/auto_shotgun_spas/gunother/auto_shotgun_load_shell_2.wav"}
		weapon_autoshotgun       = {duration = 1.0, stepload = 1, playsounds = 3, sound = "weapons/auto_shotgun/gunother/autoshotgun_boltforward.wav", stepsound = "weapons/auto_shotgun/gunother/auto_shotgun_load_shell_2.wav"}
		
		weapon_rifle             = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/rifle/gunother/rifle_fullautobutton_1.wav", stepsound = ""}
		weapon_rifle_ak47        = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/rifle_ak47/gunother/rifle_slideforward.wav", stepsound = ""}
		weapon_rifle_desert      = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/rifle_desert/gunother/rifle_fullautobutton_1.wav", stepsound = ""}
		weapon_rifle_sg552       = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/sg552/gunother/sg552_boltpullforward.wav", stepsound = ""}
		
		weapon_hunting_rifle     = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/hunting_rifle/gunother/hunting_rifle_cliplocked.wav", stepsound = ""}
		weapon_sniper_military   = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/sniper_military/gunother/sniper_military_slideforward_1.wav", stepsound = ""}
		weapon_sniper_scout      = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/scout/gunother/scout_bolt_forward.wav", stepsound = ""}
		weapon_sniper_awp        = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/awp/gunother/awp_bolt_forward.wav", stepsound = ""}
		
		weapon_grenade_launcher  = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/grenade_launcher/grenadeother/grenade_launcher_shellin.wav", stepsound = ""}
		weapon_rifle_m60         = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/machinegun_m60/gunother/rifle_slideforward.wav", stepsound = ""}
		
		weapon_pistol            = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/pistol/gunother/pistol_slideforward_1.wav", stepsound = ""}
		weapon_pistol_magnum     = {duration = 1.0, stepload = 0, playsounds = 3, sound = "weapons/magnum/gunother/pistol_slideforward_1.wav", stepsound = ""}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("PassiveReloading/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"weapon_smg               = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/smg/gunother/smg_slideforward_1.wav\", stepsound = \"\"}"
				"weapon_smg_silenced      = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/smg_silenced/gunother/smg_fullautobutton_1.wav\", stepsound = \"\"}"
				"weapon_smg_mp5           = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/mp5navy/gunother/mp5_slideback.wav\", stepsound = \"\"}"
				""
				"weapon_shotgun_chrome    = {duration = 1.0, stepload = 1, playsounds = 3, sound = \"weapons/shotgun_chrome/gunother/shotgun_pump_1.wav\", stepsound = \"weapons/shotgun_chrome/gunother/shotgun_load_shell_2.wav\"}"
				"weapon_pumpshotgun       = {duration = 1.0, stepload = 1, playsounds = 3, sound = \"weapons/shotgun/gunother/shotgun_pump_1.wav\", stepsound = \"weapons/shotgun/gunother/shotgun_load_shell_2.wav\"}"
				"weapon_shotgun_spas      = {duration = 1.0, stepload = 1, playsounds = 3, sound = \"weapons/auto_shotgun_spas/gunother/autoshotgun_boltforward.wav\", stepsound = \"weapons/auto_shotgun_spas/gunother/auto_shotgun_load_shell_2.wav\"}"
				"weapon_autoshotgun       = {duration = 1.0, stepload = 1, playsounds = 3, sound = \"weapons/auto_shotgun/gunother/autoshotgun_boltforward.wav\", stepsound = \"weapons/auto_shotgun/gunother/auto_shotgun_load_shell_2.wav\"}"
				""
				"weapon_rifle             = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/rifle/gunother/rifle_fullautobutton_1.wav\", stepsound = \"\"}"
				"weapon_rifle_ak47        = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/rifle_ak47/gunother/rifle_slideforward.wav\", stepsound = \"\"}"
				"weapon_rifle_desert      = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/rifle_desert/gunother/rifle_fullautobutton_1.wav\", stepsound = \"\"}"
				"weapon_rifle_sg552       = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/sg552/gunother/sg552_boltpullforward.wav\", stepsound = \"\"}"
				""
				"weapon_hunting_rifle     = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/hunting_rifle/gunother/hunting_rifle_cliplocked.wav\", stepsound = \"\"}"
				"weapon_sniper_military   = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/sniper_military/gunother/sniper_military_slideforward_1.wav\", stepsound = \"\"}"
				"weapon_sniper_scout      = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/scout/gunother/scout_bolt_forward.wav\", stepsound = \"\"}"
				"weapon_sniper_awp        = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/awp/gunother/awp_bolt_forward.wav\", stepsound = \"\"}"
				""
				"weapon_grenade_launcher  = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/grenade_launcher/grenadeother/grenade_launcher_shellin.wav\", stepsound = \"\"}"
				"weapon_rifle_m60         = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/machinegun_m60/gunother/rifle_slideforward.wav\", stepsound = \"\"}"
				""
				"weapon_pistol            = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/pistol/gunother/pistol_slideforward_1.wav\", stepsound = \"\"}"
				"weapon_pistol_magnum     = {duration = 1.0, stepload = 0, playsounds = 3, sound = \"weapons/magnum/gunother/pistol_slideforward_1.wav\", stepsound = \"\"}"
			]
			
			HelperLib.SaveTable("PassiveReloading/Settings", {}, Array);
		}
		else 
		{
			foreach(weapon, value in Table)
			{
				if(weapon in PassiveReloading.Settings)
				{
					if (typeof(value) == "table")
					{
						foreach(set, val in value)
						{
							if(set in PassiveReloading.Settings[weapon])
								PassiveReloading.Settings[weapon][set] = val;
						}
					}
				}
			}
		}
		
		Table = clone(PassiveReloading.Settings);
		
		foreach(weapon, value in Table)
		{
			value.duration = value.duration.tofloat();
			
			if(value.duration <= 0.0)
			{
				delete PassiveReloading.Settings[weapon];
				continue;
			}
			
			PassiveReloading.Settings[weapon].duration = value.duration;
			PassiveReloading.Settings[weapon].stepload = !!value.stepload;
			PassiveReloading.Settings[weapon].playsounds = value.playsounds.tointeger() & 3;
			PassiveReloading.Settings[weapon].sound = value.sound.tostring();
			PassiveReloading.Settings[weapon].stepsound = value.stepsound.tostring();
			
			if(PassiveReloading.Settings[weapon].stepsound == "")
				PassiveReloading.Settings[weapon].stepsound = PassiveReloading.Settings[weapon].sound;
			
			if(PassiveReloading.Settings[weapon].playsounds & 1)
			{
				if(PassiveReloading.Settings[weapon].sound == "")
					PassiveReloading.Settings[weapon].playsounds = PassiveReloading.Settings[weapon].playsounds & (~1);
				else
				{
					if(!IsSoundPrecached(PassiveReloading.Settings[weapon].sound))
						PrecacheSound(PassiveReloading.Settings[weapon].sound);
				}
			}
			
			if(PassiveReloading.Settings[weapon].playsounds & 2)
			{
				if(PassiveReloading.Settings[weapon].stepsound == "")
					PassiveReloading.Settings[weapon].playsounds = PassiveReloading.Settings[weapon].playsounds & (~2);
				else
				{
					if(!IsSoundPrecached(PassiveReloading.Settings[weapon].stepsound))
						PrecacheSound(PassiveReloading.Settings[weapon].stepsound);
				}
			}
		}
		
		delete LoadSettings;
	}
	
	Reloading = function(args)
	{
		local Weapon = args.weapon;
		if(!Weapon.IsValid())
			return false;
		
		local Owner = Weapon.GetOwnerEntity();
		if(!Owner)
			return false;
		if(Owner.GetActiveWeapon() == Weapon)
			return false;
		
		if(Time() >= args.finish)
		{
			local ammotype = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
			if(ammotype == 1 || ammotype == 2) //pistols
			{
				local maxclip1 = Weapon.GetMaxClip1();
				
				Weapon.SetClip1(maxclip1);
				
				if(args.playsounds & 1)
					EmitSoundOn(args.sound, Owner);
			}
			else
			{
				local ammo = NetProps.GetPropIntArray(Owner, "m_iAmmo", ammotype);
				local clip1 = Weapon.Clip1();
				local maxclip1 = Weapon.GetMaxClip1();
				
				ammo += clip1 - maxclip1;
				if(ammo < 0)
				{
					maxclip1 += ammo;
					ammo = 0;
				}
				
				NetProps.SetPropIntArray(Owner, "m_iAmmo", ammo, ammotype);
				Weapon.SetClip1(maxclip1);
				
				if(args.playsounds & 1)
					EmitSoundOn(args.sound, Owner);
			}
			
			return false;
		}
		
		return true;
	}
	
	StepReloading = function(args)
	{
		local Weapon = args.weapon;
		if(!Weapon.IsValid())
			return false;
		
		local Owner = Weapon.GetOwnerEntity();
		if(!Owner)
			return false;
		if(Owner.GetActiveWeapon() == Weapon)
			return false;
		
		local time = Time();
		
		if(time >= args.next)
		{
			local ammotype = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
			if(ammotype == 1 || ammotype == 2) //pistols
			{
				local clip1 = Weapon.Clip1();
				clip1++;
				
				Weapon.SetClip1(clip1);
				
				if(args.max <= clip1)
				{
					if(args.playsounds & 1)
						EmitSoundOn(args.sound, Owner);
					
					return false;
				}
				
				if(args.playsounds & 2)
					EmitSoundOn(args.stepsound, Owner);
				
				args.next += args.interval;
			}
			else
			{
				local ammo = NetProps.GetPropIntArray(Owner, "m_iAmmo", ammotype);
				local clip1 = Weapon.Clip1();
				
				ammo--;
				clip1++;
				
				NetProps.SetPropIntArray(Owner, "m_iAmmo", ammo, ammotype);
				Weapon.SetClip1(clip1);
				
				if(args.max <= clip1 || ammo <= 0)
				{
					if(args.playsounds & 1)
						EmitSoundOn(args.sound, Owner);
					
					return false;
				}
				
				if(args.playsounds & 2)
					EmitSoundOn(args.stepsound, Owner);
				
				args.next += args.interval;
			}
		}
		
		return true;
	}
	
	CheckUnequip = function(Weapon)
	{
		local Owner = Weapon.GetOwnerEntity();
		if(!Owner)
			return;
		
		if(Owner.GetActiveWeapon() == Weapon)
		{
			if(NetProps.GetPropInt(Weapon, "m_bInReload") > 0)
				DoEntFire("!self", "RunScriptCode", "::PassiveReloading.CheckUnequip(self)", 0.01, null, Weapon);
		}
		else
		{
			local max = Weapon.GetMaxClip1();
			local clip1 = Weapon.Clip1();
			if(max <= clip1)
				return;
			
			local classname = Weapon.GetClassname();
			local sets = PassiveReloading.Settings[classname];
			
			local time = Time();
			if(NetProps.HasProp(Weapon, "m_reloadState")) //CBaseShotgun
			{
				if(sets.stepload)
				{
					local next = NetProps.GetPropFloat(Weapon, "m_reloadStartTime") + NetProps.GetPropFloat(Weapon, "m_reloadStartDuration") * sets.duration;
					local intervel = NetProps.GetPropFloat(Weapon, "m_reloadInsertDuration") * sets.duration;
					
					while(next <= time)
						next += intervel;
					
					TimerLib.AddTimer(0.01, PassiveReloading.StepReloading, 
					{
						weapon = Weapon
						next = next
						interval = intervel
						max = max
						playsounds = sets.playsounds
						sound = sets.sound
						stepsound = sets.stepsound
					}, TIMER_REPEAT);
				}
				else
				{
					local start = NetProps.GetPropFloat(Weapon, "m_reloadStartTime") + NetProps.GetPropFloat(Weapon, "m_reloadStartDuration") * sets.duration;
					local shells = ((NetProps.GetPropInt(Weapon, "m_reloadNumShells") - 1).tofloat() * NetProps.GetPropFloat(Weapon, "m_reloadInsertDuration")) * sets.duration;
					
					TimerLib.AddTimer(0.01, PassiveReloading.Reloading, 
					{
						weapon = Weapon
						finish = start + shells
						playsounds = sets.playsounds
						sound = sets.sound
					}, TIMER_REPEAT);
				}
			}
			else
			{
				if(sets.stepload)
				{
					local interval = 0.1 * sets.duration;
					local next = time + interval;
					
					TimerLib.AddTimer(0.01, PassiveReloading.StepReloading, 
					{
						weapon = Weapon
						next = next
						interval = 0.1 * sets.duration
						max = max
						playsounds = sets.playsounds
						sound = sets.sound
						stepsound = sets.stepsound
					}, TIMER_REPEAT);
				}
				else
				{
					if(sets.duration == 1.0)
					{
						TimerLib.AddTimer(0.01, PassiveReloading.Reloading, 
						{
							weapon = Weapon
							finish = NetProps.GetPropFloat(Weapon, "m_flNextPrimaryAttack")
							playsounds = sets.playsounds
							sound = sets.sound
						}, TIMER_REPEAT);
					}
					else
					{
						local next = NetProps.GetPropFloat(Weapon, "m_flNextPrimaryAttack");
						
						TimerLib.AddTimer(0.01, PassiveReloading.Reloading, 
						{
							weapon = Weapon
							finish = next + (next - time) * (sets.duration - 1.0)
							playsounds = sets.playsounds
							sound = sets.sound
						}, TIMER_REPEAT);
					}
				}
			}
		}
	}
}

::PassiveReloadingEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		PassiveReloading.LoadSettings();
		
		PassiveReloadingEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_weapon_reload = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		local Classname = Weapon.GetClassname();
		
		if(Classname in PassiveReloading.Settings)
			DoEntFire("!self", "RunScriptCode", "::PassiveReloading.CheckUnequip(self)", 0.01, null, Weapon);
	}
}

__CollectEventCallbacks(::PassiveReloadingEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);