# Damage Display in Chat

[English](#english) | [中文](#中文)

> Steam Workshop: [Damage Display in Chat](https://steamcommunity.com/sharedfiles/filedetails/?id=3352088664) (`steam://url/CommunityFilePage/3352088664`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) (`steam://url/CommunityFilePage/3401924807`) (You can choose not to enable it, but the accuracy will drop.)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) (same as above.)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Display damages in the chat box when special infecteds are killed.

### Setting file

Path: `\ems\damagedisplayinchat\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `BlacklistMode` | `true` | If true, messages will not be sent to the IDs listed in the **blacklist.txt** file.<br>Otherwise, messages will only be sent to the IDs listed in the **whitelist.txt** file. |
| `Overflow` | `false` | If true, sum of damages will exceed the SI's health.<br>(See green square in the picture above.) |
| `ShowKiller` | `false` | If true, damage done by the killer will be moved to alongside the killing message.<br>(See red square in the picture above.) |
| `Layout` | `2` | Damage display layout of the attackers.<br>(See blue square in the picture above.)<br>The maximum depends on the length of the players' names.<br>Set to 0 = only display the killing message. |
| `Limit` | `0` | 0 = no limit; display everyone.<br>>0 = limit the number of displayed attackers and group all remainings into a single group. |
| `ShowSI`<br>`ShowTank`<br>`ShowWitch` | `true` | If true, display damages when a corresponding type is killed. |
| `ShowSuicide` | `true` | If false, message will not be printed if the SI commits suicide. |

Chat triggers:

| Command | Description |
| :--- | :--- |
| `!dmg` | Add/Remove your ID to/from the **blacklist.txt /whitelist.txt**, depend on the setting of BlacklistMode. |

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\damagedisplayinchat.tbl`  
All valid **API language code** can be found at  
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

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) (`steam://url/CommunityFilePage/3401924807`) (可以不用 但精度下降)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) (同上)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

擊殺特感時 在聊天欄顯示造成的傷害

### 設定檔

路徑: `\ems\damagedisplayinchat\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `BlacklistMode` | `true` | 如果為 true, 訊息不會發送給ID在 **blacklist.txt** 中的人.<br>否則, 訊息只會發送給ID在 **whitelist.txt** 中的人. |
| `Overflow` | `false` | 如果為 true, 總傷害會超過特感的最大血量.<br>(上圖的綠框部分) |
| `ShowKiller` | `false` | 如果為 true, 擊殺者造成的傷害顯示會移動到擊殺訊息的旁邊<br>(上圖的紅框部分) |
| `Layout` | `2` | 攻擊者的傷害顯示佈局<br>(上圖的藍框部分)<br>最大值取決於玩家的名字長度<br>設定為 0 則只會顯示擊殺訊息 |
| `Limit` | `0` | 0 = 不限制<br>>0 = 限制顯示人數 剩餘人彙整成一筆 |
| `ShowSI`<br>`ShowTank`<br>`ShowWitch` | `true` | 如果為true, 擊殺對應種類時 顯示傷害 |
| `ShowSuicide` | `true` | 如果為false, SI自殺時不會顯示 |

指令:

| 指令 | 說明 |
| :--- | :--- |
| `!dmg` | 根據BlacklistMode的設定決定 加入/移除你的ID 到/從 **blacklist.txt /whitelist.txt**. |

翻譯詞可自定義 (類似於SourceMod), 檔案位於`\ems\translations\damagedisplayinchat.tbl`  
所有可用的**API 語言碼**可在下面的網址找到  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
