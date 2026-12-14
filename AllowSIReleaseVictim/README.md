# Allow SI Release Victim

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow SI Release Victim](https://steamcommunity.com/sharedfiles/filedetails/?id=3659907176) (`steam://url/CommunityFilePage/3659907176`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows you to manually release a survivor you’re grabbing.  
※Default is pressing `+duck` (crouch: `ctrl` key).

### Setting file

Path: `\ems\allowsireleasevictim\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `NextAbility` | `5.0 for all` | Ability cooldown after release. |
| `NextAttack` | `3.0 for all` | Claw attack cooldown after release. |
| `Stamina` | `4000.0 for all` | Forced fatigue value after release.<br><br>Fatigue reference:<br>The higher it is, the slower you move.<br>When it > 3000 (approximately), you cannot move.<br>It automatically decreases by 1000 per second. |
| `Button`<br>`HoldButton` | `65536`<br>`131072` | Release by holding one button and then pressing another.<br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>`2048` = Shove (right mouse)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together.<br><br>※If `HoldButton` = `0`, pressing only the `Button` can release.<br>※Buttons may be unavailable in some states. Test them yourself. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br><br>Typing `scripted_user_func (ConsoleCmd)` in the console = pressing buttons.<br><br>※If you want to use it together with a real key<br>(`"+use;scripted_user_func abc"` for example),<br>you need to set `BindWithInput` = `1`.<br>Otherwise, it will execute twice. (It doesn’t really matter for this script, I think.)<br>(Valve magic) |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許你手動釋放被你控的倖存者  
※預設是按下 `+duck` (蹲下: `ctrl` 鍵)

### 設定檔

路徑: `\ems\allowsireleasevictim\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `NextAbility` | `5.0 for all` | 釋放後 技能的冷卻時間 |
| `NextAttack` | `3.0 for all` | 釋放後 爪擊的冷卻時間 |
| `Stamina` | `4000.0 for all` | 釋放後 強制疲勞值<br><br>※疲勞值參考:<br>越高移動速度越慢<br>(大約) > 3000 無法移動<br>會自動減少1000/每秒 |
| `Button`<br>`HoldButton` | `65536`<br>`131072` | 按住...並使用...鍵釋放<br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>`2048` = 推 (滑鼠右鍵)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果 `HoldButton` = `0` 只需使用 `Button` 即可釋放<br>※不是所有的鍵在所有的狀態都可以使用 自行測試 |
| `ConsoleCmd` | `""` | ※需要 [開啟Scripted Mode](../../main/EnableScriptedMode) 與 [這個](../../main/ScriptedModeHooksLoader)<br><br>在控制台輸入 `scripted_user_func (ConsoleCmd)` 等同按按鍵<br><br>※如果你要與真的按鍵同時使用<br>(例如 `"+use;scripted_user_func abc"`)<br>需要將 `BindWithInput` = `1` 否則會執行2次 (其實好像也無所謂)<br>(問就是Valve魔法) |
