# Idle Penalty

[English](#english) | [中文](#中文)

> Steam Workshop: [Idle Penalty](https://steamcommunity.com/sharedfiles/filedetails/?id=3371883516) (`steam://url/CommunityFilePage/3371883516`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Going idle too many times will result in a penalty.  
Reset every round start.

### Setting file

Path: `\ems\idlepenalty\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Threshold` | `2` | If a player goes idle more than this many times, it will result in a penalty. |
| `PenaltyType` | `1` | 1 = Stagger<br>2 = Drop all weapons<br>4 = Hit with vomit<br>8 = Hurt<br>Add the numbers together to get multiple penalties. |
| `HurtPoints` | `10` | If `PenaltyType` includes Hurt(8), the damage will be this value. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

閒置超過一定次數 會被懲罰  
每回合開始時重置

### 設定檔

路徑: `\ems\idlepenalty\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Threshold` | `2` | 如果玩家閒置次數超過此值 會被懲罰 |
| `PenaltyType` | `1` | 1 = 僵直<br>2 = 掉落所有武器<br>4 = 膽汁效果<br>8 = 傷害<br>將數字相加可得多重懲罰 |
| `HurtPoints` | `10` | 如果 `PenaltyType` 包含傷害(8) 傷害數為此值 |
