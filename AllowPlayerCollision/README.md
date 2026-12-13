# Allow Player Collision

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Player Collision](https://steamcommunity.com/sharedfiles/filedetails/?id=3600709499) (`steam://url/CommunityFilePage/3600709499`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow player collision and make human ladder.  
※CI and witch will also collide with SI. Cannot be modified.

### Setting file path
`\ems\allowplayercollision\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `TargetsOnly` | `0` | `0` = all players can collide with each other<br>`1` = survivors only<br>`2` = SI and tank only<br><br>※Setting it to `1` or `2` allows survivors to clip through SI. |
| `HumansOnly` | `0` | `0` = do nothing<br>`1` = exclude survivor bots<br>`2` = exclude infected bots<br>`3` = `1`+`2`<br><br>※Bots will be able to clip through all players. |

Reference:  
1. [Survivor Collision & ladder](https://forums.alliedmods.net/showthread.php?t=350163)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許玩家當門神並可當墊腳石用  
※普感與Witch也會被特感推擠 無法修改

### 設定檔路徑
`\ems\allowplayercollision\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `TargetsOnly` | `0` | `0` = 所有玩家皆會互相碰撞<br>`1` = 限倖存者<br>`2` = 限特感與Tank<br><br>※設定為`1`或`2`會讓倖存者可穿過特感 |
| `HumansOnly` | `0` | `0` = 不做事<br>`1` = 排除倖存者bot<br>`2` = 排除感染者bot<br>`3` = `1`+`2`<br><br>※會使bot可穿過所有玩家 |

Reference:  
1. [Survivor Collision & ladder](https://forums.alliedmods.net/showthread.php?t=350163)
