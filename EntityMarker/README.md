# Entity Marker

[English](#english) | [中文](#中文)

> Steam Workshop: [Entity Marker](https://steamcommunity.com/sharedfiles/filedetails/?id=3427049544) (`steam://url/CommunityFilePage/3427049544`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Use "Look" (vocalize) or press buttons can mark entities (glowing), including survivors/infecteds/weapons/alarm cars/rocks.

※Optional, requires SourceMod:  
If you do not want to use the plugin below for some reason (though I doubt anyone will), this includes a direct vocalize command input check (i.e., no delay).  
Unpack the .vpk file and compile the included .sp file yourself.

### Setting file

Path: `\ems\entitymarker\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `CanMark` | `65535` | Which entities can be marked?<br>1 = Spot (not targeting an entity)<br>2 = Weapon<br>4 = Survivor<br>8 = SI<br>16 = Tank<br>32 = Witch<br>64 = CI<br>128 = Alarm car<br>256 = Rock<br>Add numbers together. |
| `MarkCooldown` | `0.5` | How often, in seconds, can survivors mark entities? |
| `SpriteModel` | `"materials/vgui/icon_arrow_down.vmt"` | Texture name of "spot". |
| `SpotType` | `0` | Type of "spot":<br>0 = point<br>1 = point + circle (static)<br>2 = point + circle (breathing)<br>3 = point + cross (static)<br>4 = point + cross (rotating) |
| `Announce` | `1` for all | 1 = Display marked entity's name in chat. |
| `MarkRange` | `250.0` for weapons, `2500.0` for others | The distance between the marker and the entity must be below this value.<br>Otherwise, the entity cannot be marked. |
| `GlowColor`<br>`GlowTimer`<br>`GlowRange` | Color:<br>blue for weapons<br>purple for infecteds<br>green for survivors<br>white for spot<br>red for alarm car<br>Timer:<br>10.0 for all<br>Range:<br>2500.0 for all | Glow color/duration/visibility range settings |
| `HoldButton`<br>`PressButton` | `131072`<br>`32` | Hold the button and press the other button can mark.<br>Default is hold "Shift" and press "E".<br>※If `HoldButton` is set to 0, you only need to press the `PressButton` to mark.<br><br>The buttons corresponding to numbers can be seen [here](https://steamcommunity.com/workshop/filedetails/discussion/3426183287/569289747256700368/). |
| `DeadCanMark` | `0` | 0 = only alive players can mark.<br>1 = dead players can mark too.<br>2 = only dead players can mark. |
| `CanRemark` | `0` | 0 = do not allow marking entities that are already glowing.<br>1 = allow. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br><br>Typing `scripted_user_func (ConsoleCmd)` in the console = pressing buttons.<br><br>※If you want to use it together with a real key<br>(`"+use;scripted_user_func abc"` for example),<br>you need to set `BindWithInput = 1`.<br>Otherwise, it will execute twice.<br>(Valve magic) |

References:
1. [l4d2_item_hint](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_item_hint)
2. [Contextual Ping System](https://steamcommunity.com/sharedfiles/filedetails/?id=2638628508)

Translation phrases files are located at `\ems\translations\entitymarker.tbl`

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
| `{NAME}` | Player's name. |
| `{CHAR_NAME}` | The character name used by the player. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

使用 "看" (語音) 或 按按鍵 可標記實體(發光) 包含倖存者/感染者/武器/警報車/石頭

※選擇性 需有SourceMod:  
如果你因為某些原因不想使用下面的插件(雖然我覺得沒有人)  
內附直接檢查語音指令輸入(即無延遲) 自行拆包.vpk並編譯裡面的.sp檔

### 設定檔

路徑: `\ems\entitymarker\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `CanMark` | `65535` | 哪些實體可以被標記?<br>1 = 點 (未瞄準實體)<br>2 = 武器<br>4 = 倖存者<br>8 = 特感<br>16 = Tank<br>32 = Witch<br>64 = 普感<br>128 = 警報車<br>256 = 石頭<br>將數字相加 |
| `MarkCooldown` | `0.5` | 可標記實體的間隔 以秒為單位 |
| `SpriteModel` | `"materials/vgui/icon_arrow_down.vmt"` | "點"的材質名稱 |
| `SpotType` | `0` | "點"的類型:<br>0 = 點<br>1 = 點 + 圓圈 (靜態)<br>2 = 點 + 圓圈 (呼吸)<br>3 = 點 + X (靜態)<br>4 = 點 + X (旋轉) |
| `Announce` | `1` (全部) | 1 = 在聊天欄顯示標記實體的名稱 |
| `MarkRange` | `250.0` (武器), `2500.0` (其他) | 標記與實體之間的距離必須小於此值<br>否則該實體將無法被標記 |
| `GlowColor`<br>`GlowTimer`<br>`GlowRange` | 顏色:<br>武器 藍色<br>感染者 紫色<br>倖存者 綠色<br>點 白色<br>警報車 紅色<br>時間:<br>全部 10.0<br>距離:<br>全部 2500.0 | 發光的顏色/持續時間/可見距離設定 |
| `HoldButton`<br>`PressButton` | `131072`<br>`32` | 按住一個按鈕 再按下另一個按鈕可以標記<br>預設是按住 "Shift" 並按下 "E"<br>※如果設定`HoldButton = 0` 則只需按下 `PressButton` 即可標記<br><br>數字對應的按鈕可以在[這裡](https://steamcommunity.com/workshop/filedetails/discussion/3426183287/569289747256700368/)找到 |
| `DeadCanMark` | `0` | 0 = 只有活著的玩家可以標記<br>1 = 死亡的玩家也可以標記<br>2 = 只有死亡的玩家可以標記 |
| `CanRemark` | `0` | 0 = 不允許標記正在發光的實體<br>1 = 允許 |
| `ConsoleCmd` | `""` | ※需要 [開啟Scripted Mode](../../main/EnableScriptedMode) 跟 [這個](../../main/ScriptedModeHooksLoader)<br><br>在控制台輸入 `scripted_user_func (ConsoleCmd)` 等同按按鍵<br><br>※如果你要與真的按鍵同時使用<br>(例如`"+use;scripted_user_func abc"`)<br>需要將 `BindWithInput = 1` 否則會執行2次<br>(問就是Valve魔法) |

References:
1. [l4d2_item_hint](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_item_hint)
2. [Contextual Ping System](https://steamcommunity.com/sharedfiles/filedetails/?id=2638628508)

翻譯詞檔案位於 `\ems\translations\entitymarker.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :--- | :--- |
| `{NAME}` | 玩家的名字 |
| `{CHAR_NAME}` | 玩家使用的角色名 |
