# Grenade Throwing Notifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Grenade Throwing Notifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3682985911) (`steam://url/CommunityFilePage/3682985911`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Display a hint in chat box when someone throws a grenade.

Translation phrases file is located at `\ems\translations\grenadethrowingnotifier.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

Special code name:

| Code | Description |
| :---: | :--- |
| `{1}` | Player's name. |
| `{2}` | The character name used by the player. |
| `{3}` | Replaced by `weapon_molotov`, `weapon_pipe_bomb` or `weapon_vomitjar`. |
| `{4}` | Replaced by `weapon_grenade`. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

有人丟投擲物時 在聊天欄提示

翻譯詞檔案位於 `\ems\translations\upgradedeployednotifier.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :---: | :--- |
| `{1}` | 玩家的名字 |
| `{2}` | 玩家使用的角色名 |
| `{3}` | 依據 `weapon_molotov` `weapon_pipe_bomb` 與 `weapon_vomitjar` |
| `{4}` | 依據 `weapon_grenade` |
