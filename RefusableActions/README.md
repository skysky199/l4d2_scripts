# Refusable Actions

[English](#english) | [中文](#中文)

> Steam Workshop: [Refusable Actions](https://steamcommunity.com/sharedfiles/filedetails/?id=3658827685) (`steam://url/CommunityFilePage/3658827685`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows you to refuse healing, reviving from incapped, or respawning by defibrillator from others.  
※Default is holding `+speed` (walk: `shift` key) and pressing `+netg` (scoreboard: `tab` key).

### Setting file

Path: `\ems\refusableactions\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `AllowRefuse` | `15` | Which actions can be refused?<br>`1` = healing.<br>`2` = reviving from hanging.<br>`4` = reviving from down.<br>`8` = respawning by defib.<br>Add numbers together. |
| `Button`<br>`HoldButton` | `65536`<br>`131072` | Refuse actions by holding one button and then pressing another.<br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>`2048` = Shove (right mouse)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together.<br><br>※If `HoldButton` = `0`, pressing only the `Button` can refuse.<br>※Buttons may be unavailable in some states. Test them yourself. |
| `PrintHint` | `0` | If `1`, show a hint in chat box to refuser and refusee when refused. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br><br>Typing `scripted_user_func (ConsoleCmd)` in the console = pressing buttons.<br><br>※If you want to use it together with a real key<br>(`"+use;scripted_user_func abc"` for example),<br>you need to set `BindWithInput` = `1`.<br>Otherwise, it will execute twice. (It doesn’t really matter for this script, I think.)<br>(Valve magic) |

References:  
1. [[L4D/L4D2] Heal Refuse](https://forums.alliedmods.net/showthread.php?p=2691565)

Translation phrases file is located at `\ems\translations\refusableactions.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

Special code name:

| Code | Description |
| :--- | :--- |
| `{1}` | Player's name. |
| `{2}` | The character name used by the player. |
| `{3}` | Replaced by the actions. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許你拒絕他人的治療/倒地拉起/電擊復活 ~~誰都不能阻止我看戲~~  
※預設是按住 `+speed` (走路: `shift` 鍵)並按下 `+netg` (記分板: `tab` 鍵)

### 設定檔

路徑: `\ems\refusableactions\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `AllowRefuse` | `15` | 哪些行為可以被拒絕?<br>`1` = 治療<br>`2` = 掛邊拉起<br>`4` = 倒地拉起<br>`8` = 電擊器復活<br>將數字加總 |
| `Button`<br>`HoldButton` | `65536`<br>`131072` | 按住...並使用...鍵拒絕<br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>`2048` = 推 (滑鼠右鍵)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果 `HoldButton` = `0` 只需使用 `Button` 即可拒絕<br>※不是所有的鍵在所有的狀態都可以使用 自行測試 |
| `PrintHint` | `0` | 如果是 `1` 拒絕時 在拒絕與被拒絕者的聊天欄顯示提示 |
| `ConsoleCmd` | `""` | ※需要 [開啟Scripted Mode](../../main/EnableScriptedMode) 與 [這個](../../main/ScriptedModeHooksLoader)<br><br>在控制台輸入 `scripted_user_func (ConsoleCmd)` 等同按按鍵<br><br>※如果你要與真的按鍵同時使用<br>(例如 `"+use;scripted_user_func abc"`)<br>需要將 `BindWithInput` = `1` 否則會執行2次 (其實好像也無所謂)<br>(問就是Valve魔法) |

References:  
1. [[L4D/L4D2] Heal Refuse](https://forums.alliedmods.net/showthread.php?p=2691565)

翻譯詞檔案位於 `\ems\translations\refusableactions.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :--- | :--- |
| `{1}` | 玩家的名字 |
| `{2}` | 玩家使用的角色名 |
| `{3}` | 依據 動作 |
