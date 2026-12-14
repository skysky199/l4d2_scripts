# CI Melee Attached on Spawn

[English](#english) | [中文](#中文)

> Steam Workshop: [CI Melee Attached on Spawn](https://steamcommunity.com/sharedfiles/filedetails/?id=3687418286) (`steam://url/CommunityFilePage/3687418286`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Attach a melee weapon to common infected's hand on spawn.  
Optional: [Damage multiplier](../../main/CIMeleeAttachedOnSpawnDamageMultiplier).

### Setting file

Path: `\ems\cimeleeattachedonspawn\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Type` | `3` | Which type to attach a melee?<br>`1` = common infected<br>`2` = uncommon infected<br>Add numbers together. |
| `Chance` | `100` | Probability of attachment. |
| `ModelScale` | `1.2` | Scaling of the melee when attached. |
| `AttachMax` | `30` | Maximum number of melee attachments that can exist simultaneously in the game. |
| `DropMelee` | `0` | If `1`, when a CI dies, it will drop its attached melee. |
| `DropMax` | `10` | The maximum number of dropped melees (from this script) that can exist simultaneously in the game.<br>When the limit is reached, the oldest dropped melee weapons are removed first.<br>(Equipped melees are excluded.) |
| `HandCheck` | `0` | `0` = disable.<br>`1` = enable severed hand check. |
| `Melees` | `"array"` | The attached melee is selected randomly from here.<br>※Duplicates increase chance for that melee. |

References:  
1. [[L4D2]CI with melee](https://forums.alliedmods.net/showthread.php?p=2774654)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

普感生成時 附加近戰在手上  
可選: [傷害加成](../../main/CIMeleeAttachedOnSpawnDamageMultiplier)

### 設定檔

路徑: `\ems\cimeleeattachedonspawn\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Type` | `3` | 附加近戰武器到哪種類型?<br>`1` = 普通感染者<br>`2` = 稀有感染者<br>將數字相加 |
| `Chance` | `100` | 附加的機率 |
| `ModelScale` | `1.2` | 附加的近戰縮放比例 |
| `AttachMax` | `30` | 場上同時存在 附加的近戰的最大數量 |
| `DropMelee` | `0` | 如果為`1` 普感死亡時 掉落該近戰 |
| `DropMax` | `10` | 場上同時存在 (由此腳本)掉落的近戰的最大數量<br>從最早掉落的開始移除 (不會移除被裝備的) |
| `HandCheck` | `0` | `0` = 不開啟<br>`1` = 開啟斷手檢查 |
| `Melees` | `"array"` | 附加的近戰 隨機挑選<br>※可以重複 使該近戰機率提升 |

References:  
1. [[L4D2]CI with melee](https://forums.alliedmods.net/showthread.php?p=2774654)
