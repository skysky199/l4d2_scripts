# Tank Melee Attached on Spawn

[English](#english) | [中文](#中文)

> Steam Workshop: [Tank Melee Attached on Spawn](https://steamcommunity.com/sharedfiles/filedetails/?id=3687909568) (`steam://url/CommunityFilePage/3687909568`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Attach a melee weapon to tank's hand on spawn.  
※Bot only.

### Setting file

Path: `\ems\tankmeleeattachedonspawn\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Chance` | `100` | Probability of attachment. |
| `ModelScale` | `1.5` | Scaling of the melee when attached. |
| `AttachMax` | `5` | Maximum number of melee attachments that can exist simultaneously in the game. |
| `DropMelee` | `0` | If `1`, when a tank dies, it will drop its attached melee. |
| `DropMax` | `5` | The maximum number of dropped melees (from this script) that can exist simultaneously in the game.<br>When the limit is reached, the oldest dropped melee weapons are removed first.<br>(Equipped melees are excluded.) |
| `Melees` | `"array"` | The attached melee is selected randomly from here.<br>※Duplicates increase chance for that melee. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Tank生成時 附加近戰在手上  
※只對Bot有效

### 設定檔

路徑: `\ems\tankmeleeattachedonspawn\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Chance` | `100` | 附加的機率 |
| `ModelScale` | `1.5` | 附加的近戰縮放比例 |
| `AttachMax` | `5` | 場上同時存在 附加的近戰的最大數量 |
| `DropMelee` | `0` | 如果為`1` Tank死亡時 掉落該近戰 |
| `DropMax` | `5` | 場上同時存在 (由此腳本)掉落的近戰的最大數量<br>從最早掉落的開始移除 (不會移除被裝備的) |
| `Melees` | `"array"` | 附加的近戰 隨機挑選<br>※可以重複 使該近戰機率提升 |
