/*
	Entity Marker by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnLook");
IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnDeath");
IncludeScript("EventLib/OnPlayerRunCmd");
IncludeScript("EventLib/OnConsoleCommand");

::EntityMarker <-
{
	Phrases = 
	{
		Spot = 
		{
			english = "Over there!"
			tchinese = "看那邊!"
			schinese = "看那边!"
		}
		Survivor = 
		{
			english = "{CHAR_NAME}!"
		}
		CI =
		{
			english = "Common infected!"
			tchinese = "普感!"
			schinese = "普感!"
		}
		Tank = 
		{
			english = "Tank!"
		}
		Witch = 
		{
			english = "Witch!"
		}
		Charger = 
		{
			english = "Charger!"
		}
		Jockey = 
		{
			english = "Jockey!"
		}
		Spitter = 
		{
			english = "Spitter!"
		}
		Hunter = 
		{
			english = "Hunter!"
		}
		Boomer = 
		{
			english = "Boomer!"
		}
		Smoker = 
		{
			english = "Smoker!"
		}
		
		weapon_molotov =
		{
			english = "Molotov!"
			tchinese = "燃燒瓶!"
			schinese = "燃烧瓶!"
		}
		weapon_pipe_bomb =
		{
			english = "Pipebomb!"
			tchinese = "土制炸彈!"
			schinese = "土质炸弹!"
		}
		weapon_vomitjar =
		{
			english = "Vomitjar!"
			tchinese = "膽汁罐!"
			schinese = "胆汁!"
		}
		weapon_first_aid_kit =
		{
			english = "Medkit!"
			tchinese = "急救包!"
			schinese = "急救包!"
		}
		weapon_pain_pills =
		{
			english = "Pain pills!"
			tchinese = "止痛藥!"
			schinese = "止痛药!"
		}
		weapon_adrenaline =
		{
			english = "Adrenaline!"
			tchinese = "腎上腺素!"
			schinese = "肾上腺素!"
		}
		weapon_upgradepack_explosive =
		{
			english = "Explosive ammo pack!"
			tchinese = "高爆彈藥包!"
			schinese = "高爆弹药包!"
		}
		weapon_upgradepack_incendiary =
		{
			english = "Incendiary ammo pack!"
			tchinese = "燃燒彈藥包!"
			schinese = "燃烧弹药包!"
		}
		weapon_defibrillator =
		{
			english = "Defibrillator!"
			tchinese = "電擊器!"
			schinese = "电击器!"
		}
		weapon_smg = 
		{
			english = "Smg!"
			tchinese = "衝鋒槍!"
			schinese = "冲锋枪!"
		}
		weapon_smg_silenced =
		{
			english = "Silenced smg!"
			tchinese = "消音衝鋒槍!"
			schinese = "消音冲锋枪!"
		}
		weapon_smg_mp5 =
		{
			english = "MP5!"
			tchinese = "MP5衝鋒槍!"
			schinese = "MP5冲锋枪!"
		}
		weapon_shotgun_chrome = 
		{
			english = "Chrome shotgun!"
			tchinese = "鉻合金霰彈槍!"
			schinese = "铬合金霰弹枪!"
		}
		weapon_pumpshotgun = 
		{
			english = "Pump shotgun!"
			tchinese = "泵動式霰彈槍!"
			schinese = "泵动式霰弹枪!"
		}
		weapon_shotgun_spas = 
		{
			english = "SPAS shotgun!"
			tchinese = "SPAS霰彈槍!"
			schinese = "SPAS霰弹枪!"
		}
		weapon_autoshotgun = 
		{
			english = "Auto shotgun!"
			tchinese = "自動霰彈槍!"
			schinese = "自動霰弹枪!"
		}
		weapon_rifle = 
		{
			english = "M-16 assault rifle!"
			tchinese = "M-16 突擊步槍!"
			schinese = "M-16 突击步枪!"
		}
		weapon_rifle_ak47 = 
		{
			english = "AK-47!"
		}
		weapon_rifle_desert = 
		{
			english = "Combat assault rifle!"
			tchinese = "戰鬥突擊步槍!"
			schinese = "战斗突击步枪!"
		}
		weapon_rifle_sg552 =
		{
			english = "SG 552!"
		}
		weapon_hunting_rifle =
		{
			english = "Hunting rifle!"
			tchinese = "獵槍!"
			schinese = "猎枪!"
		}
		weapon_sniper_military =
		{
			english = "Military sniper rifle!"
			tchinese = "軍用狙擊槍!"
			schinese = "军用狙击枪!"
		}
		weapon_sniper_scout =
		{
			english = "Scout sniper rifle!"
			tchinese = "偵察狙擊槍!"
			schinese = "侦察狙击枪!"
		}
		weapon_sniper_awp =
		{
			english = "AWP sniper rifle!"
			tchinese = "AWP狙擊槍!"
			schinese = "AWP狙击枪!"
		}
		weapon_grenade_launcher =
		{
			english = "Grenade launcher!"
			tchinese = "榴彈發射器!"
			schinese = "榴弹发射器!"
		}
		weapon_rifle_m60 =
		{
			english = "M60 machine gun!"
			tchinese = "M60機槍!"
			schinese = "M60机枪!"
		}
		weapon_pistol =
		{
			english = "Pistol!"
			tchinese = "手槍!"
			schinese = "手枪!"
		}
		weapon_pistol_magnum =
		{
			english = "Magnum pistol!"
			tchinese = "麥格農手槍!"
			schinese = "马格南手枪!"
		}
		weapon_chainsaw =
		{
			english = "Chainsaw!"
			tchinese = "電鋸!"
			schinese = "电锯!"
		}
		weapon_melee = //should not be used in theory.
		{
			english = "Melee weapon!"
			tchinese = "近戰武器!"
			schinese = "近战武器!"
		}
		baseball_bat =
		{
			english = "Baseball bat!"
			tchinese = "棒球棍!"
			schinese = "棒球棍!"
		}
		cricket_bat =
		{
			english = "Cricket bat!"
			tchinese = "板球棍!"
			schinese = "板球棍!"
		}
		crowbar =
		{
			english = "Crowbar!"
			tchinese = "撬棍!"
			schinese = "撬棍!"
		}
		electric_guitar =
		{
			english = "Guitar!"
			tchinese = "吉他!"
			schinese = "吉他!"
		}
		fireaxe =
		{
			english = "Fireaxe!"
			tchinese = "消防斧!"
			schinese = "消防斧!"
		}
		frying_pan =
		{
			english = "Frying pan!"
			tchinese = "平底鍋!"
			schinese = "平底锅!"
		}
		golfclub =
		{
			english = "Golf club!"
			tchinese = "高爾夫球杆!"
			schinese = "高尔夫球杆!"
		}
		katana =
		{
			english = "Katana!"
			tchinese = "武士刀!"
			schinese = "武士刀!"
		}
		knife =
		{
			english = "Knife!"
			tchinese = "小刀!"
			schinese = "小刀!"
		}
		machete =
		{
			english = "Machete!"
			tchinese = "開山刀!"
			schinese = "开山刀!"
		}
		pitchfork =
		{
			english = "Pitchfork!"
			tchinese = "乾草叉!"
			schinese = "干草叉!"
		}
		shovel =
		{
			english = "Shovel!"
			tchinese = "鏟子!"
			schinese = "铲子!"
		}
		tonfa =
		{
			english = "Tonfa!"
			tchinese = "警棍!"
			schinese = "警棍!"
		}
		riotshield =
		{
			english = "Riot shield!"
			tchinese = "防暴盾!"
			schinese = "防暴盾!"
		}
		weapon_morgenstern =
		{
			english = "Morgenstern!"
			tchinese = "晨曦之星!"
			schinese = "晨曦之星!"
		}
		weapon_shadowhand =
		{
			english = "Shadow hand!"
			tchinese = "暗影之手!"
			schinese = "暗影之手!"
		}
		weapon_sof =
		{
			english = "Sword of fire!"
			tchinese = "火焰之劍!"
			schinese = "火焰之剑!"
		}
		weapon_chalice =
		{
			english = "Chalice!"
			tchinese = "聖杯!"
			schinese = "圣杯!"
		}
		weapon_gascan =
		{
			english = "Gas can!"
			tchinese = "汽油桶!"
			schinese = "汽油桶!"
		}
		weapon_fireworkcrate =
		{
			english = "Fireworks!"
			tchinese = "煙火!"
			schinese = "煙火!"
		}
		weapon_propanetank =
		{
			english = "Propane tank!"
			tchinese = "瓦斯桶!"
			schinese = "瓦斯桶!"
		}
		weapon_oxygentank =
		{
			english = "Oxygen tank!"
			tchinese = "氧氣瓶!"
			schinese = "氧气瓶!"
		}
		weapon_gnome =
		{
			english = "Gnome!"
			tchinese = "地精!"
			schinese = "地精!"
		}
		weapon_cola_bottles =
		{
			english = "Cola!"
			tchinese = "可樂!"
			schinese = "可乐!"
		}
		weapon_ammo =
		{
			english = "Ammo pile!"
			tchinese = "彈藥堆!"
			schinese = "弹药堆!"
		}
		upgrade_laser_sight =
		{
			english = "Laser sight!"
			tchinese = "雷射瞄準器!"
			schinese = "激光瞄准器!"
		}
		upgrade_ammo_explosive =
		{
			english = "Explosive ammo!"
			tchinese = "爆炸彈藥!"
			schinese = "爆炸弹药!"
		}
		upgrade_ammo_incendiary =
		{
			english = "Incendiary ammo!"
			tchinese = "燃燒彈藥!"
			schinese = "燃烧弹药!"
		}
		prop_minigun =
		{
			english = "Mounted machine gun!"
			tchinese = "重機槍!"
			schinese = "重机枪!"
		}
		prop_minigun_l4d1 =
		{
			english = "Minigun!"
			tchinese = "迷你砲機槍!"
			schinese = "迷你炮机枪!"
		}
		prop_health_cabinet =
		{
			english = "Health cabinet!"
			tchinese = "藥品櫃!"
			schinese = "医药柜!"
		}
		AlarmCar =
		{
			english = "Alarm car!"
			tchinese = "警報車!"
			schinese = "警报车!"
		}
		Rock =
		{
			english = "Rock!"
			tchinese = "石頭!"
			schinese = "石头!"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/EntityMarker");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/EntityMarker", Phrases);
		}
		else 
		{
			foreach(name, lan in Table)
			{
				if (name in Phrases)
				{
					Phrases[name] = {};
					
					foreach(lang, phrase in lan)
					{
						if(phrase && phrase != "")
							Phrases[name][lang] <- phrase;
					}
				}
			}
		}
		
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = HelperLib.StringReplace(phrase, "{default}", "\x01");
				phrase = HelperLib.StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = HelperLib.StringReplace(phrase, "{orange}", "\x04");
				phrase = HelperLib.StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	/*
	CanMark:
	1 = Spot
	2 = Weapon
	4 = Survivor
	8 = SI
	16 = Tank
	32 = Witch
	64 = CI
	128 = Alarm car
	256 = Rock
	*/
	
	/*
	SpotType:
	0 = dot
	1 = dot + circle (static)
	2 = dot + circle (breathing)
	3 = cross (static)
	4 = cross (rotating)
	*/
	
	Settings = 
	{
		CanMark = 65535
		MarkCooldown = 0.5
		SpriteModel = "materials/vgui/icon_arrow_down.vmt"
		SpotType = 0
		HoldButton = 131072
		PressButton = 32
		DeadCanMark = 0
		CanRemark = 0
		ConsoleCmd = ""
		BindWithInput = 0
		Announce = 
		{
			Weapon = 1
			Infected = 1
			Survivor = 1
			Spot = 1
			AlarmCar = 1
			Rock = 1
		}
		MarkRange = 
		{
			Weapon = 250.0
			Infected = 2500.0
			Survivor = 2500.0
			Spot = 2500.0
			AlarmCar = 2500.0
			Rock = 2500.0
		}
		GlowColor = 
		{
			Weapon = "0 255 255"
			Infected = "255 120 200"
			Survivor = "0 200 0"
			Spot = "255 255 255"
			AlarmCar = "255 0 0"
			Rock = "128 0 128"
		}
		GlowTimer = 
		{
			Weapon = 10.0
			Infected = 10.0
			Survivor = 10.0
			Spot = 10.0
			AlarmCar = 10.0
			Rock = 10.0
		}
		GlowRange = 
		{
			Weapon = 2500
			Infected = 2500
			Survivor = 2500
			AlarmCar = 2500
			Rock = 2500
		}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("EntityMarker/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"CanMark = 65535"
				"MarkCooldown = 0.5"
				"SpriteModel = \"materials/vgui/icon_arrow_down.vmt\""
				"SpotType = 0"
				"HoldButton = 131072"
				"PressButton = 32"
				"DeadCanMark = 0"
				"CanRemark = 0"
				"ConsoleCmd = \"\""
				"BindWithInput = 0"
				"Announce = "
				"{"
				"	Weapon = 1"
				"	Infected = 1"
				"	Survivor = 1"
				"	Spot = 1"
				"	AlarmCar = 1"
				"	Rock = 1"
				"}"
				"MarkRange = "
				"{"
				"	Weapon = 250.0"
				"	Infected = 2500.0"
				"	Survivor = 2500.0"
				"	Spot = 2500.0"
				"	AlarmCar = 2500.0"
				"	Rock = 2500.0"
				"}"
				"GlowColor = "
				"{"
				"	Weapon = \"0 255 255\""
				"	Infected = \"255 120 200\""
				"	Survivor = \"0 200 0\""
				"	Spot = \"255 255 255\""
				"	AlarmCar = \"255 0 0\""
				"	Rock = \"128 0 128\""
				"}"
				"GlowTimer = "
				"{"
				"	Weapon = 10.0"
				"	Infected = 10.0"
				"	Survivor = 10.0"
				"	Spot = 10.0"
				"	AlarmCar = 10.0"
				"	Rock = 10.0"
				"}"
				"GlowRange = "
				"{"
				"	Weapon = 2500"
				"	Infected = 2500"
				"	Survivor = 2500"
				"	AlarmCar = 2500"
				"	Rock = 2500"
				"}"
			]
			HelperLib.SaveTable("EntityMarker/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in EntityMarker.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							if(n in EntityMarker.Settings[setting])
								EntityMarker.Settings[setting][n] = v;
						}
					}
					else
					{
						EntityMarker.Settings[setting] = val;
					}
				}
			}
		}
		
		EntityMarker.Settings.DeadCanMark = EntityMarker.Settings.DeadCanMark.tointeger();
		EntityMarker.Settings.CanMark = EntityMarker.Settings.CanMark.tointeger();
		EntityMarker.Settings.HoldButton = EntityMarker.Settings.HoldButton.tointeger();
		EntityMarker.Settings.PressButton = EntityMarker.Settings.PressButton.tointeger();
		EntityMarker.Settings.CanRemark = !!EntityMarker.Settings.CanRemark;
		
		foreach(a, b in Settings.GlowColor)
		{
			if(a == "Spot")
				continue;
				
			local temp = split(b, " ");
			EntityMarker.Settings.GlowColor[a] = temp[0].tointeger() + temp[1].tointeger()*256 + temp[2].tointeger()*65536;
		}
		
		foreach(a, b in Settings.GlowTimer)
		{
			if(EntityMarker.Settings.GlowTimer[a] <= 0.1)
				EntityMarker.Settings.GlowTimer[a] = 0.1;
		}
		
		Settings.MarkRangeSqr <- {};
		foreach(a, b in Settings.MarkRange)
		{
			EntityMarker.Settings.MarkRangeSqr[a] <- EntityMarker.Settings.MarkRange[a] * EntityMarker.Settings.MarkRange[a];
		}
		
		foreach(a, b in Settings.GlowRange)
		{
			EntityMarker.Settings.GlowRange[a] = EntityMarker.Settings.GlowRange[a].tointeger();
		}
		
		if(EntityMarker.Settings.ConsoleCmd)
			EntityMarker.Settings.ConsoleCmd = EntityMarker.Settings.ConsoleCmd.tostring();
		else
			EntityMarker.Settings.ConsoleCmd = "";
		
		if(EntityMarker.Settings.ConsoleCmd != "")
		{
			local cmd = EntityMarker.Settings.ConsoleCmd.tolower();
			
			if(EntityMarker.Settings.BindWithInput)
			{
				::EventLib.OnConsoleCommand.Player.EntityMarker <- function(Player, PlayerID, args, length, arg)
				{
					if(args[0].tolower() == cmd)
					{
						if(Player.ValidateScriptScope())
						{
							local scope = Player.GetScriptScope();
							if("EM_Command_Allowed" in scope ? scope.EM_Command_Allowed : true)
							{
								scope.EM_Command_Allowed <- false;
								
								this.MarkFunc(Player, PlayerID);
								
								DoEntFire("!self", "RunScriptCode", "this.EM_Command_Allowed <- true", 0.2, null, Player);
							}
						}
					}
				}.bindenv(::EntityMarker)
			}
			else
			{
				::EventLib.OnConsoleCommand.Player.EntityMarker <- function(Player, PlayerID, args, length, arg)
				{
					if(args[0].tolower() == cmd)
					{
						this.MarkFunc(Player, PlayerID);
					}
				}.bindenv(::EntityMarker)
			}
		}
		
		delete LoadSettings;
	}
	
	last_entity = Entities.First()
	EntitiesTable = 
	{
		all = []
		player = []
		infected = []
		witch = []
		weapon = []
		weapon_name = []
		prop_car_alarm = []
		tank_rock = []
	}
	
	Glowing = {}
	Cooldown = {}
	
	Tick = 0.0333
	
	SpotMax = 36
	SpotCount = 0
	Spots = []
	
	
	Filter = function(list)
	{
		local ent;
		for (local i = list.len() - 1; i >= 0; i--)
		{
			ent = list[i];
			if (ent == null)
			{
				list.remove(i);
			}
			else if(!ent.IsValid())
			{
				list.remove(i);
			}
		}
	}
	
	Filter2 = function(list, list2)
	{
		local ent;
		for (local i = list.len() - 1; i >= 0; i--)
		{
			ent = list[i];
			if (ent == null)
			{
				list.remove(i);
				list2.remove(i);
			}
			else if(!ent.IsValid())
			{
				list.remove(i);
				list2.remove(i);
			}
		}
	}
	
	UpdateEntities = function()
	{
		local ent = this.last_entity;
		local classname;
		if(!ent.IsValid())
		{
			local arr = this.EntitiesTable.all;
			local len = arr.len();
			local e;
			for (local i = len - 1; i >= 0; i--)
			{
				e = arr[i];
				if (e && e.IsValid())
				{
					ent = e;
					break;
				}
			}
		}
		
		local name;
		local weaponid;
		local ent_weakref;
		
		while(ent = Entities.Next(ent))
		{
			if(!ent.IsValid())
				continue;
			
			ent_weakref = ent.weakref();
			this.last_entity = ent;
			classname = ent.GetClassname();
			
			switch(classname)
			{
				case "infected":
				{
					if(!(this.Settings.CanMark & 64))
						continue;
					
					this.EntitiesTable.infected.append(ent_weakref);
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				case "player":
				{
					if(!(this.Settings.CanMark & 28))
						continue;
					
					this.EntitiesTable.player.append(ent_weakref);
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				case "witch":
				{
					if(!(this.Settings.CanMark & 32))
						continue;
					
					this.EntitiesTable.witch.append(ent_weakref);
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				case "upgrade_ammo_explosive": case "upgrade_ammo_incendiary": case "upgrade_laser_sight": 
				{
					if(!(this.Settings.CanMark & 2))
						continue;
					
					this.EntitiesTable.weapon.append(ent_weakref);
					this.EntitiesTable.weapon_name.append(classname);
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				case "tank_rock":
				{
					if(!(this.Settings.CanMark & 256))
						continue;
					
					this.EntitiesTable.tank_rock.append(ent_weakref);
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				case "prop_physics":
				{
					if(!(this.Settings.CanMark & 2))
						continue;
					
					if(NetProps.GetPropInt(ent, "m_isCarryable"))
					{
						name = ::WeaponLib.GetWeaponNameFromModel(ent, 5);
						if(!name)
							continue;
						
						this.EntitiesTable.weapon.append(ent_weakref);
						this.EntitiesTable.weapon_name.append(name);
						this.EntitiesTable.all.append(ent_weakref);
					}
					break;
				}
				case "prop_car_alarm":
				{
					if(!(this.Settings.CanMark & 128))
						continue;
					
					this.EntitiesTable.prop_car_alarm.append(ent_weakref);
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				case "prop_minigun": case "prop_minigun_l4d1": case "prop_health_cabinet":
				{
					if(!(this.Settings.CanMark & 2))
						continue;
					
					this.EntitiesTable.weapon.append(ent_weakref);
					this.EntitiesTable.weapon_name.append(classname);
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				case "prop_mounted_machine_gun":
				{
					if(!(this.Settings.CanMark & 2))
						continue;
					
					this.EntitiesTable.weapon.append(ent_weakref);
					this.EntitiesTable.weapon_name.append("prop_minigun");
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				case "upgrade_spawn":
				{
					if(!(this.Settings.CanMark & 2))
						continue;
					
					name = classname;
					if(NetProps.GetPropInt(ent, "m_bLaserSight"))
						name = "upgrade_laser_sight";
					else if(NetProps.GetPropInt(ent, "m_bUpgradePackIncendiary"))
						name = "upgrade_ammo_incendiary";
					else if(NetProps.GetPropInt(ent, "m_bUpgradePackExplosive"))
						name = "upgrade_ammo_explosive";
				
					this.EntitiesTable.weapon.append(ent_weakref);
					this.EntitiesTable.weapon_name.append(name);
					this.EntitiesTable.all.append(ent_weakref);
					break;
				}
				default:
				{
					if(!(this.Settings.CanMark & 2))
						continue;
					
					if(classname[0] == 'w' && classname.find("weapon_") != null)
					{
						name = classname;
						weaponid = ::WeaponLib.GetWeaponID(ent, false);
						if(weaponid >= 38 && weaponid != 54)
							continue;
						if(weaponid != 0)
							name = ::WeaponLib.GetWeaponNameFromID(weaponid);
						if(name == "weapon_melee")
						{
							name = ::WeaponLib.GetMeleeName(ent);
						}
						
						if(!name)
							continue;
						
						this.EntitiesTable.weapon.append(ent_weakref);
						this.EntitiesTable.weapon_name.append(name);
						this.EntitiesTable.all.append(ent_weakref);
					}
					break;
				}
			}
		}
		
		this.Filter2(this.EntitiesTable.weapon, this.EntitiesTable.weapon_name);
		this.Filter(this.EntitiesTable.all);
		this.Filter(this.EntitiesTable.player);
		this.Filter(this.EntitiesTable.infected);
		this.Filter(this.EntitiesTable.witch);
		this.Filter(this.EntitiesTable.prop_car_alarm);
		this.Filter(this.EntitiesTable.tank_rock);
	}
	
	ApplyGlow = function(lookent, lookentid, is_ornament, range, color, duration, is_bot = true)
	{
		local ParentEnt;
		
		if(is_ornament)
		{
			ParentEnt = SpawnEntityFromTable("prop_dynamic_ornament",
			{
				origin = lookent.GetOrigin()
				angles = lookent.GetAngles().ToKVString()
				rendermode = 10
				solid = 0
				model = lookent.GetModelName()
			});
		}
		else
		{
			ParentEnt = SpawnEntityFromTable("prop_dynamic_override",
			{
				origin = lookent.GetOrigin()
				angles = lookent.GetAngles().ToKVString()
				rendermode = 10
				solid = 0
				model = lookent.GetModelName()
			});
		}
		
		if(!ParentEnt)
			return null;
		
		if(is_ornament)
			DoEntFire("!self", "SetAttached", "!activator", 0.0, lookent, ParentEnt);
		else
			DoEntFire("!self", "SetParent", "!activator", 0.0, lookent, ParentEnt);
		
		local SetEntityGlow = ::HelperLib.SetEntityGlow.bindenv(::HelperLib);
		
		SetEntityGlow(ParentEnt, 3, range, is_bot ? 0 : 10, color);
		
		this.Glowing[lookentid] <- ParentEnt;
		
		::TimerLib.AddTimerByName("EM_Glowing" + lookentid.tostring(), duration, function(scope)
		{
			scope.Glowing[lookentid] <- 0;
			delete scope.Glowing[lookentid];
			
			if(ParentEnt.IsValid())
			{
				SetEntityGlow(ParentEnt);
				ParentEnt.Kill();
			}
			
			return false;
		}, this);
		
		return ParentEnt;
	}
	
	MarkFunc = function(Player, PlayerID)
	{
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		if(PlayerID in this.Cooldown)
			return;
		
		local IsPlayerDead = Player.IsDead() || Player.IsDying();
		
		if ((this.Settings.DeadCanMark == 0 && IsPlayerDead) || (this.Settings.DeadCanMark == 2 && !IsPlayerDead))
			return;
		
		this.UpdateEntities();
		
		local entities = {entity = [], id = [], marktype = [], name = [], dist = [], vec = []};
		local entity_count = 0;
		local player_pos = Player.GetCenter();
		local ent_pos;
		local player_ent_dist;
		local player_ent_vec;
		local threshold = [];
		local entid;
		
		local CanSeeOtherEntity = ::HelperLib.CanSeeOtherEntity.bindenv(::HelperLib);
		
		if(this.Settings.CanMark & 256)
		{
			foreach(i, e in this.EntitiesTable.tank_rock)
			{
				entid = e.GetEntityIndex();
				if(!this.Settings.CanRemark && entid in this.Glowing && this.Glowing[entid].IsValid())
					continue;
				
				ent_pos = e.GetCenter();
				player_ent_vec = ent_pos - player_pos;
				player_ent_dist = player_ent_vec.LengthSqr();
				if (player_ent_dist > this.Settings.MarkRangeSqr.Rock)
					continue;
				
				if(!CanSeeOtherEntity(Player, e, 0.99, 131083))
					continue;
					
				entities.entity.append(e);
				entities.id.append(entid);
				entities.marktype.append(-4);
				entities.name.append("tank_rock");
				entities.dist.append(player_ent_dist);
				entities.vec.append(player_ent_vec);
				entity_count++;
			}
		}
		
		threshold.append(entity_count);
		
		if(this.Settings.CanMark & 28)
		{
			local zclass;
			local range;
			
			foreach(i, p in this.EntitiesTable.player)
			{
				if(Player == p || p.IsDead() || p.IsDying() || p.IsGhost())
					continue;
				
				if(p.IsSurvivor())
				{
					if(!(this.Settings.CanMark & 4))
						continue;
				
					zclass = 9;
					range = this.Settings.MarkRangeSqr.Survivor;
				}
				else
				{
					zclass = p.GetZombieType();
					
					if(zclass == 8)
					{
						if(!(this.Settings.CanMark & 16))
							continue;
					}
					else
					{
						if(!(this.Settings.CanMark & 8))
							continue;
					}
						
					range = this.Settings.MarkRangeSqr.Infected;
				}
				
				entid = p.GetEntityIndex();
				if(!this.Settings.CanRemark && entid in this.Glowing && this.Glowing[entid].IsValid())
					continue;
				
				ent_pos = p.GetCenter();
				player_ent_vec = ent_pos - player_pos;
				player_ent_dist = player_ent_vec.LengthSqr();
				if (player_ent_dist > range)
					continue;
				
				if(!CanSeeOtherEntity(Player, p, 0.99, 131083))
					continue;
					
				entities.entity.append(p);
				entities.id.append(entid);
				entities.marktype.append(zclass);
				entities.name.append("player");
				entities.dist.append(player_ent_dist);
				entities.vec.append(player_ent_vec);
				entity_count++;
			}
		}
		
		threshold.append(entity_count);
		
		if(this.Settings.CanMark & 32)
		{
			foreach(i, e in this.EntitiesTable.witch)
			{
				entid = e.GetEntityIndex();
				if(!this.Settings.CanRemark && entid in this.Glowing && this.Glowing[entid].IsValid())
					continue;
				
				if(NetProps.GetPropInt(e, "m_lifeState") != 0)
					continue;
				
				ent_pos = e.GetCenter();
				player_ent_vec = ent_pos - player_pos;
				player_ent_dist = player_ent_vec.LengthSqr();
				if (player_ent_dist > this.Settings.MarkRangeSqr.Infected)
					continue;
				
				if(!CanSeeOtherEntity(Player, e, 0.99, 131083))
					continue;
				
				entities.entity.append(e);
				entities.id.append(entid);
				entities.marktype.append(7);
				entities.name.append("witch");
				entities.dist.append(player_ent_dist);
				entities.vec.append(player_ent_vec);
				entity_count++;
			}
		}
		
		threshold.append(entity_count);
		
		if(this.Settings.CanMark & 2)
		{
			foreach(i, e in this.EntitiesTable.weapon)
			{
				if(e.GetOwnerEntity())
					continue;
				
				entid = e.GetEntityIndex();
				if(!this.Settings.CanRemark && entid in this.Glowing && this.Glowing[entid].IsValid())
					continue;
				
				if (NetProps.HasProp(e, "m_itemCount") && NetProps.GetPropInt(e, "m_itemCount") <= 0)
					continue;
				
				ent_pos = e.GetCenter();
				player_ent_vec = ent_pos - player_pos;
				player_ent_dist = player_ent_vec.LengthSqr();
				if (player_ent_dist > this.Settings.MarkRangeSqr.Weapon)
					continue;
				
				if(!CanSeeOtherEntity(Player, e, 0.99, 131083))
					continue;
					
				entities.entity.append(e);
				entities.id.append(entid);
				entities.marktype.append(-2);
				entities.name.append(this.EntitiesTable.weapon_name[i]);
				entities.dist.append(player_ent_dist);
				entities.vec.append(player_ent_vec);
				entity_count++;
			}
		}
		
		threshold.append(entity_count);
		
		if(this.Settings.CanMark & 128)
		{
			foreach(i, e in this.EntitiesTable.prop_car_alarm)
			{
				entid = e.GetEntityIndex();
				if(!this.Settings.CanRemark && entid in this.Glowing && this.Glowing[entid].IsValid())
					continue;
				
				if(NetProps.GetPropInt(e, "m_bDisabled"))
					continue;
				
				ent_pos = e.GetCenter();
				player_ent_vec = ent_pos - player_pos;
				player_ent_dist = player_ent_vec.LengthSqr();
				if (player_ent_dist > this.Settings.MarkRangeSqr.AlarmCar)
					continue;
				
				if(!CanSeeOtherEntity(Player, e, 0.99, 131083))
					continue;
				
				entities.entity.append(e);
				entities.id.append(entid);
				entities.marktype.append(-3);
				entities.name.append("prop_car_alarm");
				entities.dist.append(player_ent_dist);
				entities.vec.append(player_ent_vec);
				entity_count++;
			}
		}
		
		threshold.append(entity_count);
		
		if(this.Settings.CanMark & 64)
		{
			foreach(i, e in this.EntitiesTable.infected)
			{
				entid = e.GetEntityIndex();
				if(!this.Settings.CanRemark && entid in this.Glowing && this.Glowing[entid].IsValid())
					continue;
				
				if(NetProps.GetPropInt(e, "m_lifeState") != 0)
					continue;
				
				ent_pos = e.GetCenter();
				player_ent_vec = ent_pos - player_pos;
				player_ent_dist = player_ent_vec.LengthSqr();
				if (player_ent_dist > this.Settings.MarkRangeSqr.Infected)
					continue;
				
				if(!CanSeeOtherEntity(Player, e, 0.99, 131083))
					continue;
					
				entities.entity.append(e);
				entities.id.append(entid);
				entities.marktype.append(-1);
				entities.name.append("infected");
				entities.dist.append(player_ent_dist);
				entities.vec.append(player_ent_vec);
				entity_count++;
			}
		}
		
		local look_pos = ::HelperLib.GetLookingPosition(Player);
		
		local lookent = null;
		local lookentid = 0;
		local EntName = null;
		local MarkType = 0;
		local result = 1000.0;
		
		local dist;
		local where = -1;
		
		foreach(idx, ent in entities.entity)
		{
			ent_pos = ent.GetCenter();
			dist = (look_pos - ent_pos).LengthSqr();
			if(dist <= 250.0 && dist < result)
			{
				where = idx
				result = dist;
			}
		}
		
		if(where == -1)
		{
			local eye_pos = Player.EyePosition();
			local eye_vec = Player.EyeAngles().Forward();
			local eye_vec_len = eye_vec.LengthSqr();
			
			local ent_vec;
			local ent_vec_len;
			local vec_dot;
			local vec_len;
			local cos_theta;
			
			result = -1.0;
			threshold.reverse();
			local thr = threshold.pop();
			
			foreach(idx, ent in entities.entity)
			{
				if(thr == idx)
				{
					if(where != -1)
						break;
					else
						thr = threshold.pop();
				}
				
				ent_vec = entities.vec[idx];
				ent_vec_len = entities.dist[idx];
				vec_dot = eye_vec.Dot(ent_vec);//Perform dot product to get cos(θ)
				if(vec_dot <= 0.0)
					continue;
				vec_len = ent_vec_len*eye_vec_len;
				if(vec_len == 0.0)
					continue;
				
				cos_theta = vec_dot*vec_dot/vec_len;
				
				if (cos_theta <= result)
					continue;
				
				if( (ent_vec_len <= 10000.0 && cos_theta >= 0.8) || 
					(ent_vec_len <= 40000.0 && cos_theta >= 0.9) ||
					(cos_theta >= 0.99))
				{
					result = vec_dot;
					where = idx
				}
			}
		}
		
		if(where == -1)
		{
			MarkType = 0;
		}
		else
		{
			lookent = entities.entity[where];
			lookentid = entities.id[where];
			MarkType = entities.marktype[where];
			EntName = entities.name[where];
		}
		
		local PlayerName = Player.GetPlayerName();
		
		if(lookentid in this.Glowing)
			::TimerLib.TriggerTimer("EM_Glowing" + lookentid.tostring());
		
		switch(MarkType)
		{
			case -4:
			{
				this.ApplyGlow(lookent, lookentid, false, this.Settings.GlowRange.Rock, this.Settings.GlowColor.Rock, this.Settings.GlowTimer.Rock);
				
				if(this.Settings.Announce.Rock & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Rock);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case -3:
			{
				this.ApplyGlow(lookent, lookentid, false, this.Settings.GlowRange.AlarmCar, this.Settings.GlowColor.AlarmCar, this.Settings.GlowTimer.AlarmCar);
				
				if(this.Settings.Announce.AlarmCar & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.AlarmCar);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case -2:
			{
				local c = lookent.GetClassname();
				this.ApplyGlow(lookent, lookentid, !(c == "prop_physics" || c[0] == 'w'), this.Settings.GlowRange.Weapon, this.Settings.GlowColor.Weapon, this.Settings.GlowTimer.Weapon);
				
				if(this.Settings.Announce.Weapon & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					local Phrase = EntName in this.Phrases ? this.Phrases[EntName] : null;
					
					foreach(human in ::HelperLib.GetHumans())
					{
						if(Phrase)
						{
							UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
							Text = FormatPhrase(UserLan, this.Phrases[EntName]);
						}
						else
						{
							Text = EntName + "!";
						}
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case -1:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected);
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.CI);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 8:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected, IsPlayerABot(lookent));
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Tank);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 7:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected);
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Witch);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 6:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected, IsPlayerABot(lookent));
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Charger);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 5:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected, IsPlayerABot(lookent));
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
				
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Jockey);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 4:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected, IsPlayerABot(lookent));
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Spitter);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 3:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected, IsPlayerABot(lookent));
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Hunter);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 2:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected, IsPlayerABot(lookent));
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Boomer);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 1:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Infected, this.Settings.GlowColor.Infected, this.Settings.GlowTimer.Infected, IsPlayerABot(lookent));
				
				if(this.Settings.Announce.Infected & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Smoker);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			case 9:
			{
				this.ApplyGlow(lookent, lookentid, true, this.Settings.GlowRange.Survivor, this.Settings.GlowColor.Survivor, this.Settings.GlowTimer.Survivor, IsPlayerABot(lookent));
				
				if(this.Settings.Announce.Survivor & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
					local name1 = lookent.GetPlayerName();
					local name2 = GetCharacterDisplayName(lookent);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Survivor);
							
						Text = StringReplace(Text, "{NAME}", name1);
						Text = StringReplace(Text, "{CHAR_NAME}", name2);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				break;
			}
			default:
			{
				if (!(this.Settings.CanMark & 8))
					return;
				
				dist = (player_pos - look_pos).LengthSqr();
				if (dist > this.Settings.MarkRangeSqr.Spot)
					return;
				
				look_pos.z += 5.0;
				
				local sprite_model = this.Settings.SpriteModel;
				local duration = this.Settings.GlowTimer.Spot;
				local color = this.Settings.GlowColor.Spot;
				
				local sprite = sprite_model == "" ? null : SpawnEntityFromTable("env_sprite", 
				{
					origin = look_pos
					spawnflags = 1
					model = sprite_model
					rendercolor = color
					renderamt = 255
					scale = 0.5
					fademindist = -1
				});
				
				switch(this.Settings.SpotType)
				{
					case 1:
					{
						local name = UniqueString();
						local dummymodel = "models/w_models/weapons/w_pistol_A.mdl";
						
						local vertex1 = SpawnEntityFromTable("prop_dynamic_override", 
						{
							targetname = name + "_ring1"
							origin = look_pos + Vector(30.0,0.0,0.0)
							model = dummymodel
							rendermode = 10
							solid = 0
						});
						
						local vertex2 = SpawnEntityFromTable("prop_dynamic_override", 
						{
							targetname = name + "_ring2"
							origin = look_pos + Vector(-30.0,0.0,0.0)
							model = dummymodel
							rendermode = 10
							solid = 0
						});
						
						local beam = SpawnEntityFromTable("env_beam",
						{
							targetname = name + "_ring"
							origin = look_pos
							texture = "materials/sprites/laserbeam.vmt"
							LightningStart = name + "_ring1"
							LightningEnd = name + "_ring2"
							rendercolor = color
							renderamt = 255
							BoltWidth = 2.0
							life = duration //any > 0 number
							NoiseAmplitude = 0
							TouchType = 0
							ClipStyle = 2
							dissolvetype = -1
							spawnflags = 8
							framerate = 0
							HDRColorScale = 1.0
						});
						
						if(beam && vertex1 && vertex2)
						{
							if(sprite)
							{
								sprite.SetOrigin(sprite.GetOrigin() + Vector(0.0,0.0,50.0));
								DoEntFire("!self", "SetScale", "0.25", 0.0, null, sprite);
								DoEntFire("!self", "SetParent", "!activator", 0.0, beam, sprite);
							}
							
							DoEntFire("!self", "SetParent", "!activator", 0.0, beam, vertex1);
							DoEntFire("!self", "SetParent", "!activator", 0.0, beam, vertex2);
							
							DoEntFire("!self", "TurnOn", "", 0.0, null, beam);
							for (local t = 25.5; t < duration; t += 25.5)
							{
								DoEntFire("!self", "TurnOff", "", t, null, beam);
								DoEntFire("!self", "TurnOn", "", t, null, beam);
							}
							
							local c = sprite ? 4 : 3;
							this.SpotCount += c;
							this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
							{
								if(beam.IsValid())
									beam.Kill();
								scope.SpotCount -= c;
								scope.Spots.remove(0);
								return false;
							}, this));
						}
						else
						{
							if(beam)
								beam.Kill();
							if(vertex1)
								vertex1.Kill();
							if(vertex2)
								vertex2.Kill();
							
							if(sprite)
							{
								this.SpotCount += 1;
								this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
								{
									if(sprite.IsValid())
										sprite.Kill();
									scope.SpotCount -= 1;
									scope.Spots.remove(0);
									return false;
								}, this));
							}
							break;
						}
						
						break;
					}
					case 2:
					{
						local name = UniqueString();
						local dummymodel = "models/w_models/weapons/w_pistol_A.mdl";
						
						local vertex1 = SpawnEntityFromTable("prop_dynamic_override", 
						{
							targetname = name + "_ring1"
							origin = look_pos + Vector(30.0,0.0,0.0)
							model = dummymodel
							rendermode = 10
							solid = 0
						});
						
						local vertex2 = SpawnEntityFromTable("prop_dynamic_override", 
						{
							targetname = name + "_ring2"
							origin = look_pos + Vector(-30.0,0.0,0.0)
							model = dummymodel
							rendermode = 10
							solid = 0
						});
						
						local beam = SpawnEntityFromTable("env_beam",
						{
							targetname = name + "_ring"
							origin = look_pos
							texture = "materials/sprites/laserbeam.vmt"
							LightningStart = name + "_ring1"
							LightningEnd = name + "_ring2"
							rendercolor = color
							renderamt = 255
							BoltWidth = 2.0
							life = duration //any > 0 number
							NoiseAmplitude = 0
							TouchType = 0
							ClipStyle = 2
							dissolvetype = -1
							spawnflags = 8
							framerate = 0
							HDRColorScale = 1.0
						});
						
						if(beam && vertex1 && vertex2)
						{
							if(sprite)
							{
								sprite.SetOrigin(sprite.GetOrigin() + Vector(0.0,0.0,50.0));
								DoEntFire("!self", "SetScale", "0.25", 0.0, null, sprite);
								DoEntFire("!self", "SetParent", "!activator", 0.0, beam, sprite);
							}
							
							DoEntFire("!self", "SetParent", "!activator", 0.0, beam, vertex1);
							DoEntFire("!self", "SetParent", "!activator", 0.0, beam, vertex2);
							
							DoEntFire("!self", "TurnOn", "", 0.0, null, beam);
							for (local t = 25.5; t < duration; t += 25.5)
							{
								DoEntFire("!self", "TurnOff", "", t, null, beam);
								DoEntFire("!self", "TurnOn", "", t, null, beam);
							}
							
							local c = sprite ? 4 : 3;
							this.SpotCount += c;
							this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
							{
								if(beam.IsValid())
									beam.Kill();
								scope.SpotCount -= c;
								scope.Spots.remove(0);
								return false;
							}, this));
						}
						else
						{
							if(beam)
								beam.Kill();
							if(vertex1)
								vertex1.Kill();
							if(vertex2)
								vertex2.Kill();
							
							if(sprite)
							{
								this.SpotCount += 1;
								this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
								{
									if(sprite.IsValid())
										sprite.Kill();
									scope.SpotCount -= 1;
									scope.Spots.remove(0);
									return false;
								}, this));
							}
							break;
						}
						
						//common
						local t = 0.0;
						local dt = this.Tick;
						local sint;
						
						//ring
						local min_ring = 35.0;
						local max_ring = 50.0;
						local mid_ring = (max_ring + min_ring)*0.5;
						local amp_ring = (max_ring - min_ring)*0.5;
						local origin_ring = Vector(50.0,0.0,0.0);
						local offset_ring_x;
						
						//sprite
						local min_sprite = 46.0;
						local max_sprite = 54.0;
						local mid_sprite = (max_sprite + min_sprite)*0.5;
						local amp_sprite = (max_sprite - min_sprite)*0.5;
						local origin_sprite = Vector(0.0,0.0,50.0);
						local offset_sprite_z = 0.0;
						
						::TimerLib.AddTimer(0.01, function()
						{
							if(!beam.IsValid())
								return false;
							
							t += dt;
							sint = sin(4.0*t);
							
							offset_ring_x = mid_ring + amp_ring*sint;
							
							origin_ring.x = offset_ring_x;
							vertex1.SetLocalOrigin(origin_ring);
							origin_ring.x = -offset_ring_x;
							vertex2.SetLocalOrigin(origin_ring);
							
							offset_sprite_z = mid_sprite + amp_sprite*sint;
							origin_sprite.z = offset_sprite_z;
							
							if(sprite)
							{
								sprite.SetLocalOrigin(origin_sprite);
							}
							
							return true;
						}, null, TIMER_REPEAT);
						
						break;
					}
					case 3:
					{
						local ang = Player.GetAngles();
						ang.y += 45.0;
						
						local forward = ang.Forward();
						local right = ang.Left();
						
						local start1 = look_pos + forward.Scale(25.0);
						local end1 = look_pos + forward.Scale(-25.0);
						
						local start2 = look_pos + right.Scale(25.0);
						local end2 = look_pos + right.Scale(-25.0);
						
						local beam1 = SpawnEntityFromTable("beam", 
						{
							origin = start1
							HDRColorScale = 1.0
							dissolvetype = -1
							rendercolor = color
						});
						
						local beam2 = SpawnEntityFromTable("beam", 
						{
							origin = start2
							HDRColorScale = 1.0
							dissolvetype = -1
							rendercolor = color
							NoiseAmplitude = 0
						});
						
						if(beam1 && beam2)
						{
							if(sprite)
							{
								sprite.SetOrigin(sprite.GetOrigin() + Vector(0.0,0.0,50.0));
								DoEntFire("!self", "SetScale", "0.25", 0.0, null, sprite);
							}
							
							beam1.SetModel("materials/sprites/laserbeam.vmt");
							NetProps.SetPropVector(beam1, "m_vecEndPos", end1);
							NetProps.SetPropFloat(beam1, "m_fWidth", 2.0);
							NetProps.SetPropFloat(beam1, "m_fEndWidth", 2.0);
							
							beam2.SetModel("materials/sprites/laserbeam.vmt");
							NetProps.SetPropVector(beam2, "m_vecEndPos", end2);
							NetProps.SetPropFloat(beam2, "m_fWidth", 2.0);
							NetProps.SetPropFloat(beam2, "m_fEndWidth", 2.0);
							
							local c = sprite ? 3 : 2;
							this.SpotCount += c;
							this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
							{
								if(sprite && sprite.IsValid())
									sprite.Kill();
								if(beam1.IsValid())
									beam1.Kill();
								if(beam2.IsValid())
									beam2.Kill();
								scope.SpotCount -= c;
								scope.Spots.remove(0);
								return false;
							}, this));
						}
						else
						{
							if(beam)
								beam.Kill();
							if(beam2)
								beam2.Kill();
							
							if(sprite)
							{
								this.SpotCount += 1;
								this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
								{
									if(sprite.IsValid())
										sprite.Kill();
									scope.SpotCount -= 1;
									scope.Spots.remove(0);
									return false;
								}, this));
							}
							break;
						}
						
						break;
					}
					case 4:
					{
						local ang = Player.GetAngles();
						ang.y += 45.0;
						
						local forward = ang.Forward();
						local right = ang.Left();
						
						local start1 = look_pos + forward.Scale(25.0);
						local end1 = look_pos + forward.Scale(-25.0);
						
						local start2 = look_pos + right.Scale(25.0);
						local end2 = look_pos + right.Scale(-25.0);
						
						local beam1 = SpawnEntityFromTable("beam", 
						{
							origin = start1
							HDRColorScale = 1.0
							dissolvetype = -1
							rendercolor = color
						});
						
						local beam2 = SpawnEntityFromTable("beam", 
						{
							origin = start2
							HDRColorScale = 1.0
							dissolvetype = -1
							rendercolor = color
							NoiseAmplitude = 0
						});
						
						if(beam1 && beam2)
						{
							if(sprite)
							{
								sprite.SetOrigin(sprite.GetOrigin() + Vector(0.0,0.0,50.0));
								DoEntFire("!self", "SetScale", "0.25", 0.0, null, sprite);
							}
							
							beam1.SetModel("materials/sprites/laserbeam.vmt");
							NetProps.SetPropVector(beam1, "m_vecEndPos", end1);
							NetProps.SetPropFloat(beam1, "m_fWidth", 2.0);
							NetProps.SetPropFloat(beam1, "m_fEndWidth", 2.0);
							
							beam2.SetModel("materials/sprites/laserbeam.vmt");
							NetProps.SetPropVector(beam2, "m_vecEndPos", end2);
							NetProps.SetPropFloat(beam2, "m_fWidth", 2.0);
							NetProps.SetPropFloat(beam2, "m_fEndWidth", 2.0);
							
							local c = sprite ? 3 : 2;
							this.SpotCount += c;
							this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
							{
								if(sprite && sprite.IsValid())
									sprite.Kill();
								if(beam1.IsValid())
									beam1.Kill();
								if(beam2.IsValid())
									beam2.Kill();
								scope.SpotCount -= c;
								scope.Spots.remove(0);
								return false;
							}, this));
						}
						else
						{
							if(beam)
								beam.Kill();
							if(beam2)
								beam2.Kill();
							
							if(sprite)
							{
								this.SpotCount += 1;
								this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
								{
									if(sprite.IsValid())
										sprite.Kill();
									scope.SpotCount -= 1;
									scope.Spots.remove(0);
									return false;
								}, this));
							}
							break;
						}
						
						//common
						local t = 0.0;
						local dt = this.Tick;
						local cost, sint;
						local mid = look_pos;
						local len = 25.0;
						
						//sprite
						local min_sprite = -4.0;
						local max_sprite = 4.0;
						local mid_sprite = (max_sprite + min_sprite)*0.5;
						local amp_sprite = (max_sprite - min_sprite)*0.5;
						local origin_sprite = sprite.GetOrigin();
						local base_z_sprite = origin_sprite.z;
						
						//beam1
						local offset_1 = Vector(0.0,0.0,0.0);
						
						//beam2
						local offset_2 = Vector(0.0,0.0,0.0);
						
						::TimerLib.AddTimer(0.01, function()
						{
							if(!beam1.IsValid() || !beam2.IsValid())
								return false;
							
							t += dt;
							
							if(sprite)
							{
								sint = sin(4.0*t);
								
								origin_sprite.z = base_z_sprite + mid_sprite + amp_sprite*sint;
								
								sprite.SetOrigin(origin_sprite);
							}
							
							cost = cos(t);
							sint = sin(t);
							
							offset_1.x = len * cost;
							offset_1.y = len * (-sint);
							
							beam1.SetOrigin(mid + offset_1);
							NetProps.SetPropVector(beam1, "m_vecEndPos", mid - offset_1);
							
							offset_2.x = len * (-sint);
							offset_2.y = len * (-cost);
							
							beam2.SetOrigin(mid + offset_2);
							NetProps.SetPropVector(beam2, "m_vecEndPos", mid - offset_2);
							
							return true;
						}, null, TIMER_REPEAT);
						
						break;
					}
					default:
					{
						if(sprite)
						{
							this.SpotCount += 1;
							this.Spots.append(::TimerLib.AddTimer(duration, function(scope)
							{
								if(sprite.IsValid())
									sprite.Kill();
								scope.SpotCount -= 1;
								scope.Spots.remove(0);
								return false;
							}, this));
						}
						break;
					}
				}
				
				if(this.Settings.Announce.Spot & 1)
				{
					local UserLan;
					local Text;
					local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib);
					
					foreach(human in ::HelperLib.GetHumans())
					{
						UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
						Text = FormatPhrase(UserLan, this.Phrases.Spot);
						
						ClientPrint(human, HUD_PRINTTALK, "\x03" + PlayerName + "\x01: " + Text);
					}
				}
				
				while(this.SpotCount > this.SpotMax)
				{
					if(0 in this.Spots)
					{
						::TimerLib.TriggerTimer(this.Spots[0], false, true);
					}
					else
					{
						break;
					}
				}
				
				break;
			}
		}
		
		this.Cooldown[PlayerID] <- true;
		
		::TimerLib.AddTimer(this.Settings.MarkCooldown, function(scope)
		{
			if (PlayerID in scope.Cooldown)
				delete scope.Cooldown[PlayerID];
			return false;
		}, this);
	}
}

