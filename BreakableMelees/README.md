# Breakable Melees

[English](#english) | [中文](#中文)

> Steam Workshop: [Breakable Melees](https://steamcommunity.com/sharedfiles/filedetails/?id=3621827695) (`steam://url/CommunityFilePage/3621827695`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Melees will break after extended use.

### Setting file

Path: `\ems\breakablemelees\settings.tbl`

Description of settings:  
■means it requires [Broken Melee Models](https://steamcommunity.com/workshop/filedetails/?id=3733423558) (`steam://url/CommunityFilePage/3733423558`)

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Durabilities` | `"table"` | Durability of the corresponding weapon.<br>If not specified, it is `"others"`.<br>※Supports random durability, format: `[min max]`<br>(for example: `fireaxe = [50 100]`)<br>※0 = unbreakable (except in random mode).<br>※Custom melees are also supported, but you have to look up their names yourself. |
| `GiveWeaponOnBreak` | `"array"` | After the melee weapon breaks, give all the weapons specified within. |
| `StaggerOnBreak` | `1` | 0 = disable.<br>1 = After the melee weapon breaks, stagger the owner. |
| `VocalizeOnBreak` | `1` | 0 = disable.<br>1 = After the melee weapon breaks, the owner will say something. |
| `HintSound` | `1` | 0 = disable.<br>1 = After the melee weapon is about to break and breaks, play a sound. |
| `HintText` | `1` | 1 = After the melee is about to break and breaks, print a message to the chat box.<br>2 = Every time you pick up a melee, print the durability to the chat box.<br>Add numbers together. |
| `DisplayCmd` | `"bm"` | Type `!(cmd)` to check the durability. |
| `DsiplayButton` | `0` | Show durability by pressing button.<br>1 = Attack (left mouse)<br>2 = Jump (space)<br>4 = Duck (ctrl)<br>8 = Move forword (w)<br>16 = Move back (s)<br>32 = Use (e)<br>512 = Move Left (a)<br>1024 = Move right (d)<br>2048 = Shove (right mouse)<br>8192 = Reload (r)<br>65536 = Scoreboard (tab)<br>131072 = Walk (shift)<br>524288 = Zoom (middle mouse)<br>Add numbers together. |
| `DisplayPosition` | `0` | Where to display durability:<br>0 = chat box.<br>1 = center of the screen. |
| ■`ChangeBodygroup` | `0` | 0 = off.<br>1 = change damaged model based on durability. |
| ■`DropBreakProp` | `0` | 0 = off.<br>1 = melee weapons drop damaged part when they break. |

References:
1. [Melee Weapons can Break](https://steamcommunity.com/sharedfiles/filedetails/?id=3071288765)

Translation phrases file is located at `\ems\translations\breakablemelees.tbl`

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
| `{1}` | Current durability. |
| `{2}` | Maximum durability. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

近戰用久了會壞

### 設定檔

路徑: `\ems\breakablemelees\settings.tbl`

設定說明:  
■表示需要 [Broken Melee Models](https://steamcommunity.com/workshop/filedetails/?id=3733423558) (`steam://url/CommunityFilePage/3733423558`)

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Durabilities` | `"table"` | 對應的武器耐久<br>若無對應則為 `"others"`<br>※支援隨機 格式: `[min max]`<br>(舉例: `fireaxe = [50 100]`)<br>※0 = 不會壞 (非隨機模式)<br>※自訂近戰也可以 但你要自己去查它的名字 |
| `GiveWeaponOnBreak` | `"array"` | 近戰損壞後 給予設定的所有武器 |
| `StaggerOnBreak` | `1` | 0 = 關閉<br>1 = 近戰損壞後 僵直持有人 |
| `VocalizeOnBreak` | `1` | 0 = 關閉<br>1 = 近戰損壞後 持有人會說話 |
| `HintSound` | `1` | 0 = 關閉<br>1 = 近戰即將損壞與損壞後 播放聲音 |
| `HintText` | `1` | 1 = 近戰即將損壞與損壞後 聊天欄顯示訊息<br>2 = 每次撿起近戰時 聊天欄顯示耐久度<br>將數字相加 |
| `DisplayCmd` | `"bm"` | 聊天欄輸入 `!(cmd)` 可查看耐久值 |
| `DsiplayButton` | `0` | 按...鍵顯示耐久度<br>1 = 攻擊 (滑鼠左鍵)<br>2 = 跳 (空白鍵)<br>4 = 蹲 (ctrl)<br>8 = 往前 (w)<br>16 = 往後 (s)<br>32 = 使用 (e)<br>512 = 往左 (a)<br>1024 = 往右 (d)<br>2048 = 推 (滑鼠右鍵)<br>8192 = 換彈 (r)<br>65536 = 記分板 (tab)<br>131072 = 走路 (shift)<br>524288 = 縮放 (滑鼠中鍵)<br>將數字相加 |
| `DisplayPosition` | `0` | 顯示耐久度的地方<br>0 = 聊天欄<br>1 = 畫面中央 |
| ■`ChangeBodygroup` | `0` | 0 = 關閉<br>1 = 根據耐久度 變更損壞模型 |
| ■`DropBreakProp` | `0` | 0 = 關閉<br>1 = 近戰損壞後 掉落損壞部件 |

### References
1. [Melee Weapons can Break](https://steamcommunity.com/sharedfiles/filedetails/?id=3071288765)

翻譯詞檔案位於`\ems\translations\breakablemelees.tbl`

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
| `{1}` | 目前耐久值 |
| `{2}` | 最大耐久值 |
