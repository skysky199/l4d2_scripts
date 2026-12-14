# Admin Commands \<Upgrade\>

[English](#english) | [中文](#中文)

> Steam Workshop: [Admin Commands \<Upgrade\>](https://steamcommunity.com/sharedfiles/filedetails/?id=3677745569) (`steam://url/CommunityFilePage/3677745569`)

---

## English

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"g"`

Provides commands of giving/removing player's weapon upgrades.

Usage:
```
!upgrade_add <name/upgrade> <upgrade/slot> [slot]
!upgrade_remove <name/upgrade> <upgrade/slot> [slot]
```

※upgrade:  
Incendiary ammo = `incendiary_ammo` = `1`  
Explosive ammo = `explosive_ammo` = `2`  
Laser sight = `laser_sight` = `3`

※slot:  
Primary weapon = `0`  
Secondary weapon = `1`  
And so on.

Chat box commands examples:
```
!upgrade_add laser_sight
(alias !upgrade_add 3)
!upgrade_add explosive_ammo 1
(alias !upgrade_add 2 1, if 2 is not a user ID)
!upgrade_remove @sb incendiary_ammo 1
(alias !upgrade_remove @sb 1)
!upgrade_remove @!me laser_sight
(alias !upgrade_remove @!me 3)
```

---

## 中文

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"g"`

提供 給予/移除玩家武器升級 指令

使用方式:
```
!upgrade_add <名/升級> <升級/武器欄> [武器欄]
!upgrade_remove <名/升級> <升級/武器欄> [武器欄]
```

※升級:  
燃燒彈藥 = `incendiary_ammo` = `1`  
爆炸彈藥 = `explosive_ammo` = `2`  
雷射瞄準器 = `laser_sight` = `3`

※武器欄:  
主武器 = `0`  
副武器 = `1`  
以此類推

聊天欄指令範例:
```
!upgrade_add laser_sight
(同 !upgrade_add 3)
!upgrade_add explosive_ammo 1
(同 !upgrade_add 2 1, if 2 is not a user ID)
!upgrade_remove @sb incendiary_ammo 1
(同 !upgrade_remove @sb 1)
!upgrade_remove @!me laser_sight
(同 !upgrade_remove @!me 3)
```
