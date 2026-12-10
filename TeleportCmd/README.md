# Teleport Command

[English](#english) | [中文](#中文)

> Steam Workshop: [Teleport Command](https://steamcommunity.com/sharedfiles/filedetails/?id=3406880855) (`steam://url/CommunityFilePage/3406880855`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

[Integrated ver.](../../main/AdminCommands_Teleport)

※If nothing unexpected happens, this won’t be updated anymore.

Teleport the player to the specified target or coordinates.

Chat triggers:  
`!tp <targets> <location>`  
※Require Admin permission.

Code names:

| Type | Description |
| :--- | :--- |
| Target | `all` = all survivors.<br>`l4d1` = all l4d1 team survivors.<br>`bots` = all survivor bots.<br>`me` = yourself. |
| Position | `look` = looking position<br>`start` = start area, a.k.a start saferoom/checkpoint.<br>`end` = end area, a.k.a end saferoom/checkpoint.<br>`finale` = finale area. |

Examples:

| Command | Description |
| :--- | :--- |
| `!tp 1 -2 3`<br>`!tp me 1 -2 3`<br>`!tp all 1 -2 3` | Teleport OO to the absolute coordinate `(1,-2,3)`. |
| `!tp ~ ~ ~10`<br>`!tp me ~ ~ ~10`<br>`!tp all ~ ~ ~10` | Teleport OO to the <u>relative</u> coordinate `(0,0,10)`. |
| `!tp ellis`<br>`!tp me ellis`<br>`!tp all ellis` | Teleport OO to Ellis,<br>or to the human whose character is Ellis. |
| `!tp start`<br>`!tp me start`<br>`!tp all start` | Teleport OO to the start area. |

※ `~` is the smae as `~0`.  
※Absolute and relative coordinates can be mixed together, such as `!tp ~-10 -55 ~`.  
※Start/end/finale area may not exist.

Translation phrases file is located at `\ems\translations\teleportcmd.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

[整合版](../../main/AdminCommands_Teleport)

※沒意外的話 此處不再更新

傳送玩家至指定目標或座標

指令:  
`!tp <targets> <location>`  
※Require Admin permission.

代號:

| 類型 | 說明 |
| :--- | :--- |
| 目標 | `all` = 所有倖存者<br>`l4d1` = 所有l4d1隊伍的倖存者<br>`bots` = 所有倖存者電腦<br>`me` = 你自己 |
| 位置 | `look` = 看的位置<br>`start` = 起點區域/安全室<br>`end` = 終點區域/安全室<br>`finale` = 救援區域 |

範例:

| 指令 | 說明 |
| :--- | :--- |
| `!tp 1 -2 3`<br>`!tp me 1 -2 3`<br>`!tp all 1 -2 3` | 傳送OO到絕對座標 `(1,-2,3)` |
| `!tp ~ ~ ~10`<br>`!tp me ~ ~ ~10`<br>`!tp all ~ ~ ~10` | 傳送OO到<u>相對</u>座標 `(0,0,10)` |
| `!tp ellis`<br>`!tp me ellis`<br>`!tp all ellis` | 傳送OO到Ellis, 或到使用Ellis的人類玩家 |
| `!tp start`<br>`!tp me start`<br>`!tp all start` | 傳送OO到起點區域 |

※ `~` 與 `~0` 同義  
※絕對與相對座標可混用 如 `!tp ~-10 -55 ~`  
※起點/終點/救援區域不一定存在

翻譯詞檔案位於`\ems\translations\teleportcmd.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages
