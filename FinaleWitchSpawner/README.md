# Finale Witch Spawner

[English](#english) | [中文](#中文)

> Steam Workshop: [Finale Witch Spawner](https://steamcommunity.com/sharedfiles/filedetails/?id=3776178433) (`steam://url/CommunityFilePage/3776178433`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Spawns startled witches in the tank stages (waves) of finale.  
※Tank spawn is the trigger, so if no tank is spawned for some reason, witches will not spawn either.

### Setting file

Path:  
`\ems\finalewitchspawner\settings.tbl`  
`\ems\finalewitchspawner\\maps\(mapname).tbl`

※Only loaded on the corresponding map & (mapname).tbl has higher priority.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Amount` | `"table"` | Number of witches to spawn.<br>**General**: non-gauntlet-type finale.<br>※Some finales have more than 3 Tank stages. Add additional elements as needed.<br>**Gauntlet**: gauntlet-type rescue.<br>**Escape**: when the rescue vehicle arrives. |
| `SpawnChance` | `100` | Chance of successful spawn (in %). |
| `BrideChance` | `1` | Chance to spawn as the bride (in %). |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

救援的Tank階段(波數)會生成已觸發的Witch  
※Tank生成是觸發器 即因某些原因無 Tank 生成則 Witch 也不會生成

### 設定檔

路徑:  
`\ems\finalewitchspawner\settings.tbl`  
`\ems\finalewitchspawner\\maps\(mapname).tbl`

※只有在對應地圖時才會讀取 & (mapname).tbl優先

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Amount` | `"table"` | 生成幾隻witch<br>**General**: 非突進型救援<br>※有些救援有超過3個Tank階段 自行新增<br>**Gauntlet**: 突進型救援<br>**Escape**: 載具抵達時 |
| `SpawnChance` | `100` | 生成成功的機率(%) |
| `BrideChance` | `1` | 生成的是新娘的機率(%) |
