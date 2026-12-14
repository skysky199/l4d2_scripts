# Witch Melee Attached on Spawn

[English](#english) | [中文](#中文)

> Steam Workshop: [Witch Melee Attached on Spawn](https://steamcommunity.com/sharedfiles/filedetails/?id=3687749830) (`steam://url/CommunityFilePage/3687749830`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Attach a melee weapon to witch's hand on spawn.

### Setting file

Path: `\ems\witchmeleeattachedonspawn\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Type` | `3` | Which type to attach a melee?<br>`1` = normal witch<br>`2` = witch bride<br>Add numbers together. |
| `Chance` | `100` | Probability of attachment. |
| `ModelScale` | `1.2` | Scaling of the melee when attached. |
| `AttachMax` | `30` | Maximum number of melee attachments that can exist simultaneously in the game. |
| `DropMelee` | `0` | If `1`, when a witch dies, it will drop its attached melee. |
| `DropMax` | `10` | The maximum number of dropped melees (from this script) that can exist simultaneously in the game.<br>When the limit is reached, the oldest dropped melee weapons are removed first.<br>(Equipped melees are excluded.) |
| `Melees` | `"array"` | The attached melee is selected randomly from here.<br>※Duplicates increase chance for that melee. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Witch生成時 附加近戰在手上

### 設定檔

路徑: `\ems\witchmeleeattachedonspawn\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Type` | `3` | 附加近戰武器到哪種類型?<br>`1` = 普通Witch<br>`2` = 新娘Witch<br>將數字相加 |
| `Chance` | `100` | 附加的機率 |
| `ModelScale` | `1.2` | 附加的近戰縮放比例 |
| `AttachMax` | `30` | 場上同時存在 附加的近戰的最大數量 |
| `DropMelee` | `0` | 如果為`1` Witch死亡時 掉落該近戰 |
| `DropMax` | `10` | 場上同時存在 (由此腳本)掉落的近戰的最大數量<br>從最早掉落的開始移除 (不會移除被裝備的) |
| `Melees` | `"array"` | 附加的近戰 隨機挑選<br>※可以重複 使該近戰機率提升 |
