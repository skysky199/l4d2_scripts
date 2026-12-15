# Tank Rock Ignition

[English](#english) | [中文](#中文)

> Steam Workshop: [Tank Rock Ignition](https://steamcommunity.com/sharedfiles/filedetails/?id=3849640061) (`steam://url/CommunityFilePage/3849640061`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Ignites the rock thrown by a burning tank.

### Setting file

Path: `\ems\tankrockignition\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Always` | `0` | `0` = only when the tank is on fire.<br>`1` = even unignited tank throws burning rocks. |
| `BurnOnAir` | `1` | `0` = disallow.<br>`1` = allow mid-air rocks to be ignited (e.g., by incendiary bullet). |
| `DamageMul` | `10.0` | Damage multiplier when a burning rock hits a player. |
| `DurationRock` | `60.0` | How long the rock burns (in seconds). |
| `DurationVictim` | `2.0` | How long a player burns when hit by a burning rock (in seconds). |
| `IgnoreFireDamageRock` | `1` | `0` = takes burn damage.<br>`1` = burning rocks do not take damage from being on fire. |
| `IgniteProps` | `0` | Burning rock ignites:<br>1 = gas can.<br>2 = propane tank.<br>4 = oxygen tank.<br>8 = firework crate.<br>Add numbers together. |
| `IgnitePropsRange` | `75.0` | Radius for detecting and igniting prop targets. |
| `ModelType` | `"array"` | Rock models in the array are checked for ignition. |

References:
1. [[L4D1 & L4D2] Tank Rock Ignition](https://forums.alliedmods.net/showthread.php?t=315822)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Tank 著火時會丟燃燒中的石頭

### 設定檔

路徑: `\ems\tankrockignition\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Always` | `0` | `0` = 只有燃燒中的Tank<br>`1` = 沒燃燒的 Tank 也會丟出燃燒石頭 |
| `BurnOnAir` | `1` | `0` = 不允許<br>`1` = 允許飛行中的石頭被點燃 (例如燃燒彈) |
| `DamageMul` | `10.0` | 燃燒石頭擊中玩家的傷害加成 |
| `DurationRock` | `60.0` | 石頭會燃燒多久 (秒) |
| `DurationVictim` | `2.0` | 被燃燒石頭擊中後 該玩家會燃燒多久 (秒) |
| `IgnoreFireDamageRock` | `1` | `0` = 會受損<br>`1` = 燃燒石頭不會因燃燒自己而受損 |
| `IgniteProps` | `0` | 燃燒石頭會點燃:<br>1 = 小紅<br>2 = 小白<br>4 = 小綠<br>8 = 小盒<br>將數字相加 |
| `IgnitePropsRange` | `75.0` | 點燃物件的檢測半徑 |
| `ModelType` | `"array"` | 陣列中的石頭模型名稱是點燃的檢查對象 |

References:
1. [[L4D1 & L4D2] Tank Rock Ignition](https://forums.alliedmods.net/showthread.php?t=315822)
