# Prop Loot

[English](#english) | [中文](#中文)

> Steam Workshop: [Prop Loot](https://steamcommunity.com/sharedfiles/filedetails/?id=3833730726) (`steam://url/CommunityFilePage/3833730726`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Destroy props to find items.  
※Default is crates only. ~~And randomly assigned items and probabilities.~~

### Setting file

Path: `\ems\proploot\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `PropsToCheck` | `"table"` | Prop model names to check and their corresponding entities selection table name.<br>The table name can be anything.<br><br>Ex:<br>`["model1"] = "aaa",`<br>→ When an object with this model is destroyed, entities will be selected for spawning based on the "aaa" table. |
| `FilesToLoad` | `"table"` | File path corresponding to the entity selection table name.<br>The names can be anything.<br><br>Ex:<br>`aaa = ["bbb/ccc", "xxx", "yyy"]`<br>→ Load the files `\ems\proploot\bbb\ccc.tbl`, `\ems\proploot\xxx.tbl`, and `\ems\proploot\yyy.tbl` into the "aaa" table. |
| `BreakPrint` | `0` | 0 = nothing.<br>1 = print prop information to the console when a prop is broken. |

Description of the entity table:  
※Each file is limited to about 16k characters. <u>Exceeding this limit will cause data to be lost.</u>  
※The table name (e.g. junk1, junk2, etc.) can be anything, as long as it is unique across all files.  

| Field | Description |
| :--- | :--- |
| `weight` | Weighted probability for spawning the corresponding entities. |
| `ents` | When selected, all entities in the array will be spawned. |

Description of the **`ents`**' parameter:
| `type` | <u>Underlined</u> indicates required.<br>*Italic* indicates array can be used to specify range. (`[min, max]`) |
| :--- | :--- |
| `prop` | Non-interactive objects.<br>- <u>`mdl`</u>: model name.<br>- `pos`: position relative to the center of the crate. (`Vector(x,y,z)`)<br>- `ang`: absolute angle. (`QAngle(x,y,z)`)<br>- *`skin`*: model skin selection. (`0, 1, ...`) |
| `weapon` | Weapons / Items / Carryables / Upgrades / Ammo piles.<br>- <u>`name`</u>: weapon's name. (Ammo pile is `weapon_ammo` or `ammo`)<br>- `mdl`: model name (for ammo piles only).<br>- `melee`: specify melee weapon name (for melee weapons only).<br>- `pos`: position relative to the center of the crate.<br>- `ang`: absolute angle.<br>- *`skin`*: model skin selection.<br>- *`ammo`*: reserve ammo count (0 if unspecified).<br>- *`clip`*: magazine ammo count (full if unspecified).<br>- `upgrade`: apply upgrades.<br>(1 = incendiary, 2 = explosive, 4 = laser. Add numbers together)<br>- *`ammo_upgrade`*: upgraded ammo count. (No additional reserve ammo will be added.) (0 if unspecified). |
| `ragdoll` | Ragdoll-specific.<br>- <u>`mdl`</u>: model name.<br>- `pos`: position relative to the center of the crate.<br>- `ang`: absolute angle.<br>- *`skin`*: model skin selection. |

References:
1. [Junk in Crates](https://steamcommunity.com/sharedfiles/filedetails/?id=3239251469)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

破壞物件會掉落物品  
※預設只有板條箱 ~~跟用腳寫的出貨東西與機率~~

### 設定檔

路徑: `\ems\proploot\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `PropsToCheck` | `"table"` | 需要檢查的物件模型名稱與對應之選擇生成實體表名<br>表名隨意<br><br>例:<br>`["model1"] = "aaa",`<br>→ 破壞此模型之物件時將依據 "aaa"表 選擇生成實體 |
| `FilesToLoad` | `"table"` | 選擇生成實體表名之對應讀取檔案路徑<br>名稱隨意<br><br>例:<br>`aaa = ["bbb/ccc", "xxx", "yyy"]`<br>→ 讀取 `\ems\proploot\bbb\ccc.tbl` `\ems\proploot\xxx.tbl` 與 `\ems\proploot\yyy.tbl` 檔案至 "aaa"表 |
| `BreakPrint` | `0` | 0 = 無<br>1 = 破壞物件時 在控制台顯示物件資訊 |

實體表的設定說明:  
※每個檔案限約16k字元數 <u>超過的話 資料會消失</u>  
※表名隨意(junk1/junk2之類的那個) 所有檔案下唯一就可以  

| 欄位 | 說明 |
| :--- | :--- |
| `weight` | 對應實體生成的機率權重 |
| `ents` | 被選中後 生成該陣列中的所有實體 |

**`ents`** 的設定說明:

| **`類型`** | <u>底線</u>表示必填<br>*斜體*表示可以用陣列表示範圍 (`[min, max]`) |
| :--- | :--- |
| `prop` | 不可互動之物件<br>- <u>`mdl`</u>: 模型名<br>- `pos`: 相對板條箱的中心位置 (`Vector(x,y,z)`)<br>- `ang`: 絕對角度 (`QAngle(x,y,z)`)<br>- *`skin`*: 模型皮膚選擇 (`0, 1, ...`) |
| `weapon` | 武器 / 物品 / 攜帶類 / 升級類 / 彈藥堆<br>- <u>`name`</u>: 武器名 (彈藥堆為`weapon_ammo` 或 `ammo`)<br>- `mdl`: 模型名 (彈藥堆專用)<br>- `melee`: 指定近戰名 (近戰武器專用)<br>- `pos`: 相對板條箱的中心位置<br>- `ang`: 絕對角度<br>- *`skin`*: 模型皮膚選擇<br>- *`ammo`*: 備彈數 (未指定則為0)<br>- *`clip`*: 彈匣數 (未指定則為滿)<br>- `upgrade`: 套用升級<br>(1 = 燃燒彈 2 = 高爆彈 4 = 雷射 將數字相加)<br>- *`ammo_upgrade`*: 升級彈藥數 (不會額外加備彈) (未指定則為0) |
| `ragdoll` | 布娃娃專用<br>- <u>`mdl`</u>: 模型名<br>- `pos`: 相對板條箱的中心位置<br>- `ang`: 絕對角度<br>- *`skin`*: 模型皮膚選擇 |

References:
1. [Junk in Crates](https://steamcommunity.com/sharedfiles/filedetails/?id=3239251469)
