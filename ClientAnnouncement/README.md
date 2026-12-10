# Client Announcement

[English](#english) | [中文](#中文)

> Steam Workshop: [Client Announcement](https://steamcommunity.com/sharedfiles/filedetails/?id=3370188186) (`steam://url/CommunityFilePage/3370188186`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Announce when a client is joining, has connected, and has disconnected.  
※Messages printed to admins are different.  
※Want to see the country? Use the SourceMod plugin instead. ([cannounce](https://github.com/fbef0102/Sourcemod-Plugins/tree/main/cannounce) ←Dedicated servers only)

### Setting file

Path: `\ems\clientannouncement\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `ConnectedSound`<br>`DisconnectedSound` | `"ambient/alarms/klaxon1.wav"`<br>`"ambient/alarms/perimeter_alarm.wav"` | Play sound when a client has connected and disconneted.<br>"" = disable. |

※All sound can be found at `(path)\Left 4 Dead 2\left4dead2\sound`.

※Changes will take effect only after restarting the campaign.  

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\clientannouncement.tbl`  
All valid **API language code** can be found at  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

Special code name:

| Code | Description |
| :--- | :--- |
| `{SteamID}` | Client's Steam ID. |
| `{IP}` | Client's IP address.<br>(It’s not guaranteed to be real.) |
| `{Language}` | Client's language used in game. |
| `{Reason}` | Client's reason for disconnecting. |

Default:
```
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
```
References:
1. [cannounce](https://github.com/fbef0102/Sourcemod-Plugins/tree/main/cannounce)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

有玩家加入/進入/離開時 顯示訊息與播放聲音  
※管理員看到的是不同的訊息  
※想要看到國家 右轉SourceMod插件([cannounce](https://github.com/fbef0102/Sourcemod-Plugins/tree/main/cannounce) ←限專用伺服器)

### 設定檔

路徑: `\ems\clientannouncement\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `ConnectedSound`<br>`DisconnectedSound` | `"ambient/alarms/klaxon1.wav"`<br>`"ambient/alarms/perimeter_alarm.wav"` | 當玩家進入/離開時 播放聲音<br>"" = 關閉 |

※所有聲音可在此處找到 `(path)\Left 4 Dead 2\left4dead2\sound`.

※重開戰役 修改才會生效  

翻譯詞可自定義 (類似於SourceMod), 檔案位於`\ems\translations\clientannouncement.tbl`  
所有可用的**API 語言碼**可在下面的網址找到  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :--- | :--- |
| `{SteamID}` | 玩家的 Steam ID |
| `{IP}` | 玩家的 IP位址<br>(不保證是真實的) |
| `{Language}` | 玩家在遊戲中使用的語言 |
| `{Reason}` | 玩家的離開原因 |

預設:
```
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
```
References:
1. [cannounce](https://github.com/fbef0102/Sourcemod-Plugins/tree/main/cannounce)
