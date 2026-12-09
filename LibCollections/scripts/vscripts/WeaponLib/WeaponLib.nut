/*
	Weapon Lib by skysky199 (STEAM_1:0:56199937)
*/

if ("WeaponLib" in getroottable())
	return;

getconsttable().WeaponID_None 			<- 0
getconsttable().WeaponID_Pistol			<- 1
getconsttable().WeaponID_Smg			<- 2
getconsttable().WeaponID_Pumpshotgun	<- 3
getconsttable().WeaponID_Autoshotgun	<- 4
getconsttable().WeaponID_Rifle			<- 5
getconsttable().WeaponID_HuntingRifle	<- 6
getconsttable().WeaponID_SmgSilenced	<- 7
getconsttable().WeaponID_ShotgunChrome	<- 8
getconsttable().WeaponID_RifleDesert	<- 9
getconsttable().WeaponID_SniperMilitary	<- 10
getconsttable().WeaponID_ShotgunSpas	<- 11
getconsttable().WeaponID_FirstAidKit	<- 12
getconsttable().WeaponID_Molotov		<- 13
getconsttable().WeaponID_PipeBomb		<- 14
getconsttable().WeaponID_PainPills		<- 15
getconsttable().WeaponID_Gascan			<- 16
getconsttable().WeaponID_PropaneTank	<- 17
getconsttable().WeaponID_OxygenTank		<- 18
getconsttable().WeaponID_Melee			<- 19
getconsttable().WeaponID_Chainsaw		<- 20
getconsttable().WeaponID_GrenadeLauncher<- 21
getconsttable().WeaponID_AmmoPack		<- 22
getconsttable().WeaponID_Adrenaline		<- 23
getconsttable().WeaponID_Defibrillator	<- 24
getconsttable().WeaponID_Vomitjar		<- 25
getconsttable().WeaponID_RifleAK47		<- 26
getconsttable().WeaponID_GnomeChompski	<- 27
getconsttable().WeaponID_ColaBottles	<- 28
getconsttable().WeaponID_FireworksBox	<- 29
getconsttable().WeaponID_IncendiaryAmmo	<- 30
getconsttable().WeaponID_FragAmmo		<- 31
getconsttable().WeaponID_PistolMagnum	<- 32
getconsttable().WeaponID_SmgMP5			<- 33
getconsttable().WeaponID_RifleSG552		<- 34
getconsttable().WeaponID_SniperAWP		<- 35
getconsttable().WeaponID_SniperScout	<- 36
getconsttable().WeaponID_RifleM60		<- 37
getconsttable().WeaponID_TankClaw		<- 38
getconsttable().WeaponID_HunterClaw		<- 39
getconsttable().WeaponID_ChargerClaw	<- 40
getconsttable().WeaponID_BoomerClaw		<- 41
getconsttable().WeaponID_SmokerClaw		<- 42
getconsttable().WeaponID_SpitterClaw	<- 43
getconsttable().WeaponID_JockeyClaw		<- 44
getconsttable().WeaponID_Machinegun		<- 45
getconsttable().WeaponID_FatalVomit		<- 46
getconsttable().WeaponID_ExplodingSplat	<- 47
getconsttable().WeaponID_LungePounce	<- 48
getconsttable().WeaponID_Lounge			<- 49
getconsttable().WeaponID_FullPull		<- 50
getconsttable().WeaponID_Choke			<- 51
getconsttable().WeaponID_ThrowingRock	<- 52
getconsttable().WeaponID_TurboPhysics	<- 53
getconsttable().WeaponID_Ammo			<- 54
getconsttable().WeaponID_UpgradeItem	<- 55
getconsttable().WeaponID_MAX			<- 56

