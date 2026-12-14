# Bot Tank Bunny Hop

[English](#english) | [中文](#中文)

> Steam Workshop: [Bot Tank Bunny Hop](https://steamcommunity.com/sharedfiles/filedetails/?id=3673340023) (`steam://url/CommunityFilePage/3673340023`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Bot tank is capable of bunny hopping.  
It will only bunny hop when it sees a survivor, its speed is high enough, and it is within a specific distance range from a survivor.

### Setting file

Path: `\ems\bottankbunnyhop\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Acceleration` | `60.0` | Acceleration per hop. |
| `Initial` | `0.0` | Allow bunny hopping this many seconds after meeting the requirement. |
| `MaxHopTimes` | `0` | Number of hops allowed between two cooldowns.<br>※`0` = unlimited. |
| `Cooldown` | `30.0` | Seconds to wait before starting bunny hops again when hop count >= `MaxHopTimes`.<br>※Valid only if `MaxHopTimes` > `0`. |

References:  
1. https://github.com/fbef0102/L4D1_2-Plugins/blob/master/AI_HardSI/addons/sourcemod/scripting/AI_HardSI/AI_Tank.sp#L99

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Bot Tank 學會了如何連跳(bunny hop)  
只在看到倖存者 速度夠快 及 與倖存者相隔特定距離才會連跳

### 設定檔

路徑: `\ems\bottankbunnyhop\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Acceleration` | `60.0` | 每次跳的加速度 |
| `Initial` | `0.0` | 符合條件後 需等待幾秒後才允許連跳 |
| `MaxHopTimes` | `0` | 兩個Cooldown之間可以連跳幾次<br>※`0` = 無限次 |
| `Cooldown` | `30.0` | 連跳次數 >= `MaxHopTimes` 時<br>需等待幾秒後才會連跳<br>※`MaxHopTimes` > `0` 才有效 |

References:  
1. https://github.com/fbef0102/L4D1_2-Plugins/blob/master/AI_HardSI/addons/sourcemod/scripting/AI_HardSI/AI_Tank.sp#L99
