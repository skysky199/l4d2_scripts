/*
	Weapon Deploy Time Modifier by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnWeaponSwitch");

::WeaponDeployTimeModifier <-
{
	Settings = 
	{
		weapon_smg						= 1.0
		weapon_smg_silenced				= 1.0
		weapon_smg_mp5					= 0.9
		weapon_shotgun_chrome			= 1.0
		weapon_pumpshotgun				= 1.0
		weapon_shotgun_spas				= 1.0
		weapon_autoshotgun				= 1.0
		weapon_rifle					= 0.98
		weapon_rifle_ak47				= 1.0
		weapon_rifle_desert				= 1.0
		weapon_rifle_sg552				= 0.86
		weapon_hunting_rifle			= 1.0
		weapon_sniper_military			= 0.98
		weapon_sniper_scout				= 1.0
		weapon_sniper_awp				= 1.0
		weapon_grenade_launcher			= 1.0
		weapon_rifle_m60				= 1.0
		
		weapon_pistol					= {Single = 0.56, Dual = 0.7}
		weapon_pistol_magnum			= 0.56
		//weapon_chainsaw					= 0.56
		//weapon_melee					= 0.56
		baseball_bat					= 0.56
		cricket_bat						= 0.56
		crowbar							= 0.56
		electric_guitar					= 0.56
		fireaxe							= 0.56
		frying_pan						= 0.56
		golfclub						= 0.56
		katana							= 0.56
		knife							= 0.56
		machete							= 0.56
		pitchfork						= 0.56
		shovel							= 0.56
		tonfa							= 0.56
		
		weapon_pipe_bomb				= 0.86
		weapon_molotov					= 0.86
		weapon_vomitjar					= 0.86
		
		weapon_first_aid_kit			= 1.0 
		weapon_defibrillator			= 1.0
		weapon_upgradepack_explosive	= 1.0
		weapon_upgradepack_incendiary	= 1.0
		
		weapon_pain_pills				= 0.86
		weapon_adrenaline				= 1.0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("WeaponDeployTimeModifier/Settings");
		
		if (Table == null)
		{
			local Array =
			[
				"weapon_smg						= 1.0"
				"weapon_smg_silenced				= 1.0"
				"weapon_smg_mp5					= 0.9"
				"weapon_shotgun_chrome			= 1.0"
				"weapon_pumpshotgun				= 1.0"
				"weapon_shotgun_spas				= 1.0"
				"weapon_autoshotgun				= 1.0"
				"weapon_rifle					= 0.98"
				"weapon_rifle_ak47				= 1.0"
				"weapon_rifle_desert				= 1.0"
				"weapon_rifle_sg552				= 0.86"
				"weapon_hunting_rifle			= 1.0"
				"weapon_sniper_military			= 0.98"
				"weapon_sniper_scout				= 1.0"
				"weapon_sniper_awp				= 1.0"
				"weapon_grenade_launcher			= 1.0"
				"weapon_rifle_m60				= 1.0"
				""
				"weapon_pistol					= {Single = 0.56, Dual = 0.7}"
				"weapon_pistol_magnum			= 0.56"
				"//weapon_chainsaw					= 0.56"
				"//weapon_melee					= 0.56"
				"baseball_bat					= 0.56"
				"cricket_bat						= 0.56"
				"crowbar							= 0.56"
				"electric_guitar					= 0.56"
				"fireaxe							= 0.56"
				"frying_pan						= 0.56"
				"golfclub						= 0.56"
				"katana							= 0.56"
				"knife							= 0.56"
				"machete							= 0.56"
				"pitchfork						= 0.56"
				"shovel							= 0.56"
				"tonfa							= 0.56"
				""
				"weapon_pipe_bomb				= 0.86"
				"weapon_molotov					= 0.86"
				"weapon_vomitjar					= 0.86"
				""
				"weapon_first_aid_kit			= 1.0"
				"weapon_defibrillator			= 1.0"
				"weapon_upgradepack_explosive	= 1.0"
				"weapon_upgradepack_incendiary	= 1.0"
				""
				"weapon_pain_pills				= 0.86"
				"weapon_adrenaline				= 1.0"
			]
			
			HelperLib.SaveTable("WeaponDeployTimeModifier/Settings", {}, Array);
		}
		else 
		{
			WeaponDeployTimeModifier.Settings.clear();
			foreach(weapon, value in Table)
			{
				if (typeof value == "table")
				{
					foreach(con, val in value)
					{
						val = val.tofloat();
						if (val >= 0.0)
						{
							if(!(weapon in WeaponDeployTimeModifier.Settings))
								WeaponDeployTimeModifier.Settings[weapon] <- {};
							WeaponDeployTimeModifier.Settings[weapon][con] <- val;
						}
					}
				}
				else
				{
					value = value.tofloat();
					if (value >= 0.0)
					{
						if(!(weapon in WeaponDeployTimeModifier.Settings))
							WeaponDeployTimeModifier.Settings[weapon] <- {};
						WeaponDeployTimeModifier.Settings[weapon] <- value;
					}
				}
			}
		}
		
		if(!("weapon_pistol" in WeaponDeployTimeModifier.Settings))
		{
			EventLib.OnWeaponSwitch.Scanner.WeaponDeployTimeModifier <- function(Player, PlayerID, Weapon, PreWeapon)
			{
				if(!Weapon)
					return false;
				
				local WeaponName = Weapon.GetClassname();
				
				if(WeaponName == "weapon_melee")
				{
					local Melee = WeaponLib.GetMeleeName(Weapon);
					if(Melee && this.rawin(Melee))
						WeaponName = Melee;
				}
				
				if(this.rawin(WeaponName))
				{
					local New = this[WeaponName];
					local GameTime = Time();
					local NextPrimary = NetProps.GetPropFloat(Weapon, "m_flNextPrimaryAttack");
					local NewTime = GameTime + New;
					local NewRate = New > 0.0 ? (NextPrimary - GameTime) / New : 10.0;
					
					NetProps.SetPropFloat(Weapon, "m_flPlaybackRate", NewRate);
					NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", NewTime);
					NetProps.SetPropFloat(Player, "m_flNextAttack", NewTime);
				}
				
				return false;
			}.bindenv(::WeaponDeployTimeModifier.Settings)
		}
		
		delete LoadSettings;
	}
}

::WeaponDeployTimeModifierEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		WeaponDeployTimeModifier.LoadSettings();
		
		WeaponDeployTimeModifierEvents.OnGameEvent_round_start_post_nav = function (params) {};
	}
}

__CollectEventCallbacks(::WeaponDeployTimeModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnWeaponSwitch.Scanner.WeaponDeployTimeModifier <- function(Player, PlayerID, Weapon, PreWeapon)
{
	if(!Weapon)
		return false;
	
	local WeaponName = Weapon.GetClassname();
	
	if(WeaponName == "weapon_melee")
	{
		local Melee = WeaponLib.GetMeleeName(Weapon);
		if(Melee && this.rawin(Melee))
			WeaponName = Melee;
	}
	
	if(this.rawin(WeaponName))
	{
		local New = this[WeaponName];
		if(typeof(New) == "table")
		{
			if(NetProps.GetPropInt(Weapon, "m_isDualWielding") > 0)
				New = this[WeaponName].Dual;
			else
				New = this[WeaponName].Single;
		}
		
		local GameTime = Time();
		local NextPrimary = NetProps.GetPropFloat(Weapon, "m_flNextPrimaryAttack");
		local NewTime = GameTime + New;
		local NewRate = New > 0.0 ? (NextPrimary - GameTime) / New : 10.0;
		
		NetProps.SetPropFloat(Weapon, "m_flPlaybackRate", NewRate);
		NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", NewTime);
		NetProps.SetPropFloat(Player, "m_flNextAttack", NewTime);
	}
	
	return false;
}.bindenv(::WeaponDeployTimeModifier.Settings)