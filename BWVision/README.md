# Black and White Vision

[English](#english) | [中文](#中文)

> Steam Workshop: [Black and White Vision](https://steamcommunity.com/sharedfiles/filedetails/?id=3773915504) (`steam://url/CommunityFilePage/3773915504`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow toggle black-and-white vision.  
※Default is type !bw in the chat box.

### Setting file

Path: `\ems\bwvision\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `AllowedInLast` | `100.0` | 0 = not allowed.<br>1 = allow toggling when the you are actually black and white. |
| `Button`<br>`HoldButton` | `32`<br>`0` | Hold HoldButton and press Button to trigger.<br>See [here](../../main/docs/button_value.md#english) for all button values.<br>Add the numbers together.<br><br>※If HoldButton = 0, only Button needs to be pressed. |
| `ChatCmd` | `""` | Typing !(ChatCmd) in the chat box = pressing buttons. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br><br>Typing scripted_user_func (ConsoleCmd) in the console = pressing buttons. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

可以切換黑白狀態視覺效果  
※預設是聊天欄輸入 !bw

### 設定檔

路徑: `\ems\bwvision\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `AllowedInLast` | `100.0` | 0 = 不允許<br>1 = 允許在真正黑白時切換 |
| `Button`<br>`HoldButton` | `32`<br>`0` | 按住 HoldButton 並按下 Button 觸發<br>所有的按鍵看[這裡](../../main/docs/button_value.md#中文)<br>將數字相加<br><br>※如果 HoldButton = 0 則只需按 Button 即可 |
| `ChatCmd` | `""` | 在聊天欄輸入 !(ChatCmd) 等同按按鍵 |
| `ConsoleCmd` | `""` | ※需要 [開啟Scripted Mode](../../main/EnableScriptedMode) 跟 [這個](../../main/ScriptedModeHooksLoader)<br><br>在控制台輸入 scripted_user_func (ConsoleCmd) 等同按按鍵 |
