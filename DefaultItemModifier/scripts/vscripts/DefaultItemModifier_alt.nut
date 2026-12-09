/*
	Default Item Modifier - Alternative by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");

::DefaultItemModifier <-
{
	Settings =
	{
		IsRoundStartOnly = false
		Mode = 0
		MaxAmount = 0
	}
	
	Items = []
	
	function LoadTable()
	{
		local Table = HelperLib.LoadTable("DefaultItemModifier/Weapons");
		if (!Table)
		{
			local Array =
			[
				"weapon_smg						= 0"
				"weapon_smg_silenced				= 0"
				"weapon_smg_mp5					= 0"
				"weapon_shotgun_chrome			= 0"
				"weapon_pumpshotgun				= 0"
				"weapon_shotgun_spas				= 0"
				"weapon_autoshotgun				= 0"
				"weapon_rifle					= 0"
				"weapon_rifle_ak47				= 0"
				"weapon_rifle_desert				= 0"
				"weapon_rifle_sg552				= 0"
				"weapon_hunting_rifle			= 0"
				"weapon_sniper_military			= 0"
				"weapon_sniper_scout				= 0"
				"weapon_sniper_awp				= 0"
				"weapon_grenade_launcher			= 0"
				"weapon_rifle_m60				= 0"
				"weapon_pistol					= 1"
				"weapon_pistol_magnum			= 0"
				"weapon_chainsaw					= 0"
				"baseball_bat					= 0"
				"cricket_bat						= 0"
				"crowbar							= 0"
				"electric_guitar					= 0"
				"fireaxe							= 0"
				"frying_pan						= 0"
				"golfclub						= 0"
				"katana							= 0"
				"knife							= 0"
				"machete							= 0"
				"pitchfork						= 0"
				"shovel							= 0"
				"tonfa							= 0"
				"weapon_pipe_bomb				= 0"
				"weapon_molotov					= 0"
				"weapon_vomitjar					= 0"
				"weapon_first_aid_kit			= 0"
				"weapon_defibrillator			= 0"
				"weapon_upgradepack_explosive	= 0"
				"weapon_upgradepack_incendiary	= 0"
				"weapon_pain_pills				= 0"
				"weapon_adrenaline				= 0"
				"weapon_gascan					= 0"
				"weapon_fireworkcrate			= 0"
				"weapon_propanetank				= 0"
				"weapon_oxygentank				= 0"
				"weapon_gnome					= 0"
				"weapon_cola_bottles				= 0"
				" "
				"/*Custom Weapons*/"
				"riotshield						= 0"
				"/*Dark Wood*/"
				"weapon_morgenstern				= 0"
				"weapon_shadowhand				= 0"
				"weapon_sof						= 0"
				"weapon_chalice					= 0"
				"/*Road To F18*/"
				"custom_adidasskor				= 0"
				"custom_pickaxe					= 0"
				"custom_goodiebag				= 0"
				"custom_banger					= 0"
				"custom_flaregun					= 0"
				"/*Cambalache*/"
				"guitarra						= 0"
				"basto							= 0"
				"skateboard						= 0"
				"tramontina						= 0"
				"llave_de_paso					= 0"
				"bajo							= 0"
				"bordeadora						= 0"
				"copa_hunter						= 0"
				"platillo						= 0"
				"sable_sanma						= 0"
				"/*Wild Ride*/"
				"bow								= 0"
				"flamethrower					= 0"
				"m72law							= 0"
				"sentry							= 0"
				"syringe_gun						= 0"
				"/*Vox Aeterna*/"
				"khopesh							= 0"
				"/*proDEUS Requiem*/"
				"spear							= 0"
				"keycard							= 0"
				"kopis							= 0"
				"/*Lost and Damned*/"
				"torch							= 0"
				"/*Cold Front*/"
				"snow_shovel						= 0"
			]
			
			HelperLib.SaveTable("DefaultItemModifier/Weapons", {}, Array);
			
			Items.append("weapon_pistol");
		}
		else 
		{
			if(DefaultItemModifier.Settings.Mode == 1)
			{
				foreach(weapon, percent in Table)
				{
					if (percent > 0 && RandomInt(1, 100) <= percent)
					{
						DefaultItemModifier.Items.append(weapon);
					}
				}
				
				local length = DefaultItemModifier.Items.len();
				
				while(DefaultItemModifier.Settings.MaxAmount > 0 && DefaultItemModifier.Settings.MaxAmount < length)
				{
					length--;
					DefaultItemModifier.Items.remove(RandomInt(0, length));
				}
			}
			else if (DefaultItemModifier.Settings.Mode == 2)
			{
				local arr = [];
				local length;
				foreach(group, weapons in Table)
				{
					if(typeof(weapons) == "table")
					{
						arr.clear();
						
						foreach(weapon, count in weapons)
						{
							while(count > 0)
							{
								arr.append(weapon);
								count--;
							}
						}
						
						if(length = arr.len())
							DefaultItemModifier.Items.append(arr[RandomInt(0, length-1)]);
					}
				}
			}
			else
			{
				while (Table.len())
				{
					foreach(weapon, value in Table)
					{
						if (value > 0)
						{
							DefaultItemModifier.Items.append(weapon);
							Table[weapon]--;
							
							DefaultItemModifier.Settings.MaxAmount--;
							if(DefaultItemModifier.Settings.MaxAmount == 0)
								break;
						}
						else
							delete Table[weapon];
					}
				}
			}
		}
		
		delete LoadTable;
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("DefaultItemModifier/Settings", DefaultItemModifier.Settings.len());
		
		if (Table == null)
		{
			HelperLib.SaveTable("DefaultItemModifier/Settings", DefaultItemModifier.Settings);
		}
		else 
		{
			foreach(name, value in Table)
			{
				if (name in DefaultItemModifier.Settings)
				{
					DefaultItemModifier.Settings[name] = value;
				}
			}
		}
		
		DefaultItemModifier.Settings.Mode = DefaultItemModifier.Settings.Mode.tointeger();
		DefaultItemModifier.Settings.MaxAmount = DefaultItemModifier.Settings.MaxAmount.tointeger();
		
		delete LoadSettings;
	}
}