::EntityMarker.UpdateEntities = ::EntityMarker.UpdateEntities.bindenv(::EntityMarker);
::EntityMarker.ApplyGlow = ::EntityMarker.ApplyGlow.bindenv(::EntityMarker);
::EntityMarker.MarkFunc = ::EntityMarker.MarkFunc.bindenv(::EntityMarker);

::EntityMarkerEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		EntityMarker.LoadSettings();
		
		local AnyAnnounce = false;
		foreach(name, val in EntityMarker.Settings.Announce)
		{
			if(val & 1)
			{
				AnyAnnounce = true;
				break;
			}	
		}
		
		if (AnyAnnounce)
		{
			EntityMarker.LoadPhrases();
		}
		else
		{
			delete EntityMarker.Phrases;
			delete EntityMarker.LoadPhrases;
		}
		
		if (!EntityMarker.Settings.PressButton)
			delete EventLib.OnPlayerRunCmd.Scanner.EntityMarker;
			
		EntityMarker.UpdateEntities();
		
		if(EntityMarker.Settings.SpriteModel != "")
		{
			if(!IsModelPrecached(EntityMarker.Settings.SpriteModel))
				PrecacheModel(EntityMarker.Settings.SpriteModel);
		}
		
		if(!IsModelPrecached("materials/sprites/laserbeam.vmt"))
			PrecacheModel("materials/sprites/laserbeam.vmt");
		
		if(!IsModelPrecached("models/w_models/weapons/w_pistol_A.mdl"))
			PrecacheModel("models/w_models/weapons/w_pistol_A.mdl");
		
		DoEntFire("!self", "RunScriptCode", format("::EntityMarker.Tick <- Time() - %f", Time()), 0.01, null, Entities.First());
		
		//DoEntFire("!self", "RunScriptCode", "::EntityMarker.UpdateEntities();", 1.0, null, Entities.First());
		
		EntityMarkerEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_team = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
		{
			::TimerLib.TriggerTimer("EM_Glowing" + Player.GetEntityIndex().tostring(), false, true);
		}
	}
	OnGameEvent_spawner_give_item = function (params)
	{
		local Spawner = EntIndexToHScript(params.spawner);
		
		if(Spawner)
		{
			::HelperLib.RequestFrame(function(id)
			{
				if(!(NetProps.GetPropInt(self, "m_spawnflags") & 8) && NetProps.GetPropInt(self, "m_itemCount") <= 0)
				{
					::TimerLib.TriggerTimer("EM_Glowing" + id.tostring(), false, true);
				}
			}, params.spawner, Spawner);
		}
	}
	
	OnGameEvent_player_use = function (params)
	{
		local Entity = "targetid" in params ? EntIndexToHScript(params.targetid) : null;
		
		if(Entity)
		{
			if(NetProps.HasProp(Entity, "m_itemCount"))
			{
				::HelperLib.RequestFrame(function(id)
				{
					if(!(NetProps.GetPropInt(self, "m_spawnflags") & 8) && NetProps.GetPropInt(self, "m_itemCount") <= 0)
					{
						::TimerLib.TriggerTimer("EM_Glowing" + id.tostring(), false, true);
					}
				}, params.targetid, Entity);
			}
		}
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Invtable = {}
		GetInvTable(Player, Invtable);
		
		foreach(slot, tbl in Invtable)
		{
			::TimerLib.TriggerTimer("EM_Glowing" + Invtable[slot].GetEntityIndex().tostring(), false, true);
		}
	}
}

