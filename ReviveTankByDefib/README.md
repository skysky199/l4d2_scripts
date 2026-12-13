# Revive Tank By Defib

[English](#english) | [中文](#中文)

> Steam Workshop: [Revive Tank By Defib](https://steamcommunity.com/sharedfiles/filedetails/?id=3611161192) (`steam://url/CommunityFilePage/3611161192`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows reviving Tank by a defibrillator.

### Setting file

Path: `\ems\revivetankbydefib\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `CorpseLifeTime` | `20.0` | Time in seconds for the Tank's corpse to remain.<br>Cannot be revived after this duration. |
| `HealthDecay` | `0.5` | Respawn health decay multiplier.<br>Formula: `health * (HealthDecay ^ revival count)`<br>~~※Not XOR~~ |
| `AllowTimes` | `2` | A Tank can be revived up to this many times. |

### References
1. [[L4D2] Use dedfibrillartor to rescue Tank](https://forums.alliedmods.net/showthread.php?t=351827)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許使用電擊器將Tank救活

### 設定檔

路徑: `\ems\revivetankbydefib\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `CorpseLifeTime` | `20.0` | 可以趁熱的時間(秒)<br>時間超過後不可復活 |
| `HealthDecay` | `0.5` | 復活血量衰減倍率<br>公式: `血量 * (HealthDecay ^ 復活次數)`<br>~~※不是XOR~~ |
| `AllowTimes` | `2` | Tank 可以復活的次數 |

### References
1. [[L4D2] Use dedfibrillartor to rescue Tank](https://forums.alliedmods.net/showthread.php?t=351827)