DefaultItemModifier.LoadSettings();
DefaultItemModifier.LoadTable();

::DefaultItemModifierEvents <-
{
	OnGameEvent_player_left_safe_area = function (params)
	{
		if (DefaultItemModifier.Settings.IsRoundStartOnly)
		{
			DefaultItemModifier.Items = ["weapon_pistol"];
			DoEntFire("!self", "RunScriptCode", "if(\"DefaultItemModifierEvents\" in getroottable()){delete ::DefaultItemModifierEvents; delete ::DefaultItemModifier;}", 0.1, null, Entities.First());
		}
		else
			DoEntFire("!self", "RunScriptCode", "DirectorScript.DefaultItemModifierEvents.OnGameEvent_player_spawn = function(params){}", 0.1, null, Entities.First());
	}
	
	OnGameEvent_player_spawn = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
		{
			if(Player.IsSurvivor())
			{
				foreach(idx, weapon in DefaultItemModifier.Items)
				{
					DoEntFire("!self", "RunScriptCode", format("self.GiveItemWithSkin(\"%s\", 0)", weapon), 0.01, null, Player);
				}
			}
		}
	}
	
	OnGameEvent_survivor_rescued = function (params)
	{
		local Player = GetPlayerFromUserID(params.victim);
		if(Player)
		{
			local inv = {}
			GetInvTable(Player, inv);
			foreach(s, w in inv)
			{
				NetProps.SetPropEntity(w, "m_hOwner", null);
				NetProps.SetPropEntity(w, "m_hOwnerEntity", null);
				w.Kill();
			}
			
			foreach(idx, weapon in DefaultItemModifier.Items)
			{
				DoEntFire("!self", "RunScriptCode", format("self.GiveItemWithSkin(\"%s\", 0)", weapon), 0.01, null, Player);
			}
		}
	}
}

__CollectEventCallbacks(::DefaultItemModifierEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);