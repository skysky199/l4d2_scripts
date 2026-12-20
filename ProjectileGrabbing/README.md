# Projectile Grabbing

[English](#english) | [中文](#中文)

> Steam Workshop: [Projectile Grabbing](https://steamcommunity.com/sharedfiles/filedetails/?id=3859697935) (`steam://url/CommunityFilePage/3859697935`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow survivors grabbing mid-air projectiles. Press attack (`+attack`) to throw after grabbing, or press shove (`+attack2`) to drop.
※Default is pressing the use button(`+use`).

### Setting file

Path: `\ems\projectilegrabbing\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Targets` | `63` | Allowed projectiles:<br>1 = molotov.<br>2 = pipe bomb.<br>4 = vomit juice.<br>8 = grenade launcher.<br>16 = tank's rock.<br>32 = spitter goo.<br>Add numbers together.|
| `BlockAttack` | `1` | 0 = do nothing.<br>1 = disable `+attack` and hide view model while grabbing. |
| `Button`<br>`HoldButton` | `32`<br>`0` | Hold HoldButton and press Button to trigger.<br>See [here](../../main/docs/button_value.md#english) for all button values.<br>Add the numbers together.<br><br>※If HoldButton = 0, only Button needs to be pressed. |
| `ChatCmd` | `""` | Typing !(ChatCmd) in the chat box = pressing buttons. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br><br>Typing scripted_user_func (ConsoleCmd) in the console = pressing buttons. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許倖存者抓住飛行中的投射物 抓住後按攻擊(`+attack`)丟出 按推(`+attack2`)放下
※預設按使用鍵(`+use`)

### 設定檔

路徑: `\ems\projectilegrabbing\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Targets` | `63` | 可抓取的投射物:<br>1 = 火瓶<br>2 = 小白炸彈<br>4 = 綠色果汁<br>8 = 榴彈槍<br>16 = Tank俗頭<br>32 = Spitter酸液球<br>將數字相加 |
| `Button`<br>`HoldButton` | `32`<br>`0` | 按住 HoldButton 並按下 Button 觸發<br>所有的按鍵看[這裡](../../main/docs/button_value.md#中文)<br>將數字相加<br><br>※如果 HoldButton = 0 則只需按 Button 即可 |
| `ChatCmd` | `""` | 在聊天欄輸入 !(ChatCmd) 等同按按鍵 |
| `ConsoleCmd` | `""` | ※需要 [開啟Scripted Mode](../../main/EnableScriptedMode) 跟 [這個](../../main/ScriptedModeHooksLoader)<br><br>在控制台輸入 scripted_user_func (ConsoleCmd) 等同按按鍵 |