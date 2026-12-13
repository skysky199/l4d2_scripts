# Admin Commands \<Teleport\>

[English](#english) | [中文](#中文)

> Steam Workshop: [Admin Commands \<Teleport\>](https://steamcommunity.com/sharedfiles/filedetails/?id=3489714092) (`steam://url/CommunityFilePage/3489714092`)

---

## English

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"t"`

Provides commands of teleportation.

Usage:  
`!tp <target/position> [target/position]`  
`!warp <target/position> [target/position]`

position:  
`look` = aiming position.  
`start` = start area  
`end` = end area  
`finale` = finale area  
`rescue` = rescue vehicle position.

※Coordinates are supported. For example:  
`!tp 1 2 3` - teleports to position `"1.0 2.0 3.0"`  
`!tp ~1 2 ~3` - teleports to `"x+1.0 2.0 z+3.0"` (relative to current position)

Chat box commands examples:
```
!tp @i @coach
!tp @zoey
!tp @sb end
!tp skysky199 100 -100 ~100
!warp @bill skysky199
```

---

## 中文

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"t"`

提供 傳送 指令

使用方式:  
`!tp <名/位置> [名/位置]`  
`!warp <名/位置> [名/位置]`

位置:  
`look` = 瞄準的地方  
`start` = 起點區域  
`end` = 終點區域  
`finale` = 救援區域  
`rescue` = 救援載具位置

※可以是座標 舉例  
`!tp 1 2 3` - 傳送到 `"1.0 2.0 3.0"` 的地方  
`!tp ~1 2 ~3` - 傳送到 `"x+1.0 2.0 z+3.0"` 的地方 (相對位置)

聊天欄指令範例:
```
!tp @i @coach
!tp @zoey
!tp @sb end
!tp skysky199 100 -100 ~100
!warp @bill skysky199
```
