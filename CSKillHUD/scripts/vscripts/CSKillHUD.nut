/*
	CS Kill HUD by skysky199 (STEAM_1:0:56199937)
*/

/*
*	Original SourceMod script:
*	Name	:	l4d2_cs_kill_hud
*	Author	:	Miuwiki, Harry
*	Descrp	:	HUD with cs kill info list.
*	Link	:	https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_cs_kill_hud
*	Plugins	:	https://github.com/fbef0102/L4D1_2-Plugins/tree/master
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("CacheLib/HUD");

local TraceLineEx = ::HelperLib.TraceLineEx.bindenv(::HelperLib);
local TimerLib = ::TimerLib;
local CacheLib = ::CacheLib;
local GetMeleeName = ::WeaponLib.GetMeleeName.bindenv(::WeaponLib);

::CSKillHUD <-
{
	Settings = 
	{
		ShowMax = 5
		ShowTeam = 0
		Blink = 0
		Background = 0
		Align = 0
		Duration = 7.0
		PositionX = 0.6
		PositionY = 0.1
		Width = 0.39
		Height = 0.04
		Icons =
		{
			melee = "■■‖:::::::>"
			pistol = "/̵͇̿̿/’̿’̿ ̿ ̿̿ ̿̿ ̿̿"
			smg = "⌐╤═─"
			rifle = "︻╦╦═─"
			shotgun = "▄︻═══∶∷"
			sniper = "︻╦̵̵͇̿̿̿̿╤───"
			explosion = "☆BOMB☆"
			burn = "__∫∫∫∫__"
			m60 = "▄︻╤■══一"
			grenade_launcher = "︻■■■■ ●"
			shove = "(●｀・ω・)=Ｏ"
			minigun = "↼■╦══"
			world = "X_X"
			special = "*皿*彡"
			wall = "→‖"
			headshot = "→⊙"
			witch = "(ﾒﾟДﾟ)ﾒ彡"
			common = "☠"
			chainsaw = "<ʖ͡=::::::⊃"
			fall = "⬇ X_X"
			system = "SYSTEM X_X"
			unknown = "→☠"
		}
		NameOverride = 
		{
			//Smoker = "Smoker"
			//Boomer = "Boomer"
			//Hunter = "Hunter"
			//Spitter = "Spitter"
			//Jockey = "Jockey"
			//Charger = "Charger"
			//Witch = "Witch"
			//Tank = "Tank"
			//Bill = "Bill"
			//Zoey = "Zoey"
			//Louis = "Louis"
			//Francis = "Francis"
			//Coach = "Coach"
			//Nick = "Nick"
			//Rochelle = "Rochelle"
			//Ellis = "Ellis"
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("CSKillHUD/Settings", CSKillHUD.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"ShowMax = 5"
				"ShowTeam = 0"
				"Blink = 0"
				"Background = 0"
				"Align = 0"
				"Duration = 7.0"
				"PositionX = 0.6"
				"PositionY = 0.1"
				"Width = 0.39"
				"Height = 0.04"
				"Icons ="
				"{"
				"	melee = \"■■‖:::::::>\""
				"	pistol = \"/̵͇̿̿/’̿’̿ ̿ ̿̿ ̿̿ ̿̿\""
				"	smg = \"⌐╤═─\""
				"	rifle = \"︻╦╦═─\""
				"	shotgun = \"▄︻═══∶∷\""
				"	sniper = \"︻╦̵̵͇̿̿̿̿╤───\""
				"	explosion = \"☆BOMB☆\""
				"	burn = \"∫∫∫∫\""
				"	m60 = \"▄︻╤■══一\""
				"	grenade_launcher = \"︻■■■■ ●\""
				"	shove = \"(●｀・ω・)=Ｏ\""
				"	minigun = \"↼■╦══\""
				"	world = \"X_X\""
				"	special = \"皿彡\""
				"	wall = \"→‖\""
				"	headshot = \"→⊙\""
				"	witch = \"(ﾒﾟДﾟ)ﾒ彡\""
				"	common = \"☠\""
				"	chainsaw = \"<ʖ͡=::::::⊃\""
				"	fall = \"⬇ X_X\""
				"	system = \"SYSTEM X_X\""
				"	unknown = \"→☠\""
				"}"
				"NameOverride ="
				"{"
				"	//Smoker = \"Smoker\""
				"	//Boomer = \"Boomer\""
				"	//Hunter = \"Hunter\""
				"	//Spitter = \"Spitter\""
				"	//Jockey = \"Jockey\""
				"	//Charger = \"Charger\""
				"	//Witch = \"Witch\""
				"	//Tank = \"Tank\""
				"	//Bill = \"Bill\""
				"	//Zoey = \"Zoey\""
				"	//Louis = \"Louis\""
				"	//Francis = \"Francis\""
				"	//Coach = \"Coach\""
				"	//Nick = \"Nick\""
				"	//Rochelle = \"Rochelle\""
				"	//Ellis = \"Ellis\""
				"}"
			]
			HelperLib.SaveTable("CSKillHUD/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in CSKillHUD.Settings)
				{
					if(typeof(val) == "table")
					{
						foreach(n, v in val)
						{
							CSKillHUD.Settings[name][n] <- v;
						}
					}
					else
					{
						CSKillHUD.Settings[name] = val;
					}
				}
			}
		}
		
		CSKillHUD.Settings.ShowMax = CSKillHUD.Settings.ShowMax.tointeger();
		if(CSKillHUD.Settings.ShowMax < 0)
			CSKillHUD.Settings.ShowMax = 0;
		else if(CSKillHUD.Settings.ShowMax > 15)
			CSKillHUD.Settings.ShowMax = 15;
		
		CSKillHUD.Settings.ShowTeam = CSKillHUD.Settings.ShowTeam.tointeger();
		
		CSKillHUD.Settings.Blink = !!CSKillHUD.Settings.Blink;
		
		CSKillHUD.Settings.Background = !!CSKillHUD.Settings.Background;
		
		CSKillHUD.Settings.Align = CSKillHUD.Settings.Align.tointeger();
		
		CSKillHUD.Settings.Duration = CSKillHUD.Settings.Duration.tofloat();
		if(CSKillHUD.Settings.Duration < 0.0)
			CSKillHUD.Settings.Duration = 0.0;
		
		CSKillHUD.Settings.PositionX = CSKillHUD.Settings.PositionX.tofloat();
		if(CSKillHUD.Settings.PositionX < 0.0)
			CSKillHUD.Settings.PositionX = 0.0;
		else if(CSKillHUD.Settings.PositionX > 1.0)
			CSKillHUD.Settings.PositionX = 1.0;
		
		CSKillHUD.Settings.PositionY = CSKillHUD.Settings.PositionY.tofloat();
		if(CSKillHUD.Settings.PositionY < 0.0)
			CSKillHUD.Settings.PositionY = 0.0;
		else if(CSKillHUD.Settings.PositionY > 1.0)
			CSKillHUD.Settings.PositionY = 1.0;
		
		CSKillHUD.Settings.Width = CSKillHUD.Settings.Width.tofloat();
		if(CSKillHUD.Settings.Width < 0.0)
			CSKillHUD.Settings.Width = 0.0;
		else if(CSKillHUD.Settings.Width > 1.0)
			CSKillHUD.Settings.Width = 1.0;
		
		CSKillHUD.Settings.Height = CSKillHUD.Settings.Height.tofloat();
		if(CSKillHUD.Settings.Height < 0.0)
			CSKillHUD.Settings.Height = 0.0;
		else if(CSKillHUD.Settings.Height > 1.0)
			CSKillHUD.Settings.Height = 1.0;
		
		Table = clone(CSKillHUD.Settings.Icons);
		foreach(n, v in Table)
		{
			if(v == null)
				v = "";
			else
				v = v.tostring();
			
			CSKillHUD.Settings.Icons[n] = v;
		}
		
		Table = clone(CSKillHUD.Settings.NameOverride);
		foreach(n, v in Table)
		{
			if(v == null || v == "" || v == n)
				delete CSKillHUD.Settings.NameOverride[n];
			else
				CSKillHUD.Settings.NameOverride[n] = v.tostring();
		}
		
		CSKillHUD.IconFullCheck = CSKillHUD.Settings.Icons.len() > 22;
		
		CSKillHUD.NameCheck = CSKillHUD.Settings.NameOverride.len() > 0;
		
		delete LoadSettings;
	}
	
	WeaponToIcon = 
	{
		melee = "melee"
		
		pistol = "pistol"
		pistol_magnum = "pistol"
		dual_pistols = "pistol"
		
		smg = "smg"
		smg_silenced = "smg"
		smg_mp5 = "smg"
		
		rifle = "rifle"
		rifle_ak47 = "rifle"
		rifle_sg552 = "rifle"
		rifle_desert = "rifle"
		
		pumpshotgun = "shotgun"
		shotgun_chrome = "shotgun"
		autoshotgun = "shotgun"
		shotgun_spas = "shotgun"
		
		hunting_rifle = "sniper"
		sniper_military = "sniper"
		sniper_scout = "sniper"
		sniper_awp = "sniper"
		
		pipe_bomb = "explosion"
		env_explosion = "explosion"
		
		inferno = "burn"
		entityflame = "burn"
		
		rifle_m60 = "m60"
		
		grenade_launcher_projectile = "grenade_launcher"
		
		boomer = "shove"
		player = "shove"
		
		prop_minigun_l4d1 = "minigun"
		prop_minigun = "minigun"
		
		world = "world"
		worldspawn = "world"
		trigger_hurt = "world"
		
		chainsaw = "chainsaw"
		
		unknown = "unknown"
	}
	
	SpecialWeapons = ["explosion", "burn", "shove", "unknown"]
	IgnoreWallWeapons = ["melee", "chainsaw", "grenade_launcher", "unknown"]
	
	HUDMax = 5
	HUDFlags = 832
	Names = []
	DisplayCount = 0
	Display = []
	
	IconFullCheck = false
	NameCheck = false
	
	IsEntityKilledBehindWall = function(Attacker, Victim)
	{
		local TraceTable = 
		{
			start = Attacker.EyePosition()
			end = Victim.GetCenter()
			mask = TRACE_MASK_SHOT
			filter = function(ent)
			{
				switch(ent.GetClassname())
				{
					case "infected": case "witch": case "player":
						return false;
				}
				
				return true;
			}
		}
		
		if (!TraceLineEx(TraceTable))
			return false;
		
		//if(TraceTable.hit && TraceTable.enthit == Victim)
			//return false;
		
		return TraceTable.fraction < 0.99;
	}
	
	
	DisplayKillList = function(AttackerName, KillInfo, VictimName)
	{
		if(KillInfo == "")
			return;
		
		while(this.DisplayCount >= this.HUDMax)
		{
			TimerLib.TriggerTimer(this.Display[0], false, true);
		}
		
		local HUDName = this.Names[DisplayCount];
		local HUDTable = CacheLib.GetHUDTable(HUDName);
		if(!HUDTable)
		{
			this.HUDMax = this.DisplayCount;
			while(this.DisplayCount >= this.HUDMax)
			{
				if(this.DisplayCount > 0)
					TimerLib.TriggerTimer(this.Display[0], false, true);
				else
					break;
			}
			
			HUDName = this.Names[this.DisplayCount];
			HUDTable = CacheLib.GetHUDTable(HUDName);
			if(!HUDTable)
				return;
		}
		
		HUDTable.flags <- HUDFlags;
		HUDTable.dataval <- AttackerName + "  " + KillInfo + "  " + VictimName;
		
		HUDPlace(HUDTable.slot,
		this.Settings.PositionX,
		this.Settings.PositionY + this.DisplayCount.tofloat() * 0.04,
		this.Settings.Width,
		this.Settings.Height);
		
		this.DisplayCount++;
		
		this.Display.append(TimerLib.AddTimer(this.Settings.Duration, function(scope)
		{
			local names = scope.Names;
			local count = scope.DisplayCount;
			
			local huds = [];
			
			for (local i = 0; i < count; i++)
			{
				huds.append(CacheLib.GetHUDTable(names[i]));
			}
			local hud0;
			local hud1;
			for(local i = 1; i < count; i++)
			{
				hud0 = huds[i-1];
				hud1 = huds[i];
				if(hud0 && hud1)
				{
					hud0.dataval <- hud1.dataval;
				}
			}
			
			count--;
			
			hud0 = huds[count];
			if(hud0)
			{
				hud0.flags <- HUD_FLAG_NOTVISIBLE;
			}
			
			scope.DisplayCount = count;
			scope.Display.remove(0);
			
			return false;
		}, this));
	}
}

::CSKillHUDEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		CSKillHUD.LoadSettings();
		
		CSKillHUD.HUDMax = CSKillHUD.Settings.ShowMax;
		
		local flags = 0;
		if(CSKillHUD.Settings.ShowTeam == 1)
			flags = flags | HUD_FLAG_TEAM_SURVIVORS;
		else if(CSKillHUD.Settings.ShowTeam == 2)
			flags = flags | HUD_FLAG_TEAM_INFECTED;
			
		if(CSKillHUD.Settings.Blink)
			flags = flags | HUD_FLAG_BLINK;
		
		if(!CSKillHUD.Settings.Background)
			flags = flags | HUD_FLAG_NOBG;
		
		if(CSKillHUD.Settings.Align == 1)
			flags = flags | HUD_FLAG_ALIGN_CENTER;
		else if(CSKillHUD.Settings.Align == 2)
			flags = flags | HUD_FLAG_ALIGN_LEFT;
		else
			flags = flags | HUD_FLAG_ALIGN_RIGHT;
		
		CSKillHUD.HUDFlags = flags;
		
		for(local i = 0; i < CSKillHUD.HUDMax; i++)
		{
			CSKillHUD.Names.append("CSKillHUD" + i.tostring());
		}
		
		for(local i = 0; i <= 15; i++)
		{
			CacheLib.RemoveHUDTable("CSKillHUD" + i.tostring());
		}
		
		CSKillHUDEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_death = function (params)
    {
		if(this.HUDMax <= 0)
			return;
		
		if("abort" in params && params.abort)
		{
			//A玩家的tank移交控制權給其他真人玩家會觸發"abort" (victim: A玩家)
			//使用L4D_OnReplaceTank接替AI tank時會觸發 (victim: AI Tank)
			//使用L4D_OnReplaceTank接替B真人玩家時會觸發 (victim: B玩家)
			return;
		}
		
		local Icons = this.Settings.Icons;
		
		local Victim = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		local VictimTeam = 0;
		local VictimName;
		if(Victim)
		{
			VictimTeam = NetProps.GetPropInt(Victim, "m_iTeamNum");
			
			//調整受害者人名
			VictimName = Victim.GetPlayerName();
			
			if(IsPlayerABot(Victim))
			{
				local i = VictimName.find(")");
				if(i != null)
					VictimName = VictimName.slice(i+1, VictimName.len());
			}
		}
		else
		{
			Victim = "entityid" in params ? EntIndexToHScript(params.entityid) : null;
			if(!Victim)
				return;
			if(Victim.GetClassname() != "witch")
				return;
			
			VictimName = "Witch";
		}
		
		if(this.NameCheck)
		{
			if(VictimName in this.Settings.NameOverride)
				VictimName = this.Settings.NameOverride[VictimName];
		}
		
		local type = "type" in params ? params.type : 0;
		
		local KillInfo = "";
		local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		if(!Attacker)
		{
			//某個東西殺死了玩家
			Attacker = "attackerentid" in params ? EntIndexToHScript(params.attackerentid) : null;
			if(Attacker)
			{
				switch(Attacker.GetClassname())
				{
					case "infected":
					{
						KillInfo = Icons.common;
						break;
					}
					case "witch":
					{
						KillInfo = Icons.witch;
						break;
					}
				}
			}
			
			if(KillInfo == "")
			{
				if(type & DMG_BURN)
					KillInfo = Icons.burn;
				else if(type & DMG_FALL)
					KillInfo = Icons.fall;
				else if(type & DMG_BLAST)
					KillInfo = Icons.explosion;
				else
					KillInfo = Icons.world;
			}
			
			this.DisplayKillList("", KillInfo, VictimName);
			
			return;
		}
		
		local weapon = "weapon" in params ? params.weapon : "";
		
		if(Attacker == Victim)
		{
			// 受害者玩家被系統處死判斷
			switch(VictimTeam)
			{
				case L4D_TEAM_SURVIVOR:
				{
					if(type == (DMG_PREVENT_PHYSICS_FORCE + DMG_NEVERGIB) && weapon == "world")// 傷害類型: 6144, 武器: world, 原因: ForcePlayerSuicide
						KillInfo = Icons.system;
					
					break;
				}
				case L4D_TEAM_INFECTED:
				{
					if(type & DMG_FALL)// 特感墬樓傷害自己死掉
						KillInfo = Icons.fall;
					else if(type == (DMG_PREVENT_PHYSICS_FORCE + DMG_NEVERGIB) && weapon == "world")// 傷害類型: 6144, 武器: world, 原因: ForcePlayerSuicide 或 特感自動被導演處死
						KillInfo = Icons.system;
					else if(Victim.GetZombieType() == 8)
					{
						if(type == DMG_BULLET && weapon == "tank_claw")// 傷害類型: 2, 武器: tank_claw, 原因: Tank卡住自動被處死
							KillInfo = Icons.system;
						else if(type == DMG_NEVERGIB && weapon == "world")// 傷害類型: 2048, 武器: world, 受害者與攻擊者: tank自己, 原因: 真人A玩家失去tank控制權給真人B玩家時會觸發此涵式
							break;
					}
					
					break;
				}
			}
			
			this.DisplayKillList("", KillInfo, VictimName);
			
			return;
		}
		
		local AttackerTeam = NetProps.GetPropInt(Attacker, "m_iTeamNum");
		local AttackerName = Attacker.GetPlayerName();
		if(IsPlayerABot(Attacker))
		{
			local i = AttackerName.find(")");
			if(i != null)
				AttackerName = AttackerName.slice(i+1, AttackerName.len());
		}
		
		if(this.NameCheck)
		{
			if(AttackerName in this.Settings.NameOverride)
				AttackerName = this.Settings.NameOverride[AttackerName];
		}
		
		// 特感殺死人類 或 特感殺死特感
		if(AttackerTeam == L4D_TEAM_INFECTED && (VictimTeam == L4D_TEAM_SURVIVOR || VictimTeam == L4D_TEAM_INFECTED))
		{
			KillInfo = Icons.special;
			
			this.DisplayKillList(AttackerName, KillInfo, VictimName);
			
			return;
		}
		
		// "world", "worldspawn" (倒地流血死亡或其他自然死亡)
		// "trigger_hurt", "trigger_hurt_ghost" (地圖上的即死傷害)
		if(weapon.find("world") != null || weapon.find("trigger_hurt") != null)
		{
			KillInfo = Icons.world;
			
			this.DisplayKillList("", KillInfo, VictimName);
			
			return;
		}
		
		// 取得武器圖案
		local weapon_icon = weapon in this.WeaponToIcon ? this.WeaponToIcon[weapon] : "unknown";
		if(this.IconFullCheck)
		{
			if(weapon == "melee")
			{
				local MeleeWeapon = Attacker.GetActiveWeapon();
				if(MeleeWeapon && MeleeWeapon.GetClassname() == "weapon_melee")
				{
					local meleename = GetMeleeName(MeleeWeapon);
					
					if(meleename in Icons)
						KillInfo = Icons[meleename];
					else if("melee" in Icons)
						KillInfo = Icons.melee;
					else if("unknown" in Icons)
						KillInfo = Icons.unknown;
					else
						return;
				}
				else
				{
					if(weapon_icon in Icons)
						KillInfo = Icons[weapon_icon];
					else if("unknown" in Icons)
						KillInfo = Icons.unknown;
					else
						return;
				}
			}
			else
			{
				if(weapon in Icons)
				{
					KillInfo = Icons[weapon];
				}
				else
				{
					if(weapon_icon in Icons)
						KillInfo = Icons[weapon_icon];
					else if("unknown" in Icons)
						KillInfo = Icons.unknown;
					else
						return;
				}
			}
		}
		else
		{
			if(weapon_icon in Icons)
				KillInfo = Icons[weapon_icon];
			else if("unknown" in Icons)
				KillInfo = Icons.unknown;
			else
				return;
		}
		
		if(this.SpecialWeapons.find(weapon_icon) == null)// 非特殊武器(爆炸/火/推/未知) -> 需要穿牆跟爆頭提示
		{
			// 近戰/電鋸/未知武器 -> 不檢查穿牆
			if(Icons.wall != "" && this.IgnoreWallWeapons.find(weapon_icon) == null && this.IsEntityKilledBehindWall(Attacker, Victim))
				KillInfo += " " + Icons.wall;
			if(Icons.headshot != "" && params.headshot)
				KillInfo += " " + Icons.headshot;
		}
		
		this.DisplayKillList(AttackerName, KillInfo, VictimName);
		
    }.bindenv(::CSKillHUD)
}

__CollectEventCallbacks(::CSKillHUDEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);