::WeaponLib <-
{
	/*
		Weapon ID
	*/
	WeaponNameFromID =
	[
		null,							// 0
		"weapon_pistol",				// 1
		"weapon_smg",					// 2
		"weapon_pumpshotgun",			// 3
		"weapon_autoshotgun",			// 4
		"weapon_rifle",					// 5
		"weapon_hunting_rifle",			// 6
		"weapon_smg_silenced",			// 7
		"weapon_shotgun_chrome",		// 8
		"weapon_rifle_desert",			// 9
		"weapon_sniper_military",		// 10
		"weapon_shotgun_spas",			// 11
		"weapon_first_aid_kit",			// 12
		"weapon_molotov",				// 13
		"weapon_pipe_bomb",				// 14
		"weapon_pain_pills",			// 15
		"weapon_gascan",				// 16
		"weapon_propanetank",			// 17
		"weapon_oxygentank",			// 18
		"weapon_melee",					// 19
		"weapon_chainsaw",				// 20
		"weapon_grenade_launcher",		// 21
		"weapon_ammo_pack",				// 22
		"weapon_adrenaline",			// 23
		"weapon_defibrillator",			// 24
		"weapon_vomitjar",				// 25
		"weapon_rifle_ak47",			// 26
		"weapon_gnome",					// 27
		"weapon_cola_bottles",			// 28
		"weapon_fireworkcrate",			// 29
		"weapon_upgradepack_incendiary",// 30
		"weapon_upgradepack_explosive",	// 31
		"weapon_pistol_magnum",			// 32
		"weapon_smg_mp5",				// 33
		"weapon_rifle_sg552",			// 34
		"weapon_sniper_awp",			// 35
		"weapon_sniper_scout",			// 36
		"weapon_rifle_m60",				// 37
		"weapon_tank_claw",				// 38
		"weapon_hunter_claw",			// 39
		"weapon_charger_claw",			// 40
		"weapon_boomer_claw",			// 41
		"weapon_smoker_claw",			// 42
		"weapon_spitter_claw",			// 43
		"weapon_jockey_claw",			// 44
		"weapon_machinegun",			// 45
		"vomit",						// 46
		"splat",						// 47
		"pounce",						// 48
		"lounge",						// 49
		"pull",							// 50
		"choke",						// 51
		"rock",							// 52
		"physics",						// 53
		"weapon_ammo",					// 54
		"upgrade_item",					// 55
	]
	
	IsValidWeaponID = function (id)
	{
		return (id >= 0 && id < 56);//WeaponID_None WeaponID_MAX
	}
	
	GetWeaponNameFromID = function (id)
	{
		return IsValidWeaponID(id) ? WeaponNameFromID[id] : null;
	}
	
	GetWeaponIDFromName = function (name)
	{
		local id = WeaponNameFromID.find(name);
		
		return id == null ? 0 : id; //WeaponID_None
	}
	
	GetWeaponID = function (weapon, view_as_spawner = true)
	{
		if (NetProps.HasProp(weapon, "m_weaponID"))
			return NetProps.GetPropInt(weapon, "m_weaponID");
		
		if(view_as_spawner)
			return GetWeaponIDFromName(weapon.GetClassname());
		
		return 0;//WeaponID_None
	}
	
	//for weapon_melee and weapon_melee_spawn. May not work if it's a custom melee.
	GetMeleeName = function (weapon)
	{
		local name = weapon.GetClassname();
		local IsSpawner = false;
		switch(name)
		{
			case "weapon_melee":
			{
				name = NetProps.GetPropString(weapon, "m_strMapSetScriptName");
				break;
			}
			case "weapon_melee_spawn":
			{
				IsSpawner = true;
				name = NetProps.GetPropString(weapon, "m_iszMeleeWeapon");
				if(name == "any")
					name = "";
				break;
			}
		}
		if(name.len() <= 0)
			name = null;
			
		//Rarely happens.
		if(name == null)
		{
			local Model = weapon.GetModelName();
			
			if(weapon.GetOwnerEntity()) //View Model
			{
				switch(Model)
				{
					case "models/weapons/melee/v_bat.mdl":				name = "baseball_bat";		break;
					case "models/weapons/melee/v_cricket_bat.mdl":		name = "cricket_bat";		break;
					case "models/weapons/melee/v_crowbar.mdl":			name = "crowbar";			break;
					case "models/weapons/melee/v_electric_guitar.mdl":	name = "electric_guitar";	break;
					case "models/weapons/melee/v_fireaxe.mdl":			name = "fireaxe";			break;
					case "models/weapons/melee/v_frying_pan.mdl":		name = "frying_pan";		break;
					case "models/weapons/melee/v_golfclub.mdl":			name = "golfclub";			break;
					case "models/weapons/melee/v_katana.mdl":			name = "katana";			break;
					case "models/v_models/v_knife_t.mdl":				name = "knife";				break;
					case "models/weapons/melee/v_machete.mdl":			name = "machete";			break;
					case "models/weapons/melee/v_pitchfork.mdl":		name = "pitchfork";			break;
					case "models/weapons/melee/v_shovel.mdl":			name = "shovel";			break;
					case "models/weapons/melee/v_tonfa.mdl":			name = "tonfa";				break;
					case "models/weapons/melee/v_riotshield.mdl":		name = "riotshield";		break;
					// unknown melee
					case "models/weapons/melee/v_didgeridoo.mdl":		name = "didgeridoo";		break;
					// custom melee in Dark Wood
					case "models/weapons/melee/v_morgenstern.mdl":		name = "weapon_morgenstern";break;
					case "models/weapons/melee/v_shadowhand.mdl":		name = "weapon_shadowhand";	break;
					case "models/weapons/melee/v_sof.mdl":				name = "weapon_sof";		break;
					case "models/weapons/melee/v_chalice.mdl":			name = "weapon_chalice";	break;
					// custom melee in Road To F18
					case "models/v_models/v_adidasskor.mdl":			name = "custom_adidasskor";	break;
					case "models/v_models/v_pickaxe.mdl":				name = "custom_pickaxe";	break;
					case "models/v_models/v_goodiebag.mdl":				name = "custom_goodiebag";	break;
					case "models/v_models/v_banger.mdl":				name = "custom_banger";		break;
					case "models/v_models/v_flaregun.mdl":				name = "custom_flaregun";	break;
					// custom melee in Cambalache
					case "models/weapons/melee/v_guitarra.mdl":			name = "guitarra";			break;
					case "models/weapons/melee/v_basto.mdl":			name = "basto";				break;
					case "models/weapons/melee/v_skateboard.mdl":		name = "skateboard";		break;
					case "models/weapons/melee/v_tramontina.mdl":		name = "tramontina";		break;
					case "models/weapons/melee/v_llave_de_paso.mdl":	name = "llave_de_paso";		break;
					case "models/weapons/melee/v_bajo.mdl":				name = "bajo";				break;
					case "models/weapons/melee/v_bordeadora.mdl":		name = "bordeadora";		break;
					case "models/weapons/melee/v_copa_hunter.mdl":		name = "copa_hunter";		break;
					case "models/weapons/melee/v_platillo.mdl":			name = "platillo";			break;
					case "models/weapons/melee/v_sable_sanma.mdl":		name = "sable_sanma";		break;
					// custom melee in Wild Ride
					case "models/weapons/melee/v_bow.mdl":				name = "bow";				break;
					case "models/weapons/melee/v_flamethrower.mdl":		name = "flamethrower";		break;
					case "models/weapons/melee/v_m72law.mdl":			name = "m72law";			break;
					case "models/weapons/melee/v_sentry.mdl":			name = "sentry";			break;
					case "models/weapons/melee/v_syringe_gun.mdl":		name = "syringe_gun";		break;
					// custom melee in Vox Aeterna
					case "models/weapons/melee/v_khopesh.mdl":			name = "khopesh";			break;
					// custom melee in proDEUS Requiem
					case "models/weapons/melee/v_britney.mdl":			name = "spear";				break;
					case "models/Weapons/melee/v_keycard.mdl":			name = "keycard";			break;
					case "models/weapons/melee/v_kopis.mdl":			name = "kopis";				break;
					// custom melee in Lost and Damned
					case "models/weapons/melee/v_torch.mdl":			name = "torch";				break;
					// custom melee in Cold Front
					case "models/weapons/melee/v_snow_shovel.mdl":		name = "snow_shovel";		break;
				}
			}
			else //World Model
			{
				switch(Model)
				{
					case "models/weapons/melee/w_bat.mdl":				name = "baseball_bat";		break;
					case "models/weapons/melee/w_cricket_bat.mdl":		name = "cricket_bat";		break;
					case "models/weapons/melee/w_crowbar.mdl":			name = "crowbar";			break;
					case "models/weapons/melee/w_electric_guitar.mdl":	name = "electric_guitar";	break;
					case "models/weapons/melee/w_fireaxe.mdl":			name = "fireaxe";			break;
					case "models/weapons/melee/w_frying_pan.mdl":		name = "frying_pan";		break;
					case "models/weapons/melee/w_golfclub.mdl":			name = "golfclub";			break;
					case "models/weapons/melee/w_katana.mdl":			name = "katana";			break;
					case "models/w_models/weapons/w_knife_t.mdl":		name = "knife";				break;
					case "models/weapons/melee/w_machete.mdl":			name = "machete";			break;
					case "models/weapons/melee/w_pitchfork.mdl":		name = "pitchfork";			break;
					case "models/weapons/melee/w_shovel.mdl":			name = "shovel";			break;
					case "models/weapons/melee/w_tonfa.mdl":			name = "tonfa";				break;
					case "models/weapons/melee/w_riotshield.mdl":		name = "riotshield";		break;
					// unknown melee
					case "models/weapons/melee/w_didgeridoo.mdl":		name = "didgeridoo";		break;
					// custom melee in Dark Wood
					case "models/weapons/melee/w_morgenstern.mdl":		name = "weapon_morgenstern";break;
					case "models/weapons/melee/w_shadowhand.mdl":		name = "weapon_shadowhand";	break;
					case "models/weapons/melee/w_sof.mdl":				name = "weapon_sof";		break;
					case "models/weapons/melee/w_chalice.mdl":			name = "weapon_chalice";	break;
					// custom melee in Cambalache
					case "models/w_models/w_adidasskor.mdl":			name = "custom_adidasskor";	break;
					case "models/w_models/w_pickaxe.mdl":				name = "custom_pickaxe";	break;
					case "models/w_models/w_goodiebag.mdl":				name = "custom_goodiebag";	break;
					case "models/w_models/w_banger.mdl":				name = "custom_banger";		break;
					case "models/w_models/w_flaregun.mdl":				name = "custom_flaregun";	break;
					// custom melee in Cambalache
					case "models/weapons/melee/w_guitarra.mdl":			name = "guitarra";			break;
					case "models/weapons/melee/w_basto.mdl":			name = "basto";				break;
					case "models/weapons/melee/w_skateboard.mdl":		name = "skateboard";		break;
					case "models/weapons/melee/w_tramontina.mdl":		name = "tramontina";		break;
					case "models/weapons/melee/w_llave_de_paso.mdl":	name = "llave_de_paso";		break;
					case "models/weapons/melee/w_bajo.mdl":				name = "bajo";				break;
					case "models/weapons/melee/w_bordeadora.mdl":		name = "bordeadora";		break;
					case "models/weapons/melee/w_copa_hunter.mdl":		name = "copa_hunter";		break;
					case "models/weapons/melee/w_platillo.mdl":			name = "platillo";			break;
					case "models/weapons/melee/w_sable_sanma.mdl":		name = "sable_sanma";		break;
					// custom melee in Wild Ride
					case "models/weapons/melee/w_bow.mdl":				name = "bow";				break;
					case "models/weapons/melee/w_flamethrower.mdl":		name = "flamethrower";		break;
					case "models/weapons/melee/w_m72law.mdl":			name = "m72law";			break;
					case "models/weapons/melee/w_sentry.mdl":			name = "sentry";			break;
					case "models/weapons/melee/w_syringe_gun.mdl":		name = "syringe_gun";		break;
					// custom melee in Vox Aeterna
					case "models/weapons/melee/w_khopesh.mdl":			name = "khopesh";			break;
					// custom melee in proDEUS Requiem
					case "models/weapons/melee/w_shotgun_britney.mdl":	name = "spear";				break;
					case "models/weapons/melee/w_keycard.mdl":			name = "keycard";			break;
					case "models/weapons/melee/w_kopis.mdl":			name = "kopis";				break;
					// custom melee in Lost and Damned
					case "models/weapons/melee/w_torch.mdl":			name = "torch";				break;
					// custom melee in Cold Front
					case "models/weapons/melee/w_snow_shovel.mdl":		name = "snow_shovel";		break;
				}
			}
			
			if (!IsSpawner && name)
				NetProps.SetPropString(weapon, "m_strMapSetScriptName", name);
		}
		
		return name;
	}
	
	/*
		slot:
		0 = Primary Weapons
		1 = Secondary Weapons (except for melees, use GetMeleeName() instead)
		2 = Grenades
		3 = Backpack Items
		4 = Medical Items
		5 = Carriable Items
		6 = Ammo pile & Upgrades (on the ground)
		
		※Input weapon instance, not weapon model.
	*/
	GetWeaponNameFromModel = function(weapon, slot = -1)
	{
		local name = null;
		local Classname = weapon.GetClassname();
		local Owner = weapon.GetOwnerEntity();
		local Model = weapon.GetModelName();
		
		if(Owner) //View Model
		{
			switch (slot)
			{
				case 0:
				{
					switch(Model)
					{
						case "models/v_models/v_smg.mdl":				name = "weapon_smg";				break;
						case "models/v_models/v_silenced_smg.mdl":		name = "weapon_smg_silenced";		break;
						case "models/v_models/v_smg_mp5.mdl":			name = "weapon_smg_mp5";			break;
						case "models/v_models/v_shotgun_chrome.mdl":	name = "weapon_shotgun_chrome";		break;
						case "models/v_models/v_pumpshotgun.mdl":		name = "weapon_pumpshotgun";		break;
						case "models/v_models/v_shotgun_spas.mdl":		name = "weapon_shotgun_spas";		break;
						case "models/v_models/v_autoshotgun.mdl":		name = "weapon_autoshotgun";		break;
						case "models/v_models/v_rifle.mdl":				name = "weapon_rifle";				break;
						case "models/v_models/v_rifle_AK47.mdl":		name = "weapon_rifle_ak47";			break;
						case "models/v_models/v_desert_rifle.mdl":		name = "weapon_rifle_desert";		break;
						case "models/v_models/v_rif_sg552.mdl":			name = "weapon_rifle_sg552";		break;
						case "models/v_models/v_huntingrifle.mdl":		name = "weapon_hunting_rifle";		break;
						case "models/v_models/v_sniper_military.mdl":	name = "weapon_sniper_military";	break;
						case "models/v_models/v_snip_scout.mdl":		name = "weapon_sniper_scout";		break;
						case "models/v_models/v_snip_awp.mdl":			name = "weapon_sniper_awp";			break;
						case "models/v_models/v_grenade_launcher.mdl":	name = "weapon_grenade_launcher";	break;
						case "models/v_models/v_m60.mdl":				name = "weapon_rifle_m60";			break;
					}
					break;
				}
				case 1:
				{
					switch(Model)
					{
						case "models/v_models/v_pistolA.mdl":			name = "weapon_pistol";			break;
						case "models/v_models/v_dual_pistolA.mdl":		name = "weapon_pistol";			break;
						case "models/v_models/v_desert_eagle.mdl":		name = "weapon_pistol_magnum";	break;
						case "models/weapons/melee/v_chainsaw.mdl":		name = "weapon_chainsaw";		break;
					}
					break;
				}
				case 2:
				{
					switch(Model)
					{
						case "models/v_models/v_pipebomb.mdl":		name = "weapon_pipe_bomb";	break;
						case "models/v_models/v_molotov.mdl":		name = "weapon_molotov";	break;
						case "models/v_models/v_bile_flask.mdl":	name = "weapon_vomitjar";	break;
					}
					break;
				}
				case 3:
				{
					switch(Model)
					{
						case "models/v_models/v_medkit.mdl":				name = "weapon_first_aid_kit";			break;
						case "models/v_models/v_defibrillator.mdl":			name = "weapon_defibrillator";			break;
						case "models/v_models/v_explosive_ammopack.mdl":	name = "weapon_upgradepack_explosive";	break;
						case "models/v_models/v_incendiary_ammopack.mdl":	name = "weapon_upgradepack_incendiary";	break;
					}
					break;
				}
				case 4:
				{
					switch(Model)
					{
						case "models/v_models/v_painpills.mdl":		name = "weapon_pain_pills";	break;
						case "models/v_models/v_adrenaline.mdl":	name = "weapon_adrenaline";	break;
					}
					break;
				}
				case 5:
				{
					switch(Model)
					{
						case "models/props_junk/gascan001a.mdl":			name = "weapon_gascan";			break;
						case "models/props_junk/explosive_box001.mdl":		name = "weapon_fireworkcrate";	break;
						case "models/props_junk/propanecanister001a.mdl":	name = "weapon_propanetank";	break;
						case "models/props_equipment/oxygentank01.mdl":		name = "weapon_oxygentank";		break;
						case "models/weapons/melee/v_gnome.mdl":			name = "weapon_gnome";			break;
						case "models/v_models/v_cola.mdl":					name = "weapon_cola_bottles";	break;
					}
					break;
				}
			}
			
			if(name == null)
			{
				switch(Model)
				{
					case "models/v_models/v_smg.mdl":					name = "weapon_smg";					break;
					case "models/v_models/v_silenced_smg.mdl":			name = "weapon_smg_silenced";			break;
					case "models/v_models/v_smg_mp5.mdl":				name = "weapon_smg_mp5";				break;
					case "models/v_models/v_shotgun_chrome.mdl":		name = "weapon_shotgun_chrome";			break;
					case "models/v_models/v_pumpshotgun.mdl":			name = "weapon_pumpshotgun";			break;
					case "models/v_models/v_shotgun_spas.mdl":			name = "weapon_shotgun_spas";			break;
					case "models/v_models/v_autoshotgun.mdl":			name = "weapon_autoshotgun";			break;
					case "models/v_models/v_rifle.mdl":					name = "weapon_rifle";					break;
					case "models/v_models/v_rifle_AK47.mdl":			name = "weapon_rifle_ak47";				break;
					case "models/v_models/v_desert_rifle.mdl":			name = "weapon_rifle_desert";			break;
					case "models/v_models/v_rif_sg552.mdl":				name = "weapon_rifle_sg552";			break;
					case "models/v_models/v_huntingrifle.mdl":			name = "weapon_hunting_rifle";			break;
					case "models/v_models/v_sniper_military.mdl":		name = "weapon_sniper_military";		break;
					case "models/v_models/v_snip_scout.mdl":			name = "weapon_sniper_scout";			break;
					case "models/v_models/v_snip_awp.mdl":				name = "weapon_sniper_awp";				break;
					case "models/v_models/v_grenade_launcher.mdl":		name = "weapon_grenade_launcher";		break;
					case "models/v_models/v_m60.mdl":					name = "weapon_rifle_m60";				break;
					
					case "models/v_models/v_pistolA.mdl":				name = "weapon_pistol";					break;
					case "models/v_models/v_dual_pistolA.mdl":			name = "weapon_pistol";					break;
					case "models/v_models/v_desert_eagle.mdl":			name = "weapon_pistol_magnum";			break;
					case "models/weapons/melee/v_chainsaw.mdl":			name = "weapon_chainsaw";				break;
					
					case "models/v_models/v_pipebomb.mdl":				name = "weapon_pipe_bomb";				break;
					case "models/v_models/v_molotov.mdl":				name = "weapon_molotov";				break;
					case "models/v_models/v_bile_flask.mdl":			name = "weapon_vomitjar";				break;
					
					case "models/v_models/v_medkit.mdl":				name = "weapon_first_aid_kit";			break;
					case "models/v_models/v_defibrillator.mdl":			name = "weapon_defibrillator";			break;
					case "models/v_models/v_explosive_ammopack.mdl":	name = "weapon_upgradepack_explosive";	break;
					case "models/v_models/v_incendiary_ammopack.mdl":	name = "weapon_upgradepack_incendiary";	break;
					
					case "models/v_models/v_painpills.mdl":				name = "weapon_pain_pills";				break;
					case "models/v_models/v_adrenaline.mdl":			name = "weapon_adrenaline";				break;
					
					case "models/props_junk/gascan001a.mdl":			name = "weapon_gascan";					break;
					case "models/props_junk/explosive_box001.mdl":		name = "weapon_fireworkcrate";			break;
					case "models/props_junk/propanecanister001a.mdl":	name = "weapon_propanetank";			break;
					case "models/props_equipment/oxygentank01.mdl":		name = "weapon_oxygentank";				break;
					case "models/weapons/melee/v_gnome.mdl":			name = "weapon_gnome";					break;
					case "models/v_models/v_cola.mdl":					name = "weapon_cola_bottles";			break;
				}
			}
		}
		else //World Model
		{
			switch (slot)
			{
				case 0:
				{
					switch(Model)
					{
						case "models/w_models/weapons/w_smg_uzi.mdl":			name = "weapon_smg";				break;
						case "models/w_models/weapons/w_smg_a.mdl":				name = "weapon_smg_silenced";		break;
						case "models/w_models/weapons/w_smg_mp5.mdl":			name = "weapon_smg_mp5";			break;
						case "models/w_models/weapons/w_pumpshotgun_A.mdl":		name = "weapon_shotgun_chrome";		break;
						case "models/w_models/weapons/w_shotgun.mdl":			name = "weapon_pumpshotgun";		break;
						case "models/w_models/weapons/w_shotgun_spas.mdl":		name = "weapon_shotgun_spas";		break;
						case "models/w_models/weapons/w_autoshot_m4super.mdl":	name = "weapon_autoshotgun";		break;
						case "models/w_models/weapons/w_rifle_m16a2.mdl":		name = "weapon_rifle";				break;
						case "models/w_models/weapons/w_rifle_ak47.mdl":		name = "weapon_rifle_ak47";			break;
						case "models/w_models/weapons/w_desert_rifle.mdl":		name = "weapon_rifle_desert";		break;
						case "models/w_models/weapons/w_rifle_sg552.mdl":		name = "weapon_rifle_sg552";		break;
						case "models/w_models/weapons/w_sniper_mini14.mdl":		name = "weapon_hunting_rifle";		break;
						case "models/w_models/weapons/w_sniper_military.mdl":	name = "weapon_sniper_military";	break;
						case "models/w_models/weapons/w_sniper_scout.mdl":		name = "weapon_sniper_scout";		break;
						case "models/w_models/weapons/w_sniper_awp.mdl":		name = "weapon_sniper_awp";			break;
						case "models/w_models/weapons/w_grenade_launcher.mdl":	name = "weapon_grenade_launcher";	break;
						case "models/w_models/weapons/w_m60.mdl":				name = "weapon_rifle_m60";			break;
					}
					break;
				}
				case 1:
				{
					switch(Model)
					{
						case "models/w_models/weapons/w_pistol_A.mdl":		name = "weapon_pistol";			break;
						case "models/w_models/weapons/w_pistol_B.mdl":		name = "weapon_pistol";			break;
						case "models/w_models/weapons/w_desert_eagle.mdl":	name = "weapon_pistol_magnum";	break;
						case "models/weapons/melee/w_chainsaw.mdl":			name = "weapon_chainsaw";		break;
					}
					break;
				}
				case 2:
				{
					switch(Model)
					{
						case "models/w_models/weapons/w_eq_pipebomb.mdl":	name = "weapon_pipe_bomb";	break;
						case "models/w_models/weapons/w_eq_molotov.mdl":	name = "weapon_molotov";	break;
						case "models/w_models/weapons/w_eq_bile_flask.mdl":	name = "weapon_vomitjar";	break;
					}
					break;
				}
				case 3:
				{
					switch(Model)
					{
						case "models/w_models/weapons/w_eq_Medkit.mdl":					name = "weapon_first_aid_kit";			break;
						case "models/w_models/weapons/w_eq_defibrillator.mdl":			name = "weapon_defibrillator";			break;
						case "models/w_models/weapons/w_eq_explosive_ammopack.mdl":		name = "weapon_upgradepack_explosive";	break;
						case "models/w_models/weapons/w_eq_incendiary_ammopack.mdl":	name = "weapon_upgradepack_incendiary";	break;
					}
					break;
				}
				case 4:
				{
					switch(Model)
					{
						case "models/w_models/weapons/w_eq_painpills.mdl":	name = "weapon_pain_pills";	break;
						case "models/w_models/weapons/w_eq_adrenaline.mdl":	name = "weapon_adrenaline";	break;
					}
					break;
				}
				case 5:
				{
					switch(Model)
					{
						case "models/props_junk/gascan001a.mdl":			name = "weapon_gascan";			break;
						case "models/props_junk/explosive_box001.mdl":		name = "weapon_fireworkcrate";	break;
						case "models/props_junk/propanecanister001a.mdl":	name = "weapon_propanetank";	break;
						case "models/props_equipment/oxygentank01.mdl":		name = "weapon_oxygentank";		break;
						case "models/props_junk/gnome.mdl":					name = "weapon_gnome";			break;
						case "models/w_models/weapons/w_cola.mdl":			name = "weapon_cola_bottles";	break;
					}
					break;
				}
				case 6:
				{
					switch(Model)
					{
						case "models/w_models/Weapons/w_laser_sights.mdl":			name = "upgrade_laser_sight";		break;
						case "models/props/terror/exploding_ammo.mdl":				name = "upgrade_ammo_explosive";	break;
						case "models/props/terror/incendiary_ammo.mdl":				name = "upgrade_ammo_incendiary";	break;
						case "models/props_unique/spawn_apartment/coffeeammo.mdl":	name = "weapon_ammo";				break;
						case "models/props/terror/Ammo_Can.mdl":					name = "weapon_ammo";				break;
						case "models/props/terror/ammo_stack.mdl":					name = "weapon_ammo";				break;
						case "models/props/de_prodigy/ammo_can_02.mdl":				name = "weapon_ammo";				break;
					}
					break;
				}
			}
			
			if(name == null)
			{
				switch(Model)
				{
					case "models/w_models/weapons/w_smg_uzi.mdl":				name = "weapon_smg";					break;
					case "models/w_models/weapons/w_smg_a.mdl":					name = "weapon_smg_silenced";			break;
					case "models/w_models/weapons/w_smg_mp5.mdl":				name = "weapon_smg_mp5";				break;
					case "models/w_models/weapons/w_pumpshotgun_A.mdl":			name = "weapon_shotgun_chrome";			break;
					case "models/w_models/weapons/w_shotgun.mdl":				name = "weapon_pumpshotgun";			break;
					case "models/w_models/weapons/w_shotgun_spas.mdl":			name = "weapon_shotgun_spas";			break;
					case "models/w_models/weapons/w_autoshot_m4super.mdl":		name = "weapon_autoshotgun";			break;
					case "models/w_models/weapons/w_rifle_m16a2.mdl":			name = "weapon_rifle";					break;
					case "models/w_models/weapons/w_rifle_ak47.mdl":			name = "weapon_rifle_ak47";				break;
					case "models/w_models/weapons/w_desert_rifle.mdl":			name = "weapon_rifle_desert";			break;
					case "models/w_models/weapons/w_rifle_sg552.mdl":			name = "weapon_rifle_sg552";			break;
					case "models/w_models/weapons/w_sniper_mini14.mdl":			name = "weapon_hunting_rifle";			break;
					case "models/w_models/weapons/w_sniper_military.mdl":		name = "weapon_sniper_military";		break;
					case "models/w_models/weapons/w_sniper_scout.mdl":			name = "weapon_sniper_scout";			break;
					case "models/w_models/weapons/w_sniper_awp.mdl":			name = "weapon_sniper_awp";				break;
					case "models/w_models/weapons/w_grenade_launcher.mdl":		name = "weapon_grenade_launcher";		break;
					case "models/w_models/weapons/w_m60.mdl":					name = "weapon_rifle_m60";				break;
					
					case "models/w_models/weapons/w_pistol_A.mdl":				name = "weapon_pistol";					break;
					case "models/w_models/weapons/w_pistol_B.mdl":				name = "weapon_pistol";					break;
					case "models/w_models/weapons/w_desert_eagle.mdl":			name = "weapon_pistol_magnum";			break;
					case "models/weapons/melee/w_chainsaw.mdl":					name = "weapon_chainsaw";				break;
					
					case "models/w_models/weapons/w_eq_pipebomb.mdl":			name = "weapon_pipe_bomb";				break;
					case "models/w_models/weapons/w_eq_molotov.mdl":			name = "weapon_molotov";				break;
					case "models/w_models/weapons/w_eq_bile_flask.mdl":			name = "weapon_vomitjar";				break;
					
					case "models/w_models/weapons/w_eq_Medkit.mdl":				name = "weapon_first_aid_kit";			break;
					case "models/w_models/weapons/w_eq_defibrillator.mdl":		name = "weapon_defibrillator";			break;
					case "models/w_models/weapons/w_eq_explosive_ammopack.mdl":	name = "weapon_upgradepack_explosive";	break;
					case "models/w_models/weapons/w_eq_incendiary_ammopack.mdl":name = "weapon_upgradepack_incendiary";	break;
					
					case "models/w_models/weapons/w_eq_painpills.mdl":			name = "weapon_pain_pills";				break;
					case "models/w_models/weapons/w_eq_adrenaline.mdl":			name = "weapon_adrenaline";				break;
					
					case "models/props_junk/gascan001a.mdl":					name = "weapon_gascan";					break;
					case "models/props_junk/explosive_box001.mdl":				name = "weapon_fireworkcrate";			break;
					case "models/props_junk/propanecanister001a.mdl":			name = "weapon_propanetank";			break;
					case "models/props_equipment/oxygentank01.mdl":				name = "weapon_oxygentank";				break;
					case "models/props_junk/gnome.mdl":							name = "weapon_gnome";					break;
					case "models/w_models/weapons/w_cola.mdl":					name = "weapon_cola_bottles";			break;
					
					case "models/w_models/Weapons/w_laser_sights.mdl":			name = "upgrade_laser_sight";			break;
					case "models/props/terror/exploding_ammo.mdl":				name = "upgrade_ammo_explosive";		break;
					case "models/props/terror/incendiary_ammo.mdl":				name = "upgrade_ammo_incendiary";		break;
					case "models/props_unique/spawn_apartment/coffeeammo.mdl":	name = "weapon_ammo";					break;
					case "models/props/terror/Ammo_Can.mdl":					name = "weapon_ammo";					break;
					case "models/props/terror/ammo_stack.mdl":					name = "weapon_ammo";					break;
					case "models/props/de_prodigy/ammo_can_02.mdl":				name = "weapon_ammo";					break;
				}
			}
		}
		
		return name;
	}
}//Table End

printl(format("Loaded WeaponLib version %d", 20260417));