__CollectEventCallbacks(::EntityMarkerEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnLook.Entity.EntityMarker <- function(Player, PlayerID, Concept, LookType, params)
{
	if(LookType != LOOKTYPE_MANUAL)
		return;
	
	this.MarkFunc(Player, PlayerID);
}.bindenv(::EntityMarker)

::EventLib.OnPlayerRunCmd.Scanner.EntityMarker <- function(Player, PlayerID, Button)
{
	if(this.Settings.HoldButton)
	{
		if(!(Player.GetButtonMask() & this.Settings.HoldButton))
			return;
	}
	
	if(!(Button & this.Settings.PressButton))
		return;
	
	this.MarkFunc(Player, PlayerID);
}.bindenv(::EntityMarker)

::EventLib.OnSpawn.Survivor.EntityMarker <- function(Player, PlayerID)
{
	::TimerLib.TriggerTimer("EM_Glowing" + Player.GetEntityIndex().tostring(), false, true);
}
::EventLib.OnSpawn.L4D1Survivor.EntityMarker <- function(Player, PlayerID)
{
	::TimerLib.TriggerTimer("EM_Glowing" + Player.GetEntityIndex().tostring(), false, true);
}
::EventLib.OnSpawn.Infecteds.EntityMarker <- function(Player, PlayerID)
{
	::TimerLib.TriggerTimer("EM_Glowing" + Player.GetEntityIndex().tostring(), false, true);
}
::EventLib.OnDeath.Survivor.EntityMarker <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	::TimerLib.TriggerTimer("EM_Glowing" + Victim.GetEntityIndex().tostring(), false, true);
}
::EventLib.OnDeath.L4D1Survivor.EntityMarker <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	::TimerLib.TriggerTimer("EM_Glowing" + Victim.GetEntityIndex().tostring(), false, true);
}
::EventLib.OnDeath.Witch.EntityMarker <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	::TimerLib.TriggerTimer("EM_Glowing" + VictimID.tostring(), false, true);
}
::EventLib.OnDeath.Common.EntityMarker <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	::TimerLib.TriggerTimer("EM_Glowing" + VictimID.tostring(), false, true);
}
::EventLib.OnDeath.Specials_Tank.EntityMarker <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	::TimerLib.TriggerTimer("EM_Glowing" + Victim.GetEntityIndex().tostring(), false, true);
}