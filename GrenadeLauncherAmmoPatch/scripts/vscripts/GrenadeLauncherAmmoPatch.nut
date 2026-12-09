/*
	Grenade Launcher Ammo Patch by skysky199 (STEAM_1:0:56199937)
*/

/*
::GrenadeLauncherAmmoPatch <-
{
	
}
*/

::GrenadeLauncherAmmoPatchEvents <-
{
	OnGameEvent_ammo_pile_weapon_cant_use_ammo = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Weapon = null;
		local Inv = {}
		GetInvTable(Player, Inv);
		foreach(s, w in Inv)
		{
			if(w.GetClassname() == "weapon_grenade_launcher")
			{
				Weapon = w;
				break;
			}
		}
		
		if(!Weapon)
			return;
		
		local ammo;
		local ammotype = NetProps.GetPropInt(Weapon, "m_iPrimaryAmmoType");
		
		/*
			Taken from Left 4 Lib.
			https://github.com/smilz0/Left4Lib/blob/main/root/scripts/vscripts/left4lib_utils.nut#L1216
		*/
		switch (ammotype)
		{
			case 1: // weapon_pistol
			case 2: // weapon_pistol_magnum
				ammo = Convars.GetFloat("ammo_pistol_max").tointeger(); break;
			case 3: // weapon_rifle_ak47, weapon_rifle, weapon_rifle_desert, weapon_rifle_sg552
				ammo = Convars.GetFloat("ammo_assaultrifle_max").tointeger(); break;
			case 4: // ???
				ammo = Convars.GetFloat("ammo_minigun_max").tointeger(); break;
			case 5: // weapon_smg_silenced, weapon_smg, weapon_smg_mp5
				ammo = Convars.GetFloat("ammo_smg_max").tointeger(); break;
			case 6: // weapon_rifle_m60
				ammo = Convars.GetFloat("ammo_m60_max").tointeger(); break;
			case 7: // weapon_pumpshotgun, weapon_shotgun_chrome
				ammo = Convars.GetFloat("ammo_shotgun_max").tointeger(); break;
			case 8: // weapon_shotgun_spas, weapon_autoshotgun
				ammo = Convars.GetFloat("ammo_autoshotgun_max").tointeger(); break;
			case 9: // weapon_hunting_rifle
				ammo = Convars.GetFloat("ammo_huntingrifle_max").tointeger(); break;
			case 10: // weapon_sniper_military, weapon_sniper_awp, weapon_sniper_scout
				ammo = Convars.GetFloat("ammo_sniperrifle_max").tointeger(); break;
			case 11: // ???
				ammo = Convars.GetFloat("ammo_ammo_pack_max").tointeger(); break;
			case 12: // weapon_pipe_bomb
				ammo = Convars.GetFloat("ammo_pipebomb_max").tointeger(); break;
			case 13: // weapon_molotov
				ammo = Convars.GetFloat("ammo_molotov_max").tointeger(); break;
			case 14: // weapon_vomitjar
				ammo = Convars.GetFloat("ammo_vomitjar_max").tointeger(); break;
			case 15: // weapon_pain_pills
				ammo = Convars.GetFloat("ammo_painpills_max").tointeger(); break;
			case 16: // weapon_first_aid_kit, weapon_defibrillator, weapon_upgradepack_incendiary, weapon_upgradepack_explosive
				ammo = Convars.GetFloat("ammo_firstaid_max").tointeger(); break;
			case 17: // weapon_grenade_launcher
				ammo = Convars.GetFloat("ammo_grenadelauncher_max").tointeger(); break;
			case 18: // weapon_adrenaline
				ammo = Convars.GetFloat("ammo_adrenaline_max").tointeger(); break;
			case 19: // weapon_chainsaw
				ammo = Convars.GetFloat("ammo_chainsaw_max").tointeger(); break;
			case 20: // weapon_fireworkcrate, weapon_oxygentank, weapon_propanetank, weapon_gascan
				ammo = 0;  break;// TODO?
			default:
				ammo = 0; break;
		}
		
		ammo += Weapon.GetMaxClip1() - Weapon.Clip1();
		
		if(NetProps.GetPropInt(Weapon, "m_upgradeBitVec") & 3)
			ammo += NetProps.GetPropInt(Weapon, "m_nUpgradedPrimaryAmmoLoaded");
			
		if(ammo <= NetProps.GetPropIntArray(Player, "m_iAmmo", ammotype))
			return;
		
		NetProps.SetPropIntArray(Player, "m_iAmmo", ammo, ammotype);
		
		EmitAmbientSoundOn("BaseCombatCharacter.AmmoPickup", 7.0, 1250, 100, Player)
	}
}

__CollectEventCallbacks(::GrenadeLauncherAmmoPatchEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);