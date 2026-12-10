# Friendly Fire Display in Chat

[English](#english) | [中文](#中文)

> Steam Workshop: [Friendly Fire Display in Chat](https://steamcommunity.com/sharedfiles/filedetails/?id=3416184396) (`steam://url/CommunityFilePage/3416184396`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(you can choose not to enable it, but the accuracy will drop)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(same as above)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Display friendly fire, including hurting yourself.

### Setting file

Path: `\ems\ffdisplayinchat\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `BlacklistMode` | `true` | If true, messages will not be sent to the IDs listed in the **blacklist.txt** file.<br>Otherwise, messages will only be sent to the IDs listed in the **whitelist.txt** file. |
| `DisplayToAll` | `0` | 0 = send message to attacker and victim only.<br>1 = if it's self-type, send message to all players, otherwise send message to attacker and victim only.<br>2 = send message to all players. |

Translation phrases files are located at `\ems\translations\ffdisplayinchat.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(可以不用，但精度下降)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(同上)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

顯示友好傷害 (包含自傷)

### 設定檔

路徑: `\ems\ffdisplayinchat\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `BlacklistMode` | `true` | 如果為 true, 訊息不會發送給ID在 **blacklist.txt** 中的人<br>否則, 訊息只會發送給ID在 **whitelist.txt** 中的人 |
| `DisplayToAll` | `0` | 0 = 只傳送訊息給攻擊者與被攻擊者<br>1 = 如果是自傷 傳送訊息給所有人, 否則只傳送訊息給攻擊者與被攻擊者<br>2 = 傳送訊息給所有人 |

翻譯詞檔案位於 `\ems\translations\ffdisplayinchat.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
