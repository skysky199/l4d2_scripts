/*
	Damage Display In Chat by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("PrintLib/PrintLib");
IncludeScript("EventLib/OnSpawn");
IncludeScript("EventLib/OnTakeDamage");
IncludeScript("EventLib/OnTakeDamage_Post_Player");
IncludeScript("EventLib/OnTakeDamage_Post_Infected");
IncludeScript("EventLib/OnDeath");
IncludeScript("EventLib/OnChatTriggers");

::DamageDisplayInChat <-
{
	Phrases = 
	{
		Kill = 
		{
			english = "{lightgreen}%s{default} got killed by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 擊殺"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 击杀"
		}
		KillSelf = 
		{
			english = "{lightgreen}%s{default} committed suicide."
			tchinese = "{lightgreen}%s{default} 自殺了"
			schinese = "{lightgreen}%s{default} 自杀了"
		}
		BurnKill = 
		{
			english = "{lightgreen}%s{default} got burned by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 燒死"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 烧死"
		}
		ExplodeKill = 
		{
			english = "{lightgreen}%s{default} got blown up by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 炸死"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 炸死"
		}
		MeleeKill = 
		{
			english = "{lightgreen}%s{default} got slashed by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近戰擊殺"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近战击杀"
		}
		ShoveKill = 
		{
			english = "{lightgreen}%s{default} got shoved to death by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 推死"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 推死"
		}
		TeammateKill = 
		{
			english = "{lightgreen}%s{default} got betrayed by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 背刺"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 背刺"
		}
		HeadshotKill = 
		{
			english = "{lightgreen}%s{default} got headshot by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 爆頭擊殺"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 爆头击杀"
		}
		MeleeHeadshotKill = 
		{
			english = "{lightgreen}%s{default} got melee headshot by {lightgreen}%s{default}."
			tchinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近戰爆頭擊殺"
			schinese = "{lightgreen}%s{default} 被 {lightgreen}%s{default} 近战爆頭擊殺"
		}
		DamageKiller =
		{
			english = " ({olive}%d{default} dmg)"
			tchinese = " ({olive}%d{default} 傷)"
			schinese = " ({olive}%d{default} 伤)"
		}
		Begin =
		{
			english = "|| "
			tchinese = "|| "
			schinese = "|| "
		}
		Damage =
		{
			english = "{lightgreen}%s{default}: {olive}%d{default} dmg"
			tchinese = "{lightgreen}%s{default}: {olive}%d{default} 傷"
			schinese = "{lightgreen}%s{default}: {olive}%d{default} 伤"
		}
		Add = 
		{
			english = "{orange}Damage Display{default}: Added your ID to the {orange}%s{default}!"
			tchinese = "{orange}Damage Display{default}: 已加入你的ID到{orange}%s{default}中!"
			schinese = "{orange}Damage Display{default}: 已加入你的ID到{orange}%s{default}中!"
		}
		Remove =
		{
			english = "{orange}Damage Display{default}: Removed your ID from the {orange}%s{default}!"
			tchinese = "{orange}Damage Display{default}: 已從{orange}%s{default}中移除你的ID!"
			schinese = "{orange}Damage Display{default}: 已從{orange}%s{default}中移除你的ID!"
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
		local Table = HelperLib.LoadTable("Translations/DamageDisplayInChat");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/DamageDisplayInChat", Phrases);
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
		Overflow = false
		ShowSI = true
		ShowTank = true
		ShowWitch = true
		ShowKiller = false
		ShowSuicide = true
		Layout = 2
		Limit = 0
	}
	
	PlayerList = {}
	
	Player =
	{
		Damages = {}
		MaxHealth = {}
		LastHealth = {}
		LastAttacker = {}
		LastDamage = {}
		TotalDamage = {}
	}
	Entity = 
	{
		Damages = {}
		MaxHealth = {}
		LastHealth = {}
		LastAttacker = {}
		LastDamage = {}
		TotalDamage = {}
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("DamageDisplayInChat/Settings", DamageDisplayInChat.Settings.len());
		
		if (Table == null)
		{
			local Array = 
			[
				"BlacklistMode = true"
				"Overflow = false"
				"ShowSI = true"
				"ShowTank = true"
				"ShowWitch = true"
				"ShowKiller = false"
				"ShowSuicide = true"
				"Layout = 2"
				"Limit = 0"
			]
			HelperLib.SaveTable("DamageDisplayInChat/Settings", {}, Array);
		}
		else 
		{
			foreach(setting, value in Table)
			{
				if (setting in DamageDisplayInChat.Settings)
				{
					switch(value)
					{
						case true: case false:
						{
							DamageDisplayInChat.Settings[setting] = value;
							break;
						}
						default:
						{
							DamageDisplayInChat.Settings[setting] = value.tointeger();
							break;
						}
					}
				}
			}
		}
		
		if(!DamageDisplayInChat.Settings.ShowSI)
		{
			delete EventLib.OnSpawn.Specials.DamageDisplayInChat;
			delete EventLib.OnTakeDamage.Specials.DamageDisplayInChat;
			delete EventLib.OnTakeDamage_Post.Specials.DamageDisplayInChat;
			delete EventLib.OnDeath.Specials.DamageDisplayInChat;
		}
		if(!DamageDisplayInChat.Settings.ShowTank)
		{
			delete EventLib.OnSpawn.Tank.DamageDisplayInChat;
			delete EventLib.OnTakeDamage.Tank.DamageDisplayInChat;
			delete EventLib.OnTakeDamage_Post.Tank.DamageDisplayInChat;
			delete EventLib.OnDeath.Tank.DamageDisplayInChat;
		}
		if(!DamageDisplayInChat.Settings.ShowWitch)
		{
			delete EventLib.OnSpawn.Witch.DamageDisplayInChat;
			delete EventLib.OnTakeDamage.Witch.DamageDisplayInChat;
			delete EventLib.OnTakeDamage_Post.Witch.DamageDisplayInChat;
			delete EventLib.OnDeath.Witch.DamageDisplayInChat;
		}
		
		delete LoadSettings;
	}
	
	function LoadPlayerList()
	{
		local fileContents;
		
		if (DamageDisplayInChat.Settings.BlacklistMode)
			fileContents = FileToString("DamageDisplayInChat/Blacklist.txt");
		else
			fileContents = FileToString("DamageDisplayInChat/Whitelist.txt");
			
		if (fileContents == null)
		{
			StringToFile("DamageDisplayInChat/Blacklist.txt", "\n");
			StringToFile("DamageDisplayInChat/Whitelist.txt", "\n");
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
				DamageDisplayInChat.PlayerList[Player] <- true;
		}
	}
	
	function Display(player, VictimName, Attacker, AtkidArray, DmgArray, DmgType)
	{
		local FormatPhrase = ::PrintLib.FormatPhrase.bindenv(::PrintLib)
		local UserLan = Convars.GetClientConvarValue("cl_language", player.GetEntityIndex());
		local IsAttackerSurvivor;
		local IsAttackerSI;
		local AttackerName;
		
		if (Attacker)
		{
			IsAttackerSurvivor = Attacker.IsSurvivor();
			IsAttackerSI = (Attacker.GetZombieType() <= 8);
			AttackerName = Attacker.GetPlayerName();
		}
		else
		{
			IsAttackerSurvivor = false;
			IsAttackerSI = false;
			AttackerName = "Console";
		}
		
		local Text;
		
		if (AttackerName == VictimName)
			Text = FormatPhrase(UserLan, this.Phrases.KillSelf, VictimName);
		else if (IsAttackerSI)
			Text = FormatPhrase(UserLan, this.Phrases.TeammateKill, VictimName, AttackerName);
		else if (DmgType & DMG_BURN)
			Text = FormatPhrase(UserLan, this.Phrases.BurnKill, VictimName, AttackerName);
		else if ((DmgType & DMG_BLAST) && !(DmgType & DMG_BULLET))
			Text = FormatPhrase(UserLan, this.Phrases.ExplodeKill, VictimName, AttackerName);
		else if (DmgType & DMG_SLOWBURN)
		{
			if (DmgType & DMG_HEADSHOT)
				Text = FormatPhrase(UserLan, this.Phrases.MeleeHeadshotKill, VictimName, AttackerName);
			else
				Text = FormatPhrase(UserLan, this.Phrases.MeleeKill, VictimName, AttackerName);
		}
		else if (DmgType == DMG_CLUB && IsAttackerSurvivor)
			Text = FormatPhrase(UserLan, this.Phrases.ShoveKill, VictimName, AttackerName);
		else if (DmgType & DMG_HEADSHOT)
			Text = FormatPhrase(UserLan, this.Phrases.HeadshotKill, VictimName, AttackerName);
		else
			Text = FormatPhrase(UserLan, this.Phrases.Kill, VictimName, AttackerName);
			
		if (this.Settings.ShowKiller)
			Text += FormatPhrase(UserLan, this.Phrases.DamageKiller, DmgArray.pop());
		
		ClientPrint(player, HUD_PRINTTALK, Text);
		
		if (this.Settings.Layout <= 0)
			return;
		
		local count = 1;
		local Name;
		local len;
		local BeginText = FormatPhrase(UserLan, this.Phrases.Begin);
		Text = BeginText;
		
		local dmg_others = 0;
		
		if(this.Settings.Limit > 0)
		{
			len = DmgArray.len();
			while (len > this.Settings.Limit)
			{
				len--;
				dmg_others += DmgArray.remove(0);
				AtkidArray.remove(0);
			}
		}
		
		while (len = DmgArray.len())
		{
			local attacker = AtkidArray.pop();
			local damage = DmgArray.pop();
			
			count %= this.Settings.Layout;
			
			if (attacker)
			{
				Name = GetPlayerFromUserID(attacker);
				Name = Name.GetPlayerName();
			}
			else
				Name = "Console";
			
			Text += FormatPhrase(UserLan, this.Phrases.Damage, Name, damage);
			
			if (count && (len > 1 || dmg_others != 0))
			{
				Text += ", "
			}
			else
			{
				ClientPrint(player, HUD_PRINTTALK, Text);
				Text = BeginText;
			}
			
			count++;
		}
		
		if(dmg_others > 0)
		{
			Text += FormatPhrase(UserLan, this.Phrases.Damage, "Others", dmg_others);
			ClientPrint(player, HUD_PRINTTALK, Text);
		}
		else
		{
			if (Text != BeginText)
				ClientPrint(player, HUD_PRINTTALK, Text);
		}
	}
}

::DamageDisplayInChatEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		DamageDisplayInChat.LoadSettings();
		DamageDisplayInChat.LoadPlayerList();
		DamageDisplayInChat.LoadPhrases();
		
		DamageDisplayInChatEvents.OnGameEvent_round_start_post_nav = function (params){};
	}
	
	OnGameEvent_player_bot_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		foreach(victimid, attackerids in this.Player.Damages)
		{
			if(attackerids.rawin(player))
			{
				attackerids[bot] <- attackerids[player];
				delete attackerids[player];
			}
		}
		
		foreach(victimid, attackerid in this.Player.LastAttacker)
		{
			if(attackerid == player)
			{
				this.Player.LastAttacker[victimid] = bot;
			}
		}
		
		foreach(n, tbl in this.Player)
		{
			if(tbl.rawin(player))
			{
				tbl[bot] <- tbl[player];
				delete tbl[player];
			}
		}
		
		foreach(victimid, attackerids in this.Entity.Damages)
		{
			if(attackerids.rawin(player))
			{
				attackerids[bot] <- attackerids[player];
				delete attackerids[player];
			}
		}
		
		foreach(victimid, attackerid in this.Entity.LastAttacker)
		{
			if(attackerid == player)
			{
				this.Entity.LastAttacker[victimid] = bot;
			}
		}
	}.bindenv(::DamageDisplayInChat)
	OnGameEvent_bot_player_replace = function (params)
	{
		local player = params.player;
		local bot = params.bot;
		
		foreach(victimid, attackerids in this.Player.Damages)
		{
			if(attackerids.rawin(bot))
			{
				attackerids[player] <- attackerids[bot];
				delete attackerids[bot];
			}
		}
		
		foreach(victimid, attackerid in this.Player.LastAttacker)
		{
			if(attackerid == bot)
			{
				this.Player.LastAttacker[victimid] = player;
			}
		}
		
		foreach(n, tbl in this.Player)
		{
			if(tbl.rawin(bot))
			{
				tbl[player] <- tbl[bot];
				delete tbl[bot];
			}
		}
		
		foreach(victimid, attackerids in this.Entity.Damages)
		{
			if(attackerids.rawin(bot))
			{
				attackerids[player] <- attackerids[bot];
				delete attackerids[bot];
			}
		}
		
		foreach(victimid, attackerid in this.Entity.LastAttacker)
		{
			if(attackerid == bot)
			{
				this.Entity.LastAttacker[victimid] = player;
			}
		}
	}.bindenv(::DamageDisplayInChat)
}

__CollectEventCallbacks(::DamageDisplayInChatEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

::EventLib.OnSpawn.Specials.DamageDisplayInChat <- function(Player, PlayerID)
{
	this.Damages[PlayerID] <- {};
	this.LastDamage[PlayerID] <- 0;
	this.LastAttacker[PlayerID] <- 0;
	this.MaxHealth[PlayerID] <- 0;
	delete this.MaxHealth[PlayerID];
	this.TotalDamage[PlayerID] <- 0;
}.bindenv(::DamageDisplayInChat.Player)

::EventLib.OnSpawn.Tank.DamageDisplayInChat <- EventLib.OnSpawn.Specials.DamageDisplayInChat;
::EventLib.OnSpawn.Witch.DamageDisplayInChat <- EventLib.OnSpawn.Specials.DamageDisplayInChat.bindenv(::DamageDisplayInChat.Entity);

::EventLib.OnTakeDamage.Specials.DamageDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (!this.Damages.rawin(VictimID))
		return;
	
	local CurHealth = Victim.GetHealth();
	if (!this.LastHealth.rawin(VictimID))
	{
		this.MaxHealth[VictimID] <- CurHealth;
		this.LastHealth[VictimID] <- CurHealth;
	}
	
	if(this.LastHealth[VictimID] != CurHealth)
	{
		local Last = GetPlayerFromUserID(this.LastAttacker[VictimID]);
		local AtkerID = Last ? this.LastAttacker[VictimID] : 0;
		
		if(this.Damages[VictimID].rawin(AtkerID))
			this.Damages[VictimID][AtkerID] += this.LastHealth[VictimID] - CurHealth;
		else
			this.Damages[VictimID][AtkerID] <- this.LastHealth[VictimID] - CurHealth;
	}
	
	this.LastDamage[VictimID] = 0;
	this.LastHealth[VictimID] = CurHealth;
	this.LastAttacker[VictimID] = AttackerPlayer ? AttackerID : 0;
}.bindenv(::DamageDisplayInChat.Player)

::EventLib.OnTakeDamage.Tank.DamageDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Inflictor, Damage, DamageType, Weapon, DamagePosition, damagetable)
{
	if (Victim.IsIncapacitated())
		return;
	if (!this.Damages.rawin(VictimID))
		return;
	
	local CurHealth = Victim.GetHealth();
	if (!this.LastHealth.rawin(VictimID))
	{
		this.MaxHealth[VictimID] <- CurHealth;
		this.LastHealth[VictimID] <- CurHealth;
	}
	
	if(this.LastHealth[VictimID] != CurHealth)
	{
		local Last = GetPlayerFromUserID(this.LastAttacker[VictimID]);
		local AtkerID = Last ? this.LastAttacker[VictimID] : 0;
		
		if(this.Damages[VictimID].rawin(AtkerID))
			this.Damages[VictimID][AtkerID] += this.LastHealth[VictimID] - CurHealth;
		else
			this.Damages[VictimID][AtkerID] <- this.LastHealth[VictimID] - CurHealth;
	}
	
	this.LastDamage[VictimID] = 0;
	this.LastHealth[VictimID] = CurHealth;
	this.LastAttacker[VictimID] = AttackerPlayer ? AttackerID : 0;
}.bindenv(::DamageDisplayInChat.Player)

::EventLib.OnTakeDamage.Witch.DamageDisplayInChat <- ::EventLib.OnTakeDamage.Specials.DamageDisplayInChat.bindenv(::DamageDisplayInChat.Entity)

::EventLib.OnTakeDamage_Post.Specials.DamageDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!this.LastDamage.rawin(VictimID))
		return;
	
	if (this.LastHealth.rawin(VictimID))
	{
		this.LastDamage[VictimID] += Damage;
	}
	else//Scripted Mode is not enabled, or the pre-event somehow isn't being called.
	{
		if (!this.MaxHealth.rawin(VictimID))
		{
			this.MaxHealth[VictimID] <- Victim.GetHealth() + Damage;
		}
		
		if(!AttackerPlayer)
			AttackerID = 0;
		
		if(this.Damages[VictimID].rawin(AttackerID))
			this.Damages[VictimID][AttackerID] += Damage;
		else
			this.Damages[VictimID][AttackerID] <- Damage;
		
		this.TotalDamage[VictimID] += Damage;
	}
}.bindenv(::DamageDisplayInChat.Player)

::EventLib.OnTakeDamage_Post.Tank.DamageDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (Victim.IsIncapacitated())
		return;
	if (!this.LastDamage.rawin(VictimID))
		return;
	
	if (this.LastHealth.rawin(VictimID))
	{
		this.LastDamage[VictimID] += Damage;
	}
	else//Scripted Mode is not enabled, or the pre-event somehow isn't being called.
	{
		if (!this.MaxHealth.rawin(VictimID))
		{
			this.MaxHealth[VictimID] <- Victim.GetHealth() + Damage;
		}
		
		if(!AttackerPlayer)
			AttackerID = 0;
		
		if(this.Damages[VictimID].rawin(AttackerID))
			this.Damages[VictimID][AttackerID] += Damage;
		else
			this.Damages[VictimID][AttackerID] <- Damage;
		
		this.TotalDamage[VictimID] += Damage;
	}
}.bindenv(::DamageDisplayInChat.Player)

::EventLib.OnTakeDamage_Post.Witch.DamageDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!this.LastDamage.rawin(VictimID))
		return;
	
	if (this.LastHealth.rawin(VictimID))
	{
		this.LastDamage[VictimID] += Damage;
	}
	else//Scripted Mode is not enabled, or the pre-event somehow isn't being called.
	{
		if (!this.MaxHealth.rawin(VictimID))
		{
			//Health is not yet updated for infected in infected_hurt, whereas it is already updated for player in player_hurt.
			this.MaxHealth[VictimID] <- Victim.GetHealth();
		}
		
		if(!AttackerPlayer)
			AttackerID = 0;
		
		if(this.Damages[VictimID].rawin(AttackerID))
			this.Damages[VictimID][AttackerID] += Damage;
		else
			this.Damages[VictimID][AttackerID] <- Damage;
		
		this.TotalDamage[VictimID] += Damage;
	}
}.bindenv(::DamageDisplayInChat.Entity)

::EventLib.OnDeath.Specials.DamageDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!this.Player.Damages.rawin(VictimID))
		return;
	
	local Damages = this.Player.Damages[VictimID];
	local LastDamage = this.Player.LastDamage[VictimID];
	local LastAttacker = this.Player.LastAttacker[VictimID];
	local TotalDamage = this.Player.TotalDamage[VictimID];
	local LastHealth = this.Player.LastHealth.rawin(VictimID) ? this.Player.LastHealth[VictimID] : null;
	local MaxHealth = this.Player.MaxHealth.rawin(VictimID) ? this.Player.MaxHealth[VictimID] : null;

	delete this.Player.Damages[VictimID];
	delete this.Player.LastDamage[VictimID];
	delete this.Player.LastAttacker[VictimID];
	delete this.Player.TotalDamage[VictimID];
	if(LastHealth != null)
		delete this.Player.LastHealth[VictimID];
	if(MaxHealth != null)
		delete this.Player.MaxHealth[VictimID];
	
	if (!this.Settings.ShowSuicide && Victim == AttackerPlayer)
	{
		return;
	}
	
	if(MaxHealth == null)
	{
		MaxHealth = Victim.GetMaxHealth();
	}
	
	if (LastHealth == null) //Scripted Mode is not enabled, or the pre-event somehow isn't being called.
	{
		if(TotalDamage == 0)
		{
			LastHealth = MaxHealth;
			LastDamage = MaxHealth;
		}
		else
		{
			if(TotalDamage > MaxHealth)
				LastHealth = MaxHealth - TotalDamage;
			else
				LastHealth = 0;
			
			LastDamage = 0;
		}
	}
	else
	{
		if (LastHealth > LastDamage) //Used for burn kill
			LastDamage = LastHealth;
	}
	
	if(AttackerEntity)
		AttackerID = 0;
	
	if (this.Settings.Overflow)
	{
		if (Damages.rawin(AttackerID))
			Damages[AttackerID] += LastDamage;
		else
			Damages[AttackerID] <- LastDamage;
	}
	else
	{
		if (Damages.rawin(AttackerID))
			Damages[AttackerID] += LastHealth;
		else
			Damages[AttackerID] <- LastHealth;
	}
	
	foreach(atker, dmg in clone(Damages))
	{
		if (dmg <= 0)
		{
			if (atker != AttackerID)
				delete Damages[atker];
			continue;
		}
		
		if (atker)
		{
			if(!GetPlayerFromUserID(atker))
			{
				if (Damages.rawin(0))
					Damages[0] += dmg;
				else
					Damages[0] <- dmg;
				delete Damages[atker];
			}
		}
	}
	
	if(!Damages.len())
		return;
		
	local Dmg = [];
	local Atk = [];
	
	local sorted = [];
	
	if (this.Settings.ShowKiller)
	{
		local AtkDmg = Damages[AttackerID];
		delete Damages[AttackerID];
		
		foreach (attacker, damage in Damages)
			sorted.append({attacker = attacker, damage = damage});
		
		sorted.sort(@(a, b) a.damage - b.damage);
		
		foreach (entry in sorted)
		{
			Atk.append(entry.attacker);
			Dmg.append(entry.damage);
		}
		
		Dmg.append(AtkDmg);
	}
	else
	{
		foreach (attacker, damage in Damages)
			sorted.append({attacker = attacker, damage = damage});
		
		sorted.sort(@(a, b) a.damage - b.damage);
		
		foreach (entry in sorted)
		{
			Atk.append(entry.attacker);
			Dmg.append(entry.damage);
		}
	}
	
	local VictimName = Victim.GetPlayerName();
	local IsIDInList = ::HelperLib.IsIDInList.bindenv(::HelperLib);
	
	foreach (player in ::HelperLib.GetHumans())
	{
		if (this.Settings.BlacklistMode)
		{
			if (!IsIDInList(player, this.PlayerList))
				this.Display(player, VictimName, AttackerPlayer, clone(Atk), clone(Dmg), DamageType);
		}
		else
		{
			if (IsIDInList(player, this.PlayerList))
				this.Display(player, VictimName, AttackerPlayer, clone(Atk), clone(Dmg), DamageType);
		}
	}
}.bindenv(::DamageDisplayInChat)

::EventLib.OnDeath.Tank.DamageDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!this.Player.Damages.rawin(VictimID))
		return;
	
	local Damages = this.Player.Damages[VictimID];
	local LastDamage = this.Player.LastDamage[VictimID];
	local LastAttacker = this.Player.LastAttacker[VictimID];
	local TotalDamage = this.Player.TotalDamage[VictimID];
	local LastHealth = this.Player.LastHealth.rawin(VictimID) ? this.Player.LastHealth[VictimID] : null;
	local MaxHealth = this.Player.MaxHealth.rawin(VictimID) ? this.Player.MaxHealth[VictimID] : null;

	delete this.Player.Damages[VictimID];
	delete this.Player.LastDamage[VictimID];
	delete this.Player.LastAttacker[VictimID];
	delete this.Player.TotalDamage[VictimID];
	if(LastHealth != null)
		delete this.Player.LastHealth[VictimID];
	if(MaxHealth != null)
		delete this.Player.MaxHealth[VictimID];
	
	if (!this.Settings.ShowSuicide && Victim == AttackerPlayer)
	{
		return;
	}
	
	if(MaxHealth == null)
	{
		MaxHealth = Victim.GetMaxHealth();
	}
	
	if (LastHealth == null) //Scripted Mode is not enabled, or the pre-event somehow isn't being called.
	{
		LastHealth = MaxHealth - TotalDamage;
		if(LastHealth > 0)
			LastDamage = LastHealth;
		else
			LastDamage = 0;
	}
	else
	{
		if (LastHealth > LastDamage) //Used for burn kill
			LastDamage = LastHealth;
	}
	
	if(AttackerEntity)
		AttackerID = 0;
	
	if (this.Settings.Overflow)
	{
		if (Damages.rawin(AttackerID))
			Damages[AttackerID] += LastDamage;
		else
			Damages[AttackerID] <- LastDamage;
	}
	else
	{
		if (Damages.rawin(AttackerID))
			Damages[AttackerID] += LastHealth;
		else
			Damages[AttackerID] <- LastHealth;
	}
	
	foreach(atker, dmg in clone(Damages))
	{
		if (dmg <= 0)
		{
			if (atker != AttackerID)
				delete Damages[atker];
			continue;
		}
		
		if (atker)
		{
			if(!GetPlayerFromUserID(atker))
			{
				if (Damages.rawin(0))
					Damages[0] += dmg;
				else
					Damages[0] <- dmg;
				delete Damages[atker];
			}
		}
	}
	
	if(!Damages.len())
		return;
		
	local Dmg = [];
	local Atk = [];
	
	local sorted = [];
	
	if (this.Settings.ShowKiller)
	{
		local AtkDmg = Damages[AttackerID];
		delete Damages[AttackerID];
		
		foreach (attacker, damage in Damages)
			sorted.append({attacker = attacker, damage = damage});
		
		sorted.sort(@(a, b) a.damage - b.damage);
		
		foreach (entry in sorted)
		{
			Atk.append(entry.attacker);
			Dmg.append(entry.damage);
		}
		
		Dmg.append(AtkDmg);
	}
	else
	{
		foreach (attacker, damage in Damages)
			sorted.append({attacker = attacker, damage = damage});
		
		sorted.sort(@(a, b) a.damage - b.damage);
		
		foreach (entry in sorted)
		{
			Atk.append(entry.attacker);
			Dmg.append(entry.damage);
		}
	}
	
	local VictimName = Victim.GetPlayerName();
	local IsIDInList = ::HelperLib.IsIDInList.bindenv(::HelperLib);
	
	foreach (player in ::HelperLib.GetHumans())
	{
		if (this.Settings.BlacklistMode)
		{
			if (!IsIDInList(player, this.PlayerList))
				this.Display(player, VictimName, AttackerPlayer, clone(Atk), clone(Dmg), DamageType);
		}
		else
		{
			if (IsIDInList(player, this.PlayerList))
				this.Display(player, VictimName, AttackerPlayer, clone(Atk), clone(Dmg), DamageType);
		}
	}
}.bindenv(::DamageDisplayInChat)

::EventLib.OnDeath.Witch.DamageDisplayInChat <- function(Victim, VictimID, AttackerPlayer, AttackerEntity, AttackerID, Damage, DamageType, HitGroup)
{
	if (!this.Entity.Damages.rawin(VictimID))
		return;
	
	local Damages = this.Entity.Damages[VictimID];
	local LastDamage = this.Entity.LastDamage[VictimID];
	local LastAttacker = this.Entity.LastAttacker[VictimID];
	local TotalDamage = this.Entity.TotalDamage[VictimID];
	local LastHealth = this.Entity.LastHealth.rawin(VictimID) ? this.Entity.LastHealth[VictimID] : null;
	local MaxHealth = this.Entity.MaxHealth.rawin(VictimID) ? this.Entity.MaxHealth[VictimID] : null;

	delete this.Entity.Damages[VictimID];
	delete this.Entity.LastDamage[VictimID];
	delete this.Entity.LastAttacker[VictimID];
	delete this.Entity.TotalDamage[VictimID];
	if(LastHealth != null)
		delete this.Entity.LastHealth[VictimID];
	if(MaxHealth != null)
		delete this.Entity.MaxHealth[VictimID];
	
	if (!this.Settings.ShowSuicide && Victim == AttackerEntity)
	{
		return;
	}
	
	if(MaxHealth == null)
	{
		MaxHealth = Victim.GetMaxHealth();
	}
	
	if (LastHealth == null) //Scripted Mode is not enabled, or the pre-event somehow isn't being called.
	{
		if(TotalDamage > MaxHealth)
			LastHealth = MaxHealth - TotalDamage;
		else
			LastHealth = 0;
		
		LastDamage = LastHealth - Victim.GetHealth();
	}
	else
	{
		/*
		No need for witch
		if (LastHealth > LastDamage) //Used for burn kill
			LastDamage = LastHealth;
		*/
	}
	
	if(AttackerEntity)
		AttackerID = 0;
	
	if (this.Settings.Overflow)
	{
		if (Damages.rawin(AttackerID))
			Damages[AttackerID] += LastDamage;
		else
			Damages[AttackerID] <- LastDamage;
	}
	else
	{
		if (Damages.rawin(AttackerID))
			Damages[AttackerID] += LastHealth;
		else
			Damages[AttackerID] <- LastHealth;
	}
	
	foreach(atker, dmg in clone(Damages))
	{
		if (dmg <= 0)
		{
			if (atker != AttackerID)
				delete Damages[atker];
			continue;
		}
		
		if (atker)
		{
			if(!GetPlayerFromUserID(atker))
			{
				if (Damages.rawin(0))
					Damages[0] += dmg;
				else
					Damages[0] <- dmg;
				delete Damages[atker];
			}
		}
	}
	
	if(!Damages.len())
		return;
		
	local Dmg = [];
	local Atk = [];
	local len;
	
	local sorted = [];
	
	if (this.Settings.ShowKiller)
	{
		local AtkDmg = Damages[AttackerID];
		delete Damages[AttackerID];
		
		foreach (attacker, damage in Damages)
			sorted.append({attacker = attacker, damage = damage});
		
		sorted.sort(@(a, b) a.damage - b.damage);
		
		foreach (entry in sorted)
		{
			Atk.append(entry.attacker);
			Dmg.append(entry.damage);
		}
		
		Dmg.append(AtkDmg);
	}
	else
	{
		foreach (attacker, damage in Damages)
			sorted.append({attacker = attacker, damage = damage});
		
		sorted.sort(@(a, b) a.damage - b.damage);
		
		foreach (entry in sorted)
		{
			Atk.append(entry.attacker);
			Dmg.append(entry.damage);
		}
	}
	
	local IsIDInList = ::HelperLib.IsIDInList.bindenv(::HelperLib);
	
	foreach (player in ::HelperLib.GetHumans())
	{
		if (this.Settings.BlacklistMode)
		{
			if (!IsIDInList(player, this.PlayerList))
				this.Display(player, "Witch", AttackerPlayer, clone(Atk), clone(Dmg), DamageType);
		}
		else
		{
			if (IsIDInList(player, this.PlayerList))
				this.Display(player, "Witch", AttackerPlayer, clone(Atk), clone(Dmg), DamageType);
		}
	}
}.bindenv(::DamageDisplayInChat)

