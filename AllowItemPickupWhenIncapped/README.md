# Allow Item Pickup When Incapped

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Item Pickup When Incapped](https://steamcommunity.com/sharedfiles/filedetails/?id=3525740971) (`steam://url/CommunityFilePage/3525740971`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Incapped players can pick up items and interact with some buttons or doors.  
※Unable to pick up melee weapons that have already been picked up except for the chainsaw.

### Setting file path
`\ems\allowitempickupwhenincapped\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `Button`<br>`HoldButton` | `524288`/`0` | Pickup item by holding one button and then pressing another.<br>`1` = Attack (left mouse)<br>`4` = Duck (ctrl)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together.<br><br>※If `HoldButton` = `0`, pressing only the `Button` can pickup item. |
| `Range` | `100.0` | Can pickup item if the distance is shorter than this value. |
| `ConsoleCmd` | `""` | ※Requires [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) and [this](../../main/ScriptedModeHooksLoader).<br><br>Typing `scripted_user_func (ConsoleCmd)` in the console = pressing buttons.<br><br>※If you want to use it together with a real key (`"+use;scripted_user_func abc"` for example), you need to set `BindWithInput` = `1`. Otherwise, it will execute twice. (Valve magic) |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

--僅於區域/專用伺服器生效--

倒地時可以撿物品/與部分按鈕或門互動  
※不能撿除電鋸外的已撿過的近戰武器

### 設定檔路徑
`\ems\allowitempickupwhenincapped\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `Button`<br>`HoldButton` | `524288`/`0` | 按住...並使用...鍵撿起物品<br>`1` = 攻擊 (滑鼠左鍵)<br>`4` = 蹲 (ctrl)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果`HoldButton` = `0` 只需使用`Button`即可撿起 |
| `Range` | `100.0` | 與物品距離小於此值才能撿起 |
| `ConsoleCmd` | `""` | ※需要 [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) 與 [這個](../../main/ScriptedModeHooksLoader)<br><br>在控制台輸入 `scripted_user_func (ConsoleCmd)` 等同按按鍵<br><br>※如果你要與真的按鍵同時使用 (例如`"+use;scripted_user_func abc"`) 需要將 `BindWithInput` = `1` 否則會執行2次 (問就是Valve魔法) |
