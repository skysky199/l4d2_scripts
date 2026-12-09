/*
	Weapon Lib by skysky199 (STEAM_1:0:56199937)
*/

if (!("WeaponLib" in getroottable()))
{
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
	
	WeaponSlotFromID = 
	[
		-1,
		1,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,
		0,  
		3,  
		2,  
		2,  
		4,  
		5,
		5,
		5,
		1,
		1,
		0,
		3,
		4,
		3,
		2,
		0,
		5,
		5,
		5,
		3,
		3,
		1,
		0,
		0,
		0,
		0,
		0,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1,
		-1
	]
	
	IsValidWeaponID = function (id)
	{
		return (id >= 0 && id < 56);//WeaponID_None WeaponID_MAX
	}
	
	GetWeaponNameFromID = function (id)
	{
		return IsValidWeaponID(id) ? WeaponNameFromID[id] : null;
	}
	
	GetWeaponSlotFromID = function (id)
	{
		return IsValidWeaponID(id) ? WeaponSlotFromID[id] : -1;
	}
	
	GetWeaponIDFromName = function (name)
	{
		foreach(id, weapon in WeaponNameFromID)
		{
			if(weapon == name)
				return id;
		}
		return 0;//WeaponID_None
	}
	
	GetWeaponID = function (weapon, findbyname = true)
	{
		if(!weapon)
			return 0;//WeaponID_None
		if(!weapon.IsValid())
			return 0;//WeaponID_None
		
		if (NetProps.HasProp(weapon, "m_weaponID"))
			return NetProps.GetPropInt(weapon, "m_weaponID");
		
		if(findbyname)
		{
			local Classname = weapon.GetClassname();
			local index = Classname.find("_spawn");
			if (index)
				Classname = Classname.slice(0, index);
			
			return GetWeaponIDFromName(Classname);
		}
		
		return 0;//WeaponID_None
	}
	
	/*
		Weapon View Model
		※Generally speaking, classname is enough for a non-melee weapon.
	*/
	
	ViewModelFromName = 
	{
		slot0 = 
		{
			weapon_smg						= "models/v_models/v_smg.mdl"
			weapon_smg_silenced				= "models/v_models/v_silenced_smg.mdl"
			weapon_smg_mp5					= "models/v_models/v_smg_mp5.mdl"
			weapon_shotgun_chrome			= "models/v_models/v_shotgun_chrome.mdl"
			weapon_pumpshotgun				= "models/v_models/v_pumpshotgun.mdl"
			weapon_shotgun_spas				= "models/v_models/v_shotgun_spas.mdl"
			weapon_autoshotgun				= "models/v_models/v_autoshotgun.mdl"
			weapon_rifle					= "models/v_models/v_rifle.mdl"
			weapon_rifle_ak47				= "models/v_models/v_rifle_AK47.mdl"
			weapon_rifle_desert				= "models/v_models/v_desert_rifle.mdl"
			weapon_rifle_sg552				= "models/v_models/v_rif_sg552.mdl"
			weapon_hunting_rifle			= "models/v_models/v_huntingrifle.mdl"
			weapon_sniper_military			= "models/v_models/v_sniper_military.mdl"
			weapon_sniper_scout				= "models/v_models/v_snip_scout.mdl"
			weapon_sniper_awp				= "models/v_models/v_snip_awp.mdl"
			weapon_grenade_launcher			= "models/v_models/v_grenade_launcher.mdl"
			weapon_rifle_m60				= "models/v_models/v_m60.mdl"
		}
		slot1 = 
		{
			weapon_pistol					= ["models/v_models/v_pistolA.mdl", 
												"models/v_models/v_dual_pistolA.mdl"]
			weapon_pistol_magnum			= "models/v_models/v_desert_eagle.mdl"
			weapon_chainsaw					= "models/weapons/melee/v_chainsaw.mdl"
			weapon_melee					= 
			{
				baseball_bat				= "models/weapons/melee/v_bat.mdl"
				cricket_bat					= "models/weapons/melee/v_cricket_bat.mdl"
				crowbar						= "models/weapons/melee/v_crowbar.mdl"
				electric_guitar				= "models/weapons/melee/v_electric_guitar.mdl"
				fireaxe						= "models/weapons/melee/v_fireaxe.mdl"
				frying_pan					= "models/weapons/melee/v_frying_pan.mdl"
				golfclub					= "models/weapons/melee/v_golfclub.mdl"
				katana						= "models/weapons/melee/v_katana.mdl"
				knife						= "models/v_models/v_knife_t.mdl"
				machete						= "models/weapons/melee/v_machete.mdl"
				pitchfork					= "models/weapons/melee/v_pitchfork.mdl"
				shovel						= "models/weapons/melee/v_shovel.mdl"
				tonfa						= "models/weapons/melee/v_tonfa.mdl"
				riotshield					= "models/weapons/melee/v_riotshield.mdl"
				weapon_morgenstern			= "models/weapons/melee/v_morgenstern.mdl"//custom melee in Dark Wood
				weapon_shadowhand			= "models/weapons/melee/v_shadowhand.mdl"//custom melee in Dark Wood
				weapon_sof					= "models/weapons/melee/v_sof.mdl"//custom melee in Dark Wood
				weapon_chalice				= "models/weapons/melee/v_chalice.mdl"//custom melee in Dark Wood
				custom_adidasskor			= "models/v_models/v_adidasskor.mdl"//custom melee in Road To F18
				custom_pickaxe				= "models/v_models/v_pickaxe.mdl"//custom melee in Road To F18
				custom_goodiebag			= "models/v_models/v_goodiebag.mdl"//custom melee in Road To F18
				custom_banger				= "models/v_models/v_banger.mdl"//custom melee in Road To F18
				custom_flaregun				= "models/v_models/v_flaregun.mdl"//custom melee in Road To F18
				guitarra					= "models/weapons/melee/v_guitarra.mdl"//custom melee in Cambalache
				basto						= "models/weapons/melee/v_basto.mdl"//custom melee in Cambalache
				skateboard					= "models/weapons/melee/v_skateboard.mdl"//custom melee in Cambalache
				tramontina					= "models/weapons/melee/v_tramontina.mdl"//custom melee in Cambalache
				llave_de_paso				= "models/weapons/melee/v_llave_de_paso.mdl"//custom melee in Cambalache
				bajo						= "models/weapons/melee/v_bajo.mdl"//custom melee in Cambalache
				bordeadora					= "models/weapons/melee/v_bordeadora.mdl"//custom melee in Cambalache
				copa_hunter					= "models/weapons/melee/v_copa_hunter.mdl"//custom melee in Cambalache
				platillo					= "models/weapons/melee/v_platillo.mdl"//custom melee in Cambalache
				sable_sanma					= "models/weapons/melee/v_sable_sanma.mdl"//custom melee in Cambalache
				bow							= "models/weapons/melee/v_bow.mdl"//custom melee in Wild Ride
				flamethrower				= "models/weapons/melee/v_flamethrower.mdl"//custom melee in Wild Ride
				m72law						= "models/weapons/melee/v_m72law.mdl"//custom melee in Wild Ride
				sentry						= "models/weapons/melee/v_sentry.mdl"//custom melee in Wild Ride
				syringe_gun					= "models/weapons/melee/v_syringe_gun.mdl"//custom melee in Wild Ride
				khopesh						= "models/weapons/melee/v_khopesh.mdl"//custom melee in Vox Aeterna
				spear						= "models/weapons/melee/v_britney.mdl"//custom melee in proDEUS Requiem
				keycard						= "models/Weapons/melee/v_keycard.mdl"//custom melee in proDEUS Requiem
				kopis						= "models/weapons/melee/v_kopis.mdl"//custom melee in proDEUS Requiem
				torch						= "models/weapons/melee/v_torch.mdl"//custom melee in Lost and Damned
				snow_shovel					= "models/weapons/melee/v_snow_shovel.mdl"//custom melee in Cold Front
			}
		}
		slot2 = 
		{
			weapon_pipe_bomb				= "models/v_models/v_pipebomb.mdl"
			weapon_molotov					= "models/v_models/v_molotov.mdl"
			weapon_vomitjar					= "models/v_models/v_bile_flask.mdl"
		}
		slot3 = 
		{
			weapon_first_aid_kit			= "models/v_models/v_medkit.mdl"
			weapon_defibrillator			= "models/v_models/v_defibrillator.mdl"
			weapon_upgradepack_explosive	= "models/v_models/v_explosive_ammopack.mdl"
			weapon_upgradepack_incendiary	= "models/v_models/v_incendiary_ammopack.mdl"
		}
		slot4 = 
		{
			weapon_pain_pills				= "models/v_models/v_painpills.mdl"
			weapon_adrenaline				= "models/v_models/v_adrenaline.mdl"
		}
		slot5 = 
		{
			weapon_gascan					= "models/props_junk/gascan001a.mdl"
			weapon_fireworkcrate			= "models/props_junk/explosive_box001.mdl"
			weapon_propanetank				= "models/props_junk/propanecanister001a.mdl"
			weapon_oxygentank				= "models/props_equipment/oxygentank01.mdl"
			weapon_gnome					= "models/weapons/melee/v_gnome.mdl" //...melee?
			weapon_cola_bottles				= "models/v_models/v_cola.mdl"
		}
	}
	
	/*
		Weapon World Model
	*/
	
	WorldModelFromID = 
	[
		null,
		"models/w_models/weapons/w_pistol_B.mdl",
		"models/w_models/weapons/w_smg_uzi.mdl",
		"models/w_models/weapons/w_shotgun.mdl",
		"models/w_models/weapons/w_autoshot_m4super.mdl",
		"models/w_models/weapons/w_rifle_m16a2.mdl",
		"models/w_models/weapons/w_sniper_mini14.mdl",
		"models/w_models/weapons/w_smg_a.mdl",
		"models/w_models/weapons/w_pumpshotgun_A.mdl",
		"models/w_models/weapons/w_desert_rifle.mdl",
		"models/w_models/weapons/w_sniper_military.mdl",
		"models/w_models/weapons/w_shotgun_spas.mdl",
		"models/w_models/weapons/w_eq_Medkit.mdl",
		"models/w_models/weapons/w_eq_molotov.mdl",
		"models/w_models/weapons/w_eq_pipebomb.mdl",
		"models/w_models/weapons/w_eq_painpills.mdl",
		"models/props_junk/gascan001a.mdl",
		"models/props_junk/propanecanister001a.mdl",
		"models/props_equipment/oxygentank01.mdl",
		null,
		"models/weapons/melee/w_chainsaw.mdl",
		"models/w_models/weapons/w_grenade_launcher.mdl",
		null,
		"models/w_models/weapons/w_eq_adrenaline.mdl",
		"models/w_models/weapons/w_eq_defibrillator.mdl",
		"models/w_models/weapons/w_eq_bile_flask.mdl",
		"models/w_models/weapons/w_rifle_ak47.mdl",
		"models/props_junk/gnome.mdl",
		"models/w_models/weapons/w_cola.mdl",
		"models/props_junk/explosive_box001.mdl",
		"models/w_models/weapons/w_eq_incendiary_ammopack.mdl",
		"models/w_models/weapons/w_eq_explosive_ammopack.mdl",
		"models/w_models/weapons/w_desert_eagle.mdl",
		"models/w_models/weapons/w_smg_mp5.mdl",
		"models/w_models/weapons/w_rifle_sg552.mdl",
		"models/w_models/weapons/w_sniper_awp.mdl",
		"models/w_models/weapons/w_sniper_scout.mdl",
		"models/w_models/weapons/w_m60.mdl",
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null,
		null
	]
	
	WorldModelFromName =
	{
		slot0 = 
		{
			weapon_smg						= "models/w_models/weapons/w_smg_uzi.mdl"
			weapon_smg_silenced				= "models/w_models/weapons/w_smg_a.mdl"
			weapon_smg_mp5					= "models/w_models/weapons/w_smg_mp5.mdl"
			weapon_shotgun_chrome			= "models/w_models/weapons/w_pumpshotgun_A.mdl"
			weapon_pumpshotgun				= "models/w_models/weapons/w_shotgun.mdl"
			weapon_shotgun_spas				= "models/w_models/weapons/w_shotgun_spas.mdl"
			weapon_autoshotgun				= "models/w_models/weapons/w_autoshot_m4super.mdl"
			weapon_rifle					= "models/w_models/weapons/w_rifle_m16a2.mdl"
			weapon_rifle_ak47				= "models/w_models/weapons/w_rifle_ak47.mdl"
			weapon_rifle_desert				= "models/w_models/weapons/w_desert_rifle.mdl"
			weapon_rifle_sg552				= "models/w_models/weapons/w_rifle_sg552.mdl"
			weapon_hunting_rifle			= "models/w_models/weapons/w_sniper_mini14.mdl"
			weapon_sniper_military			= "models/w_models/weapons/w_sniper_military.mdl"
			weapon_sniper_scout				= "models/w_models/weapons/w_sniper_scout.mdl"
			weapon_sniper_awp				= "models/w_models/weapons/w_sniper_awp.mdl"
			weapon_grenade_launcher			= "models/w_models/weapons/w_grenade_launcher.mdl"
			weapon_rifle_m60				= "models/w_models/weapons/w_m60.mdl"
		}
		slot1 = 
		{
			weapon_pistol					= ["models/w_models/weapons/w_pistol_A.mdl",
												"models/w_models/weapons/w_pistol_B.mdl"]
			weapon_pistol_magnum			= "models/w_models/weapons/w_desert_eagle.mdl"
			weapon_chainsaw					= "models/weapons/melee/w_chainsaw.mdl"
			weapon_melee					= 
			{
				baseball_bat				= "models/weapons/melee/w_bat.mdl"
				cricket_bat					= "models/weapons/melee/w_cricket_bat.mdl"
				crowbar						= "models/weapons/melee/w_crowbar.mdl"
				electric_guitar				= "models/weapons/melee/w_electric_guitar.mdl"
				fireaxe						= "models/weapons/melee/w_fireaxe.mdl"
				frying_pan					= "models/weapons/melee/w_frying_pan.mdl"
				golfclub					= "models/weapons/melee/w_golfclub.mdl"
				katana						= "models/weapons/melee/w_katana.mdl"
				knife						= "models/w_models/weapons/w_knife_t.mdl"
				machete						= "models/weapons/melee/w_machete.mdl"
				pitchfork					= "models/weapons/melee/w_pitchfork.mdl"
				shovel						= "models/weapons/melee/w_shovel.mdl"
				tonfa						= "models/weapons/melee/w_tonfa.mdl"
				riotshield					= "models/weapons/melee/w_riotshield.mdl"
				didgeridoo					= "models/weapons/melee/w_didgeridoo.mdl"//unknown melee
				weapon_morgenstern			= "models/weapons/melee/w_morgenstern.mdl"//custom melee in Dark Wood
				weapon_shadowhand			= "models/weapons/melee/w_shadowhand.mdl"//custom melee in Dark Wood
				weapon_sof					= "models/weapons/melee/w_sof.mdl"//custom melee in Dark Wood
				weapon_chalice				= "models/weapons/melee/w_chalice.mdl"//custom melee in Dark Wood
				custom_adidasskor			= "models/w_models/w_adidasskor.mdl"//custom melee in Road To F18
				custom_pickaxe				= "models/w_models/w_pickaxe.mdl"//custom melee in Road To F18
				custom_goodiebag			= "models/w_models/w_goodiebag.mdl"//custom melee in Road To F18
				custom_banger				= "models/w_models/w_banger.mdl"//custom melee in Road To F18
				custom_flaregun				= "models/w_models/w_flaregun.mdl"//custom melee in Road To F18
				guitarra					= "models/weapons/melee/w_guitarra.mdl"//custom melee in Cambalache
				basto						= "models/weapons/melee/w_basto.mdl"//custom melee in Cambalache
				skateboard					= "models/weapons/melee/w_skateboard.mdl"//custom melee in Cambalache
				tramontina					= "models/weapons/melee/w_tramontina.mdl"//custom melee in Cambalache
				llave_de_paso				= "models/weapons/melee/w_llave_de_paso.mdl"//custom melee in Cambalache
				bajo						= "models/weapons/melee/w_bajo.mdl"//custom melee in Cambalache
				bordeadora					= "models/weapons/melee/w_bordeadora.mdl"//custom melee in Cambalache
				copa_hunter					= "models/weapons/melee/w_copa_hunter.mdl"//custom melee in Cambalache
				platillo					= "models/weapons/melee/w_platillo.mdl"//custom melee in Cambalache
				sable_sanma					= "models/weapons/melee/w_sable_sanma.mdl"//custom melee in Cambalache
				bow							= "models/weapons/melee/w_bow.mdl"//custom melee in Wild Ride
				flamethrower				= "models/weapons/melee/w_flamethrower.mdl"//custom melee in Wild Ride
				m72law						= "models/weapons/melee/w_m72law.mdl"//custom melee in Wild Ride
				sentry						= "models/weapons/melee/w_sentry.mdl"//custom melee in Wild Ride
				syringe_gun					= "models/weapons/melee/w_syringe_gun.mdl"//custom melee in Wild Ride
				khopesh						= "models/weapons/melee/w_khopesh.mdl"//custom melee in Vox Aeterna
				spear						= "models/weapons/melee/w_shotgun_britney.mdl"//custom melee in proDEUS Requiem
				keycard						= "models/weapons/melee/w_keycard.mdl"//custom melee in proDEUS Requiem
				kopis						= "models/weapons/melee/w_kopis.mdl"//custom melee in proDEUS Requiem
				torch						= "models/weapons/melee/w_torch.mdl"//custom melee in Lost and Damned
				snow_shovel					= "models/weapons/melee/w_snow_shovel.mdl"//custom melee in Cold Front
			}
		}
		slot2 = 
		{
			weapon_pipe_bomb				= "models/w_models/weapons/w_eq_pipebomb.mdl"
			weapon_molotov					= "models/w_models/weapons/w_eq_molotov.mdl"
			weapon_vomitjar					= "models/w_models/weapons/w_eq_bile_flask.mdl"
		}
		slot3 = 
		{
			weapon_first_aid_kit			= "models/w_models/weapons/w_eq_Medkit.mdl"
			weapon_defibrillator			= "models/w_models/weapons/w_eq_defibrillator.mdl"
			weapon_upgradepack_explosive	= "models/w_models/weapons/w_eq_explosive_ammopack.mdl"
			weapon_upgradepack_incendiary	= "models/w_models/weapons/w_eq_incendiary_ammopack.mdl"
		}
		slot4 = 
		{
			weapon_pain_pills				= "models/w_models/weapons/w_eq_painpills.mdl"
			weapon_adrenaline				= "models/w_models/weapons/w_eq_adrenaline.mdl"
		}
		slot5 = 
		{
			weapon_gascan					= "models/props_junk/gascan001a.mdl"
			weapon_fireworkcrate			= "models/props_junk/explosive_box001.mdl"
			weapon_propanetank				= "models/props_junk/propanecanister001a.mdl"
			weapon_oxygentank				= "models/props_equipment/oxygentank01.mdl"
			weapon_gnome					= "models/props_junk/gnome.mdl"
			weapon_cola_bottles				= "models/w_models/weapons/w_cola.mdl"
		}
		other = 
		{
			weapon_ammo						= ["models/props_unique/spawn_apartment/coffeeammo.mdl",
											"models/props/terror/Ammo_Can.mdl",
											"models/props/terror/ammo_stack.mdl",
											"models/props/de_prodigy/ammo_can_02.mdl"]
			upgrade_laser_sight				= "models/w_models/Weapons/w_laser_sights.mdl"
			upgrade_ammo_explosive			= "models/props/terror/exploding_ammo.mdl"
			upgrade_ammo_incendiary			= "models/props/terror/incendiary_ammo.mdl"
		}
	}
	
	GetWeaponIDFromModel = function (name)
	{
		foreach(id, model in WorldModelFromID)
		{
			if(model == name)
				return id;
		}
		return 0;//WeaponID_None
	}
	
	//for weapon_melee, not for weapon_melee_spawn. Though still works if it's not a custom melee.
	GetMeleeName = function (weapon)
	{
		if(!weapon.IsValid())
			return null;
		
		local name = null;
		if (NetProps.HasProp(weapon, "m_strMapSetScriptName"))
			name = NetProps.GetPropString(weapon, "m_strMapSetScriptName");
		if(name == "")
			name = null;
			
		//Rarely happens.
		if(!name) 
		{
			local WeaponModel = weapon.GetModelName();
			
			if(NetProps.GetPropEntity(weapon, "m_hOwner"))
			{
				foreach(meleename, meleemodel in ViewModelFromName.slot1.weapon_melee)
				{
					if (WeaponModel == meleemodel)
					{
						name = meleename;
						break;
					}
				}
			}
			else
			{
				foreach(meleename, meleemodel in WorldModelFromName.slot1.weapon_melee)
				{
					if (WeaponModel == meleemodel)
					{
						name = meleename;
						break;
					}
				}
			}
			if (name && NetProps.HasProp(weapon, "m_strMapSetScriptName"))
				NetProps.SetPropString(weapon, "m_strMapSetScriptName", name);
		}
		
		return name;
	}
	
	GetWeaponNameFromModel = function(weapon, slot = -1)
	{
		if(!weapon)
			return null;
		if(!weapon.IsValid())
			return null;
		
		local name = null;
		local Classname = weapon.GetClassname();
		if(Classname[0] != 'w' && Classname[0] != 'u' && Classname[0] != 'p')
			return null;
		if(slot == -1)
			slot = GetWeaponSlotFromID(GetWeaponID(weapon));
		local WeaponModel = weapon.GetModelName();
		local Owner = NetProps.HasProp(weapon, "m_hOwner") ? NetProps.GetPropEntity(weapon, "m_hOwner") : null;
		
		if(Owner)
		{
			switch (slot)
			{
				case 0: case 2: case 3: case 4: case 5:
				{
					local temp = format("slot%d", slot);
					foreach(n, m in ViewModelFromName[temp])
					{
						if(m == WeaponModel)
						{
							name = n;
							break;
						}
					}
					break;
				}
				case 1:
				{
					foreach(n, m in ViewModelFromName.slot1)
					{
						if(typeof(m) == "table")
						{
							foreach(na, mo in m)
							{
								if(mo == WeaponModel)
								{
									name = n;
									break;
								}
							}
							if(name)
								break;
						}
						else if (typeof(m) == "array")
						{
							foreach(idx, mo in m)
							{
								if(mo == WeaponModel)
								{
									name = n;
									break;
								}
							}
							if(name)
								break;
						}
						else if(m == WeaponModel)
						{
							name = n;
							break;
						}
					}
					break;
				}
				default:
				{
					local temp = 
					[
						"slot0"
						"slot2"
						"slot3"
						"slot4"
						"slot5"
					]
					foreach(idx, s in temp)
					{
						foreach(n, m in ViewModelFromName[s])
						{
							if(m == WeaponModel)
							{
								name = n;
								break;
							}
						}
						
						if(name)
							break;
					}
					
					foreach(n, m in ViewModelFromName.slot1)
					{
						if(typeof(m) == "table")
						{
							foreach(na, mo in m)
							{
								if(mo == WeaponModel)
								{
									name = n;
									break;
								}
							}
							if(name)
								break;
						}
						else if(m == WeaponModel)
						{
							name = n;
							break;
						}
					}
					
					break;
				}
			}
		}
		else
		{
			switch (slot)
			{
				case 0: case 2: case 3: case 4: case 5:
				{
					local temp = format("slot%d", slot);
					foreach(n, m in WorldModelFromName[temp])
					{
						if(m == WeaponModel)
						{
							name = n;
							break;
						}
					}
					break;
				}
				case 1:
				{
					foreach(n, m in WorldModelFromName.slot1)
					{
						if(typeof(m) == "table")
						{
							foreach(na, mo in m)
							{
								if(mo == WeaponModel)
								{
									name = na;
									break;
								}
							}
							if(name)
								break;
						}
						else if (typeof(m) == "array")
						{
							foreach(idx, mo in m)
							{
								if(mo == WeaponModel)
								{
									name = n;
									break;
								}
							}
							if(name)
								break;
						}
						else if(m == WeaponModel)
						{
							name = n;
							break;
						}
					}
					break;
				}
				default:
				{
					foreach(n, m in WorldModelFromName.other)
					{
						if(typeof(m) == "array")
						{
							foreach(idx, mo in m)
							{
								if(mo == WeaponModel)
								{
									name = n;
									break;
								}
							}
							if(name)
								break;
						}
						else if(m == WeaponModel)
						{
							name = n;
							break;
						}
					}
					
					if(name)
						break;
					
					local temp = 
					[
						"slot0"
						"slot2"
						"slot3"
						"slot4"
						"slot5"
					]
					
					foreach(idx, s in temp)
					{
						foreach(n, m in WorldModelFromName[s])
						{
							if(m == WeaponModel)
							{
								name = n;
								break;
							}
						}
						
						if(name)
							break;
					}
						
					foreach(n, m in WorldModelFromName.slot1)
					{
						if(typeof(m) == "table")
						{
							foreach(na, mo in m)
							{
								if(mo == WeaponModel)
								{
									name = na;
									break;
								}
							}
							if(name)
								break;
						}
						else if (typeof(m) == "array")
						{
							foreach(idx, mo in m)
							{
								if(mo == WeaponModel)
								{
									name = n;
									break;
								}
							}
							if(name)
								break;
						}
						else if(m == WeaponModel)
						{
							name = n;
							break;
						}
					}
					
					break;
				}
			}
		}
		
		return name;
	}
}//Table End
	printl(format("Loaded WeaponLib version %d", 20251216));
}//Weapon Lib End