::EventLib.OnChatTriggers.Player.DamageDisplayInChat <- function(Player, PlayerID, args, length, text)
{
	if (args[0].tolower() == "dmg")
	{
		local UserLan = Convars.GetClientConvarValue("cl_language", Player.GetEntityIndex());
		local steamid = Player.GetNetworkIDString();
		local fileContents;
		local Text;
		local mode;
		
		if (this.Settings.BlacklistMode)
		{
			fileContents = FileToString("DamageDisplayInChat/Blacklist.txt");
			if (UserLan in this.Phrases.Blacklist)
				mode = this.Phrases.Blacklist[UserLan];
			else 
				mode = this.Phrases.Blacklist.english;
		}
		else
		{
			fileContents = FileToString("DamageDisplayInChat/Whitelist.txt");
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
			::PrintLib.TPrintToChatEx(0.1, Player, this.Phrases.Remove, mode);
		}
		else
		{
			if (fileContents == null || fileContents == "\n")
				fileContents = steamid + " //" + Player.GetPlayerName();
			else
				fileContents += "\n" + steamid + " //" + Player.GetPlayerName();
			
			::PrintLib.TPrintToChatEx(0.1, Player, this.Phrases.Add, mode);
		}
		
		if (fileContents != null)
		{
			if (this.Settings.BlacklistMode)
				StringToFile("DamageDisplayInChat/Blacklist.txt", fileContents);
			else
				StringToFile("DamageDisplayInChat/Whitelist.txt", fileContents);
		}
		else 
		{
			if (this.Settings.BlacklistMode)
				StringToFile("DamageDisplayInChat/Blacklist.txt", "\n");
			else
				StringToFile("DamageDisplayInChat/Whitelist.txt", "\n");
		}
		
		this.PlayerList.clear();
		this.LoadPlayerList();
	}
}.bindenv(::DamageDisplayInChat)