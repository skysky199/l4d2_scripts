# Laser Health Bar

[English](#english) | [中文](#中文)

> Steam Workshop: [Laser Health Bar](https://steamcommunity.com/sharedfiles/filedetails/?id=3703131207) (`steam://url/CommunityFilePage/3703131207`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Network Tweaks](../../main/NetworkTweaks) (`steam://url/CommunityFilePage/3728948119`) *(optional)*

Shows a laser beam above the player and infected heads based on their health.  
※For multiplayer games, you (server-side) must at least set the ConVar **net_maxcleartime** to 0.00001, or it will cause lag due to network congestion.  
※Cannot be displayed to only a specific client. (VScript limitation)

### Setting file

Path: `\ems\laserhealthbar\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Targets` | `384` | `1` = Smoker<br>`2` = Boomer<br>`4` = Hunter<br>`8` = Spitter<br>`16` = Jockey<br>`32` = Charger<br>`64` = Witch<br>`128` = Tank<br>`256` = Survivor<br>`512` = CI<br>Add numbers together.<br>※CI is not recommended, as too many entities and make the screen messy. |
| `BarWidth` | `1.0` | Laser beam width. |
| `BarLength` | `20.0` | Laser beam length. |
| `BarHeight` | `15.0` | Laser beam height relative to the head. |
| `ShowBaseColor` | `1` | `0` = Show remaining health only.<br>`1` = Show full health.<br>※Halves entity count and calculations. |
| `UpdateRate` | `0.01` | Laser beam update frequency. (sec/time) |
| `HibernateRate` | `1.0` | Laser beam update frequency while idle (e.g., player is dead). |
| `Color1`<br>`Color2`<br>`Color3`<br>`BaseColor1`<br>`BaseColor2`<br>`BaseColor3` | `"array"s` | `Color1` = color when the player is healthy.<br>`Color2` = color when the player is injured.<br>`Color3` = color when the player is near death (incapped). |

References:  
1. [[L4D1 & L4D2] HP Laser](https://forums.alliedmods.net/showthread.php?t=330590)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Network Tweaks](../../main/NetworkTweaks) (`steam://url/CommunityFilePage/3728948119`) *(optional)*

根據血量在玩家與感染者頭部上方顯示雷射光線  
※多人遊戲下 (伺服端)至少需要設定ConVar **net_maxcleartime** 為 0.00001 否則會因網路塞車而lag  
※無法僅顯示給某個客戶端 (VScript限制)

### 設定檔

路徑: `\ems\laserhealthbar\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Targets` | `384` | `1` = Smoker<br>`2` = Boomer<br>`4` = Hunter<br>`8` = Spitter<br>`16` = Jockey<br>`32` = Charger<br>`64` = Witch<br>`128` = Tank<br>`256` = 倖存者<br>`512` = 普感<br>將數字相加<br>※不推薦CI 除實體數量暴增外 畫面很亂 |
| `BarWidth` | `1.0` | 光線寬度 |
| `BarLength` | `20.0` | 光線長度 |
| `BarHeight` | `15.0` | 光線高度相對於頭部 |
| `ShowBaseColor` | `1` | `0` = 僅顯示剩餘血量<br>`1` = 顯示全部血量<br>※節省一半實體數量與計算量 |
| `UpdateRate` | `0.01` | 光線更新頻率 (秒/次) |
| `HibernateRate` | `1.0` | 休眠時(比如玩家死亡時) 光線更新頻率 |
| `Color1`<br>`Color2`<br>`Color3`<br>`BaseColor1`<br>`BaseColor2`<br>`BaseColor3` | `"array"s` | `Color1` = 玩家健康時的顏色<br>`Color2` = 玩家跛腳時的顏色<br>`Color3` = 玩家瀕死時的顏色 |

References:  
1. [[L4D1 & L4D2] HP Laser](https://forums.alliedmods.net/showthread.php?t=330590)
