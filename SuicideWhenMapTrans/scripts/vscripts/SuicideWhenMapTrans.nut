/*
	Suicide When Map Transitions by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("PrintLib/PrintLib");
IncludeScript("WeaponLib/WeaponLib");
IncludeScript("CacheLib/IsFirstRound");
IncludeScript("EventLib/OnChatTriggers");

if (!("SuicideWhenMapTransCache" in getroottable()))
{
	::SuicideWhenMapTransCache <- {Inv = {}}
	RestoreTable("SWMT_InvTable", SuicideWhenMapTransCache.Inv);
	
	if(SuicideWhenMapTransCache.Inv == null)
		SuicideWhenMapTransCache.Inv = {}
}

::SuicideWhenMapTrans <-
{
	Settings = 
	{
		SearchTarget = 1
		SkipHealing = true
		Threshold = 50
		ThresholdTemp = 0
		cmd_suicide = "zs,killme,zsd,zds"
		cmd_incap = ""
		cmd_reg = "autozs,autokill"
	}
	
	RegPlayers = {}
	HasKilled = {}
	IsLoaded = {}
	
	Phrases = 
	{
		Register = 
		{
			english = "{orange}Suicede{default}: Registered on the suicide list successfully!"
			tchinese = "{orange}Suicede{default}: 成功登錄至自殺表!"
			schinese = "{orange}Suicede{default}: 成功登录到自杀表!"
		}
		Remove =
		{
			english = "{orange}Suicede{default}: Removed registration on the suicide list successfully!"
			tchinese = "{orange}Suicede{default}: 成功移除自殺表中的登錄!"
			schinese = "{orange}Suicede{default}: 成功移除自杀表中的登录!"
		}
		Disallow =
		{
			english = "{orange}Suicede{default}: Disallow suicide!"
			tchinese = "{orange}Suicede{default}: 禁止自殺!"
			schinese = "{orange}Suicede{default}: 禁止自殺!"
		}
	}
	
	function LoadSettings()
	{
		local table = HelperLib.LoadTable("SuicideWhenMapTrans/Settings", SuicideWhenMapTrans.Settings.len());
		
		if(table == null)
		{
			local Array = 
			[
				"SearchTarget = 1"
				"SkipHealing = true"
				"Threshold = 50"
				"ThresholdTemp = 0"
				"cmd_suicide = \"zs,killme,zsd,zds\""
				"cmd_incap = \"\""
				"cmd_reg = \"autozs,autokill\""
			]
			
			HelperLib.SaveTable("SuicideWhenMapTrans/Settings", SuicideWhenMapTrans.Settings, Array);
		}
		else
		{
			foreach(setting, val in table)
			{
				if (setting in SuicideWhenMapTrans.Settings)
					SuicideWhenMapTrans.Settings[setting] = val;
			}
		}
		
		SuicideWhenMapTrans.Settings.cmd_suicide = SuicideWhenMapTrans.Settings.cmd_suicide.tolower();
		SuicideWhenMapTrans.Settings.cmd_incap = SuicideWhenMapTrans.Settings.cmd_incap.tolower();
		SuicideWhenMapTrans.Settings.cmd_reg = SuicideWhenMapTrans.Settings.cmd_reg.tolower();
		
		local Commands = split(SuicideWhenMapTrans.Settings.cmd_suicide, ",");
		SuicideWhenMapTrans.Settings.cmd_suicide = [];
		foreach(idx, cmd in Commands)
		{
			if (cmd == null || cmd == "" || cmd == " ")
				continue;
			SuicideWhenMapTrans.Settings.cmd_suicide.append(cmd);
		}
		Commands = split(SuicideWhenMapTrans.Settings.cmd_incap, ",");
		SuicideWhenMapTrans.Settings.cmd_incap = [];
		foreach(idx, cmd in Commands)
		{
			if (cmd == null || cmd == "" || cmd == " ")
				continue;
			SuicideWhenMapTrans.Settings.cmd_incap.append(cmd);
		}
		Commands = split(SuicideWhenMapTrans.Settings.cmd_reg, ",");
		SuicideWhenMapTrans.Settings.cmd_reg = [];
		foreach(idx, cmd in Commands)
		{
			if (cmd == null || cmd == "" || cmd == " ")
				continue;
			SuicideWhenMapTrans.Settings.cmd_reg.append(cmd);
		}
		
		delete LoadSettings;
	}
	
	function LoadRegPlayers()
	{
		local table = HelperLib.LoadList("SuicideWhenMapTrans/RegPlayers.txt");
		
		if (table == null)
		{
			StringToFile("SuicideWhenMapTrans/RegPlayers.txt", "STEAM_1:0:56199937 //skysky199\n");
			table = HelperLib.LoadList("SuicideWhenMapTrans/RegPlayers.txt");
		}
		
		SuicideWhenMapTrans.RegPlayers <- table;
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/SuicideWhenMapTrans");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/SuicideWhenMapTrans", SuicideWhenMapTrans.Phrases);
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
	
	function HasRegistered(Player)
	{
		local steamid = Player.GetNetworkIDString();
		if (!steamid)
			return false;

		if (steamid in SuicideWhenMapTrans.RegPlayers)
			return true;
		return false;
	}
	
	function GetMeetReqSurvivor()
	{
		local AliveSurvivors = HelperLib.GetAliveSurvivors();
		
		if (AliveSurvivors.len() <= 1)
			return null;
			
		local TempPlayer = null;
		
		foreach(player in AliveSurvivors)
		{
			if (player.GetEntityIndex() in SuicideWhenMapTrans.HasKilled)
				continue;
			
			if (!IsPlayerABot(player) && (SuicideWhenMapTrans.Settings.SearchTarget == 1 && !HasRegistered(player) || SuicideWhenMapTrans.Settings.SearchTarget == 0))
				continue;
			if (SuicideWhenMapTrans.Settings.SkipHealing && HelperLib.GetCurrentUseAction(player) == UseAction_Healing)
				continue;
				
			local CharName = GetCharacterDisplayName(player);
			
			if (player.IsIncapacitated())
				return player;
				
			local Health = player.GetHealth();
			
			if (SuicideWhenMapTrans.Settings.ThresholdTemp > 0 && Health >= 40 && (floor(player.GetHealthBuffer())) > SuicideWhenMapTrans.Settings.ThresholdTemp)
				continue;
				
			if (Health <= SuicideWhenMapTrans.Settings.Threshold)
			{
				if (TempPlayer != null)
				{
					local TPHealth = TempPlayer.GetHealth();
					local TPTempHealth = TempPlayer.GetHealthBuffer();
					local PHealth = player.GetHealth();
					local PTempHealth = player.GetHealthBuffer();
					
					if(!HelperLib.IsLastStrike(TempPlayer) && HelperLib.IsLastStrike(player) && HelperLib.GetMaxIncapCount() > 1)
						TempPlayer = player;
					else if (TPHealth == 1 && PHealth == 1 && HelperLib.GetReviveCount(TempPlayer) < HelperLib.GetReviveCount(player))
						TempPlayer = player;
					else if (TPHealth > PHealth)
						TempPlayer = player;
					else if (TPHealth == PHealth && TPTempHealth > PTempHealth)
						TempPlayer = player;
				}
				else
					TempPlayer = player;
			}
		}
		return TempPlayer;
	}
	
	Command =
	{
		Suicide = function (player)
		{
			if (HelperLib.IsSurvivorInEndArea(player) && (HelperLib.GetAliveSurvivorHumans().len() <= 1))
			{
				PrintLib.TPrintToChatEx(0.1, player, SuicideWhenMapTrans.Phrases.Disallow);
				return;
			}
			
			if (SuicideWhenMapTransCache.IsSMPluginEnable)
			{
				Convars.SetValue("swmt_kill", player.GetEntityIndex());
				Convars.SetValue("swmt_kill", 0);
			}
			else
			{
				local IsGod = Convars.GetFloat("god");
				Convars.SetValue("god", 0);
				
				local ReviveCount = HelperLib.GetReviveCount(player);
				
				HelperLib.KillPlayer(player);
				if(HelperLib.IsPlayerAlive(player))
				{
					if(player.IsSurvivor())
					{
						HelperLib.KillSurvivor(player);
						
						if(HelperLib.IsPlayerAlive(player))
							Player.SetReviveCount(ReviveCount);
					}
					else
						Player.SetReviveCount(ReviveCount);
				}
					
				if (IsGod)
					Convars.SetValue("god", 1);
			}
		}
		
		Incap = function (player)
		{
			if(player.IsIncapacitated() || player.IsDead() || player.IsDying() || !player.IsSurvivor() || HelperLib.IsLastStrike(player))
				return;
			
			local Health = player.GetHealth()+1 + player.GetHealthBuffer();
			
			player.TakeDamage(Health, 0, Entities.First());
			if(player.IsIncapacitated())
				return;
			
			Health = Convars.GetFloat("survivor_incap_health").tointeger();
			FireGameEvent("player_incapacitated_start", {userid = player.GetPlayerUserId(), attacker = 0, attackerentid = 0, weapon = " ", type = 0});
			NetProps.SetPropInt(player, "m_isIncapacitated", 1);
			player.SetHealth(Health);
			player.SetHealthBuffer(0.0);
			FireGameEvent("player_incapacitated", {userid = player.GetPlayerUserId(), attacker = 0, attackerentid = 0, weapon = " ", type = 0});
		}
		
		Reg = function (player)
		{
			if (IsPlayerABot(player))
				return;
			
			local steamid = player.GetNetworkIDString();
			local fileContents = FileToString("SuicideWhenMapTrans/RegPlayers.txt");
			local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
			local Text;
			
			if (SuicideWhenMapTrans.HasRegistered(player))
			{
				local RegPlayers = split(fileContents, "\r\n");
				local newfileContents = null;
				
				foreach (RegPlayer in RegPlayers)
				{
					if (RegPlayer == "\n" || RegPlayer.find(steamid) != null)
						continue;
					if (newfileContents == null)
						newfileContents = RegPlayer;
					else
						newfileContents += "\n" + RegPlayer;
				}
				
				fileContents = newfileContents;
			
				PrintLib.TPrintToChatEx(0.1, player, SuicideWhenMapTrans.Phrases.Remove);
			}
			else
			{
				if (fileContents == null || fileContents == "\n")
					fileContents = steamid + " //" + player.GetPlayerName();
				else
					fileContents += steamid + " //" + player.GetPlayerName();
				
				PrintLib.TPrintToChatEx(0.1, player, SuicideWhenMapTrans.Phrases.Register);
			}
			
			if (fileContents == null)
				StringToFile("SuicideWhenMapTrans/RegPlayers.txt", "\n");
			else
				StringToFile("SuicideWhenMapTrans/RegPlayers.txt", fileContents + "\n");
			
			SuicideWhenMapTrans.RegPlayers <- {};
			SuicideWhenMapTrans.LoadRegPlayers();
		}
	}
	
	GiveWeaponsDelay = function (player)
	{
		if(!player.IsValid())
			return false;
		if(player.IsDead() || player.IsDying())
			return false;
			
		local InvTable = this.Cache.Inv;
		local CharName = GetCharacterDisplayName(player);
		
		if (!(CharName in InvTable) || (CharName in this.IsLoaded))
			return false;
		
		local Inventory = {};
		GetInvTable(player, Inventory);
		foreach(slot, wep in Inventory)
		{
			::HelperLib.DropItemNoFireEvents(player, wep.GetClassname());
			wep.Kill();
		}
		
		local weapon = null;
		local GetSlotNum = function(s)
		{
			switch(s)
			{
				case "slot0": return 0;
				case "slot1": return 1;
				case "slot2": return 2;
				case "slot3": return 3;
				case "slot4": return 4;
				case "slot5": return 5;
			}
			return -1;
		}
		
		foreach(slot, tbl in InvTable[CharName])
		{
			if(tbl.isdual > 0)
				player.GiveItemWithSkin(tbl.name, tbl.skin);
			player.GiveItemWithSkin(tbl.name, tbl.skin);
			
			weapon = ::HelperLib.GetPlayerWeaponSlot(player, GetSlotNum(slot));
			if(!weapon)
				continue;
			
			if(tbl.clip1 >= 0)
				weapon.SetClip1(tbl.clip1);
			if(tbl.clip2 >= 0)
				weapon.SetClip2(tbl.clip2);
			if(tbl.ammo >= 0)
				::HelperLib.SetReserveAmmo(weapon, tbl.ammo, player);
			if(tbl.upgrade >= 0)
			{
				::HelperLib.SetUpgrade(weapon, tbl.upgrade);
				if(tbl.upgrade & 3)
					::HelperLib.SetUpgradeAmmoLoaded(weapon, tbl.upgradeloaded);
				else
					::HelperLib.SetUpgradeAmmoLoaded(weapon, 0);
			}
		}
		
		Inventory = {};
		GetInvTable(player, Inventory);
		if("slot1" in Inventory)
			player.SwitchToItem(Inventory.slot1.GetClassname());
		else if("slot0" in Inventory)
			player.SwitchToItem(Inventory.slot0.GetClassname());
		else if("slot2" in Inventory)
			player.SwitchToItem(Inventory.slot2.GetClassname());
		else if("slot3" in Inventory)
			player.SwitchToItem(Inventory.slot3.GetClassname());
		else if("slot4" in Inventory)
			player.SwitchToItem(Inventory.slot4.GetClassname());
		
		this.IsLoaded[CharName] <- true;
	}
	
	SaveWeaponsDelay = function (args)
	{
		local InvTable = {};
		RestoreTable("SWMT_InvTable", InvTable);
		if(InvTable == null)
			InvTable = {};
		
		local Ammo = args.ammo;
		local Inventory = args.inv;
		local CharName = args.char;
		local IsDual = args.isdual;
		
		InvTable[CharName] <- {};
		
		foreach(slot, wep in Inventory)
		{
			if(!wep.IsValid())
				continue;
			
			local name = wep.GetClassname();
			if (name == "weapon_melee")
			{
				name = ::WeaponLib.GetMeleeName(wep);
				if (name == null)
					name = "tonfa";//For default game, riot is the only zombie that drops melee.
			}
			
			InvTable[CharName][slot] <- 
			{
				name = name
				clip1 = "Clip1" in wep ? wep.Clip1() : -1
				clip2 = "Clip2" in wep ? wep.Clip2() : -1
				ammo = slot in Ammo ? Ammo[slot] : -1
				upgrade = NetProps.HasProp(wep, "m_upgradeBitVec") ? NetProps.GetPropInt(wep, "m_upgradeBitVec") : -1
				upgradeloaded = NetProps.HasProp(wep, "m_nUpgradedPrimaryAmmoLoaded") ? NetProps.GetPropInt(wep, "m_nUpgradedPrimaryAmmoLoaded") : -1
				skin = NetProps.HasProp(wep, "m_nSkin") ? NetProps.GetPropInt(wep, "m_nSkin") : 0
				isdual = slot in IsDual ? IsDual[slot] : 0
			}
			
			wep.Kill();
		}
		
		SaveTable("SWMT_InvTable", InvTable);
	}
	
	Cache = ::SuicideWhenMapTransCache
	IsCoop = Director.GetGameModeBase() == "coop" || Director.GetGameModeBase() == "realism"
}

::SuicideWhenMapTransEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		if(Director.IsSessionStartMap())
			SuicideWhenMapTransCache.Inv <- {};
		
		SuicideWhenMapTrans.LoadSettings();
		SuicideWhenMapTrans.LoadPhrases();
		
		if(!("IsSMPluginEnable" in SuicideWhenMapTransCache))
		{
			if(Convars.GetStr("swmt_kill") == null)
			{
				SuicideWhenMapTransCache.IsSMPluginEnable <- false;
			}
			else
			{
				SuicideWhenMapTransCache.IsSMPluginEnable <- true;
				Convars.SetValue("swmt_kill", 0);
			}
		}
		
		if(SuicideWhenMapTrans.IsCoop)
		{
			SuicideWhenMapTrans.LoadRegPlayers();
			
			if (!CacheLib.IsFirstRound)
			{
				SuicideWhenMapTransEvents.OnGameEvent_player_team = function (params){};
				
				foreach(survivor in HelperLib.GetAliveSurvivors())
				{
					TimerLib.AddTimerByName("SWMT_GiveWeaponsDelay" + survivor.GetPlayerUserId().tostring(), 0.5, SuicideWhenMapTrans.GiveWeaponsDelay.bindenv(::SuicideWhenMapTrans), survivor);
				}
			}
		}
		else
		{
			delete ::SuicideWhenMapTransEvents;
			delete SuicideWhenMapTrans.HasRegistered;
			delete SuicideWhenMapTrans.GetMeetReqSurvivor;
			delete SuicideWhenMapTrans.GiveWeaponsDelay;
			delete SuicideWhenMapTrans.SaveWeaponsDelay;
			
			return;
		}
		
		SuicideWhenMapTransEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_player_transitioned = function (params)
	{
		if(!this.IsCoop)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
			::TimerLib.AddTimerByName("SWMT_GiveWeaponsDelay" + params.userid.tostring(), 0.5, this.GiveWeaponsDelay.bindenv(this), Player);
	}.bindenv(::SuicideWhenMapTrans)
	
	OnGameEvent_player_team = function (params)
	{
		if(!this.IsCoop)
			return;
		
		if(Time() >= 30.0)
		{
			SuicideWhenMapTransEvents.OnGameEvent_player_team = function (params){};
			return;
		}
		
		if(params.isbot || params.team != 2)
			return;
		
		local Player = GetPlayerFromUserID(params.userid);
		if(Player)
			::TimerLib.AddTimerByName("SWMT_GiveWeaponsDelay" + params.userid.tostring(), 0.5, this.GiveWeaponsDelay.bindenv(this), Player);
	}.bindenv(::SuicideWhenMapTrans)
	
    OnGameEvent_map_transition = function (params)
    {
		if(!this.IsCoop)
			return;
		
		local IsGod = Convars.GetFloat("god");
		Convars.SetValue("god", 0);
		local player;
		local revive_health = Convars.GetFloat("survivor_revive_health");
		
		foreach(survivor in ::HelperLib.GetAliveSurvivors())
		{
			if(survivor.IsIncapacitated())
			{
				NetProps.SetPropInt(survivor, "m_isIncapacitated", 0);
				survivor.SetHealth(1);
				survivor.SetHealthBuffer(revive_health);
			}
		}
		
		local CharName, Inventory, IsDual, Ammo, ReviveCount;
		
		while((player = this.GetMeetReqSurvivor()) != null)
		{
			CharName = GetCharacterDisplayName(player);
			Inventory = {};
			GetInvTable(player, Inventory);
			IsDual = {};
			Ammo = {};
			
			if("Held" in Inventory)
				delete Inventory.Held;
			
			foreach(slot, wep in Inventory)
			{
				if(NetProps.HasProp(wep, "m_iPrimaryAmmoType"))
				{
					Ammo[slot] <- ::HelperLib.GetReserveAmmo(wep, player);
				}
				if(NetProps.HasProp(wep, "m_isDualWielding"))
				{
					IsDual[slot] <- NetProps.GetPropInt(wep, "m_isDualWielding");
					NetProps.SetPropInt(wep, "m_isDualWielding", 0);
				}
				
				::HelperLib.DropItemNoFireEvents(player, wep.GetClassname());
				NetProps.SetPropInt(wep, "m_fEffects", NetProps.GetPropInt(wep, "m_fEffects") | 32);
				NetProps.SetPropInt(wep, "m_CollisionGroup", COLLISION_GROUP_DEBRIS);
			}
			
			player.GiveItemWithSkin("weapon_pistol", 0);
			
			::TimerLib.AddTimer(0.1, this.SaveWeaponsDelay.bindenv(this), {inv = Inventory, char = CharName, isdual = IsDual, ammo = Ammo});
			
			if (this.Cache.IsSMPluginEnable)
				Convars.SetValue("swmt_kill", player.GetEntityIndex());
			else
			{
				ReviveCount = ::HelperLib.GetReviveCount(player);
				::HelperLib.KillPlayer(player);
				if(::HelperLib.IsPlayerAlive(player))
				{
					::HelperLib.KillSurvivor(player);
					
					if(::HelperLib.IsPlayerAlive(player))
						Player.SetReviveCount(ReviveCount);
				}
			}
			
			this.HasKilled[player.GetEntityIndex()] <- true;
		}
		
		if (IsGod)
			Convars.SetValue("god", IsGod);
    }.bindenv(::SuicideWhenMapTrans)
}

__CollectEventCallbacks(::SuicideWhenMapTransEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnChatTriggers.Player.SuicideWhenMapTrans <- function(Player, PlayerID, args, length, Text)
{
	local cmd = args[0].tolower();
	if(this.Settings.cmd_suicide.find(cmd) != null)
		this.Command.Suicide(Player);
	else if(this.Settings.cmd_incap.find(cmd) != null)
		this.Command.Incap(Player);
	else if (this.Settings.cmd_reg.find(cmd) != null)
		this.Command.Reg(Player);
}.bindenv(::SuicideWhenMapTrans)