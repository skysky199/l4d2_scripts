# Removable Laser Upgrade

[English](#english) | [中文](#中文)

> Steam Workshop: [Removable Laser Upgrade](https://steamcommunity.com/sharedfiles/filedetails/?id=3704633901) (`steam://url/CommunityFilePage/3704633901`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Laser sights on weapons can be removed and placed on the ground.  
※You cannot pick up laser sights removed by others.  
※By default, type `!rl` in chat box.

### Setting file

Path: `\ems\removablelaserupgrade\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Button`<br>`HoldButton` | `0`/`0` | Remove laser by holding one button and then pressing another.<br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>`2048` = Shove (right mouse)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together.<br>※If `HoldButton` = `0`, you can remove laser by pressing only the `Button`. |
| `ChatCmd` | `"rl"` | Typing `!(ChatCmd)` in the chat box = pressing buttons. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br>Typing `scripted_user_func (ConsoleCmd)` in the console = pressing buttons. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

可移除槍上的雷射瞄準器並放置於地上  
※不能撿別人拆下來的  
※預設是在聊天欄輸入 `!rl`

### 設定檔

路徑: `\ems\removablelaserupgrade\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Button`<br>`HoldButton` | `0`/`0` | 按住...鍵並使用...鍵移除<br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>`2048` = 推 (滑鼠右鍵)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加<br>※如果`HoldButton` = `0` 只需使用`Button`即可 |
| `ChatCmd` | `"rl"` | 在聊天欄輸入 `!(ChatCmd)` 等同按按鍵 |
| `ConsoleCmd` | `""` | ※需要 [開啟Scripted Mode](../../main/EnableScriptedMode) 跟 [這個](../../main/ScriptedModeHooksLoader)<br>在控制台輸入 `scripted_user_func (ConsoleCmd)` 等同按按鍵 |
