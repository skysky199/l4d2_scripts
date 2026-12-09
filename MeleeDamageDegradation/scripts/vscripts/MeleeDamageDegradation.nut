/*
	Melee Damage Degradation by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnChatTriggers");

::MeleeDamageDegradation <-
{
	Phrases =
	{
		Degradation = 
		{
			english  = "Your melee degradation: {1} ({orange}x{2}{default})"
			tchinese = "你的近戰劣化度: {1} ({orange}x{2}{default})"
			schinese = "你的近战劣化度: {1} ({orange}x{2}{default})"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/MeleeDamageDegradation");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/MeleeDamageDegradation", Phrases);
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
		Melees = 
		{
			weapon_melee    = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//baseball_bat    = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//cricket_bat     = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//crowbar         = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//electric_guitar = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//fireaxe         = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//frying_pan      = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//golfclub        = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//katana          = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//knife           = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//machete         = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//pitchfork       = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//shovel          = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
			//tonfa           = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},
		}
		
		HintText = 1
		DisplayCmd = "mdd"
		DisplayButton = 0
		DisplayPosition = 0
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("MeleeDamageDegradation/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"Melees ="
				"{"
				"	weapon_melee    = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//baseball_bat    = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//cricket_bat     = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//crowbar         = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//electric_guitar = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//fireaxe         = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//frying_pan      = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//golfclub        = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//katana          = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//knife           = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//machete         = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//pitchfork       = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//shovel          = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"	//tonfa           = {thresholds = [50, 100, 150, 200], multipliers = [0.75, 0.5, 0.25, 0.0]},"
				"}"
				""
				"HintText = 1"
				"DisplayCmd = \"mdd\""
				"DisplayButton = 0"
				"DisplayPosition = 0"
			]
			HelperLib.SaveTable("MeleeDamageDegradation/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in MeleeDamageDegradation.Settings)
				{
					MeleeDamageDegradation.Settings[name] = val;
				}
			}
		}
		
		local dif;
		foreach(name, tbl in MeleeDamageDegradation.Settings.Melees)
		{
			if(typeof(tbl.thresholds) != "array")
			{
				tbl.thresholds = [];
			}
			if(typeof(tbl.multipliers) != "array")
			{
				tbl.multipliers = [];
			}
			
			foreach(idx, value in tbl.thresholds)
			{
				value = value.tointeger();
				if(value < 0)
					value = 0;
				
				tbl.thresholds[idx] = value;
			}
			
			foreach(idx, value in tbl.multipliers)
			{
				value = value.tofloat();
				if(value < 0.0)
					value = 0.0;
				
				tbl.multipliers[idx] = value;
			}
			
			tbl.thresholds.sort();
			
			dif = tbl.thresholds.len() - tbl.multipliers.len();
			while(dif > 0)
			{
				tbl.multipliers.append(0.0);
				dif--;
			}
		}
		
		MeleeDamageDegradation.Settings.HintText = MeleeDamageDegradation.Settings.HintText.tointeger();
		
		MeleeDamageDegradation.Settings.DisplayCmd = MeleeDamageDegradation.Settings.DisplayCmd.tostring();
		
		MeleeDamageDegradation.Settings.DisplayButton = MeleeDamageDegradation.Settings.DisplayButton.tointeger();
		
		MeleeDamageDegradation.Settings.DisplayPosition = MeleeDamageDegradation.Settings.DisplayPosition.tointeger();
		
		MeleeDamageDegradation.OnlyOne = MeleeDamageDegradation.Settings.Melees.len() == 1 && "weapon_melee" in MeleeDamageDegradation.Settings.Melees;
		
		delete LoadSettings;
	}
	
	OnlyOne = true
	HasMeleeDamageModifier = false
	
	HitGroupFactor =
	{
		//[0] = {[0] = 1.0,  [1] = 1.0,  [2] = 1.0,  [3] = 1.0,    [4] = 1.0,  [5] = 1.0,  [6] = 1.0,  [7] = 1.0 },//CI
		[1] = {            [1] = 4.0,  [2] = 1.0,  [3] = 1.25,   [4] = 1.0,  [5] = 1.0,  [6] = 0.75, [7] = 0.75},//Smoker
		[2] = {            [1] = 4.0,  [2] = 1.0,  [3] = 1.25,   [4] = 1.0,  [5] = 1.0,  [6] = 0.75, [7] = 0.75},//Boomer
		[3] = {            [1] = 4.0,  [2] = 1.0,  [3] = 1.25,   [4] = 1.0,  [5] = 1.0,  [6] = 0.75, [7] = 0.75},//Hunter
		[4] = {[0] = 1.0,  [1] = 4.0,  [2] = 1.0,  [3] = 1.25,   [4] = 1.0,  [5] = 1.0                         },//Spitter
		[5] = {[0] = 1.0,  [1] = 4.0,  [2] = 1.0,  [3] = 1.25,   [4] = 1.0,  [5] = 1.0                         },//Jockey
		//[6] = {[0] = 0.65, [1] = 2.6,  [2] = 0.65, [3] = 0.8125, [4] = 0.65, [5] = 0.65                        },//Charger
		//[7] = {            [1] = 0.25, [2] = 0.25, [3] = 0.25,   [4] = 0.25, [5] = 0.25, [6] = 0.25, [7] = 0.25},//Witch
		//[8] = {            [1] = 0.05, [2] = 0.05, [3] = 0.05,   [4] = 0.05, [5] = 0.05, [6] = 0.05, [7] = 0.05},//Tank
		//[9] = {            [1] = 1.0,  [2] = 1.0,  [3] = 1.0,    [4] = 1.0,  [5] = 1.0,  [6] = 1.0,  [7] = 1.0 },//Survivor
	}
	
	UpdateHitCount = function()
	{
		foreach(Weapon in HelperLib.GetEntities("weapon_melee"))
		{
			local HitCount = Weapon.Clip1();
			if(HitCount & (~16383) && HitCount != -1)
			{
				local Scope = Weapon.ValidateScriptScope() ? Weapon.GetScriptScope() : null;
				if(!Scope)
					continue;
				if(!("MeleeDamageDegradation" in Scope))
				{
					local Thres;
					local Mul;
					local settings = this.Settings.Melees;
					if(this.OnlyOne)
					{
						if("weapon_melee" in settings)
						{
							Thres = settings["weapon_melee"].thresholds;
							Mul = settings["weapon_melee"].multipliers;
						}
						else
						{
							continue;
						}
					}
					else
					{
						local Name = ::WeaponLib.GetMeleeName(Weapon);
						if(Name in settings)
						{
							Thres = settings[Name].thresholds;
							Mul = settings[Name].multipliers;
						}
						else if("weapon_melee" in this.Settings.Melees)
						{
							Thres = settings["weapon_melee"].thresholds;
							Mul = settings["weapon_melee"].multipliers;
						}
						else
						{
							continue;
						}
					}
					
					Scope.MeleeDamageDegradation <- 
					{
						Thresholds = Thres
						Multipliers = Mul
						HitCount = (HitCount >> 18) & 16383
					}
					
					Weapon.SetClip1(HitCount & 16383);
				}
			}
		}
	}
	
	ShowHint = function(Player)
	{
		local Weapon = Player.GetActiveWeapon();
		if(!Weapon)
			return;
		if(Weapon.GetClassname() != "weapon_melee")
			return;
		
		local HitCount = 0;
		
		local Scope = Weapon.ValidateScriptScope() ? Weapon.GetScriptScope() : null;
		if(!Scope)
			return;
		if(!("MeleeDamageDegradation" in Scope))
		{
			local Thres;
			local Mul;
			local settings = this.Settings.Melees;
			if(this.OnlyOne)
			{
				if("weapon_melee" in settings)
				{
					Thres = settings["weapon_melee"].thresholds;
					Mul = settings["weapon_melee"].multipliers;
				}
			}
			else
			{
				local Name = ::WeaponLib.GetMeleeName(Weapon);
				if(Name in settings)
				{
					Thres = settings[Name].thresholds;
					Mul = settings[Name].multipliers;
				}
				else if("weapon_melee" in this.Settings.Melees)
				{
					Thres = settings["weapon_melee"].thresholds;
					Mul = settings["weapon_melee"].multipliers;
				}
			}
			
			Scope.MeleeDamageDegradation <- 
			{
				Thresholds = Thres
				Multipliers = Mul
				HitCount = 0
				Level = 0
			}
		}
		
		local multiplier = 1.0;
		if("MeleeDamageDegradation" in Scope)
		{
			Scope = Scope.MeleeDamageDegradation;
			HitCount = Scope.HitCount;
			
			foreach(idx, threshold in Scope.Thresholds)
			{
				if(HitCount < threshold)
					break;
				
				multiplier = Scope.Multipliers[idx];
			}
		}
		if((multiplier.tointeger().tofloat() - multiplier) == 0.0)
			multiplier = multiplier.tostring() + ".0";
		
		local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
		local text = PrintLib.FormatPhraseEx(UserLan, this.Phrases.Degradation, HitCount, multiplier);
		if(text != "")
		{
			if(this.Settings.DisplayPosition == 1)
				ClientPrint(Player, HUD_PRINTCENTER, text);
			else
				ClientPrint(Player, HUD_PRINTTALK, text);
		}
	}
}

::MeleeDamageDegradationEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		MeleeDamageDegradation.LoadSettings();
		MeleeDamageDegradation.LoadPhrases();
		
		if("MeleeDamageModifier" in getroottable())
		{
			MeleeDamageDegradation.HasMeleeDamageModifier <- true;
			
			local scope = EventLib.OnTakeDamage;
			
			MeleeDamageDegradation.MeleeDamageModifier <-
			{
				Smoker  = scope.Smoker.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
				Boomer  = scope.Boomer.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
				Hunter  = scope.Hunter.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
				Spitter = scope.Spitter.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
				Jockey  = scope.Jockey.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
				Charger = scope.Charger.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
				Witch   = scope.Witch.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
				Tank    = scope.Tank.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
				Common  = scope.Common.MeleeDamageModifier.bindenv(::MeleeDamageModifier)
			}
			
			delete scope.Smoker.MeleeDamageModifier;
			delete scope.Boomer.MeleeDamageModifier;
			delete scope.Hunter.MeleeDamageModifier;
			delete scope.Spitter.MeleeDamageModifier;
			delete scope.Jockey.MeleeDamageModifier;
			delete scope.Charger.MeleeDamageModifier;
			delete scope.Witch.MeleeDamageModifier;
			delete scope.Tank.MeleeDamageModifier;
			delete scope.Common.MeleeDamageModifier;
		}
		
		DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.UpdateHitCount()", 1.0, null, Entities.First());
		
		if(MeleeDamageDegradation.Settings.DisplayButton)
		{
			IncludeScript("EventLib/OnPlayerRunCmd");
			
			::EventLib.OnPlayerRunCmd.Scanner.MeleeDamageDegradation <- function(Player, PlayerID, Button)
			{
				if(Button & DisplayButton)
				{
					this.ShowHint();
				}
			}.bindenv(::MeleeDamageDegradation)
		}
		else
		{
			try
			{
				delete ::EventLib.OnPlayerRunCmd.Scanner.MeleeDamageDegradation;
			}
			catch(a)
			{
			}
		}
		
		MeleeDamageDegradationEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_transitioned = function (params)
	{
		local Player = GetPlayerFromUserID(params.userid);
		if(!Player)
			return;
		
		DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.UpdateHitCount()", 1.0, null, Player);
	}
	
	OnGameEvent_map_transition = function (params)
	{
		foreach(Weapon in HelperLib.GetEntities("weapon_melee"))
		{
			if(Weapon.GetOwnerEntity() == null)
				continue;
			
			local Scope = Weapon.GetScriptScope();
			if(!Scope)
				continue;
			if(!("MeleeDamageDegradation" in Scope))
				continue;
			
			local HitCount = Scope.MeleeDamageDegradation.HitCount;
			if(HitCount > 16383)
				HitCount = 16383;
			
			local clip = Weapon.Clip1();
			if(clip == -1)
				clip = 0;
			
			Weapon.SetClip1(clip | HitCount << 18);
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
			local Scope = Weapon.GetScriptScope();
			if(!Scope)
				return;
			if(!("MeleeDamageDegradation" in Scope))
				return;
			
			local HitCount = Scope.MeleeDamageDegradation.HitCount;
			if(HitCount > 16383)
				HitCount = 16383;
			
			local clip = Weapon.Clip1();
			if(clip == -1)
				clip = 0;
			
			Weapon.SetClip1(clip | HitCount << 18);
		}
	}
	
	OnGameEvent_item_pickup = function (params)
	{
		if(this.Settings.HintText & 1)
		{
			local Player = GetPlayerFromUserID(params.userid);
			if(!Player)
				return;
			this.ShowHint(Player);
		}
	}.bindenv(::MeleeDamageDegradation)
	
	OnGameEvent_player_hurt = function (params)
    {
		local type = "type" in params ? params.type : 0;
		if(!(type & DMG_MELEE))
			return;
		
		local damage = "dmg_health" in params ? params.dmg_health : 0;
		if(damage <= 0)
			return;
		
		local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		if(!Attacker)
			return;
		if(!Attacker.IsSurvivor())
			return;
			
		local Weapon = Attacker.GetActiveWeapon();
		if(!Weapon)
			return;
		
		local Scope = Weapon.ValidateScriptScope() ? Weapon.GetScriptScope() : null;
		if(!Scope)
			return;
		if(!("MeleeDamageDegradation" in Scope))
		{
			local Thres;
			local Mul;
			local settings = this.Settings.Melees;
			if(this.OnlyOne)
			{
				if("weapon_melee" in settings)
				{
					Thres = settings["weapon_melee"].thresholds;
					Mul = settings["weapon_melee"].multipliers;
				}
				else
				{
					return;
				}
			}
			else
			{
				local Name = ::WeaponLib.GetMeleeName(Weapon);
				if(Name in settings)
				{
					Thres = settings[Name].thresholds;
					Mul = settings[Name].multipliers;
				}
				else if("weapon_melee" in this.Settings.Melees)
				{
					Thres = settings["weapon_melee"].thresholds;
					Mul = settings["weapon_melee"].multipliers;
				}
				else
				{
					return;
				}
			}
			
			Scope.MeleeDamageDegradation <- 
			{
				Thresholds = Thres
				Multipliers = Mul
				HitCount = 0
				Level = 0
			}
		}
		
		if(Scope.MeleeDamageDegradation.HitCount < 16383)
			Scope.MeleeDamageDegradation.HitCount++;
    }.bindenv(::MeleeDamageDegradation)
	
	OnGameEvent_player_incapacitated = function (params)
    {
		local type = "type" in params ? params.type : 0;
		if(!(type & DMG_MELEE))
			return;
		
		local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		if(!Attacker)
			return;
		if(!Attacker.IsSurvivor())
			return;
			
		local Weapon = Attacker.GetActiveWeapon();
		if(!Weapon)
			return;
		
		local Scope = Weapon.ValidateScriptScope() ? Weapon.GetScriptScope() : null;
		if(!Scope)
			return;
		if(!("MeleeDamageDegradation" in Scope))
		{
			local Thres;
			local Mul;
			local settings = this.Settings.Melees;
			if(this.OnlyOne)
			{
				if("weapon_melee" in settings)
				{
					Thres = settings["weapon_melee"].thresholds;
					Mul = settings["weapon_melee"].multipliers;
				}
				else
				{
					return;
				}
			}
			else
			{
				local Name = ::WeaponLib.GetMeleeName(Weapon);
				if(Name in settings)
				{
					Thres = settings[Name].thresholds;
					Mul = settings[Name].multipliers;
				}
				else if("weapon_melee" in this.Settings.Melees)
				{
					Thres = settings["weapon_melee"].thresholds;
					Mul = settings["weapon_melee"].multipliers;
				}
				else
				{
					return;
				}
			}
			
			Scope.MeleeDamageDegradation <- 
			{
				Thresholds = Thres
				Multipliers = Mul
				HitCount = 0
				Level = 0
			}
		}
		
		if(Scope.MeleeDamageDegradation.HitCount < 16383)
			Scope.MeleeDamageDegradation.HitCount++;
    }.bindenv(::MeleeDamageDegradation)
	
	OnGameEvent_infected_hurt = function (params)
    {
		local type = "type" in params ? params.type : 0;
		if(!(type & DMG_MELEE))
			return;
		
		local damage = "amount" in params ? params.amount : 0;
		if(damage <= 0)
			return;
		
		local Attacker = "attacker" in params ? GetPlayerFromUserID(params.attacker) : null;
		if(!Attacker)
			return;
		if(!Attacker.IsSurvivor())
			return;
			
		local Weapon = Attacker.GetActiveWeapon();
		if(!Weapon)
			return;
		
		local Scope = Weapon.ValidateScriptScope() ? Weapon.GetScriptScope() : null;
		if(!Scope)
			return;
		if(!("MeleeDamageDegradation" in Scope))
		{
			local Thres;
			local Mul;
			local settings = this.Settings.Melees;
			if(this.OnlyOne)
			{
				if("weapon_melee" in settings)
				{
					Thres = settings["weapon_melee"].thresholds;
					Mul = settings["weapon_melee"].multipliers;
				}
				else
				{
					return;
				}
			}
			else
			{
				local Name = ::WeaponLib.GetMeleeName(Weapon);
				if(Name in settings)
				{
					Thres = settings[Name].thresholds;
					Mul = settings[Name].multipliers;
				}
				else if("weapon_melee" in this.Settings.Melees)
				{
					Thres = settings["weapon_melee"].thresholds;
					Mul = settings["weapon_melee"].multipliers;
				}
				else
				{
					return;
				}
			}
			
			Scope.MeleeDamageDegradation <- 
			{
				Thresholds = Thres
				Multipliers = Mul
				HitCount = 0
				Level = 0
			}
		}
		
		if(Scope.MeleeDamageDegradation.HitCount < 16383)
			Scope.MeleeDamageDegradation.HitCount++;
    }.bindenv(::MeleeDamageDegradation)
}

__CollectEventCallbacks(::MeleeDamageDegradationEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Common.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	if(NetProps.GetPropInt(Victim, "m_Gender") == 15)//Ineffective for riot.
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		Damage = damagetable.DamageDone;
		this.MeleeDamageModifier.Common(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
		
		if(damagetable.DamageDone != Damage)
		{
			local Scope = Weapon.GetScriptScope();
			if(!Scope)
				return;
			if(!("MeleeDamageDegradation" in Scope))
				return;
			
			Scope = Scope.MeleeDamageDegradation;
			
			local multiplier = 1.0;
			
			foreach(idx, threshold in Scope.Thresholds)
			{
				if(Scope.HitCount < threshold)
				{
					if(Scope.Level < idx)
					{
						if(this.Settings.HintText & 2)
						{
							DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
						}
						Scope.Level = idx;
					}
					
					break;
				}
				
				multiplier = Scope.Multipliers[idx];
			}
			
			if(multiplier != 1.0)
				damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
			return;
		}
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	local Health = Victim.GetHealth().tofloat();
	local MaxHealth = Victim.GetMaxHealth().tofloat();
	
	Damage = ceil((Health < MaxHealth ? MaxHealth : Health) * multiplier).tofloat();
	
	damagetable.DamageDone = Damage;
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Smoker.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		Damage = damagetable.DamageDone;
		this.MeleeDamageModifier.Smoker(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
		
		if(damagetable.DamageDone != Damage)
		{
			local Scope = Weapon.GetScriptScope();
			if(!Scope)
				return;
			if(!("MeleeDamageDegradation" in Scope))
				return;
			
			Scope = Scope.MeleeDamageDegradation;
			
			local multiplier = 1.0;
			
			foreach(idx, threshold in Scope.Thresholds)
			{
				if(Scope.HitCount < threshold)
				{
					if(Scope.Level < idx)
					{
						if(this.Settings.HintText & 2)
						{
							DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
						}
						Scope.Level = idx;
					}
					
					break;
				}
				
				multiplier = Scope.Multipliers[idx];
			}
			
			if(multiplier != 1.0)
				damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
			return;
		}
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	local Health = Victim.GetHealth().tofloat();
	local MaxHealth = Victim.GetMaxHealth().tofloat();
	
	Damage = (Health < MaxHealth ? MaxHealth : Health) * multiplier;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	Damage *= HitGroup in this.HitGroupFactor[1] ? this.HitGroupFactor[1][HitGroup] : 1.0;
	
	Damage = ceil(Damage).tofloat();
	
	damagetable.DamageDone = Damage;
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Boomer.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		Damage = damagetable.DamageDone;
		this.MeleeDamageModifier.Boomer(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
		
		if(damagetable.DamageDone != Damage)
		{
			local Scope = Weapon.GetScriptScope();
			if(!Scope)
				return;
			if(!("MeleeDamageDegradation" in Scope))
				return;
			
			Scope = Scope.MeleeDamageDegradation;
			
			local multiplier = 1.0;
			
			foreach(idx, threshold in Scope.Thresholds)
			{
				if(Scope.HitCount < threshold)
				{
					if(Scope.Level < idx)
					{
						if(this.Settings.HintText & 2)
						{
							DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
						}
						Scope.Level = idx;
					}
					
					break;
				}
				
				multiplier = Scope.Multipliers[idx];
			}
			
			if(multiplier != 1.0)
				damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
			return;
		}
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	local Health = Victim.GetHealth().tofloat();
	local MaxHealth = Victim.GetMaxHealth().tofloat();
	
	Damage = (Health < MaxHealth ? MaxHealth : Health) * multiplier;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	Damage *= HitGroup in this.HitGroupFactor[2] ? this.HitGroupFactor[2][HitGroup] : 1.0;
	
	Damage = ceil(Damage).tofloat();
	
	damagetable.DamageDone = Damage;
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Hunter.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		Damage = damagetable.DamageDone;
		this.MeleeDamageModifier.Hunter(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
		
		if(damagetable.DamageDone != Damage)
		{
			local Scope = Weapon.GetScriptScope();
			if(!Scope)
				return;
			if(!("MeleeDamageDegradation" in Scope))
				return;
			
			Scope = Scope.MeleeDamageDegradation;
			
			local multiplier = 1.0;
			
			foreach(idx, threshold in Scope.Thresholds)
			{
				if(Scope.HitCount < threshold)
				{
					if(Scope.Level < idx)
					{
						if(this.Settings.HintText & 2)
						{
							DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
						}
						Scope.Level = idx;
					}
					
					break;
				}
				
				multiplier = Scope.Multipliers[idx];
			}
			
			if(multiplier != 1.0)
				damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
			return;
		}
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	local Health = Victim.GetHealth().tofloat();
	local MaxHealth = Victim.GetMaxHealth().tofloat();
	
	Damage = (Health < MaxHealth ? MaxHealth : Health) * multiplier;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	Damage *= HitGroup in this.HitGroupFactor[3] ? this.HitGroupFactor[3][HitGroup] : 1.0;
	
	Damage = ceil(Damage).tofloat();
	
	damagetable.DamageDone = Damage;
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Spitter.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		Damage = damagetable.DamageDone;
		this.MeleeDamageModifier.Spitter(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
		
		if(damagetable.DamageDone != Damage)
		{
			local Scope = Weapon.GetScriptScope();
			if(!Scope)
				return;
			if(!("MeleeDamageDegradation" in Scope))
				return;
			
			Scope = Scope.MeleeDamageDegradation;
			
			local multiplier = 1.0;
			
			foreach(idx, threshold in Scope.Thresholds)
			{
				if(Scope.HitCount < threshold)
				{
					if(Scope.Level < idx)
					{
						if(this.Settings.HintText & 2)
						{
							DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
						}
						Scope.Level = idx;
					}
					
					break;
				}
				
				multiplier = Scope.Multipliers[idx];
			}
			
			if(multiplier != 1.0)
				damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
			return;
		}
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	local Health = Victim.GetHealth().tofloat();
	local MaxHealth = Victim.GetMaxHealth().tofloat();
	
	Damage = (Health < MaxHealth ? MaxHealth : Health) * multiplier;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	Damage *= HitGroup in this.HitGroupFactor[4] ? this.HitGroupFactor[4][HitGroup] : 1.0;
	
	Damage = ceil(Damage).tofloat();
	
	damagetable.DamageDone = Damage;
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Jockey.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		Damage = damagetable.DamageDone;
		this.MeleeDamageModifier.Jockey(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
		
		if(damagetable.DamageDone != Damage)
		{
			local Scope = Weapon.GetScriptScope();
			if(!Scope)
				return;
			if(!("MeleeDamageDegradation" in Scope))
				return;
			
			Scope = Scope.MeleeDamageDegradation;
			
			local multiplier = 1.0;
			
			foreach(idx, threshold in Scope.Thresholds)
			{
				if(Scope.HitCount < threshold)
				{
					if(Scope.Level < idx)
					{
						if(this.Settings.HintText & 2)
						{
							DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
						}
						Scope.Level = idx;
					}
					
					break;
				}
				
				multiplier = Scope.Multipliers[idx];
			}
			
			if(multiplier != 1.0)
				damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
			return;
		}
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	local Health = Victim.GetHealth().tofloat();
	local MaxHealth = Victim.GetMaxHealth().tofloat();
	
	Damage = (Health < MaxHealth ? MaxHealth : Health) * multiplier;
	
	local HitGroup = NetProps.GetPropInt(Victim, "m_LastHitGroup");
	if (DamageType & DMG_HEADSHOT)
		HitGroup = 1;
	
	Damage *= HitGroup in this.HitGroupFactor[5] ? this.HitGroupFactor[5][HitGroup] : 1.0;
	
	Damage = ceil(Damage).tofloat();
	
	damagetable.DamageDone = Damage;
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Charger.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		this.MeleeDamageModifier.Charger(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Tank.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor() || Victim.IsIncapacitated())
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		this.MeleeDamageModifier.Tank(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Witch.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	
	if(this.HasMeleeDamageModifier)
	{
		this.MeleeDamageModifier.Witch(Victim, 0, AttackerPlayer, null, 0, null, Damage, DamageType, Weapon, null, damagetable);
	}
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnTakeDamage.Survivor.MeleeDamageDegradation <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!Weapon || Damage < 1.0 || !(DamageType & DMG_MELEE) || !AttackerPlayer || !AttackerPlayer.IsSurvivor())
		return;
	
	local Scope = Weapon.GetScriptScope();
	if(!Scope)
		return;
	if(!("MeleeDamageDegradation" in Scope))
		return;
	
	Scope = Scope.MeleeDamageDegradation;
	
	local multiplier = 1.0;
	
	foreach(idx, threshold in Scope.Thresholds)
	{
		if(Scope.HitCount < threshold)
		{
			if(Scope.Level < idx)
			{
				if(this.Settings.HintText & 2)
				{
					DoEntFire("!self", "RunScriptCode", "::MeleeDamageDegradation.ShowHint(self)", 0.0, null, AttackerPlayer);
				}
				Scope.Level = idx;
			}
			
			break;
		}
		
		multiplier = Scope.Multipliers[idx];
	}
	
	if(multiplier == 1.0)
		return;
	
	damagetable.DamageDone = ceil(damagetable.DamageDone * multiplier).tofloat();
}.bindenv(::MeleeDamageDegradation)

::EventLib.OnChatTriggers.Player.MeleeDamageDegradation <- function (Player, PlayerID, args, length, fulltext)
{
	local trigger = args[0].tolower();
	
	if (trigger == this.Settings.DisplayCmd)
	{
		this.ShowHint(Player);
	}
}.bindenv(::MeleeDamageDegradation)