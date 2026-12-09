/*
	Breakable Melees by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("EventLib/OnChatTriggers");

::BreakableMelees <- 
{
	Phrases =
	{
		Durability_Level0 = 
		{
			english 	= "You feel your melee is getting flimsy...."
			tchinese 	= "你覺得你的近戰變脆弱了..."
			schinese 	= "你觉得你的近战变脆弱了..."
		}
		Durability_Level1 = 
		{
			english 	= "You feel your melee is about to break..."
			tchinese 	= "你覺得你的近戰快壞了..."
			schinese 	= "你觉得你的近战快坏了..."
		}
		Durability = 
		{
			english 	= "Your melee durability remaining: {1}/{2}"
			tchinese 	= "你的近戰耐久度剩餘: {1}/{2}"
			schinese 	= "你的近战耐久度剩余: {1}/{2}"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/BreakableMelees");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/BreakableMelees", Phrases);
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
			others = 50
			baseballbat = 35
			cricketbat = 35
			crowbar = 80
			electric_guitar = 30
			fireaxe = 60
			frying_pan = 45
			golfclub = 40
			katana = 45
			knife = 45
			machete = 50
			pitchfork = 32
			shovel = 40
			tonfa = 30
			weapon_morgenstern = 50
			weapon_shadowhand = 50
			weapon_sof = 50
			weapon_chalice = 50
		}
		GiveWeaponOnBreak = 
		[
			"weapon_pistol"
		]
		StaggerOnBreak = 1
		VocalizeOnBreak = 1
		HintSound = 1
		HintText = 1
		DisplayCmd = "bm"
		DisplayButton = 0
		DisplayPosition = 0
		
		ChangeBodygroup = 0
		DropBreakProp = 0
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("BreakableMelees/Settings", BreakableMelees.Settings.len());
		
		if (Table == null)
		{
			local Array =
			[
				"Durabilities ="
				"{"
				"	others = 50"
				"	baseballbat = 35"
				"	cricketbat = 35"
				"	crowbar = 80"
				"	electric_guitar = 30"
				"	fireaxe = 60"
				"	frying_pan = 45"
				"	golfclub = 40"
				"	katana = 45"
				"	knife = 45"
				"	machete = 50"
				"	pitchfork = 32"
				"	shovel = 40"
				"	tonfa = 30"
				"	weapon_morgenstern = 50"
				"	weapon_shadowhand = 50"
				"	weapon_sof = 50"
				"	weapon_chalice = 50"
				"}"
				"GiveWeaponOnBreak ="
				"["
				"	\"weapon_pistol\""
				"]"
				"StaggerOnBreak = 1"
				"VocalizeOnBreak = 1"
				"HintSound = 1"
				"HintText = 1"
				"DisplayCmd = \"bm\""
				"DisplayButton = 0"
				"DisplayPosition = 0"
				""
				"//Require: https://steamcommunity.com/workshop/filedetails/?id=3733423558"
				"ChangeBodygroup = 0"
				"DropBreakProp = 0"
			]
			
			HelperLib.SaveTable("BreakableMelees/Settings", BreakableMelees.Settings, Array);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in BreakableMelees.Settings)
				{
					BreakableMelees.Settings[setting] = val;
				}
			}
		}
		
		foreach(n, v in BreakableMelees.Settings.Durabilities)
		{
			if(typeof(v) == "array")
			{
				if(v.len() >= 2)
				{
					foreach(a, b in v)
					{
						b = b.tointeger();
						if(b <= 0)
							b = 1;
						BreakableMelees.Settings.Durabilities[n][a] = b;
					}
					
					if(BreakableMelees.Settings.Durabilities[n][0] > BreakableMelees.Settings.Durabilities[n][1])
					{
						local temp = BreakableMelees.Settings.Durabilities[n][0];
						BreakableMelees.Settings.Durabilities[n][0] = BreakableMelees.Settings.Durabilities[n][1];
						BreakableMelees.Settings.Durabilities[n][1] = temp;
					}
				}
				else
				{
					BreakableMelees.Settings.Durabilities[n] = BreakableMelees.Settings.Durabilities[n][0].tointeger();
				}
			}
			else
			{
				BreakableMelees.Settings.Durabilities[n] = v.tointeger();
			}
		}
		
		if(BreakableMelees.Settings.DisplayCmd != null)
			BreakableMelees.Settings.DisplayCmd = BreakableMelees.Settings.DisplayCmd.tostring().tolower();
		
		if(!BreakableMelees.Settings.DisplayCmd || BreakableMelees.Settings.DisplayCmd == "")
			delete EventLib.OnChatTriggers.Player.BreakableMelees;
		
		BreakableMelees.Settings.HintText = BreakableMelees.Settings.HintText.tointeger();
		
		BreakableMelees.Settings.DisplayButton = BreakableMelees.Settings.DisplayButton.tointeger();
		
		BreakableMelees.Settings.DisplayPosition = BreakableMelees.Settings.DisplayPosition.tointeger();
		
		BreakableMelees.Settings.ChangeBodygroup = !!BreakableMelees.Settings.ChangeBodygroup;
		BreakableMelees.Settings.DropBreakProp = !!BreakableMelees.Settings.DropBreakProp;
		
		delete LoadSettings;
	}
	
	Sounds = 
	{
		Break = 
		{
			others = 
			[
				"weapons/axe/axe_break.wav"
				"weapons/pan/pan_break.wav"
			]
			baseballbat        = "weapons/axe/axe_break.wav"
			cricketbat         = "weapons/axe/axe_break.wav"
			crowbar            = "weapons/pan/pan_break.wav"
			electric_guitar    = "weapons/pan/pan_break.wav"
			fireaxe            = "weapons/axe/axe_break.wav"
			frying_pan         = "weapons/pan/pan_break.wav"
			golfclub           = "weapons/pan/pan_break.wav"
			katana             = "weapons/pan/pan_break.wav"
			knife              = "weapons/axe/axe_break.wav"
			machete            = "weapons/axe/axe_break.wav"
			pitchfork          = "weapons/axe/axe_break.wav"
			shovel             = "weapons/pan/pan_break.wav"
			tonfa              = "weapons/axe/axe_break.wav"
		}
		Hurt = 
		{
			others =
			[
				"physics/metal/blade_impact_hard1.wav"
				"physics/metal/blade_impact_hard2.wav"
				"physics/metal/fireaxe_impact1.wav"
				"physics/metal/fireaxe_impact2.wav"
			]
			baseballbat =
			[
				"physics/metal/fireaxe_impact1.wav"
				"physics/metal/fireaxe_impact2.wav"
				"physics/metal/fireaxe_impact3.wav"
				"physics/metal/fireaxe_impact4.wav"
			]
			cricketbat =
			[
				"physics/metal/fireaxe_impact1.wav"
				"physics/metal/fireaxe_impact2.wav"
				"physics/metal/fireaxe_impact3.wav"
				"physics/metal/fireaxe_impact4.wav"
			]
			crowbar =
			[
				"physics/metal/golfclub_impact1.wav"
				"physics/metal/golfclub_impact2.wav"
				"physics/metal/golfclub_impact3.wav"
				"physics/metal/golfclub_impact4.wav"
			]
			electric_guitar =
			[
				"physics/metal/fireaxe_impact1.wav"
				"physics/metal/fireaxe_impact2.wav"
				"physics/metal/fireaxe_impact3.wav"
				"physics/metal/fireaxe_impact4.wav"
			]
			fireaxe =
			[
				"physics/metal/fireaxe_impact1.wav"
				"physics/metal/fireaxe_impact2.wav"
				"physics/metal/fireaxe_impact3.wav"
				"physics/metal/fireaxe_impact4.wav"
			]
			frying_pan =
			[
				"physics/metal/golfclub_impact1.wav"
				"physics/metal/golfclub_impact2.wav"
				"physics/metal/golfclub_impact3.wav"
				"physics/metal/golfclub_impact4.wav"
			]
			golfclub =
			[
				"physics/metal/golfclub_impact1.wav"
				"physics/metal/golfclub_impact2.wav"
				"physics/metal/golfclub_impact3.wav"
				"physics/metal/golfclub_impact4.wav"
			]
			katana =
			[
				"physics/metal/blade_impact_hard1.wav"
				"physics/metal/blade_impact_hard2.wav"
				"physics/metal/blade_impact_hard3.wav"
				"physics/metal/blade_impact_hard4.wav"
			]
			knife =
			[
				"physics/metal/blade_impact_hard1.wav"
				"physics/metal/blade_impact_hard2.wav"
				"physics/metal/blade_impact_hard3.wav"
				"physics/metal/blade_impact_hard4.wav"
			]
			machete =
			[
				"physics/metal/blade_impact_hard1.wav"
				"physics/metal/blade_impact_hard2.wav"
				"physics/metal/blade_impact_hard3.wav"
				"physics/metal/blade_impact_hard4.wav"
			]
			pitchfork =
			[
				"physics/metal/golfclub_impact1.wav"
				"physics/metal/golfclub_impact2.wav"
				"physics/metal/golfclub_impact3.wav"
				"physics/metal/golfclub_impact4.wav"
			]
			shovel =
			[
				"physics/metal/golfclub_impact1.wav"
				"physics/metal/golfclub_impact2.wav"
				"physics/metal/golfclub_impact3.wav"
				"physics/metal/golfclub_impact4.wav"
			]
			tonfa =
			[
				"physics/metal/fireaxe_impact1.wav"
				"physics/metal/fireaxe_impact2.wav"
				"physics/metal/fireaxe_impact3.wav"
				"physics/metal/fireaxe_impact4.wav"
			]
		}
	}
	
	PrecacheSnd = function(player = null)
	{
		if(player)
		{
			foreach(cate, tbl in BreakableMelees.Sounds)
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
			
			foreach(cate, tbl in BreakableMelees.Sounds)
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
		foreach(Weapon in HelperLib.GetEntities("weapon_melee"))
		{
			local Durability = Weapon.Clip1();
			if(Durability & 262143 && Durability != -1)
			{
				local Scope = Weapon.ValidateScriptScope() ? Weapon.GetScriptScope() : null;
				if(!Scope)
					continue;
				if(!("BM_MaxDurability" in Scope))
				{
					local WeaponName = WeaponLib.GetMeleeName(Weapon);
					if(!WeaponName)
						WeaponName = "（⊙ｏ⊙）";
					
					local Dura = WeaponName in BreakableMelees.Settings.Durabilities ? BreakableMelees.Settings.Durabilities[WeaponName] : BreakableMelees.Settings.Durabilities.others;
					if(typeof(Dura) == "array")
						Scope.BM_MaxDurability <- Dura[1];
					else
						Scope.BM_MaxDurability <- Dura;
					Scope.BM_Durability <- (Durability >> 4) & 16383;
					Scope.BM_Level <- Durability & 15;
					Weapon.SetClip1(Durability & (~262143));
					
					if(this.Settings.ChangeBodygroup)
					{
						this.SetMeleeSetBodygroup(Weapon.GetOwnerEntity(), Weapon, Scope.BM_Level);
					}
				}
			}
		}
	}
	
	CheckMeleeBreak = function(Player, Weapon, WeaponName, Scope)
	{
		local MaxDurability = Scope.BM_MaxDurability;
		local Durability = Scope.BM_Durability;
		local Level = Scope.BM_Level;
		
		if (Durability <= 0)
		{
			HelperLib.DropItemNoFireEvents(Player, Weapon.GetClassname());
			Weapon.Kill();
			foreach(idx, wep in this.Settings.GiveWeaponOnBreak)
				Player.GiveItem(wep);
			
			if(this.Settings.HintSound)
			{
				local BreakSound = WeaponName in this.Sounds.Break ? 
				this.Sounds.Break[WeaponName] : 
				this.Sounds.Break.others[RandomInt(0, this.Sounds.Break.others.len()-1)];
				
				EmitAmbientSoundOn(BreakSound, 1.0, 65, 100, Player);
			}
			if(this.Settings.VocalizeOnBreak)
				DoEntFire("!self", "SpeakResponseConcept", "MeleeBreak", RandomFloat(0.3, 0.6), null, Player);
			
			if(this.Settings.StaggerOnBreak)
				Player.Stagger(Player.GetForwardVector())
			
			if(this.Settings.ChangeBodygroup)
			{
				this.SetMeleeSetBodygroup(Player, Weapon, 0);
			}
			
			if(this.Settings.DropBreakProp)
			{
				switch(WeaponName)
				{
					case "baseballbat": case "cricketbat": case "crowbar": case "electric_guitar": case "fireaxe":
					case "frying_pan": case "golfclub": case "katana": case "knife": case "machete": case "pitchfork":
					case "shovel": case "tonfa":
					{
						local fakemodel = SpawnEntityFromTable("prop_physics_override",
						{
							origin = Player.EyePosition()
							angles = Vector(RandomInt(0, 360), RandomInt(0, 360), RandomInt(0, 360))
							model = Weapon.GetModelName()
							fademindist = 600
							fademaxdist = 900
							solid = 0
							spawnflags = 8196
						});
						
						if(fakemodel)
						{
							fakemodel.SetBodygroup(3, 3);
							fakemodel.ApplyAbsVelocityImpulse(Player.EyeAngles().Forward().Scale(300));
						}
						
						break;
					}
				}
			}
		}
		else if(Level == 0 && Durability <= (MaxDurability >> 1))
        {
			Scope.BM_Level = 1;
            if(this.Settings.HintText & 1)
            {
				PrintLib.TPrintToChat(Player, this.Phrases.Durability_Level0);
            }
			if(this.Settings.HintSound)
			{
				local HurtSound = WeaponName in this.Sounds.Hurt ? 
				this.Sounds.Hurt[WeaponName][RandomInt(0, this.Sounds.Hurt[WeaponName].len()-1)] : 
				this.Sounds.Hurt.others[RandomInt(0, this.Sounds.Hurt.others.len()-1)];
				
				EmitAmbientSoundOn(HurtSound, 1.0, 120, RandomInt(80,120), Player);
			}
			
			if(this.Settings.ChangeBodygroup)
			{
				this.SetMeleeSetBodygroup(Player, Weapon, 1);
			}
        }
        else if(Level == 1 && Durability <= (MaxDurability >> 3))
        {
			Scope.BM_Level = 2;
			if(this.Settings.HintText & 1)
            {
               PrintLib.TPrintToChat(Player, this.Phrases.Durability_Level1);
            }
			
            if(this.Settings.HintSound)
			{
				local HurtSound = WeaponName in this.Sounds.Hurt ? 
				this.Sounds.Hurt[WeaponName][RandomInt(0, this.Sounds.Hurt[WeaponName].len()-1)] : 
				this.Sounds.Hurt.others[RandomInt(0, this.Sounds.Hurt.others.len()-1)];
				
				EmitAmbientSoundOn(HurtSound, 1.0, 120, RandomInt(80,120), Player);
			}
			
			if(this.Settings.ChangeBodygroup)
			{
				this.SetMeleeSetBodygroup(Player, Weapon, 2);
			}
        }
	}
	
	SetMeleeSetBodygroup = function(Player, Weapon, Level)
    {
		if(Level < 0)
			Level = 0;
		else if(Level > 2)
			Level = 2;
		
		if(Player)
		{
			local ViewModel = NetProps.GetPropEntity(Player, "m_hViewModel");
			if(ViewModel)
				NetProps.SetPropInt(ViewModel, "m_nBody", Level);
		}
		Weapon.SetBodygroup(3, Level);
    }
}
::BreakableMeleesEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		BreakableMelees.LoadPhrases();
		BreakableMelees.LoadSettings();
		
		DoEntFire("!self", "RunScriptCode", "DirectorScript.BreakableMelees.PrecacheSnd()", 1.0, null, Entities.First());
		DoEntFire("!self", "RunScriptCode", "DirectorScript.BreakableMelees.UpdateDurability()", 1.0, null, Entities.First());
		
		if(BreakableMelees.Settings.DisplayButton)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			::EventLib.OnPlayerRunCmd.Scanner.BreakableMelees <- function(Player, PlayerID, Button)
			{
				if(Button & this.Settings.DisplayButton)
				{
					local Weapon = Player.GetActiveWeapon();
					if(!Weapon)
						return;
					if(Weapon.GetClassname() != "weapon_melee")
						return;
					
					local WeaponName = WeaponLib.GetMeleeName(Weapon);
					if(!WeaponName)
						WeaponName = "（⊙ｏ⊙）";
					
					if(!Weapon.ValidateScriptScope())
						return;
					local Scope = Weapon.GetScriptScope();
					if(!("BM_MaxDurability" in Scope))
					{
						local Dura = WeaponName in this.Settings.Durabilities ? this.Settings.Durabilities[WeaponName] : this.Settings.Durabilities.others;
						
						if(typeof(Dura) == "array")
						{
							Scope.BM_MaxDurability <- Dura[1];
							Scope.BM_Durability <- RandomInt(Dura[0], Dura[1]);
							Scope.BM_Level <- 0;
						}
						else
						{
							if(Dura <= 0)
							{
								local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
								local text = PrintLib.FormatPhraseEx(UserLan, this.Phrases.Durability, "∞", "∞");
								if(text != "")
								{
									if(this.Settings.DisplayPosition == 1)
										ClientPrint(Player, HUD_PRINTCENTER, text);
									else
										ClientPrint(Player, HUD_PRINTTALK, text);
								}
								return;
							}
							
							Scope.BM_MaxDurability <- Dura;
							Scope.BM_Durability <- Dura;
							Scope.BM_Level <- 0;
						}
					}
					
					if(this.Settings.ChangeBodygroup)
					{
						this.SetMeleeSetBodygroup(Player, Weapon, Scope.BM_Level);
					}
					
					local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
					local text = PrintLib.FormatPhraseEx(UserLan, BreakableMelees.Phrases.Durability, Scope.BM_Durability, Scope.BM_MaxDurability);
					if(text != "")
					{
						if(this.Settings.DisplayPosition == 1)
							ClientPrint(Player, HUD_PRINTCENTER, text);
						else
							ClientPrint(Player, HUD_PRINTTALK, text);
					}
				}
			}.bindenv(::BreakableMelees)
		}
		else
		{
			try
			{
				delete EventLib.OnPlayerRunCmd.Scanner.BreakableMelees;
			}
			catch(a)
			{
			}
		}
		
		BreakableMeleesEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_team = function (params)
	{
		if(params.disconnect || params.isbot)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::BreakableMelees.PrecacheSnd(self)", 1.0, null, Player);
	}
	OnGameEvent_player_transitioned = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		if(IsPlayerABot(Player))
			return;
		
		DoEntFire("!self", "RunScriptCode", "::BreakableMelees.PrecacheSnd(self)", 1.0, null, Player);
		DoEntFire("!self", "RunScriptCode", "::BreakableMelees.UpdateDurability()", 1.0, null, Player);
	}
	
	OnGameEvent_map_transition = function (params)
	{
		foreach(Weapon in HelperLib.GetEntities("weapon_melee"))
		{
			if(Weapon.GetOwnerEntity() == null)
				continue;
			
			if(!Weapon.ValidateScriptScope())
				continue;
			
			local Scope = Weapon.GetScriptScope();
			
			if(!("BM_MaxDurability" in Scope))
				continue;
			
			local Durability = Scope.BM_Durability;
			if(Durability > 16383)
				Durability = 16383;
			
			local clip = Weapon.Clip1();
			if(clip == -1)
				clip = 0;
			
			Weapon.SetClip1(clip | (Durability << 4) | Scope.BM_Level);
		}
	}
	
	OnGameEvent_weapon_drop = function (params)
	{
		if("propid" in params && "item" in params)
		{
			if(params.item != "melee")
				return;
			
			local Weapon = EntIndexToHScript(params.propid);
			if(!Weapon)
				return;
			if(!Weapon.ValidateScriptScope())
				return;
			
			local Scope = Weapon.GetScriptScope();
			
			if("BM_MaxDurability" in Scope)
			{
				local Durability = Scope.BM_Durability;
				if(Durability > 16383)
					Durability = 16383;
				
				local clip = Weapon.Clip1();
				if(clip == -1)
					clip = 0;
				
				Weapon.SetClip1(clip | (Durability << 4) | Scope.BM_Level);
			}
		}
	}
	
	OnGameEvent_infected_hurt = function (params)
	{
		if("type" in params)
		{
			if(params.type & DMG_MELEE)
			{
				if(params.amount <= 0)
					return;
				
				local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
				if(!Attacker)
					return;
				if(!Attacker.IsSurvivor())
					return;
				
				local Weapon = Attacker.GetActiveWeapon();
				if(!Weapon)
					return;
					
				if(Weapon.GetClassname() != "weapon_melee")
				{
					Weapon = null;
					local Inv = {}
					GetInvTable(Attacker, Inv);
					
					foreach(slot, weapon in Inv)
					{
						if(weapon.GetClassname() == "weapon_melee")
						{
							Weapon = weapon;
							break;
						}
					}
					
					if(!Weapon)
						return;
				}
				
				local WeaponName = WeaponLib.GetMeleeName(Weapon);
				if(!WeaponName)
					WeaponName = "（⊙ｏ⊙）";
				
				if(!Weapon.ValidateScriptScope())
					return;
				
				local Scope = Weapon.GetScriptScope();
				if(!("BM_MaxDurability" in Scope))
				{
					local Dura = WeaponName in BreakableMelees.Settings.Durabilities ? BreakableMelees.Settings.Durabilities[WeaponName] : BreakableMelees.Settings.Durabilities.others;
					if(typeof(Dura) == "array")
					{
						Scope.BM_MaxDurability <- Dura[1];
						Scope.BM_Durability <- RandomInt(Dura[0], Dura[1]);
						Scope.BM_Level <- 0;
					}
					else
					{
						if(Dura <= 0)
							return;
						
						Scope.BM_MaxDurability <- Dura;
						Scope.BM_Durability <- Dura;
						Scope.BM_Level <- 0;
					}
				}
				
				Scope.BM_Durability--;
				
				BreakableMelees.CheckMeleeBreak(Attacker, Weapon, WeaponName, Scope);
			}
		}
	}
	
	OnGameEvent_player_hurt = function (params)
	{
		if("type" in params)
		{
			if(params.type & DMG_MELEE)
			{
				if(params.dmg_health <= 0)
					return;
				
				local Victim = GetPlayerFromUserID(params.userid);
				if(!Victim)
					return;
				
				local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
				if(!Attacker)
					return;
				if(!Attacker.IsSurvivor())
					return;
				
				local Weapon = Attacker.GetActiveWeapon();
				if(!Weapon)
					return;
					
				if(Weapon.GetClassname() != "weapon_melee")
				{
					Weapon = null;
					local Inv = {}
					GetInvTable(Attacker, Inv);
					
					foreach(slot, weapon in Inv)
					{
						if(weapon.GetClassname() == "weapon_melee")
						{
							Weapon = weapon;
							break;
						}
					}
					
					if(!Weapon)
						return;
				}
				
				local WeaponName = WeaponLib.GetMeleeName(Weapon);
				if(!WeaponName)
					WeaponName = "（⊙ｏ⊙）";
				
				if(!Weapon.ValidateScriptScope())
					return;
				local Scope = Weapon.GetScriptScope();
				if(!("BM_MaxDurability" in Scope))
				{
					local Dura = WeaponName in BreakableMelees.Settings.Durabilities ? BreakableMelees.Settings.Durabilities[WeaponName] : BreakableMelees.Settings.Durabilities.others;
					if(typeof(Dura) == "array")
					{
						Scope.BM_MaxDurability <- Dura[1];
						Scope.BM_Durability <- RandomInt(Dura[0], Dura[1]);
						Scope.BM_Level <- 0;
					}
					else
					{
						if(Dura <= 0)
							return;
						
						Scope.BM_MaxDurability <- Dura;
						Scope.BM_Durability <- Dura;
						Scope.BM_Level <- 0;
					}
				}
				
				if(Victim.GetZombieType() <= 7)
					Scope.BM_Durability--;
				else
					Scope.BM_Durability -= RandomInt(1, 2);
				
				BreakableMelees.CheckMeleeBreak(Attacker, Weapon, WeaponName, Scope);
			}
		}
	}
	
	OnGameEvent_friendly_fire = function (params)
	{
		if("type" in params)
		{
			if(params.type & DMG_MELEE)
			{
				local Attacker = "guilty" in params ? GetPlayerFromUserID(params.guilty) : null;
				if(!Attacker)
					return;
				if(!Attacker.IsSurvivor())
					return;
				
				local Weapon = Attacker.GetActiveWeapon();
				if(!Weapon)
					return;
					
				if(Weapon.GetClassname() != "weapon_melee")
				{
					Weapon = null;
					local Inv = {}
					GetInvTable(Attacker, Inv);
					
					foreach(slot, weapon in Inv)
					{
						if(weapon.GetClassname() == "weapon_melee")
						{
							Weapon = weapon;
							break;
						}
					}
					
					if(!Weapon)
						return;
				}
				
				local WeaponName = WeaponLib.GetMeleeName(Weapon);
				if(!WeaponName)
					WeaponName = "（⊙ｏ⊙）";
				
				if(!Weapon.ValidateScriptScope())
					return;
				local Scope = Weapon.GetScriptScope();
				if(!("BM_MaxDurability" in Scope))
				{
					local Dura = WeaponName in BreakableMelees.Settings.Durabilities ? BreakableMelees.Settings.Durabilities[WeaponName] : BreakableMelees.Settings.Durabilities.others;
					if(typeof(Dura) == "array")
					{
						Scope.BM_MaxDurability <- Dura[1];
						Scope.BM_Durability <- RandomInt(Dura[0], Dura[1]);
						Scope.BM_Level <- 0;
					}
					else
					{
						if(Dura <= 0)
							return;
						
						Scope.BM_MaxDurability <- Dura;
						Scope.BM_Durability <- Dura;
						Scope.BM_Level <- 0;
					}
				}
				
				Scope.BM_Durability -= RandomInt(0, 1);
				
				BreakableMelees.CheckMeleeBreak(Attacker, Weapon, WeaponName, Scope);
			}
		}
	}
	
	OnGameEvent_item_pickup = function (params)
	{
		if(!this.Settings.ChangeBodygroup && !(this.Settings.HintText & 2))
			return;
		if (params.item != "melee")
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		local Inv = {}
		GetInvTable(Player, Inv);
		
		local Weapon = "slot1" in Inv ? Inv.slot1 : null;
		if(!Weapon)
		{
			foreach(slot, weapon in Inv)
			{
				if(weapon.GetClassname() == "weapon_melee")
				{
					Weapon = weapon;
					break;
				}
			}
			
			if(!Weapon)
				return;
		}
		else if(Weapon.GetClassname() != "weapon_melee")
		{
			Weapon = null;
			
			foreach(slot, weapon in Inv)
			{
				if(weapon.GetClassname() == "weapon_melee")
				{
					Weapon = weapon;
					break;
				}
			}
			
			if(!Weapon)
				return;
		}
		
		if(!Weapon.ValidateScriptScope())
			return;
		local Scope = Weapon.GetScriptScope();
		
		if(this.Settings.ChangeBodygroup)
		{
			if("BM_Level" in Scope)
				this.SetMeleeSetBodygroup(Player, Weapon, Scope.BM_Level);
			else
				this.SetMeleeSetBodygroup(Player, Weapon, 0);
		}
		
		if(this.Settings.HintText & 2)
		{
			if(!("BM_MaxDurability" in Scope))
			{
				local WeaponName = WeaponLib.GetMeleeName(Weapon);
				if(!WeaponName)
					WeaponName = "（⊙ｏ⊙）";
				
				local Dura = WeaponName in this.Settings.Durabilities ? this.Settings.Durabilities[WeaponName] : this.Settings.Durabilities.others;
				if(typeof(Dura) == "array")
				{
					Scope.BM_MaxDurability <- Dura[1];
					Scope.BM_Durability <- RandomInt(Dura[0], Dura[1]);
					Scope.BM_Level <- 0;
				}
				else
				{
					if(Dura <= 0)
						return;
					
					Scope.BM_MaxDurability <- Dura;
					Scope.BM_Durability <- Dura;
					Scope.BM_Level <- 0;
				}
			}
			
			local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
			local text = PrintLib.FormatPhraseEx(UserLan, this.Phrases.Durability, Scope.BM_Durability, Scope.BM_MaxDurability);
			if(text != "")
			{
				if(this.Settings.DisplayPosition == 1)
					ClientPrint(Player, HUD_PRINTCENTER, text);
				else
					ClientPrint(Player, HUD_PRINTTALK, text);
			}
		}
	}.bindenv(::BreakableMelees)
}

__CollectEventCallbacks(::BreakableMeleesEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnChatTriggers.Player.BreakableMelees <- function (Player, PlayerID, args, length, fulltext)
{
	local trigger = args[0].tolower();
	
	if (trigger == this.Settings.DisplayCmd)
	{
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(Weapon.GetClassname() != "weapon_melee")
			return;
		
		if(!Weapon.ValidateScriptScope())
			return;
		local Scope = Weapon.GetScriptScope();
		if(!("BM_MaxDurability" in Scope))
		{
			local WeaponName = WeaponLib.GetMeleeName(Weapon);
			if(!WeaponName)
				WeaponName = "（⊙ｏ⊙）";
			
			local Dura = WeaponName in this.Settings.Durabilities ? this.Settings.Durabilities[WeaponName] : this.Settings.Durabilities.others;
			
			if(typeof(Dura) == "array")
			{
				Scope.BM_MaxDurability <- Dura[1];
				Scope.BM_Durability <- RandomInt(Dura[0], Dura[1]);
				Scope.BM_Level <- 0;
			}
			else
			{
				if(Dura <= 0)
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
					local text = PrintLib.FormatPhraseEx(UserLan, this.Phrases.Durability, "∞", "∞");
					if(text != "")
					{
						if(this.Settings.DisplayPosition == 1)
							ClientPrint(Player, HUD_PRINTCENTER, text);
						else
							ClientPrint(Player, HUD_PRINTTALK, text);
					}
					return;
				}
				
				Scope.BM_MaxDurability <- Dura;
				Scope.BM_Durability <- Dura;
				Scope.BM_Level <- 0;
			}
		}
		
		if(this.Settings.ChangeBodygroup)
		{
			this.SetMeleeSetBodygroup(Player, Weapon, Scope.BM_Level);
		}
		
		local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
		local text = PrintLib.FormatPhraseEx(UserLan, this.Phrases.Durability, Scope.BM_Durability, Scope.BM_MaxDurability);
		if(text != "")
		{
			if(this.Settings.DisplayPosition == 1)
				ClientPrint(Player, HUD_PRINTCENTER, text);
			else
				ClientPrint(Player, HUD_PRINTTALK, text);
		}
	}
}.bindenv(::BreakableMelees)
