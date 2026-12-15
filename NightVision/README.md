# Night Vision

[English](#english) | [中文](#中文)

> Steam Workshop: [Night Vision](https://steamcommunity.com/sharedfiles/filedetails/?id=3749280050) (`steam://url/CommunityFilePage/3749280050`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Survivors and Infected can toggle night vision.  
※Default is to press flashlight (F) twice.  
※Infected/Dead survivor cannot use flashlights, so a different trigger method is required to use this.

### Setting file

Path: `\ems\nightvision\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `AllowedTeams` | `3` | Allowed players:<br>1 = survivors team.<br>2 = infected team.<br>Add the numbers together. |
| `Hint` | `1` | Hint position:<br>`0` = disable.<br>`1` = center of the screen.<br>`2` = chat box. |
| `DurationMax` | `0` | How long can it be used?<br>※0 = unlimited. |
| `Loss` | `1` | DurationMax consumed per second while active. |
| `Recharge` | `1` | DurationMax restored per second while inactive. |
| `DoubleF` | `1` | `0` = disable.<br>`1` = trigger by pressing flashlight (F) twice. |
| `Button`<br>`HoldButton` | `0`<br>`0` | Hold HoldButton and press Button to trigger.<br>See [here](../../main/docs/button_value.md#english) for all button values.<br>Add the numbers together.<br><br>※If HoldButton = 0, only Button needs to be pressed. |
| `ChatCmd` | `""` | Typing !(ChatCmd) in the chat box = pressing buttons. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br><br>Typing scripted_user_func (ConsoleCmd) in the console = pressing buttons. |

References:  
1. [[L4D & L4D2] Night Vision](https://forums.alliedmods.net/showthread.php?p=1534293)

Translation phrases file is located at `\ems\translations\nightvision.tbl`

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

倖存者與感染者可以開啟夜視功能  
※預設為連按兩次手電筒(F)  
※感染者/死亡的倖存者無法開啟手電筒 因此需要修改為其他觸發方式才能使用

### 設定檔

路徑: `\ems\nightvision\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `AllowedTeams` | `3` | 允許誰使用:<br>1 = 倖存者隊伍<br>2 = 感染者隊伍<br>將數字相加 |
| `Hint` | `1` | 提示位置:<br>`0` = 關閉<br>`1` = 畫面中央<br>`2` = 聊天欄 |
| `DurationMax` | `0` | 可以用多久?<br>※0 = 無限制 |
| `Loss` | `1` | 使用時 每一秒消耗多少 DurationMax |
| `Recharge` | `1` | 未使用時 每一秒補充多少 DurationMax |
| `DoubleF` | `1` | `0` = 關閉<br>`1` = 連續按2次手電筒(F)觸發 |
| `Button`<br>`HoldButton` | `0`<br>`0` | 按住 HoldButton 並按下 Button 觸發<br>所有的按鍵看[這裡](../../main/docs/button_value.md#中文)<br>將數字相加<br><br>※如果 HoldButton = 0 則只需按 Button 即可 |
| `ChatCmd` | `""` | 在聊天欄輸入 !(ChatCmd) 等同按按鍵 |
| `ConsoleCmd` | `""` | ※需要 [開啟Scripted Mode](../../main/EnableScriptedMode) 跟 [這個](../../main/ScriptedModeHooksLoader)<br><br>在控制台輸入 scripted_user_func (ConsoleCmd) 等同按按鍵 |

References:  
1. [[L4D & L4D2] Night Vision](https://forums.alliedmods.net/showthread.php?p=1534293)

翻譯詞檔案位於 `\ems\translations\nightvision.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
