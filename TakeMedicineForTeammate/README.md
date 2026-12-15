# Take Medicine For Teammate

[English](#english) | [中文](#中文)

> Steam Workshop: [Take Medicine For Teammate](https://steamcommunity.com/sharedfiles/filedetails/?id=3840952965) (`steam://url/CommunityFilePage/3840952965`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

You can take medicine on behalf of another player.  
In other words, you take the medicine, but its effects are applied to the target.  
※By default, press E (`+use`) while targeting the player.

### Setting file

Path: `\ems\takemedicineforteammate\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Range` | `100.0` | The action will only be triggered if the distance between the user and the target is less than or equal to this value. |
| `Animation` | `"table"` | Play the corresponding animation when triggered.<br>If the value is `""`, no animation.<br>You can refer to [this](https://github.com/ProdigySim/l4d2_structs/blob/master/activity_enum.h) for animations. |
| `Button`<br>`HoldButton` | `32`<br>`0` | Hold `HoldButton` and press `Button` to trigger.<br>See [here](../../main/docs/button_value.md#english) for all button values.<br>Add the numbers together.<br><br>※If `HoldButton` = 0, only `Button` needs to be pressed. |
| `ChatCmd` | `""` | Typing `!(ChatCmd)` in the chat box = pressing buttons. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br><br>Typing `scripted_user_func (ConsoleCmd)` in the console = pressing buttons. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

可以代替玩家吃藥  
即你吃藥但效果給他  
※預設是對著目標按E(`+use`)

### 設定檔

路徑: `\ems\takemedicineforteammate\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Range` | `100.0` | 使用者與目標之間的距離小於或等於此值才會觸發 |
| `Animation` | `"table"` | 觸發時 播放對應動畫<br>若為 `""` 則不播放<br>動畫可以參考[這裡](https://github.com/ProdigySim/l4d2_structs/blob/master/activity_enum.h) |
| `Button`<br>`HoldButton` | `32`<br>`0` | 按住 `HoldButton` 並按下 `Button` 觸發<br>所有的按鍵看[這裡](../../main/docs/button_value.md#中文)<br>將數字相加<br><br>※如果 `HoldButton` = 0 則只需按 `Button` 即可 |
| `ChatCmd` | `""` | 在聊天欄輸入 `!(ChatCmd)` 等同按按鍵 |
| `ConsoleCmd` | `""` | ※需要 [開啟 Scripted Mode](../../main/EnableScriptedMode) 跟 [這個](../../main/ScriptedModeHooksLoader)<br><br>在控制台輸入 `scripted_user_func (ConsoleCmd)` 等同按按鍵 |
