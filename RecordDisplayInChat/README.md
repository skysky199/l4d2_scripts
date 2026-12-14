# Record Display in Chat

[English](#english) | [中文](#中文)

> Steam Workshop: [Record Display in Chat](https://steamcommunity.com/sharedfiles/filedetails/?id=3383135170) (`steam://url/CommunityFilePage/3383135170`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(You can choose not to enable it, but the (damage) accuracy will drop)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(same as above)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Display records in the chat box when round ends.  
※If the campaign is not completed normally, the campaign records need to be manually cleared. (By restarting the game or using the commands)  
※The default settings do not display the kill records for the map and campaign. Modify the translations file to display.

### Setting file

Path: `\ems\recorddisplayinchat\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `BlacklistMode` | `true` | If true, messages will not be sent to the IDs listed in the **blacklist.txt** file.<br>Otherwise, messages will only be sent to the IDs listed in the **whitelist.txt** file. |
| `DisplayCmd` | `"recs"` | Check current records.<br>※Not affected by the blacklist/whitelist.<br><br>`!(DisplayCmd) r` - Force display of kill records by round.<br>`!(DisplayCmd) m` - Force display of kill records by map.<br>`!(DisplayCmd) c` - Force display of kill records by campaign. |
| `DisplayAll` | `0` | `0` = display command output records to issuer only.<br>`1` = display command output records to all players, subject to the blacklist/whitelist.<br>`2` = display command output records to all players. |
| `Sorting` | `[ ]` | According to what rules are the records sorted?<br>(See example in the image above)<br>Will not sort if the array is empty. |

### Chat triggers

| Command | Description |
| :--- | :--- |
| `!rec` | Add/Remove your ID to/from the **blacklist.txt /whitelist.txt**, depend on the setting of BlacklistMode. |
| `!clear kill`<br>`!clear time`<br>`!clear retry`<br>`!clear all` | Commands for clearing records. |
| `!(DisplayCmd)`<br>*(default: !recs)* | Commands for checking current records. |

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\recorddisplayinchat.tbl`  
All valid **API language code** can be found at https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

Special code name:  
※Starting with R = Round record  
※Starting with M = Map record  
※Starting with C = Campaign record

-Kill Record-
| Code | Description |
| :--- | :--- |
| `{RKILL_SI}`<br>`{MKILL_SI}`<br>`{CKILL_SI}` | Player's SI kill count. |
| `{RHS_SI}`<br>`{MHS_SI}`<br>`{CHS_SI}` | Player's SI headshot-kill count. |
| `{RDMG_SI}`<br>`{MDMG_SI}`<br>`{CDMG_SI}` | Player's damage done to SI. |
| `{RKILL_CI}`<br>`{MKILL_CI}`<br>`{CKILL_CI}` | Player's CI kill count. |
| `{RHS_CI}`<br>`{MHS_CI}`<br>`{CHS_CI}` | Player's CI headshot-kill count. |
| `{RDMG_FF}`<br>`{MDMG_FF}`<br>`{CDMG_FF}` | Player's friendly fire damage done to teammates. |
| `{NAME}` | Player's name. |
| `{CHAR_NAME}` | The character name used by the player. |

-Time Record-
| Code | Description |
| :--- | :--- |
| `{RTIME}`<br>`{MTIME}`<br>`{CTIME}` | Playtime record. |

-Retry Record-
| Code | Description |
| :--- | :--- |
| `{MRETRY}`<br>`{CRETRY}` | Retry record. |

Default:  
※If you set ... = "", message will not be printed.
```
Record =
{
  english = "SI: {olive}{RKILL_SI}{default}[{orange}hs{default}: {olive}{RHS_SI}{default}]({orange}dmg{default}: {olive}{RDMG_SI}{default}), CI: {olive}{RKILL_CI}{default}[{orange}hs{default}: {olive}{RHS_CI}{default}], FF: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
  tchinese = "特: {olive}{RKILL_SI}{default}[{orange}頭{default}: {olive}{RHS_SI}{default}]({orange}傷{default}: {olive}{RDMG_SI}{default}), 普: {olive}{RKILL_CI}{default}[{orange}頭{default}: {olive}{RHS_CI}{default}], 友: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
  schinese = "特: {olive}{RKILL_SI}{default}[{orange}头{default}: {olive}{RHS_SI}{default}]({orange}伤{default}: {olive}{RDMG_SI}{default}), 普: {olive}{RKILL_CI}{default}[{orange}头{default}: {olive}{RHS_CI}{default}], 黑: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
}
PlayTime =
{
  english = "{orange}Time{default} - Round: {olive}{RTIME}{default}, Map: {olive}{MTIME}{default}, Campaign: {olive}{CTIME}"
  tchinese = "{orange}時間{default} - 回合: {olive}{RTIME}{default}, 地圖: {olive}{MTIME}{default}, 戰役: {olive}{CTIME}"
  schinese = "{orange}时间{default} - 回合: {olive}{RTIME}{default}, 地图: {olive}{MTIME}{default}, 战役: {olive}{CTIME}"
}
Retry = 
{
  english = "{orange}Retry{default} - Map: {olive}{MRETRY}{default}, Campaign: {olive}{CRETRY}"
  tchinese = "{orange}團滅{default} - 地圖: {olive}{MRETRY}{default}, 戰役: {olive}{CRETRY}"
  schinese = "{orange}团灭{default} - 地图: {olive}{MRETRY}{default}, 战役: {olive}{CRETRY}"
}
```

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(可以不用 但(傷害)精度下降)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(同上)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

回合結束時, 在聊天欄顯示紀錄  
※如果沒有正常通關戰役, 戰役紀錄需要手動清除 (重開遊戲或使用指令)  
※預設並不會顯示地圖與戰役的擊殺紀錄 自行修改translations檔

### 設定檔

路徑: `\ems\recorddisplayinchat\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `BlacklistMode` | `true` | 如果為 true, 訊息不會發送給ID在 **blacklist.txt** 中的人.<br>否則, 訊息只會發送給ID在 **whitelist.txt** 中的人. |
| `DisplayCmd` | `"recs"` | 查看目前記錄<br>※不受黑/白名單影響<br><br>`!(DisplayCmd) r` - 強制依回合顯示擊殺紀錄<br>`!(DisplayCmd) m` - 強制依地圖顯示擊殺紀錄<br>`!(DisplayCmd) c` - 強制依戰役顯示擊殺紀錄 |
| `DisplayAll` | `0` | `0` = 指令的紀錄顯示只有發出者看的到<br>`1` = 指令的紀錄顯示所有人都看的到 但遵從黑/白名單<br>`2` = 指令的紀錄顯示所有人都看的到 |
| `Sorting` | `[ ]` | 紀錄依什麼規則排序<br>(範例看上圖)<br>空陣列代表不排序 |

### 指令

| 指令 | 說明 |
| :--- | :--- |
| `!rec` | 根據BlacklistMode的設定決定 加入/移除你的ID 到/從 **blacklist.txt /whitelist.txt**. |
| `!clear kill`<br>`!clear time`<br>`!clear retry`<br>`!clear all` | 清除紀錄指令 |
| `!(DisplayCmd)`<br>*(預設: !recs)* | 查看目前記錄指令 |

翻譯詞可自定義 (類似於SourceMod), 檔案位於`\ems\translations\recorddisplayinchat.tbl`  
所有可用的 **API 語言碼** 可在下面的網址找到 https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

特殊代號:  
※R開頭 = 回合紀錄  
※M開頭 = 地圖記錄  
※C開頭 = 戰役紀錄

-擊殺紀錄-
| 代號 | 說明 |
| :--- | :--- |
| `{RKILL_SI}`<br>`{MKILL_SI}`<br>`{CKILL_SI}` | 玩家的特感擊殺數量 |
| `{RHS_SI}`<br>`{MHS_SI}`<br>`{CHS_SI}` | 玩家的特感爆頭擊殺次數 |
| `{RDMG_SI}`<br>`{MDMG_SI}`<br>`{CDMG_SI}` | 玩家對特感造成的傷害 |
| `{RKILL_CI}`<br>`{MKILL_CI}`<br>`{CKILL_CI}` | 玩家的普感擊殺數量 |
| `{RHS_CI}`<br>`{MHS_CI}`<br>`{CHS_CI}` | 玩家的普感爆頭擊殺次數 |
| `{RDMG_FF}`<br>`{MDMG_FF}`<br>`{CDMG_FF}` | 玩家造成的友傷傷害 |
| `{NAME}` | 玩家的名字 |
| `{CHAR_NAME}` | 玩家使用的角色名 |

-時間紀錄-
| 代號 | 說明 |
| :--- | :--- |
| `{RTIME}`<br>`{MTIME}`<br>`{CTIME}` | 遊玩時間 |

-團滅紀錄-
| 代號 | 說明 |
| :--- | :--- |
| `{MRETRY}`<br>`{CRETRY}` | 團滅紀錄 |

預設值:  
※如果你設定 ... = "", 不會列印訊息
```
Record =
{
  english = "SI: {olive}{RKILL_SI}{default}[{orange}hs{default}: {olive}{RHS_SI}{default}]({orange}dmg{default}: {olive}{RDMG_SI}{default}), CI: {olive}{RKILL_CI}{default}[{orange}hs{default}: {olive}{RHS_CI}{default}], FF: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
  tchinese = "特: {olive}{RKILL_SI}{default}[{orange}頭{default}: {olive}{RHS_SI}{default}]({orange}傷{default}: {olive}{RDMG_SI}{default}), 普: {olive}{RKILL_CI}{default}[{orange}頭{default}: {olive}{RHS_CI}{default}], 友: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
  schinese = "特: {olive}{RKILL_SI}{default}[{orange}头{default}: {olive}{RHS_SI}{default}]({orange}伤{default}: {olive}{RDMG_SI}{default}), 普: {olive}{RKILL_CI}{default}[{orange}头{default}: {olive}{RHS_CI}{default}], 黑: {olive}{RDMG_FF}{default} - {lightgreen}{NAME}"
}
PlayTime =
{
  english = "{orange}Time{default} - Round: {olive}{RTIME}{default}, Map: {olive}{MTIME}{default}, Campaign: {olive}{CTIME}"
  tchinese = "{orange}時間{default} - 回合: {olive}{RTIME}{default}, 地圖: {olive}{MTIME}{default}, 戰役: {olive}{CTIME}"
  schinese = "{orange}时间{default} - 回合: {olive}{RTIME}{default}, 地图: {olive}{MTIME}{default}, 战役: {olive}{CTIME}"
}
Retry = 
{
  english = "{orange}Retry{default} - Map: {olive}{MRETRY}{default}, Campaign: {olive}{CRETRY}"
  tchinese = "{orange}團滅{default} - 地圖: {olive}{MRETRY}{default}, 戰役: {olive}{CRETRY}"
  schinese = "{orange}团灭{default} - 地图: {olive}{MRETRY}{default}, 战役: {olive}{CRETRY}"
}
```
