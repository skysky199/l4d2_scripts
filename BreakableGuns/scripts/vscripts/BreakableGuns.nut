/*
	Breakable Guns by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnChatTriggers");

::BreakableGuns <- 
{
	Phrases =
	{
		Durability_Level0 = 
		{
			english 	= "You feel your gun starting to fail...."
			tchinese 	= "你覺得你的槍開始出問題了..."
			schinese 	= "你觉得你的枪开始出问题了..."
		}
		Durability_Level1 = 
		{
			english 	= "You feel your gun is about to break..."
			tchinese 	= "你覺得你的槍快壞了..."
			schinese 	= "你觉得你的枪快坏了..."
		}
		Durability = 
		{
			english 	= "Your gun durability remaining: {1}/{2}"
			tchinese 	= "你的槍耐久度剩餘: {1}/{2}"
			schinese 	= "你的枪耐久度剩余: {1}/{2}"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/BreakableGuns");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/BreakableGuns", Phrases);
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
	
	Settings = 
	{
		Durabilities =
		{
			weapon_smg				= 1950
			weapon_smg_silenced		= 1950
			weapon_smg_mp5			= 1950
			weapon_shotgun_chrome	= 216
			weapon_pumpshotgun		= 216
			weapon_shotgun_spas		= 270
			weapon_autoshotgun		= 270
			weapon_rifle			= 1080
			weapon_rifle_ak47		= 1080
			weapon_rifle_desert		= 1080
			weapon_rifle_sg552		= 1080
			weapon_hunting_rifle	= 450
			weapon_sniper_military	= 540
			weapon_sniper_scout		= 540
			weapon_sniper_awp		= 540
			weapon_rifle_m60		= 450
			weapon_grenade_launcher	= 90
			weapon_pistol			= 150
			weapon_pistol_magnum	= 80
		}
		GiveWeaponOnBreak = 
		{
			weapon_smg				= ""
			weapon_smg_silenced		= ""
			weapon_smg_mp5			= ""
			weapon_shotgun_chrome	= ""
			weapon_pumpshotgun		= ""
			weapon_shotgun_spas		= ""
			weapon_autoshotgun		= ""
			weapon_rifle			= ""
			weapon_rifle_ak47		= ""
			weapon_rifle_desert		= ""
			weapon_rifle_sg552		= ""
			weapon_hunting_rifle	= ""
			weapon_sniper_military	= ""
			weapon_sniper_scout		= ""
			weapon_sniper_awp		= ""
			weapon_rifle_m60		= ""
			weapon_grenade_launcher	= ""
			weapon_pistol			= "melee"
			weapon_pistol_magnum	= "melee"
		}
		StaggerOnBreak = 1
		VocalizeOnBreak = 1
		HintSound = 1
		HintText = 1
		DisplayCmd = "bg"
		DisplayButton = 0
		DisplayPosition = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("BreakableGuns/Settings", BreakableGuns.Settings.len());
		
		if (Table == null)
		{
			local Array =
			[
				"Durabilities ="
				"{"
				"	weapon_smg				= 1950"
				"	weapon_smg_silenced		= 1950"
				"	weapon_smg_mp5			= 1950"
				"	weapon_shotgun_chrome	= 216"
				"	weapon_pumpshotgun		= 216"
				"	weapon_shotgun_spas		= 270"
				"	weapon_autoshotgun		= 270"
				"	weapon_rifle			= 1080"
				"	weapon_rifle_ak47		= 1080"
				"	weapon_rifle_desert		= 1080"
				"	weapon_rifle_sg552		= 1080"
				"	weapon_hunting_rifle	= 450"
				"	weapon_sniper_military	= 540"
				"	weapon_sniper_scout		= 540"
				"	weapon_sniper_awp		= 540"
				"	weapon_rifle_m60		= 450"
				"	weapon_grenade_launcher	= 90"
				"	weapon_pistol			= 150"
				"	weapon_pistol_magnum	= 80"
				"}"
				"GiveWeaponOnBreak ="
				"{"
				"	weapon_smg				= \"\""
				"	weapon_smg_silenced		= \"\""
				"	weapon_smg_mp5			= \"\""
				"	weapon_shotgun_chrome	= \"\""
				"	weapon_pumpshotgun		= \"\""
				"	weapon_shotgun_spas		= \"\""
				"	weapon_autoshotgun		= \"\""
				"	weapon_rifle			= \"\""
				"	weapon_rifle_ak47		= \"\""
				"	weapon_rifle_desert		= \"\""
				"	weapon_rifle_sg552		= \"\""
				"	weapon_hunting_rifle	= \"\""
				"	weapon_sniper_military	= \"\""
				"	weapon_sniper_scout		= \"\""
				"	weapon_sniper_awp		= \"\""
				"	weapon_rifle_m60		= \"\""
				"	weapon_grenade_launcher	= \"\""
				"	weapon_pistol			= \"melee\""
				"	weapon_pistol_magnum	= \"melee\""
				"}"
				"StaggerOnBreak = 1"
				"VocalizeOnBreak = 1"
				"HintSound = 1"
				"HintText = 1"
				"DisplayCmd = \"bg\""
				"DisplayButton = 0"
				"DisplayPosition = 0"
			]
			
			HelperLib.SaveTable("BreakableGuns/Settings", BreakableGuns.Settings, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in BreakableGuns.Settings)
				{
					BreakableGuns.Settings[setting] = val;
				}
			}
		}
		
		foreach(n, v in BreakableGuns.Settings.Durabilities)
		{
			BreakableGuns.Settings.Durabilities[n] = v.tointeger();
		}
		
		foreach(n, v in BreakableGuns.Settings.GiveWeaponOnBreak)
		{
			BreakableGuns.Settings.GiveWeaponOnBreak[n] = v.tostring();
		}
		
		local WeaponNameFromID =
		[
			"",								// 0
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
			"",			// 12
			"",				// 13
			"",				// 14
			"",			// 15
			"",				// 16
			"",			// 17
			"",			// 18
			"",					// 19
			"",				// 20
			"weapon_grenade_launcher",		// 21
			"",				// 22
			"",			// 23
			"",			// 24
			"",				// 25
			"weapon_rifle_ak47",			// 26
			"",					// 27
			"",			// 28
			"",			// 29
			"",	// 30
			"",	// 31
			"weapon_pistol_magnum",			// 32
			"weapon_smg_mp5",				// 33
			"weapon_rifle_sg552",			// 34
			"weapon_sniper_awp",			// 35
			"weapon_sniper_scout",			// 36
			"weapon_rifle_m60",				// 37
		]
		
		foreach(id, name in WeaponNameFromID)
		{
			if(name in BreakableGuns.Settings.Durabilities)
				BreakableGuns.DurabilitiesFromID.append(BreakableGuns.Settings.Durabilities[name]);
			else
				BreakableGuns.DurabilitiesFromID.append(0);
		}
		
		if(BreakableGuns.Settings.DisplayCmd != null)
			BreakableGuns.Settings.DisplayCmd = BreakableGuns.Settings.DisplayCmd.tostring().tolower();
		
		if(!BreakableGuns.Settings.DisplayCmd || BreakableGuns.Settings.DisplayCmd == "")
			delete EventLib.OnChatTriggers.Player.BreakableGuns;
		
		BreakableGuns.Settings.HintText = BreakableGuns.Settings.HintText.tointeger();
		
		BreakableGuns.Settings.DisplayButton = BreakableGuns.Settings.DisplayButton.tointeger();
		
		BreakableGuns.Settings.DisplayPosition = BreakableGuns.Settings.DisplayPosition.tointeger();
		
		delete LoadSettings;
	}
	
	DurabilitiesFromID = []
	
	Sounds = 
	{
		Break = 
		[
			"physics/metal/sawblade_stick1.wav"
		]
		Hurt = 
		[
			"physics/metal/weapon_impact_hard1.wav"
		]
	}
	
	PrecacheSnd = function(player = null)
	{
		if(player)
		{
			foreach(cate, tbl in BreakableGuns.Sounds)
			{
				foreach(n, arr in tbl)
				{
					if(typeof(arr) == "array")
					{
						foreach(idx, path in arr)
						{
							player.PrecacheScriptSound(path);
						}
					}
					else
					{
						player.PrecacheScriptSound(arr);
					}
				}
			}
		}
		else
		{
			local players = HelperLib.GetHumans();
			
			foreach(cate, tbl in BreakableGuns.Sounds)
			{
				foreach(n, arr in tbl)
				{
					if(typeof(arr) == "array")
					{
						foreach(idx, path in arr)
						{
							if(!IsSoundPrecached(path))
								PrecacheSound(path);
							
							foreach(i, p in players)
							{
								p.PrecacheScriptSound(path);
							}
						}
					}
					else
					{
						if(!IsSoundPrecached(arr))
							PrecacheSound(arr);
						
						foreach(i, p in players)
						{
							p.PrecacheScriptSound(arr);
						}
					}
				}
			}
		}
	}
	
	UpdateDurability = function()
	{
		foreach(Weapon in HelperLib.GetEntities("weapon_*"))
		{
			local WeaponName = Weapon.GetClassname();
			if(WeaponName in BreakableGuns.Settings.Durabilities)
			{
				if(!Weapon.ValidateScriptScope())
					continue;
				
				local Scope = Weapon.GetScriptScope();
				if("BG_MaxDurability" in Scope)
					continue;
				
				local Durability = Weapon.Clip1();
				if(Durability <= (Weapon.GetMaxClip1() << 2))
					continue;
					
				local Dura = BreakableGuns.Settings.Durabilities[WeaponName];
				
				Scope.BG_MaxDurability <- Dura;
				Scope.BG_Durability <- (Durability >> 18);
				Scope.BG_Level <- Durability & 15;
				Weapon.SetClip1((Durability >> 4) & 16383);
			}
		}
	}
	
	CheckGunBreak = function(Player, Weapon, WeaponName, Scope)
	{
		local MaxDurability = Scope.BG_MaxDurability;
		local Durability = Scope.BG_Durability;
		local Level = Scope.BG_Level;
		
		if (Durability <= 0)
		{
			NetProps.SetPropFloat(Weapon, "m_flNextPrimaryAttack", Time() + 1.0);
			
			local delay = function()
			{
				if(Player.IsValid() && Weapon.IsValid())
				{
					NetProps.SetPropInt(Weapon, "m_isDualWielding", 0);
					HelperLib.DropItemNoFireEvents(Player, WeaponName);
					Weapon.Kill();
					if(WeaponName in BreakableGuns.Settings.GiveWeaponOnBreak)
					{
						local wepname = BreakableGuns.Settings.GiveWeaponOnBreak[WeaponName];
						if(wepname == "melee")
						{
							local ent = SpawnEntityFromTable("weapon_melee_spawn", {melee_weapon = "any"})
							if(ent)
							{
								DoEntFire("!self", "Use", "", 0.0, Player, ent);
								DoEntFire("!self", "Kill", "", 0.1, null, ent);
							}
						}
						else if(wepname != "")
							Player.GiveItemWithSkin(wepname, 0);
					}
					
					if(BreakableGuns.Settings.HintSound)
					{
						local BreakSound = BreakableGuns.Sounds.Break[RandomInt(0, BreakableGuns.Sounds.Break.len()-1)];
						
						DoEntFire("!self", "RunScriptCode", format("EmitAmbientSoundOn(\"%s\", 1.0, 120, RandomInt(80,120), self);", BreakSound), 0.1, null, Player);
					}
					if(BreakableGuns.Settings.VocalizeOnBreak)
						DoEntFire("!self", "SpeakResponseConcept", "GunBreak", RandomFloat(0.3, 0.6), null, Player);
					
					if(BreakableGuns.Settings.StaggerOnBreak)
						Player.Stagger(Player.GetForwardVector());
				}
			}
			HelperLib.RequestFrame(delay);
		}
		else if(Level == 0 && Durability <= (MaxDurability >> 1))
        {
			Scope.BG_Level = 1;
            if(BreakableGuns.Settings.HintText & 1)
            {
				PrintLib.TPrintToChat(Player, BreakableGuns.Phrases.Durability_Level0);
            }
			if(BreakableGuns.Settings.HintSound)
			{
				local HurtSound = BreakableGuns.Sounds.Hurt[RandomInt(0, BreakableGuns.Sounds.Hurt.len()-1)];
				
				DoEntFire("!self", "RunScriptCode", format("EmitAmbientSoundOn(\"%s\", 1.0, 120, RandomInt(80,120), self);", HurtSound), 0.1, null, Player);
			}
        }
        else if(Level == 1 && Durability <= (MaxDurability >> 3))
        {
			Scope.BG_Level = 2;
			if(BreakableGuns.Settings.HintText & 1)
            {
               PrintLib.TPrintToChat(Player, BreakableGuns.Phrases.Durability_Level1);
            }
			
            if(BreakableGuns.Settings.HintSound)
			{
				local HurtSound = BreakableGuns.Sounds.Hurt[RandomInt(0, BreakableGuns.Sounds.Hurt.len()-1)];
				
				DoEntFire("!self", "RunScriptCode", format("EmitAmbientSoundOn(\"%s\", 1.0, 120, RandomInt(80,120), self);", HurtSound), 0.1, null, Player);
			}
        }
	}
	
	BlockPrint = {}
}
::BreakableGunsEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		BreakableGuns.LoadPhrases();
		BreakableGuns.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "DirectorScript.BreakableGuns.PrecacheSnd()", 1.0, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "DirectorScript.BreakableGuns.UpdateDurability()", 1.0, null, Entities.First());
		
		if(BreakableGuns.Settings.DisplayButton)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			EventLib.OnPlayerRunCmd.Scanner.BreakableGuns <- function(Player, PlayerID, Button)
			{
				if(Button & BreakableGuns.Settings.DisplayButton)
				{
					local Weapon = Player.GetActiveWeapon();
					if(!Weapon)
						return;
					
					local WeaponName = Weapon.GetClassname();
					if(WeaponName in BreakableGuns.Settings.Durabilities)
					{
						if(!Weapon.ValidateScriptScope())
							return;
						
						local Scope = Weapon.GetScriptScope();
						if(!("BG_MaxDurability" in Scope))
						{
							local Dura = BreakableGuns.Settings.Durabilities[WeaponName];
							if(Dura <= 0)
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
								local text = PrintLib.FormatPhraseEx(UserLan, BreakableGuns.Phrases.Durability, "∞", "∞");
								if(text != "")
								{
									if(BreakableGuns.Settings.DisplayPosition == 1)
										ClientPrint(Player, HUD_PRINTCENTER, text);
									else
										ClientPrint(Player, HUD_PRINTTALK, text);
								}
								return;
							}
							
							Scope.BG_MaxDurability <- Dura;
							Scope.BG_Durability <- Dura;
							Scope.BG_Level <- 0;
						}
						
						local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
						local text = PrintLib.FormatPhraseEx(UserLan, BreakableGuns.Phrases.Durability, Scope.BG_Durability, Scope.BG_MaxDurability);
						if(text != "")
						{
							if(BreakableGuns.Settings.DisplayPosition == 1)
								ClientPrint(Player, HUD_PRINTCENTER, text);
							else
								ClientPrint(Player, HUD_PRINTTALK, text);
						}
					}
				}
			}
		}
		else
		{
			try
			{
				delete EventLib.OnPlayerRunCmd.Scanner.BreakableGuns;
			}
			catch(a)
			{
			}
		}
		
		BreakableGunsEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.disconnect || params.isbot)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		DoEntFire("!self", "RunScriptCode", "DirectorScript.BreakableGuns.PrecacheSnd(self)", 1.0, null, Player);
	}
	OnGameEvent_player_transitioned = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		
		DoEntFire("!self", "RunScriptCode", "DirectorScript.BreakableGuns.PrecacheSnd(self)", 1.0, null, Player);
		DoEntFire("!self", "RunScriptCode", "DirectorScript.BreakableGuns.UpdateDurability()", 1.0, null, Player);
	}
	
	OnGameEvent_map_transition = function (params)
	{
		foreach(Weapon in HelperLib.GetEntities("weapon_*"))
		{
			if(!Weapon.ValidateScriptScope())
				continue;
			
			local Scope = Weapon.GetScriptScope();
			
			if(!("BG_MaxDurability" in Scope))
				continue;
			
			local Durability = (Scope.BG_Durability << 18) | (Weapon.Clip1() << 4) | Scope.BG_Level;
			Weapon.SetClip1(Durability);
		}
	}
	
	OnGameEvent_weapon_fire = function (params)
	{
		if(params.weaponid in BreakableGuns.DurabilitiesFromID)
		{
			local Dura = BreakableGuns.DurabilitiesFromID[params.weaponid];
			if(Dura <= 0)
				return;
			
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local Weapon = Player.GetActiveWeapon();
			if(!Weapon)
				return;
			if(!Weapon.ValidateScriptScope())
				return;
			
			local Scope = Weapon.GetScriptScope();
			if(!("BG_MaxDurability" in Scope))
			{
				Scope.BG_MaxDurability <- Dura;
				Scope.BG_Durability <- Dura;
				Scope.BG_Level <- 0;
			}
			
			if(NetProps.GetPropInt(Weapon, "m_isDualWielding") > 0)
				Scope.BG_Durability -= RandomInt(0, 1);
			else
				Scope.BG_Durability--;
			
			BreakableGuns.CheckGunBreak(Player, Weapon, Weapon.GetClassname(), Scope);
		}
	}
	
	OnGameEvent_item_pickup = function (params)
	{
		if(BreakableGuns.Settings.HintText & 2)
		{
			if(params.userid in BreakableGuns.BlockPrint)
				return;
			
			local WeaponName = "weapon_" + params.item;
			local Dura = WeaponName in BreakableGuns.Settings.Durabilities ? BreakableGuns.Settings.Durabilities[WeaponName] : 0;
			if(Dura <= 0)
				return;
			
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			
			local Inv = {}
			GetInvTable(Player, Inv);
			
			local Weapon = null;
			local Inv = {}
			GetInvTable(Player, Inv);
			
			foreach(slot, weapon in Inv)
			{
				if(weapon.GetClassname() == WeaponName)
				{
					Weapon = weapon;
					break;
				}
			}
			
			if(!Weapon)
				return;
			if(!Weapon.ValidateScriptScope())
				return;
			local Scope = Weapon.GetScriptScope();
			if(!("BG_MaxDurability" in Scope))
			{
				Scope.BG_MaxDurability <- Dura;
				Scope.BG_Durability <- Dura;
				Scope.BG_Level <- 0;
			}
			
			local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
			local text = PrintLib.FormatPhraseEx(UserLan, BreakableGuns.Phrases.Durability, Scope.BG_Durability, Scope.BG_MaxDurability);
			if(text != "")
			{
				if(BreakableGuns.Settings.DisplayPosition == 1)
					ClientPrint(Player, HUD_PRINTCENTER, text);
				else
					ClientPrint(Player, HUD_PRINTTALK, text);
			}
				
			BreakableGuns.BlockPrint[params.userid] <- true;
			DoEntFire("!self", "RunScriptCode", format("DirectorScript.BreakableGuns.BlockPrint[%d] <- 0; delete DirectorScript.BreakableGuns.BlockPrint[%d]", params.userid, params.userid), 0.1, null, Entities.First());
		}
	}
	OnGameEvent_player_use = function (params)
	{
		if(BreakableGuns.Settings.HintText & 2)
		{
			if(params.userid in BreakableGuns.BlockPrint)
				return;
			
			local Weapon = EntIndexToHScript(params.targetid);
			if(!Weapon)
				return;
			if(!Weapon.ValidateScriptScope())
				return;
			local Scope = Weapon.GetScriptScope();
			if("BG_MaxDurability" in Scope)
			{
				if(Scope.BG_MaxDurability > 0)
				{
					local Player = GetPlayerFromUserID(params.userid);
					if(!Player)
						return;
					
					local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
					local text = PrintLib.FormatPhraseEx(UserLan, BreakableGuns.Phrases.Durability, Scope.BG_Durability, Scope.BG_MaxDurability);
					if(text != "")
					{
						if(BreakableGuns.Settings.DisplayPosition == 1)
							ClientPrint(Player, HUD_PRINTCENTER, text);
						else
							ClientPrint(Player, HUD_PRINTTALK, text);
					}
					
					BreakableGuns.BlockPrint[params.userid] <- true;
					DoEntFire("!self", "RunScriptCode", format("DirectorScript.BreakableGuns.BlockPrint[%d] <- 0; delete DirectorScript.BreakableGuns.BlockPrint[%d]", params.userid, params.userid), 0.1, null, Entities.First());
				}
			}
		}
	}
}

__CollectEventCallbacks(::BreakableGunsEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnChatTriggers::Player::BreakableGuns (Player, PlayerID, args, length, text)
{
	local trigger = args[0].tolower();
	
	if (trigger == BreakableGuns.Settings.DisplayCmd)
	{
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		
		local WeaponName = Weapon.GetClassname();
		if(WeaponName in BreakableGuns.Settings.Durabilities)
		{
			if(!Weapon.ValidateScriptScope())
				return;
			
			local Scope = Weapon.GetScriptScope();
			if(!("BG_MaxDurability" in Scope))
			{
				local Dura = BreakableGuns.Settings.Durabilities[WeaponName];
				if(Dura <= 0)
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
					local text = PrintLib.FormatPhraseEx(UserLan, BreakableGuns.Phrases.Durability, "∞", "∞");
					if(text != "")
					{
						if(BreakableGuns.Settings.DisplayPosition == 1)
							ClientPrint(Player, HUD_PRINTCENTER, text);
						else
							ClientPrint(Player, HUD_PRINTTALK, text);
					}
					return;
				}
				
				Scope.BG_MaxDurability <- Dura;
				Scope.BG_Durability <- Dura;
				Scope.BG_Level <- 0;
			}
			
			local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
			local text = PrintLib.FormatPhraseEx(UserLan, BreakableGuns.Phrases.Durability, Scope.BG_Durability, Scope.BG_MaxDurability);
			if(text != "")
			{
				if(BreakableGuns.Settings.DisplayPosition == 1)
					ClientPrint(Player, HUD_PRINTCENTER, text);
				else
					ClientPrint(Player, HUD_PRINTTALK, text);
			}
		}
	}
}
