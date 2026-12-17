/*
	Friendly Fire Display In Chat by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnDeath");
IncludeScript("EventLib/OnChatTriggers");

::FFDisplayInChat <-
{
	Phrases = 
	{
		Kill = 
		{
			english = "You did {olive}%d{default} damage and killed {lightgreen}{1}{default}."
			tchinese = "你對 {lightgreen}{1}{default} 造成了 {olive}%d{default} 點傷害並殺了他"
			schinese = "你对 {lightgreen}{1}{default} 造成了 {olive}%d{default} 点伤害并杀了他"
		}
		Kill_Victim = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage and killed you."
			tchinese = "{lightgreen}%s{default} 對你造成了 {olive}%d{default} 點傷害並殺了你"
			schinese = "{lightgreen}%s{default} 对你造成了 {olive}%d{default} 点伤害并杀了你"
		}
		Kill_Team = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage and killed {lightgreen}{1}{default}."
			tchinese = "{lightgreen}%s{default} 對 {lightgreen}{1}{default} 造成了 {olive}%d{default} 點傷害並殺了他"
			schinese = "{lightgreen}%s{default} 对 {lightgreen}{1}{default} 造成了 {olive}%d{default} 点伤害并杀了他"
		}
		KillSelf = 
		{
			english = "You did {olive}%d{default} damage to self and died."
			tchinese = "你對自己造成了 {olive}%d{default} 點傷害並死亡"
			schinese = "你对自己造成了 {olive}%d{default} 点伤害并死亡"
		}
		KillSelf_Team = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage to self and died."
			tchinese = "{lightgreen}%s{default} 對自己造成了 {olive}%d{default} 點傷害並死亡"
			schinese = "{lightgreen}%s{default} 对自己造成了 {olive}%d{default} 点伤害并死亡"
		}
		Incap = 
		{
			english = "You did {olive}%d{default} damage and incapacitated {lightgreen}{1}{default}."
			tchinese = "你對 {lightgreen}{1}{default} 造成了 {olive}%d{default} 點傷害並讓他倒地"
			schinese = "你对 {lightgreen}{1}{default} 造成了 {olive}%d{default} 点伤害并让他倒地"
		}
		Incap_Victim = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage and incapacitated you."
			tchinese = "{lightgreen}%s{default} 對你造成了 {olive}%d{default} 點傷害並讓你倒地"
			schinese = "{lightgreen}%s{default} 对你造成了 {olive}%d{default} 点伤害并让你倒地"
		}
		Incap_Team = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage and incapacitated {lightgreen}{1}{default}."
			tchinese = "{lightgreen}%s{default} 對 {lightgreen}{1}{default} 造成了 {olive}%d{default} 點傷害並讓他倒地"
			schinese = "{lightgreen}%s{default} 对 {lightgreen}{1}{default} 造成了 {olive}%d{default} 点伤害并让他倒地"
		}
		IncapSelf = 
		{
			english = "You did {olive}%d{default} damage to self and incapacitated."
			tchinese = "你對自己造成了 {olive}%d{default} 點傷害並倒地"
			schinese = "你对自己造成了 {olive}%d{default} 点伤害并倒地"
		}
		IncapSelf_Team = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage to self and incapacitated."
			tchinese = "{lightgreen}%s{default} 對自己造成了 {olive}%d{default} 點傷害並倒地"
			schinese = "{lightgreen}%s{default} 对自己造成了 {olive}%d{default} 点伤害并倒地"
		}
		Damage_Team = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage to {lightgreen}{1}{default}."
			tchinese = "{lightgreen}%s{default} 對 {lightgreen}{1}{default} 造成了 {olive}%d{default} 點傷害"
			schinese = "{lightgreen}%s{default} 对 {lightgreen}{1}{default} 造成了 {olive}%d{default} 点伤害"
		}
		DamageGive = 
		{
			english = "You did {olive}%d{default} damage to {lightgreen}{1}{default}."
			tchinese = "你對 {lightgreen}{1}{default} 造成了 {olive}%d{default} 點傷害"
			schinese = "你对 {lightgreen}{1}{default} 造成了 {olive}%d{default} 点伤害"
		}
		DamageTake = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage to you."
			tchinese = "{lightgreen}%s{default} 對你造成了 {olive}%d{default} 點傷害"
			schinese = "{lightgreen}%s{default} 对你造成了 {olive}%d{default} 点伤害"
		}
		DamageSelf = 
		{
			english = "You did {olive}%d{default} damage to yourself."
			tchinese = "你對自己造成了 {olive}%d{default} 點傷害"
			schinese = "你对自己造成了 {olive}%d{default} 点伤害"
		}
		DamageSelf_Team = 
		{
			english = "{lightgreen}%s{default} did {olive}%d{default} damage to self."
			tchinese = "{lightgreen}%s{default} 對自己造成了 {olive}%d{default} 點傷害"
			schinese = "{lightgreen}%s{default} 对自己造成了 {olive}%d{default} 点伤害"
		}
		
		Add = 
		{
			english = "{orange}FF Display{default}: Added your ID to the {orange}%s{default}!"
			tchinese = "{orange}FF Display{default}: 已加入你的ID到{orange}%s{default}中!"
			schinese = "{orange}FF Display{default}: 已加入你的ID到{orange}%s{default}中!"
		}
		Remove =
		{
			english = "{orange}FF Display{default}: Removed your ID from the {orange}%s{default}!"
			tchinese = "{orange}FF Display{default}: 已從{orange}%s{default}中移除你的ID!"
			schinese = "{orange}FF Display{default}: 已從{orange}%s{default}中移除你的ID!"
		}
		Blacklist =
		{
			english = "blacklist"
			tchinese = "黑名單"
			schinese = "黑名单"
		}
		Whitelist =
		{
			english = "whitelist"
			tchinese = "白名單"
			schinese = "白名单"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/FFDisplayInChat");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/FFDisplayInChat", Phrases);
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
				if(name != "Blacklist" && name != "Whitelist")
					Phrases[name][lang] = "\x01" + phrase;
			}
		}
		
		delete LoadPhrases;
	}
		
	Settings = 
	{
		BlacklistMode = true
		DisplayToAll = 0
	}
	
	PlayerList = {}
	
	DamageCache = {}
	LastHealth = {}
	HasIncappedPrinted = {}
	IncappedAttacker = {}
	KilledAttacker = {}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("FFDisplayInChat/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("FFDisplayInChat/Settings", FFDisplayInChat.Settings);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in FFDisplayInChat.Settings)
				{
					switch(value)
					{
						case true: case false:
						{
							FFDisplayInChat.Settings[setting] = value;
							break;
						}
						default:
						{
							FFDisplayInChat.Settings[setting] = value.tointeger();
							break;
						}
					}
				}
			}
		}
		
		delete LoadSettings;
	}
	
	function LoadPlayerList()
	{
		local fileContents;
		
		if (FFDisplayInChat.Settings.BlacklistMode)
			fileContents = FileToString("FFDisplayInChat/Blacklist.txt");
		else
			fileContents = FileToString("FFDisplayInChat/Whitelist.txt");
			
		if (fileContents == null)
		{
			StringToFile("FFDisplayInChat/Blacklist.txt", "\n");
			StringToFile("FFDisplayInChat/Whitelist.txt", "\n");
			return;
		}
		
		local ListPlayers = split(fileContents, "\r\n");
		
		foreach (Player in ListPlayers)
		{
			if (Player.find("//") != null)
			{
				Player = HelperLib.StringReplace(Player, "//" + ".*", "");
				Player = rstrip(Player);
			}
			if (Player.find("STEAM_0") != null)
				Player = HelperLib.StringReplace(Player, "STEAM_0", "STEAM_1");
			if (Player != "")
				FFDisplayInChat.PlayerList[Player] <- true;
		}
	}
	
	function Display(args)
	{
		local VictimID = args.VictimID;
		
		if(this.DamageCache.rawin(VictimID))
			delete this.DamageCache[VictimID];
		else
			return;
		
		local Victim = args.Victim;
		local Attacker = args.Attacker;
		
		if(!Victim.IsValid() || !Attacker.IsValid())
			return;
		
		local AttackerID = args.AttackerID;
		local Damage = args.Damage;
		local IsSelf = args.IsSelf;
		
		local IsIncappedAttacker;
		if(this.IncappedAttacker.rawin(VictimID))
			IsIncappedAttacker = (this.IncappedAttacker[VictimID] == Attacker);
		
		local IsKilledAttacker;
		if(this.KilledAttacker.rawin(VictimID))
			IsKilledAttacker = (this.KilledAttacker[VictimID] == Attacker);
		
		local IsVictimIncap = (IsIncappedAttacker && Victim.IsIncapacitated() && !(this.HasIncappedPrinted.rawin(VictimID)));
		local IsVictimDead = (IsKilledAttacker && (Victim.IsDead() || Victim.IsDying()));
		
		if(IsVictimIncap)
			this.HasIncappedPrinted[VictimID] <- true;
		if(IsVictimDead)
		{
			if(this.HasIncappedPrinted.rawin(VictimID))
				delete this.HasIncappedPrinted[VictimID];
		}
		
		if (IsSelf)
		{
			local AttackerName = Attacker.GetPlayerName();
			
			if (this.Settings.DisplayToAll >= 1)
			{
				foreach(human in ::HelperLib.GetHumans())
				{
					if(human == Victim)
						continue;
					if (this.Settings.BlacklistMode && ::HelperLib.IsIDInList(human, this.PlayerList))
						continue;
					if (!this.Settings.BlacklistMode && !::HelperLib.IsIDInList(human, this.PlayerList))
						continue;
					
					if(IsVictimDead)
					{
						::PrintLib.TPrintToChat(human, this.Phrases.KillSelf_Team, AttackerName, Damage);
					}
					else if(IsVictimIncap)
					{
						::PrintLib.TPrintToChat(human, this.Phrases.IncapSelf_Team, AttackerName, Damage);
					}
					else
					{
						::PrintLib.TPrintToChat(human, this.Phrases.DamageSelf_Team, AttackerName, Damage);
					}
				}
			}
			
			if(!IsPlayerABot(Victim))
			{
				if (this.Settings.BlacklistMode && ::HelperLib.IsIDInList(Victim, this.PlayerList))
					return;
				if (!this.Settings.BlacklistMode && !::HelperLib.IsIDInList(Victim, this.PlayerList))
					return;
				
				if(IsVictimDead)
				{
					::PrintLib.TPrintToChat(Victim, this.Phrases.KillSelf, Damage);
				}
				else if(IsVictimIncap)
				{
					::PrintLib.TPrintToChat(Victim, this.Phrases.IncapSelf, Damage);
				}
				else
				{
					::PrintLib.TPrintToChat(Victim, this.Phrases.DamageSelf, Damage);
				}
			}
		}
		else
		{
			local AttackerName = Attacker.GetPlayerName();
			local VictimName = Victim.GetPlayerName();
			
			if (this.Settings.DisplayToAll >= 2)
			{
				foreach(human in ::HelperLib.GetHumans())
				{
					if(human == Victim || human == Attacker)
						continue;
					if (this.Settings.BlacklistMode && ::HelperLib.IsIDInList(human, this.PlayerList))
						continue;
					if (!this.Settings.BlacklistMode && !::HelperLib.IsIDInList(human, this.PlayerList))
						continue;
						
					local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
					local Text;
					
					if(IsVictimDead)
					{
						Text = ::PrintLib.FormatPhrase(UserLan, this.Phrases.Kill_Team, AttackerName, Damage);
					}
					else if(IsVictimIncap)
					{
						Text = ::PrintLib.FormatPhrase(UserLan, this.Phrases.Incap_Team, AttackerName, Damage);
					}
					else
					{
						Text = ::PrintLib.FormatPhrase(UserLan, this.Phrases.Damage_Team, AttackerName, Damage);
					}
					
					Text = ::HelperLib.StringReplace(Text, "{1}", VictimName);
					ClientPrint(human, HUD_PRINTTALK, Text);
				}
			}
			
			local mute = false;
			
			if(!IsPlayerABot(Victim))
			{
				if (this.Settings.BlacklistMode && ::HelperLib.IsIDInList(Victim, this.PlayerList))
					mute = true;
				if (!this.Settings.BlacklistMode && !::HelperLib.IsIDInList(Victim, this.PlayerList))
					mute = true;
				
				if(!mute)
				{
					if(IsVictimDead)
					{
						::PrintLib.TPrintToChat(Victim, this.Phrases.Kill_Victim, AttackerName, Damage);
					}
					else if(IsVictimIncap)
					{
						::PrintLib.TPrintToChat(Victim, this.Phrases.Incap_Victim, AttackerName, Damage);
					}
					else
					{
						::PrintLib.TPrintToChat(Victim, this.Phrases.DamageTake, AttackerName, Damage);
					}
				}
			}
			
			mute = false;
			
			if(!IsPlayerABot(Attacker))
			{
				if (this.Settings.BlacklistMode && ::HelperLib.IsIDInList(Attacker, this.PlayerList))
					mute = true;
				if (!this.Settings.BlacklistMode && !::HelperLib.IsIDInList(Attacker, this.PlayerList))
					mute = true;
					
				if(!mute)
				{
					local UserLan = Convars.GetClientConvarValue("cl_language", Attacker.GetEntityIndex());
					local Text;
					
					if(IsVictimDead)
					{
						Text = ::PrintLib.FormatPhrase(UserLan, this.Phrases.Kill, Damage);
					}
					else if(IsVictimIncap)
					{
						Text = ::PrintLib.FormatPhrase(UserLan, this.Phrases.Incap, Damage);
					}
					else
					{
						Text = ::PrintLib.FormatPhrase(UserLan, this.Phrases.DamageGive, Damage);
					}
					
					Text = ::HelperLib.StringReplace(Text, "{1}", VictimName);
					ClientPrint(Attacker, HUD_PRINTTALK, Text);
				}
			}
		}
	}
}

::FFDisplayInChat.Display = ::FFDisplayInChat.Display.bindenv(::FFDisplayInChat);

::FFDisplayInChatEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		FFDisplayInChat.LoadSettings();
		FFDisplayInChat.LoadPlayerList();
		FFDisplayInChat.LoadPhrases();
		
		FFDisplayInChatEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_incapacitated_start = function (params)
	{
		local Victim = GetPlayerFromUserID(params.userid);
		if(!Victim)
			return;
		if(!Victim.IsSurvivor())
			return;
		
		if ("attacker" in params)
		{
			local Attacker = GetPlayerFromUserID(params.attacker);
			if(Attacker)
				this.IncappedAttacker[params.userid] <- Attacker;
			else
				this.IncappedAttacker[params.userid] <- null;
			
		}
		else
			this.IncappedAttacker[params.userid] <- null;
	}.bindenv(::FFDisplayInChat)
	
	OnGameEvent_revive_success = function (params)
	{
		local subject = params.subject;
		if(this.HasIncappedPrinted.rawin(subject))
			delete this.HasIncappedPrinted[subject];
	}.bindenv(::FFDisplayInChat)
	OnGameEvent_defibrillator_used = function (params)
	{
		local subject = params.subject;
		if(this.HasIncappedPrinted.rawin(subject))
			delete this.HasIncappedPrinted[subject];
	}.bindenv(::FFDisplayInChat)
}

__CollectEventCallbacks(::FFDisplayInChatEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnTakeDamage.Survivor.FFDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if(!DamageType)
		return;
	/*
	ForcePlayerSuicide does not invoke this event.
	if(DamageType == (DMG_PREVENT_PHYSICS_FORCE|DMG_NEVERGIB) && Victim == AttackerPlayer)//ForcePlayerSuicide
		return;
	*/
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	if("GetHealthBuffer" in Victim)
		this.LastHealth[VictimID] <- (Victim.GetHealth() + Victim.GetHealthBuffer());
	else
		this.LastHealth[VictimID] <- Victim.GetHealth();
}.bindenv(::FFDisplayInChat)

