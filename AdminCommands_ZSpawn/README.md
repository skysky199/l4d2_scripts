# Admin Commands \<ZSpawn\>

[English](#english) | [中文](#中文)

> Steam Workshop: [Admin Commands \<ZSpawn\>](https://steamcommunity.com/sharedfiles/filedetails/?id=3489713155) (`steam://url/CommunityFilePage/3489713155`)

---

## English

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"r"`

Provides commands of spawning infecteds.

Usage:  
`!z_spawn <infected> [amount/auto?] [auto?]`  
`!zombie <model> [amount]` - for spawning (un)common infecteds.

※If auto-placement is not used, the infected will spawn at the aimed location.

Valid infected names: `common`/`infected`, `smoker`, `boomer`, `hunter`, `spitter`, `jockey`, `charger`, `witch`, `tank`, `mob`, `witch_bride`.  
※`mob` represents a horde call.

Chat box commands examples:
```
!z_spawn smoker
!z_spawn tank auto
!z_spawn mob
!z_spawn witch
!zombie common_male_fallen_survivor
```

---

## 中文

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"r"`

提供 生成感染者 指令

使用方式:  
`!z_spawn <感染者名> <數量/自動放置?> [自動放置?]`  
`!zombie <模型名> [數量]` - 生成(稀有)普通感者用

※若不使用自動放置 則會生成在瞄準的位置

合法的感染者名: `common`/`infected`, `smoker`, `boomer`, `hunter`, `spitter`, `jockey`, `charger`, `witch`, `tank`, `mob`, `witch_bride`  
※`mob` 代表呼叫屍潮

聊天欄指令範例:
```
!z_spawn smoker
!z_spawn tank auto
!z_spawn mob
!z_spawn witch
!zombie common_male_fallen_survivor
```
