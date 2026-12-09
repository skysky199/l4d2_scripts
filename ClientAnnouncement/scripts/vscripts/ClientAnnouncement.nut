/*
	Client Announcement by skysky199 (STEAM_1:0:56199937)
*/

IncludeScript("HelperLib/HelperLib");
IncludeScript("TimerLib/TimerLib");
IncludeScript("SoundLib/SoundLib");
IncludeScript("EventLib/OnJoined");
IncludeScript("EventLib/OnConnected");
IncludeScript("EventLib/OnDisconnected");

if (!("ClientAnnouncementCache" in getroottable()))
{
	::ClientAnnouncementCache <- {IP = {}}
	RestoreTable("CA_IP", ClientAnnouncementCache.IP);
	
	if(ClientAnnouncementCache.IP == null)
		ClientAnnouncementCache.IP = {}
}

::ClientAnnouncement <-
{
	Phrases = 
	{
		JoinMsg = 
		{
			english = "Player {lightgreen}%s{default} is joining the game."
			tchinese = "玩家 {lightgreen}%s{default} 正在加入遊戲"
			schinese = "玩家 {lightgreen}%s{default} 正在加入游戏"
		}
		ConnectMsg = 
		{
			english = "Player {lightgreen}%s{default} connected."
			tchinese = "玩家 {lightgreen}%s{default} 已加入"
			schinese = "玩家 {lightgreen}%s{default} 已加入"
		}
		DisconnectMsg = 
		{
			english = "Player {lightgreen}%s{default} disconnected.{Reason}"
			tchinese = "玩家 {lightgreen}%s{default} 已離開 {Reason}"
			schinese = "玩家 {lightgreen}%s{default} 已离开 {Reason}"
		}
		JoinMsgAdmin = 
		{
			english = "Player {lightgreen}%s{default} is joining the game. {SteamID}"
			tchinese = "玩家 {lightgreen}%s{default} 正在加入遊戲 {SteamID}"
			schinese = "玩家 {lightgreen}%s{default} 正在加入游戏 {SteamID}"
		}
		ConnectMsgAdmin = 
		{
			english = "Player {lightgreen}%s{default} connected. {SteamID}"
			tchinese = "玩家 {lightgreen}%s{default} 已加入 {SteamID}"
			schinese = "玩家 {lightgreen}%s{default} 已加入 {SteamID}"
		}
		DisconnectMsgAdmin = 
		{
			english = "Player {lightgreen}%s{default} disconnected. {Reason} {SteamID}"
			tchinese = "玩家 {lightgreen}%s{default} 已離開 {Reason} {SteamID}"
			schinese = "玩家 {lightgreen}%s{default} 已离开 {Reason} {SteamID}"
		}
		IP = 
		{
			english = "({orange}IP: %s{default})"
		}
		SteamID = 
		{
			english = "{olive}<ID: %s>"
		}
		Language = 
		{
			english = "({orange}%s{default})"
		}
		Reason = 
		{
			english = "({orange}%s{default})"
		}
	}
	
	function LoadPhrases()
	{
		local Table = HelperLib.LoadTable("Translations/ClientAnnouncement");
		
		if (Table == null)
		{
			HelperLib.SaveTable("Translations/ClientAnnouncement", Phrases);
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
	
	AdminList = {}
	
	LoadAdmins = function ()
	{
		local table = HelperLib.LoadList("ClientAnnouncement/admins.txt");
		
		if (table == null)
		{
			table = {};
			if(IsDedicatedServer())
			{
				StringToFile("ClientAnnouncement/admins.txt", "\n");
			}
			else
			{
				EventLib.OnJoined.Player.ClientAnnouncement <- function (Player, PlayerID, IP, xuid)
				{
					if(IsPlayerABot(Player))
						return;
					
					foreach(player in HelperLib.GetHumans())
					{
						if(player == GetListenServerHost() || Director.IsSinglePlayerGame())
						{
							StringToFile("ClientAnnouncement/admins.txt", player.GetNetworkIDString() + " //" + player.GetPlayerName());
							ClientAnnouncement.LoadAdmins();
							delete EventLib.OnJoined.Player.ClientAnnouncement;
							break;
						}
					}
				}
				
				return;
			}
		}
		
		ClientAnnouncement.AdminList <- table;
		
		delete LoadAdmins;
	}
	
	Settings = 
	{
		ConnectedSound = "ambient/alarms/klaxon1.wav",
		DisconnectedSound = "ambient/alarms/perimeter_alarm.wav"
	}
	
	function LoadSettings()
	{
		local Table = HelperLib.LoadTable("ClientAnnouncement/Settings");
		
		if (Table == null)
		{
			HelperLib.SaveTable("ClientAnnouncement/Settings", ClientAnnouncement.Settings);
		}
		else 
		{
			foreach(setting, val in Table)
			{
				if (setting in ClientAnnouncement.Settings)
				{
					if(!val || val == "")
						ClientAnnouncement.Settings[setting] = null;
					else
						ClientAnnouncement.Settings[setting] = SoundLib.RegSoundFromPath(val.tostring().tolower());
				}
			}
		}
		
		delete LoadSettings;
	}
	
	function FormatMsg(Text, UserLan, steamID = null, ip = null, lang = null, reason = null)
	{
		if (steamID)
		{
			if (UserLan in ClientAnnouncement.Phrases.SteamID)
				Text = HelperLib.StringReplace(Text, "{SteamID}", format(ClientAnnouncement.Phrases.SteamID[UserLan], steamID));
			else 
				Text = HelperLib.StringReplace(Text, "{SteamID}", format(ClientAnnouncement.Phrases.SteamID.english, steamID));
		}
		
		if (ip)
		{
			if (UserLan in ClientAnnouncement.Phrases.IP)
				Text = HelperLib.StringReplace(Text, "{IP}", format(ClientAnnouncement.Phrases.IP[UserLan], ip));
			else 
				Text = HelperLib.StringReplace(Text, "{IP}", format(ClientAnnouncement.Phrases.IP.english, ip));
		}
		
		if (lang)
		{
			if (UserLan in ClientAnnouncement.Phrases.Language)
				Text = HelperLib.StringReplace(Text, "{Language}", format(ClientAnnouncement.Phrases.Language[UserLan], lang));
			else 
				Text = HelperLib.StringReplace(Text, "{Language}", format(ClientAnnouncement.Phrases.Language.english, lang));
		}
		
		if (reason)
		{
			if (UserLan in ClientAnnouncement.Phrases.Reason)
				Text = HelperLib.StringReplace(Text, "{Reason}", format(ClientAnnouncement.Phrases.Reason[UserLan], reason));
			else 
				Text = HelperLib.StringReplace(Text, "{Reason}", format(ClientAnnouncement.Phrases.Reason.english, reason));
		}
		
		//Without "\x01" at the start of the string, colors will not be applied.
		return "\x01" + Text;
	}
	
	LangCodeToName =
	{
		arabic = "Arabic"
		bulgarian = "Bulgarian"
		schinese = "Simplified Chinese"
		tchinese = "Traditional Chinese"
		czech = "Czech"
		danish = "Danish"
		dutch = "Dutch"
		english = "English"
		finnish = "Finnish"
		french = "French"
		german = "German"
		greek = "Greek"
		hungarian = "Hungarian"
		indonesian = "Indonesian"
		italian = "Italian"
		japanese = "Japanese"
		koreana = "Korean"
		norwegian = "Norwegian"
		polish = "Polish"
		portuguese = "Portuguese"
		brazilian = "Portuguese-Brazil"
		romanian = "Romanian"
		russian = "Russian"
		spanish = "Spanish-Spain"
		latam = "Spanish-Latin America"
		swedish = "Swedish"
		thai = "Thai"
		turkish = "Turkish"
		ukrainian = "Ukrainian"
		vietnamese = "Vietnamese"
	}
}

::ClientAnnouncementEvents <-
{
	OnGameEvent_round_start_post_nav = function (params)
	{
		ClientAnnouncement.LoadSettings();
		ClientAnnouncement.LoadAdmins();
		ClientAnnouncement.LoadPhrases();
		
		ClientAnnouncementEvents.OnGameEvent_round_start_post_nav = function (params) {}
	}
	
	OnGameEvent_map_transition = function (params)
    {
		SaveTable("CA_IP", ClientAnnouncementCache.IP);
	}
}

__CollectEventCallbacks(::ClientAnnouncementEvents, "OnGameEvent_", "GameEventCallbacks", ::RegisterScriptGameEventListener);

function EventLib::OnJoined::Player::ClientAnnouncement (Player, PlayerID, IPAddress, xuid)
{
	if (IsPlayerABot(Player))
		return;
	
	local PlayerIndex = Player.GetEntityIndex();
	
	local name = Player.GetPlayerName();
	local SteamID = Player.GetNetworkIDString();
	local language = Convars.GetClientConvarValue("cl_language", PlayerIndex);
	if(language in ClientAnnouncement.LangCodeToName)
		language = ClientAnnouncement.LangCodeToName[language];
		
	if (IPAddress == "loopback")
		IPAddress = "Localhost";
	
	ClientAnnouncementCache.IP[SteamID] <- IPAddress;
	
	local PrintDelay = function()
	{
		foreach(human in HelperLib.GetHumans())
		{
			local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
			local Text;
			
			if(HelperLib.IsIDInList(human, ClientAnnouncement.AdminList))
			{
				if (UserLan in ClientAnnouncement.Phrases.JoinMsgAdmin)
					Text = format(ClientAnnouncement.Phrases.JoinMsgAdmin[UserLan], name);
				else 
					Text = format(ClientAnnouncement.Phrases.JoinMsgAdmin.english, name);
			}
			else
			{
				if (UserLan in ClientAnnouncement.Phrases.JoinMsg)
					Text = format(ClientAnnouncement.Phrases.JoinMsg[UserLan], name);
				else 
					Text = format(ClientAnnouncement.Phrases.JoinMsg.english, name);
			}
			
			Text = ClientAnnouncement.FormatMsg(Text, UserLan, SteamID, IPAddress, language);
			ClientPrint(human, HUD_PRINTTALK, Text);
		}
		return false;
	}
	
	TimerLib.AddTimer(0.2, PrintDelay);
	
	printl(format("CA: Player %s is joining the game. <ID: %s> (IP: %s) (Lang: %s)", name, SteamID, IPAddress, language));
}

function EventLib::OnConnected::Player::ClientAnnouncement (Player, PlayerID)
{
	if (IsPlayerABot(Player))
		return;
		
	local PlayerIndex = Player.GetEntityIndex();
		
	local name = Player.GetPlayerName();
	local SteamID = Player.GetNetworkIDString();
	local language = Convars.GetClientConvarValue("cl_language", PlayerIndex);
	local IPAddress = SteamID in ClientAnnouncementCache.IP ? ClientAnnouncementCache.IP[SteamID] : "0:0:0:0";
	
	if(language in ClientAnnouncement.LangCodeToName)
		language = ClientAnnouncement.LangCodeToName[language];
		
	local PrintDelay = function()
	{
		foreach(human in HelperLib.GetHumans())
		{
			local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
			local Text;
			
			if(HelperLib.IsIDInList(human, ClientAnnouncement.AdminList))
			{
				if (UserLan in ClientAnnouncement.Phrases.ConnectMsgAdmin)
					Text = format(ClientAnnouncement.Phrases.ConnectMsgAdmin[UserLan], name);
				else 
					Text = format(ClientAnnouncement.Phrases.ConnectMsgAdmin.english, name);
			}
			else
			{
				if (UserLan in ClientAnnouncement.Phrases.ConnectMsg)
					Text = format(ClientAnnouncement.Phrases.ConnectMsg[UserLan], name);
				else 
					Text = format(ClientAnnouncement.Phrases.ConnectMsg.english, name);
			}
			
			Text = ClientAnnouncement.FormatMsg(Text, UserLan, SteamID, IPAddress, language);
			ClientPrint(human, HUD_PRINTTALK, Text);
			
			if(ClientAnnouncement.Settings.ConnectedSound)
			{
				EmitAmbientSoundOn(ClientAnnouncement.Settings.ConnectedSound, 5.0, 1250, 100, human);
				//EmitSoundOnClient(ClientAnnouncement.Settings.ConnectedSound, human);
			}
		}
		return false;
	}
	
	TimerLib.AddTimer(0.2, PrintDelay);
	
	if(ClientAnnouncement.Settings.ConnectedSound)
	{
		local StopSoundDelay = function()
		{
			foreach(player in HelperLib.GetPlayers())
			{
				StopSoundOn(ClientAnnouncement.Settings.ConnectedSound, player);
				StopAmbientSoundOn(ClientAnnouncement.Settings.ConnectedSound, player);
			}
			return false;
		}
		
		TimerLib.AddTimer(GetSoundDuration(ClientAnnouncement.Settings.ConnectedSound, null) + 0.3, StopSoundDelay);
	}
	printl(format("CA: Player %s connected. <ID: %s> (IP: %s) (Lang: %s)", name, SteamID, IPAddress, language));
}

function EventLib::OnDisconnected::Player::ClientAnnouncement (Player, PlayerID, reason)
{
	if (IsPlayerABot(Player))
		return;
		
	local PlayerIndex = Player.GetEntityIndex();
		
	local name = Player.GetPlayerName();
	local SteamID = Player.GetNetworkIDString();
	local language = Convars.GetClientConvarValue("cl_language", PlayerIndex);
	local IPAddress = SteamID in ClientAnnouncementCache.IP ? ClientAnnouncementCache.IP[SteamID] : "0:0:0:0";
	
	local PrintDelay = function()
	{
		foreach(human in HelperLib.GetHumans())
		{
			local UserLan = Convars.GetClientConvarValue("cl_language", human.GetEntityIndex());
			local Text;
			
			if(HelperLib.IsIDInList(human, ClientAnnouncement.AdminList))
			{
				if (UserLan in ClientAnnouncement.Phrases.DisconnectMsgAdmin)
					Text = format(ClientAnnouncement.Phrases.DisconnectMsgAdmin[UserLan], name);
				else 
					Text = format(ClientAnnouncement.Phrases.DisconnectMsgAdmin.english, name);
			}
			else
			{
				if (UserLan in ClientAnnouncement.Phrases.DisconnectMsg)
					Text = format(ClientAnnouncement.Phrases.DisconnectMsg[UserLan], name);
				else 
					Text = format(ClientAnnouncement.Phrases.DisconnectMsg.english, name);
			}
			
			Text = ClientAnnouncement.FormatMsg(Text, UserLan, SteamID, IPAddress, language, reason);
			ClientPrint(human, HUD_PRINTTALK, Text);
			
			if(ClientAnnouncement.Settings.DisconnectedSound)
			{
				//EmitSoundOnClient(ClientAnnouncement.Settings.DisconnectedSound, human);
				EmitAmbientSoundOn(ClientAnnouncement.Settings.DisconnectedSound, 5.0, 1250, 100, human);
			}
		}
		return false;
	}
	
	TimerLib.AddTimer(0.2, PrintDelay);
	
	if(ClientAnnouncement.Settings.DisconnectedSound)
	{
		local StopSoundDelay = function()
		{
			foreach(player in HelperLib.GetPlayers())
			{
				StopSoundOn(ClientAnnouncement.Settings.DisconnectedSound, player);
				StopAmbientSoundOn(ClientAnnouncement.Settings.DisconnectedSound, player);
			}
			return false;
		}
		
		TimerLib.AddTimer(GetSoundDuration(ClientAnnouncement.Settings.DisconnectedSound, null) + 0.3, StopSoundDelay);
	}
	printl(format("CA: Player %s disconnected. (Reason: %s) <ID: %s> (IP: %s) (Lang: %s)", name, reason, SteamID, IPAddress, language));
}