::EventLib.OnTakeDamage_Post.Survivor.FFDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!DamageType)
		return;
	/*
	ForcePlayerSuicide does not invoke this event.
	if(DamageType == (DMG_PREVENT_PHYSICS_FORCE|DMG_NEVERGIB) && Victim == AttackerPlayer)//ForcePlayerSuicide
		return;
	*/
	if(!AttackerPlayer)
		return;
	if(!AttackerPlayer.IsSurvivor())
		return;
	
	if (this.LastHealth.rawin(VictimID))
	{
		local last = this.LastHealth[VictimID];
		delete this.LastHealth[VictimID];
		
		local health = Victim.GetHealth();
		if("GetHealthBuffer" in Victim)
			health += Victim.GetHealthBuffer();
		
		if(health < 0.0)
			health = 0.0;
		
		if(health > last)
			Damage = last.tointeger();
		else if (last > 0.0)
			Damage = (last - health).tointeger();
		else
			Damage = 0;
	}
	else if (Damage > Victim.GetMaxHealth() && !Victim.IsIncapacitated())
		Damage = Victim.GetMaxHealth();
	
	if(!Damage)
		return;
	
	if(this.DamageCache.rawin(VictimID))
		this.DamageCache[VictimID] += Damage;
	else
		this.DamageCache[VictimID] <- Damage;
	
	::TimerLib.AddTimerByName("FFDIC_Display" + AttackerID.tostring() + VictimID.tostring(), 1.0, this.Display, {Victim = Victim, VictimID = VictimID, Attacker = AttackerPlayer, AttackerID = AttackerID, Damage = this.DamageCache[VictimID], IsSelf = (VictimID == AttackerID)});
}.bindenv(::FFDisplayInChat)

