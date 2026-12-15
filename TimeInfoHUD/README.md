# Time Info HUD

[English](#english) | [中文](#中文)

> Steam Workshop: [Time Info HUD](https://steamcommunity.com/sharedfiles/filedetails/?id=3746108489) (`steam://url/CommunityFilePage/3746108489`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Add (server's) local time and date to the HUD.  
※Cannot change font size, color, etc..

### Setting file

Path: `\ems\timeinfohud\settings.tbl`

※Tables can be added with any name, as long as the name is unique.  
※Removing or commenting out a table = the time HUD will not be displayed.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `ShowTeam` | `0/0` | Display to:<br>`0` = everyone.<br>`1` = survivor team.<br>`2` = infected team. |
| `Blink` | `0/0` | `0` = disable.<br>`1` = text flash effect (red-white) |
| `Background` | `0/0` | `0` = no background.<br>`1` = black background. |
| `Align` | `0/2` | Text alignment:<br>`0` = right.<br>`1` = center.<br>`2` = left. |
| `PositionX` | `0.87/0.01` | HUD horizontal position.<br>※0.0~1.0 |
| `PositionY` | `0.0/0.0` | HUD vertical position.<br>※0.0~1.0 |
| `Width` | `0.12/0.12` | HUD width.<br>※0.0~1.0 |
| `Height` | `0.04/0.04` | HUD height.<br>※0.0~1.0 |
| `Rate` | `1.0/0.0` | Update interval (seconds).<br>0.0 = update only once at each round start. |
| `Format` | `0/4` | See the picture above. |
| `Separator` | `":"/"-"` | See the picture above. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

HUD上增加(伺服器的)本地時間與日期  
※無法變更字體大小/顏色等

### 設定檔

路徑: `\ems\timeinfohud\settings.tbl`

※可以新增表 名稱隨意 不重複就可以  
※移除或註解表 = 不顯示該時間HUD

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `ShowTeam` | `0/0` | 顯示的對象:<br>`0` = 全部<br>`1` = 倖存者隊伍<br>`2` = 感染者隊伍 |
| `Blink` | `0/0` | `0` = 關閉<br>`1` = 文字閃爍(紅白) |
| `Background` | `0/0` | `0` = 無背景<br>`1` = 黑色背景 |
| `Align` | `0/2` | 文字對齊:<br>`0` = 靠右<br>`1` = 置中<br>`2` = 靠左 |
| `PositionX` | `0.87/0.01` | HUD水平位置<br>※0.0~1.0 |
| `PositionY` | `0.0/0.0` | HUD垂直位置<br>※0.0~1.0 |
| `Width` | `0.12/0.12` | HUD寬度<br>※0.0~1.0 |
| `Height` | `0.04/0.04` | HUD高度<br>※0.0~1.0 |
| `Rate` | `1.0/0.0` | 更新頻率(秒)<br>0.0 = 只在回合開始時更新一次 |
| `Format` | `0/4` | 看上圖 |
| `Separator` | `":"/"-"` | 看上圖 |
