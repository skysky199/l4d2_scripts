/*
	Shield Mechanism by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnChatTriggers");
IncludeScript("EventLib/OnConsoleCommand");

::ShieldMechanism <-
{
	Phrases = 
	{
		Shield =
		{
			english = "Shield: {1}/{2}"
			tchinese = "護盾: {1}/{2}"
			schinese = "护盾: {1}/{2}"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/ShieldMechanism");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/ShieldMechanism", Phrases);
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
		
		local StringReplace = ::HelperLib.StringReplace.bindenv(::HelperLib);
		foreach(name, lan in Phrases)
		{
			foreach(lang, phrase in lan)
			{
				phrase = StringReplace(phrase, "{default}", "\x01");
				phrase = StringReplace(phrase, "{lightgreen}", "\x03");
				phrase = StringReplace(phrase, "{orange}", "\x04");
				phrase = StringReplace(phrase, "{olive}", "\x05");
				Phrases[name][lang] = phrase;
			}
		}
		
		delete LoadPhrases;
	}
	
	Settings = 
	{
		RestoreMethod = 2
		RestoreValue = 1
		RestoreInterval = 1.0
		MaxValue = 100
		AttackedCooldown = 5.0
		RequireSufficient = 0
		Hint = -1
		HintPos = 0
		HintCmd = "shield"
		Decrease =
		{
			Smoker = 20
			Boomer = 20
			Hunter = 40
			Spitter = 20
			Jockey = 20
			Charger = 20
			Witch = 100
			Tank = 100
			Common = 20
			Weapons = 
			{
				general = 50
				//weapon_smg = 50
				//weapon_smg_silenced = 50
				//weapon_smg_mp5 = 50
				//weapon_pistol = 50
			}
		}
		RestoreValueInfKilled = 
		{
			Smoker  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
			Boomer  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
			Hunter  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
			Spitter = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
			Jockey  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
			Charger = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
			Witch   = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
			Tank    = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
			Common  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}
		}
	}
	
	LoadSettings = function()
	{
		local Table = HelperLib.LoadTable("ShieldMechanism/Settings");
		
		if (Table == null)
		{
			local Array = 
			[
				"RestoreMethod = 0"
				"RestoreValue = 1"
				"RestoreInterval = 1.0"
				"MaxValue = 100"
				"AttackedCooldown = 5.0"
				"RequireSufficient = 0"
				"Hint = -1"
				"HintPos = 0"
				"HintCmd = \"shield\""
				"Decrease ="
				"{"
				"	Smoker = 20"
				"	Boomer = 20"
				"	Hunter = 40"
				"	Spitter = 20"
				"	Jockey = 20"
				"	Charger = 20"
				"	Witch = 100"
				"	Tank = 100"
				"	Common = 20"
				"	Weapons ="
				"	{"
				"		general = 50"
				"		//weapon_smg = 50"
				"		//weapon_smg_silenced = 50"
				"		//weapon_smg_mp5 = 50"
				"		//weapon_pistol = 50"
				"	}"
				"}"
				"RestoreValueInfKilled ="
				"{"
				"	Smoker  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"	Boomer  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"	Hunter  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"	Spitter = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"	Jockey  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"	Charger = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"	Witch   = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"	Tank    = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"	Common  = {General = 1, Burn = 1, Explosion = 1, Melee = 1, Chainsaw = 1}"
				"}"
			]
			HelperLib.SaveTable("ShieldMechanism/Settings", {}, Array);
		}
		else 
		{
			foreach(name, val in Table)
			{
				if (name in ShieldMechanism.Settings)
				{
					ShieldMechanism.Settings[name] = val;
				}
			}
		}
		
		ShieldMechanism.Settings.RestoreMethod = ShieldMechanism.Settings.RestoreMethod.tointeger();
		
		ShieldMechanism.Settings.RestoreValue = ShieldMechanism.Settings.RestoreValue.tointeger();
		if(ShieldMechanism.Settings.RestoreValue < 0)
			ShieldMechanism.Settings.RestoreValue = 0;
		
		ShieldMechanism.Settings.RestoreInterval = ShieldMechanism.Settings.RestoreInterval.tofloat();
		if(ShieldMechanism.Settings.RestoreInterval < 0.001)
			ShieldMechanism.Settings.RestoreInterval = 0.001;
		
		ShieldMechanism.Settings.MaxValue = ShieldMechanism.Settings.MaxValue.tointeger();
		
		ShieldMechanism.Settings.AttackedCooldown = ShieldMechanism.Settings.AttackedCooldown.tofloat();
		if(ShieldMechanism.Settings.AttackedCooldown < 0.0)
			ShieldMechanism.Settings.AttackedCooldown = 0.0;
		
		ShieldMechanism.Settings.RequireSufficient = ShieldMechanism.Settings.RequireSufficient.tointeger();
		
		ShieldMechanism.Settings.Hint = ShieldMechanism.Settings.Hint.tointeger();
		
		ShieldMechanism.Settings.HintPos = ShieldMechanism.Settings.HintPos.tointeger();
		
		ShieldMechanism.Settings.HintCmd = ShieldMechanism.Settings.HintCmd.tostring().tolower();
		if(ShieldMechanism.Settings.HintCmd == "")
			ShieldMechanism.Settings.HintCmd = null;
		
		foreach(a, b in ShieldMechanism.Settings.Decrease)
		{
			if(a == "Weapons")
			{
				if(b.len() > 0)
				{
					foreach(c, d in b)
					{
						ShieldMechanism.Settings.Decrease.Weapons[c] = d.tointeger();
					}
				}
				else
				{
					ShieldMechanism.Settings.Decrease.Weapons = null;
				}
			}
			else
			{
				ShieldMechanism.Settings.Decrease[a] = b.tointeger();
			}
		}
		
		foreach(a, b in ShieldMechanism.Settings.RestoreValueInfKilled)
		{
			if(typeof(b) != "table")
				continue;
			
			foreach(c, d in b)
			{
				d = d.tointeger();
				if(d < 0)
					d = 0;
				
				ShieldMechanism.Settings.RestoreValueInfKilled[a][c] = d;
			}
		}
		
		delete LoadSettings;
	}
	
	CooldownTime = {}
	IsInit = {}
	ShieldValue = {}
	LastPos = {}
	MaxPrinted = {}
	
	UpdateShieldValue = function()
	{
		local method = this.Settings.RestoreMethod;
		local interval = this.Settings.RestoreInterval;
		local restore = this.Settings.RestoreValue;
		local max = this.Settings.MaxValue;
		local time = Time();
		local player;
		local last, pos;
		foreach(playerid, value in this.ShieldValue)
		{
			player = GetPlayerFromUserID(playerid);
			if(player)
			{
				if(!player.IsSurvivor() || player.IsIncapacitated() || player.IsDead() || player.IsDying())
				{
					this.ShieldValue[playerid] = 0;
					this.IsInit[playerid] <- false;
					continue;
				}
				
				if(this.Settings.Hint & 2 && !IsPlayerABot(player))
				{
					if(!(playerid in this.MaxPrinted))
						this.MaxPrinted[playerid] <- false;
					
					if(value == max)
					{
						if(this.MaxPrinted[playerid] == false)
						{
							local print_pos;
							if(this.Settings.HintPos == 1)
							{
								print_pos = HUD_PRINTTALK;
							}
							else
							{
								print_pos = HUD_PRINTCENTER;
							}
							
							local lan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
							local text = ::PrintLib.FormatPhraseEx(lan, this.Phrases.Shield, this.ShieldValue[playerid], max);
							
							ClientPrint(player, print_pos, text);
						}
						
						this.MaxPrinted[playerid] = true;
					}
					else
					{
						this.MaxPrinted[playerid] = false;
					}
				}
				
				if(method == 1)
				{
					if((NetProps.GetPropInt(player, "m_fFlags") & 3) != 3)//FL_DUCKING|FL_ONGROUND
					{
						this.IsInit[playerid] <- false;
						continue;
					}
				}
				else if(method == 2)
				{
					last = playerid in this.LastPos ? this.LastPos[playerid] : Vector(0.0,0.0,0.0);
					pos = player.GetOrigin();
					this.LastPos[playerid] <- pos;
					if((pos - last).LengthSqr() > 0.1)
					{
						this.IsInit[playerid] <- false;
						continue;
					}
				}
				else if(method == 3)
				{
					continue;
				}
				
				if(playerid in this.CooldownTime)
				{
					if(time - this.CooldownTime[playerid] < 0.0)
					{
						continue;
					}
				}
				else
				{
					this.CooldownTime[playerid] <- time;
				}
				
				if(playerid in this.IsInit)
				{
					if(this.IsInit[playerid] == false)
					{
						this.IsInit[playerid] = true;
						this.CooldownTime[playerid] <- time + interval;
						continue;
					}
				}
				
				value += restore;
				if(value > max)
				{
					value = max;
				}
				
				this.ShieldValue[playerid] = value;
				this.CooldownTime[playerid] += interval;
			}
		}
		
		return true;
	}
	
	JockeyRideDamageDelayFix = "JockeyRideDamageDelayFix" in getroottable()
}

::ShieldMechanismEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
    {
		ShieldMechanism.LoadSettings();
		ShieldMechanism.LoadPhrases();
		
		TimerLib.AddTimerByName("ShieldMechanism_UpdateShieldValue", 0.01, ::ShieldMechanism.UpdateShieldValue.bindenv(::ShieldMechanism), null, TIMER_REPEAT);
		
		ShieldMechanismEvents.OnGameEvent_round_start_post_nav = function (params){}
    }
	
	OnGameEvent_player_bot_replace = function (params)
    {
		local player = params.player;
		local bot = params.bot;
		
		if(player in this.ShieldValue)
		{
			this.ShieldValue[bot] <- this.ShieldValue[player];
			delete this.ShieldValue[player];
		}
		
		if(player in this.CooldownTime)
		{
			this.CooldownTime[bot] <- this.CooldownTime[player];
			delete this.CooldownTime[player];
		}
		
		if(player in this.IsInit)
		{
			this.IsInit[bot] <- this.IsInit[player];
			delete this.IsInit[player];
		}
		
		if(player in this.LastPos)
		{
			this.LastPos[bot] <- this.LastPos[player];
			delete this.LastPos[player];
		}
    }.bindenv(::ShieldMechanism)
	
	OnGameEvent_bot_player_replace = function (params)
    {
		local player = params.player;
		local bot = params.bot;
		
		if(bot in this.ShieldValue)
		{
			this.ShieldValue[player] <- this.ShieldValue[bot];
			delete this.ShieldValue[bot];
		}
		
		if(bot in this.CooldownTime)
		{
			this.CooldownTime[player] <- this.CooldownTime[bot];
			delete this.CooldownTime[bot];
		}
		
		if(bot in this.IsInit)
		{
			this.IsInit[player] <- this.IsInit[bot];
			delete this.IsInit[bot];
		}
		
		if(bot in this.LastPos)
		{
			this.LastPos[player] <- this.LastPos[bot];
			delete this.LastPos[bot];
		}
    }.bindenv(::ShieldMechanism)
	
	OnGameEvent_player_death = function (params)
    {
		if(this.Settings.RestoreMethod != 3)
			return;
		if(!("attacker" in params))
			return;
		
		local Player = "userid" in params ? GetPlayerFromUserID(params.userid) : null;
		if(Player && Player.IsSurvivor())
		{
			return;
		}
		
		local value = this.Settings.RestoreValue;
		
		if(value <= 0)
		{
			local InfectedType;
			if(Player)
			{
				InfectedType = Player.GetZombieType();
			}
			else
			{
				Player = EntIndexToHScript(params.entityid);
				if(!Player)
					return;
				if(Player.GetClassname() == "witch")
				{
					InfectedType = 7;
					if(Player.ValidateScriptScope())
					{
						local Scope = Player.GetScriptScope();
						if("ShieldMechanism_HasKilled" in Scope)
							return;
						Scope.ShieldMechanism_HasKilled <- true;
					}
				}
				else
				{
					InfectedType = 0;
				}
			}
			
			local names = ["Common", "Smoker", "Boomer", "Hunter", "Spitter", "Jockey", "Charger", "Witch", "Tank"];
			local name = InfectedType in names ? names[InfectedType] : null;
			
			if(!name)
				return;
			
			if(name in this.Settings.RestoreValueInfKilled)
			{
				local tbl = this.Settings.RestoreValueInfKilled[name];
				local damagetype = params.type;
				
				if(damagetype & DMG_BULLET)
				{
					if("General" in tbl)
					{
						value = tbl.General;
					}
				}
				else if(damagetype & DMG_BLAST)
				{
					if("Explosion" in tbl)
					{
						value = tbl.Explosion;
					}
				}
				else if(damagetype & DMG_BURN)
				{
					if("Burn" in tbl)
					{
						value = tbl.Burn;
					}
				}
				else if(damagetype & DMG_MELEE)
				{
					if("Melee" in tbl)
					{
						value = tbl.Melee;
					}
				}
				else if(damagetype & DMG_DISSOLVE)
				{
					if("Chainsaw" in tbl)
					{
						value = tbl.Chainsaw;
					}
				}
				else
				{
					if("General" in tbl)
					{
						value = tbl.General;
					}
				}
			}
			
			if(value <= 0)
				return;
		}
		
		local attackerid = params.attacker;
		local Attacker = GetPlayerFromUserID(attackerid);
		if(!Attacker)
			return;
		
		if(!(attackerid in this.ShieldValue))
		{
			this.ShieldValue[attackerid] <- this.Settings.MaxValue;
		}
		
		this.ShieldValue[attackerid] += value;
		if(this.ShieldValue[attackerid] > this.Settings.MaxValue)
		{
			this.ShieldValue[attackerid] = this.Settings.MaxValue;
		}
    }.bindenv(::ShieldMechanism)
}

__CollectEventCallbacks(::ShieldMechanismEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.ShieldMechanism <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(DamageType == 0 || Damage < 1.0)
		return;
	if(Victim.IsIncapacitated())
		return;
	
	if(this.JockeyRideDamageDelayFix)
	{
		if(::JockeyRideDamageDelayFix.AllowDamage.rawin(VictimID))
		{
			if(!::JockeyRideDamageDelayFix.AllowDamage[VictimID])
				return;
		}
	}
	
	if(!(VictimID in this.ShieldValue))
	{
		this.ShieldValue[VictimID] <- this.Settings.MaxValue;
		this.MaxPrinted[VictimID] <- true;
	}
	
	if(this.Settings.AttackedCooldown > 0.0)
	{
		this.CooldownTime[VictimID] <- Time() + this.Settings.AttackedCooldown;
		this.IsInit[VictimID] <- false;
	}
	
	local shield = this.ShieldValue[VictimID];
	if(shield <= 0)
		return;
	
	local decrease = -1;
	
	if(AttackerPlayer)
	{
		switch(AttackerPlayer.GetZombieType())
		{
			case 1:
			{
				if("Smoker" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Smoker;
				}
				break;
			}
			case 2:
			{
				if("Boomer" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Boomer;
				}
				break;
			}
			case 3:
			{
				if("Boomer" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Hunter;
				}
				break;
			}
			case 4:
			{
				if("Spitter" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Spitter;
				}
				break;
			}
			case 5:
			{
				if("Jockey" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Jockey;
				}
				break;
			}
			case 6:
			{
				if("Charger" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Charger;
				}
				break;
			}
			case 8:
			{
				if("Tank" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Tank;
				}
				break;
			}
			default:
			{
				if("Weapons" in this.Settings.Decrease)
				{
					if(this.Settings.Decrease.Weapons)
					{
						if(Weapon)
						{
							local name = Weapon.GetClassname();
							if(name in this.Settings.Decrease.Weapons)
							{
								decrease = this.Settings.Decrease.Weapons[name];
								break;
							}
						}
						
						if(Inflictor)
						{
							local name = Inflictor.GetClassname();
							if(name in this.Settings.Decrease.Weapons)
							{
								decrease = this.Settings.Decrease.Weapons[name];
								break;
							}
						}
						
						if(decrease < 0)
						{
							if("general" in this.Settings.Decrease.Weapons)
							{
								decrease = this.Settings.Decrease.Weapons.general;
								break;
							}
						}
					}
				}
				break;
			}
		}
	}
	else if(AttackerEntity)
	{
		switch(AttackerEntity.GetClassname())
		{
			case "witch":
			{
				if("Witch" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Witch;
				}
				break;
			}
			case "infected":
			{
				if("Common" in this.Settings.Decrease)
				{
					decrease = this.Settings.Decrease.Common;
				}
				break;
			}
		}
	}
	
	if(decrease < 0)
		return;
	
	shield -= decrease;
	if(shield < 0)
	{
		if(this.Settings.RequireSufficient == 1)
		{
			return;
		}
		else
		{
			damagetable.DamageDone *= (-shield.tofloat())/decrease.tofloat();
		}
		
		shield = 0;
	}
	else
	{
		damagetable.DamageDone = 0.0;
	}
	
	if(shield > this.Settings.MaxValue)
		shield = this.Settings.MaxValue;
	
	this.ShieldValue[VictimID] = shield;
	
	if(this.Settings.Hint & 1 && !IsPlayerABot(Victim))
	{
		local print_pos;
		if(this.Settings.HintPos == 1)
		{
			print_pos = HUD_PRINTTALK;
		}
		else
		{
			print_pos = HUD_PRINTCENTER;
		}
		
		local lan = Convars.GetClientConvarValue("cl_language", Victim.GetEntityIndex());
		local text = ::PrintLib.FormatPhraseEx(lan, this.Phrases.Shield, shield, this.Settings.MaxValue);
		
		ClientPrint(Victim, print_pos, text);
	}
}.bindenv(::ShieldMechanism)

::EventLib.OnChatTriggers.Player.ShieldMechanism <- function(Player, PlayerID, args, length, text)
{
	local cmd = args[0].tolower();
	if(cmd == this.Settings.HintCmd)
	{
		if(!(PlayerID in this.ShieldValue))
		{
			this.ShieldValue[PlayerID] <- this.Settings.MaxValue;
			this.MaxPrinted[PlayerID] <- true;
		}
		
		local print_pos;
		if(this.Settings.HintPos == 1)
		{
			print_pos = HUD_PRINTTALK;
		}
		else
		{
			print_pos = HUD_PRINTCENTER;
		}
		
		local lan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
		local text = ::PrintLib.FormatPhraseEx(lan, this.Phrases.Shield, this.ShieldValue[PlayerID], this.Settings.MaxValue);
		
		ClientPrint(Player, print_pos, text);
	}
}.bindenv(::ShieldMechanism)

::EventLib.OnConsoleCommand.Player.ShieldMechanism <- function(Player, PlayerID, args, length, arg)
{
	local cmd = args[0].tolower();
	if(cmd == this.Settings.HintCmd)
	{
		if(!(PlayerID in this.ShieldValue))
		{
			this.ShieldValue[PlayerID] <- this.Settings.MaxValue;
			this.MaxPrinted[PlayerID] <- true;
		}
		
		if(Player.ValidateScriptScope())
		{
			local Scope = Player.GetScriptScope();
			if("ShieldMechanism_cmd" in Scope)
			{
				return;
			}
			
			Scope.ShieldMechanism_cmd <- true;
			DoEntFire("!self", "RunScriptCode", "this.ShieldMechanism_cmd <- true; delete this.ShieldMechanism_cmd", 0.2, null, Player);
		}
		
		local print_pos;
		if(this.Settings.HintPos == 1)
		{
			print_pos = HUD_PRINTTALK;
		}
		else
		{
			print_pos = HUD_PRINTCENTER;
		}
		
		local lan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
		local text = ::PrintLib.FormatPhraseEx(lan, this.Phrases.Shield, this.ShieldValue[PlayerID], this.Settings.MaxValue);
		
		ClientPrint(Player, print_pos, text);
	}
}.bindenv(::ShieldMechanism)