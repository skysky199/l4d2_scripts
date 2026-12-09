/*
	Stumble Infected When Shot by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::StumbleInfectedWhenShot <-
{
	Settings = 
	{
		Allowed = 
		[
			1,  // weapon_pistol
			2,  // weapon_pistol_magnum
			3,  // weapon_rifle_ak47, weapon_rifle, weapon_rifle_desert, weapon_rifle_sg552
			4,  // weapon_minigun
			5,  // weapon_smg, weapon_smg_silenced, weapon_smg_mp5
			6,  // weapon_rifle_m60
			7,  // weapon_pumpshotgun, weapon_shotgun_chrome
			8,  // weapon_autoshotgun, weapon_shotgun_spas
			9,  // weapon_hunting_rifle
			10, // weapon_sniper_military, weapon_sniper_awp, weapon_sniper_scout
			11, // weapon_ammo_pack
			12, // weapon_pipe_bomb
			13, // weapon_molotov
			14, // weapon_vomitjar
			15, // weapon_pain_pills
			16, // weapon_first_aid_kit, weapon_defibrillator, weapon_upgradepack_incendiary, weapon_upgradepack_explosive
			17, // weapon_grenade_launcher
			18, // weapon_adrenaline
			19, // weapon_chainsaw
			20, // weapon_fireworkcrate, weapon_oxygentank, weapon_propanetank, weapon_gascan
		]
		Distance = 250.0
		Chance = 100
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("StumbleInfectedWhenShot/Settings", StumbleInfectedWhenShot.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"Allowed ="
				"["
				"    1,  // weapon_pistol"
				"    2,  // weapon_pistol_magnum"
				"    3,  // weapon_rifle_ak47, weapon_rifle, weapon_rifle_desert, weapon_rifle_sg552"
				"    4,  // weapon_minigun"
				"    5,  // weapon_smg, weapon_smg_silenced, weapon_smg_mp5"
				"    6,  // weapon_rifle_m60"
				"    //7,  // weapon_pumpshotgun, weapon_shotgun_chrome"
				"    //8,  // weapon_autoshotgun, weapon_shotgun_spas"
				"    9,  // weapon_hunting_rifle"
				"    10, // weapon_sniper_military, weapon_sniper_awp, weapon_sniper_scout"
				"    //11, // weapon_ammo_pack"
				"    //12, // weapon_pipe_bomb"
				"    //13, // weapon_molotov"
				"    //14, // weapon_vomitjar"
				"    //15, // weapon_pain_pills"
				"    //16, // weapon_first_aid_kit, weapon_defibrillator, weapon_upgradepack_incendiary, weapon_upgradepack_explosive"
				"    //17, // weapon_grenade_launcher"
				"    //18, // weapon_adrenaline"
				"    //19, // weapon_chainsaw"
				"    //20, // weapon_fireworkcrate, weapon_oxygentank, weapon_propanetank, weapon_gascan"
				"]"
				"Distance = 250.0"
				"Chance = 100"
			]
			HelperLib.SaveTable("StumbleInfectedWhenShot/Settings", {}, Array);
		}
		else
		{
			foreach(name, value in Table)
			{
				if(name in StumbleInfectedWhenShot.Settings)
				{
					if(typeof(value) == "array")
					{
						StumbleInfectedWhenShot.Settings[name].clear();
						foreach(idx, ammotype in value)
							StumbleInfectedWhenShot.Settings[name].append(ammotype.tointeger());
					}
					else
						StumbleInfectedWhenShot.Settings[name] <- value;
				}
			}
		}
		
		StumbleInfectedWhenShot.Settings.Distance = (StumbleInfectedWhenShot.Settings.Distance * StumbleInfectedWhenShot.Settings.Distance).tofloat();
		
		StumbleInfectedWhenShot.Settings.Chance = StumbleInfectedWhenShot.Settings.Chance.tointeger();
		if(StumbleInfectedWhenShot.Settings.Chance < 0)
			StumbleInfectedWhenShot.Settings.Chance = 0;
		else if (StumbleInfectedWhenShot.Settings.Chance > 100)
			StumbleInfectedWhenShot.Settings.Chance = 100;
		
		delete LoadSettings;
	}
}

::StumbleInfectedWhenShotEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		StumbleInfectedWhenShot.LoadSettings();
		
		StumbleInfectedWhenShotEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_infected_hurt = function (params)
	{
		local damagetype = "type" in params ? params.type : 0;
		if((damagetype & DMG_BULLET) && !(damagetype & DMG_STUMBLE))
		{
			if(RandomInt(1, 100) > this.Chance)
				return;
			
			local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
			if(!Attacker)
				return;
			
			local Weapon = Attacker.GetActiveWeapon();
			if(!Weapon)
				return;
			
			local AmmoType = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
			if(this.Allowed.find(AmmoType) == null)
				return;
			
			local Infected = EntIndexToHScript(params.entityid);
			if(!Infected)
				return;
			if(Infected.GetClassname() != "infected")
				return;
			
			if((Attacker.GetOrigin() - Infected.GetOrigin()).LengthSqr() > this.Distance)
				return;
			
			local anim = Infected.GetSequence();
			local IsStumbling = NetProps.GetPropInt(Infected, "m_Gender") == 22 ? (97 <= anim && anim <= 109) : (122 <= anim && anim <= 141);
			
			if(!IsStumbling)
				Infected.TakeDamage(0.01, DMG_STUMBLE, Attacker);
		}
	}.bindenv(::StumbleInfectedWhenShot.Settings)
}

__CollectEventCallbacks(::StumbleInfectedWhenShotEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);