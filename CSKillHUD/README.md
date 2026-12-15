# CS Kill HUD

[English](#english) | [中文](#中文)

> Steam Workshop: [CS Kill HUD](https://steamcommunity.com/sharedfiles/filedetails/?id=3745946304) (`steam://url/CommunityFilePage/3745946304`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Add CS-style kill info list to the HUD.  
※Cannot disable built-in game kill info.  
※Cannot change font size, color, etc..

Plugin version:  
[l4d2_cs_kill_hud](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_cs_kill_hud)

※Optional, requires SourceMod:  
If you do not want to use the SourceMod version above for some reason, a plugin to disable the built-in game kill notifications is included. Unpack .vpk and compile the .sp file yourself.

### Setting file

Path: `\ems\cskillhud\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `ShowMax` | `5` | Maximum number of info lines to display.<br>※Up to 15 lines when no other HUD scripts (e.g. some mutations) are active. |
| `ShowTeam` | `0` | Display to:<br>`0` = everyone.<br>`1` = survivor team.<br>`2` = infected team. |
| `Blink` | `0` | `0` = disable.<br>`1` = text flash effect (red-white) |
| `Background` | `0` | `0` = no background.<br>`1` = black background. |
| `Align` | `0` | Text alignment:<br>`0` = right.<br>`1` = center.<br>`2` = left. |
| `Duration` | `7.0` | Display for this many seconds. |
| `PositionX` | `0.6` | HUD horizontal position.<br>※0.0~1.0 |
| `PositionY` | `0.1` | HUD vertical position.<br>※0.0~1.0 |
| `Width` | `0.39` | HUD width.<br>※0.0~1.0 |
| `Height` | `0.04` | HUD height.<br>※0.0~1.0 |
| `Icons` | `"table"` | Special text displayed for each kill type.<br>※Set to "" to hide notifications for that type.<br>※Not all items are included by default. Check [here](https://steamcommunity.com/workshop/filedetails/discussion/3745946304/569289747256686305/) on your own. |
| `NameOverride` | `"table"` | Replace names. For example:<br>Smoker = "Tongue"<br>All players named "Smoker" will be displayed as "Tongue".<br>※Remove the comment markers (//) to enable. |

References:  
1. [l4d2_cs_kill_hud](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_cs_kill_hud)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

HUD上增加CS遊戲的擊殺列表提示  
※無法關閉遊戲內建提示  
※無法變更字體大小/顏色等

插件版:  
[l4d2_cs_kill_hud](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_cs_kill_hud)

※選擇性 需有SourceMod:  
若因某些原因你不想使用上面的SourceMod版本 內附關閉遊戲內建擊殺提示插件 自行拆包.vpk並編譯.sp

### 設定檔

路徑: `\ems\cskillhud\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `ShowMax` | `5` | 最多顯示幾行<br>※若無其他HUD腳本(如部分突變模式) 最多15 |
| `ShowTeam` | `0` | 顯示的對象:<br>`0` = 全部<br>`1` = 倖存者隊伍<br>`2` = 感染者隊伍 |
| `Blink` | `0` | `0` = 關閉<br>`1` = 文字閃爍(紅白) |
| `Background` | `0` | `0` = 無背景<br>`1` = 黑色背景 |
| `Align` | `0` | 文字對齊:<br>`0` = 靠右<br>`1` = 置中<br>`2` = 靠左 |
| `Duration` | `7.0` | 顯示幾秒 |
| `PositionX` | `0.6` | HUD水平位置<br>※0.0~1.0 |
| `PositionY` | `0.1` | HUD垂直位置<br>※0.0~1.0 |
| `Width` | `0.39` | HUD寬度<br>※0.0~1.0 |
| `Height` | `0.04` | HUD高度<br>※0.0~1.0 |
| `Icons` | `"table"` | 對應擊殺方式顯示的特殊文字<br>※設定為 "" 則不會顯示該類別的提示<br>※預設未包含全部 自行[查詢](https://steamcommunity.com/workshop/filedetails/discussion/3745946304/569289747256686305/) |
| `NameOverride` | `"table"` | 取代名稱<br>例如:<br>Smoker = "煙鬼"<br>則所有叫做 "Smoker" 的玩家將會顯示為 "煙鬼"<br>※取消註解(//)後使用 |

References:  
1. [l4d2_cs_kill_hud](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_cs_kill_hud)