::EventLib.OnDeath.Survivor.FFDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if(!DamageType)
		return;
	if(DamageType == (DMG_PREVENT_PHYSICS_FORCE|DMG_NEVERGIB) && Victim == AttackerPlayer)//ForcePlayerSuicide
		return;
	
	this.KilledAttacker[VictimID] <- AttackerPlayer;
}.bindenv(::FFDisplayInChat)

::EventLib.OnChatTriggers.Player.FFDisplayInChat <- function(Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "ff")
	{
		local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
		local steamid = Player.GetNetworkIDString();
		local fileContents;
		local Text;
		local mode;
		
		if (this.Settings.BlacklistMode)
		{
			fileContents = FileToString("FFDisplayInChat/Blacklist.txt");
			if (UserLan in this.Phrases.Blacklist)
				mode = this.Phrases.Blacklist[UserLan];
			else 
				mode = this.Phrases.Blacklist.english;
		}
		else
		{
			fileContents = FileToString("FFDisplayInChat/Whitelist.txt");
			if (UserLan in this.Phrases.Whitelist)
				mode = this.Phrases.Whitelist[UserLan];
			else 
				mode = this.Phrases.Whitelist.english;
		}
		
		if (::HelperLib.IsIDInList(Player, this.PlayerList))
		{
			local ListPlayers = split(fileContents, "\r\n");
			local newfileContents = null;
			
			foreach (player in ListPlayers)
			{
				if (player == "\n" || player.find(steamid) != null)
					continue;
				if (newfileContents == null)
					newfileContents = player;
				else
					newfileContents += "\n" + player;
			}
			
			fileContents = newfileContents;
			
			if (UserLan in this.Phrases.Remove)
				Text = format(this.Phrases.Remove[UserLan], mode);
			else 
				Text = format(this.Phrases.Remove.english, mode);
			
			::PrintLib.TPrintToChatEx(0.1, Player, this.Phrases.Remove, mode);
		}
		else
		{
			if (fileContents == null || fileContents == "\n")
				fileContents = steamid + " //" + Player.GetPlayerName();
			else
				fileContents += "\n" + steamid + " //" + Player.GetPlayerName();
				
			if (UserLan in this.Phrases.Add)
				Text = format(this.Phrases.Add[UserLan], mode);
			else 
				Text = format(this.Phrases.Add.english, mode);
				
			::PrintLib.TPrintToChatEx(0.1, Player, this.Phrases.Add, mode);
		}
		
		if (fileContents != null)
		{
			if (this.Settings.BlacklistMode)
				StringToFile("FFDisplayInChat/Blacklist.txt", fileContents);
			else
				StringToFile("FFDisplayInChat/Whitelist.txt", fileContents);
		}
		else 
		{
			if (this.Settings.BlacklistMode)
				StringToFile("FFDisplayInChat/Blacklist.txt", "\n");
			else
				StringToFile("FFDisplayInChat/Whitelist.txt", "\n");
		}
		
		this.PlayerList.clear();
		this.LoadPlayerList();
	}
}.bindenv(::FFDisplayInChat)