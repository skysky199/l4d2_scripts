# Breakable Guns

[English](#english) | [中文](#中文)

> Steam Workshop: [Breakable Guns](https://steamcommunity.com/sharedfiles/filedetails/?id=3641521849) (`steam://url/CommunityFilePage/3641521849`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Guns will break after extended use.

### Setting file

Path: `\ems\breakableguns\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Durabilities` | `"table"` | Durability of the corresponding weapon.<br>※`0` = unbreakable. |
| `GiveWeaponOnBreak` | `"table"` | After the gun breaks, give the specified weapon.<br>※`melee` = any available melee. |
| `StaggerOnBreak` | `1` | `0` = disable.<br>`1` = After the gun breaks, stagger the owner. |
| `VocalizeOnBreak` | `1` | `0` = disable.<br>`1` = After the gun breaks, the owner will say something. |
| `HintSound` | `1` | `0` = disable.<br>`1` = After the gun is about to break and breaks, play a sound. |
| `HintText` | `1` | `1` = After the gun is about to break and breaks, print a message to the chat box.<br>`2` = Every time you pick up a gun, print the durability to the chat box.<br>Add numbers together. |
| `DisplayCmd` | `"bg"` | Type `!(cmd)` to check the durability. |
| `DsiplayButton` | `0` | Show durability by pressing button.<br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>`2048` = Shove (right mouse)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together. |
| `DisplayPosition` | `0` | Where to display durability:<br>`0` = chat box.<br>`1` = center of the screen. |

Translation phrases file is located at `\ems\translations\breakableguns.tbl`

API language code: [Steamworks Localization Languages](https://partner.steamgames.com/doc/store/localization/languages)

Color Codes:
- Beige (default color) = `"\x01"` = `"{default}"`
- Bright green = `"\x03"` = `"{lightgreen}"`
- Orange = `"\x04"` = `"{orange}"`
- Olive green = `"\x05"` = `"{olive}"`

Special code name:

| Code | Description |
| :---: | :--- |
| `{1}` | Current durability. |
| `{2}` | Maximum durability. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

槍射久了會壞

### 設定檔

路徑: `\ems\breakableguns\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Durabilities` | `"table"` | 對應的武器耐久<br>※`0` = 不會壞 |
| `GiveWeaponOnBreak` | `"table"` | 槍損壞後 給予設定的武器<br>※`melee` = 任何可用的近戰 |
| `StaggerOnBreak` | `1` | `0` = 關閉<br>`1` = 槍損壞後 僵直持有人 |
| `VocalizeOnBreak` | `1` | `0` = 關閉<br>`1` = 槍損壞後 持有人會說話 |
| `HintSound` | `1` | `0` = 關閉<br>`1` = 槍即將損壞與損壞後 播放聲音 |
| `HintText` | `1` | `1` = 槍即將損壞與損壞後 聊天欄顯示訊息<br>`2` = 每次撿起槍時 聊天欄顯示耐久度<br>將數字相加 |
| `DisplayCmd` | `"bg"` | 聊天欄輸入 `!(cmd)` 可查看耐久值 |
| `DsiplayButton` | `0` | 按...鍵顯示耐久度<br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>`2048` = 推 (滑鼠右鍵)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加 |
| `DisplayPosition` | `0` | 顯示耐久度的地方<br>`0` = 聊天欄<br>`1` = 畫面中央 |

翻譯詞檔案位於 `\ems\translations\breakableguns.tbl`

API language code: [Steamworks Localization Languages](https://partner.steamgames.com/doc/store/localization/languages)

顏色代碼:
- Beige (default color) = `"\x01"` = `"{default}"`
- Bright green = `"\x03"` = `"{lightgreen}"`
- Orange = `"\x04"` = `"{orange}"`
- Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :---: | :--- |
| `{1}` | 目前耐久值 |
| `{2}` | 最大耐久值 |
