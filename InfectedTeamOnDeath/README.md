# Switch to Infected Team on Death

[English](#english) | [中文](#中文)

> Steam Workshop: [Switch to Infected Team on Death](https://steamcommunity.com/sharedfiles/filedetails/?id=3381291531) (`steam://url/CommunityFilePage/3381291531`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

When a human survivor is dead currently, switch to the infected team to play tricks.

※No countdown/No ghost mode on spawn.  
※If you are stuck, type `!killme` can kill yourself.

### Setting file

Path: `\ems\infectedteamondeath\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `DamageMul` | `1.0` | ※Requires [enable Scripted Mode](.../../main/EnableScriptedMode) and [this](.../../main/ScriptedModeHooksLoader).<br><br>Multiplier for damage done by human SIs.<br>※0~1.0 |
| `HumanTank` | `false` | If true, Tank bots will give control to humans. |
| `Cooldown` | `5.0` | Can not be converted to SI within this many time.<br>Start to countdown on death. |
| `SwitchTimes` | `99` | Can be converted to SI for this many times.<br>Reset when you die as a survivor.<br>※0~any integer |
| `EnableTime` | `3` | When to enable the script?<br>0 = never.<br>1 = finale has not started (or non-rescue map).<br>2 = finale has started.<br>Add numbers together. |
| `TeleportOnSpawn` | `false` | If true, teleport the human infected to the start area (if exists) on spawn.<br>Tank is excluded.<br>※Invalid if `SwitchTrigger` is set. |
| `FFOnly` | `false` | If true, can only switch when killed by teammates. |
| `SwitchTrigger` | `""` | If you write any word, typing `!(word)` in chat box will switch your team (if the condition is met) and disable auto SI takeover.<br>※Tank first<br>For example:<br>`SwitchTrigger = "inf"` → `!inf` |
| `AllowChoose` | `false` | If true, typing `!SwitchTrigger <SI name>` will switch to the SI.<br>For example:<br>`!(word) smoker`<br>`!(word) sm`<br><br>※If not specified, a random non-Tank SI will be selected.<br>※`!(word) tank` is only effective if there is a Tank that meets the condition. |
| `AllowVisible` | `false` | If true, can be switched within the survivors’ visible range. |
| `MinDistance` | `250.0` | The minimum distance between you and survivors required for switching. |

Translation phrases file is located at `\ems\translations\infectedteamondeath.tbl`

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

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

當真人倖存者為死亡狀態, 轉換為特感隊伍進行搗蛋

※沒有倒數/出生不是幽靈狀態  
※如果卡住了 輸入`!killme`可以自殺

### 設定檔

路徑: `\ems\infectedteamondeath\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `DamageMul` | `1.0` | ※需要 [開啟Scripted Mode](.../../main/EnableScriptedMode) 跟 [這個](.../../main/ScriptedModeHooksLoader)<br><br>真人特感造成的傷害加成<br>※0~1.0 |
| `HumanTank` | `false` | 如果為 true 電腦Tank會將控制權給人類 |
| `Cooldown` | `5.0` | 冷卻時間內無法變為特感<br>死亡後開始倒數 |
| `SwitchTimes` | `99` | 可變為特感的次數<br>只在你以倖存者死亡時重置<br>※0~任意整數 |
| `EnableTime` | `3` | 何時啟動腳本?<br>0 = 不要啟動<br>1 = 救援開始前 (或非救援地圖)<br>2 = 救援開始後<br>將數字相加 |
| `TeleportOnSpawn` | `false` | 如果為 true 傳送玩家特感到初始安全區(如果存在)<br>Tank除外<br>※`SwitchTrigger`有設定時無效 |
| `FFOnly` | `false` | 如果為true 僅在被隊友背刺時才能切換 |
| `SwitchTrigger` | `""` | 如果你輸入任何字 聊天欄輸入`!(字)` 將會切換你的隊伍(如果符合條件)並停用自動切換SI<br>※Tank優先<br>例:<br>`SwitchTrigger = "inf"` → `!inf` |
| `AllowChoose` | `false` | 如果為true 輸入`!SwitchTrigger <SI 名稱>` 將切換到該SI<br>例:<br>`!(word) smoker`<br>`!(word) sm`<br><br>※不指定則為Tank以外隨機<br>※`!(word) tank` 必須有符合條件的Tank才有效 |
| `AllowVisible` | `false` | 如果為true 可以在倖存者可見範圍內切換 |
| `MinDistance` | `250.0` | 與倖存者至少距離多遠才能切換 |

翻譯詞檔案位於`\ems\translations\infectedteamondeath.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
