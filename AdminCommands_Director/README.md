# Admin Commands \<Director\>

[English](#english) | [中文](#中文)

> Steam Workshop: [Admin Commands \<Director\>](https://steamcommunity.com/sharedfiles/filedetails/?id=3489714385) (`steam://url/CommunityFilePage/3489714385`)

---

## English

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"u"`

[All Director Options](https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts)

Provides a command of modifying director.

Usage:  
`!director <option> [value]`

Chat box commands examples:  
`!director on` - enable the director.  
`!director off` - disable the director.  
`!director clear` - clear all director options  
(of `SessionOptions` table, a.k.a `ChallengeScript`, `g_ModeScript`, or `MutationOption`).  
`!director list` - list all currently active director options.  
`!director ShouldAllowSpecialsWithTank true` - set the director option `"ShouldAllowSpecialsWithTank"` to `true`.  
`!director ShouldAllowSpecialsWithTank none` - remove the director option `"ShouldAllowSpecialsWithTank"` (from `SessionOptions` table only).

---

## 中文

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"u"`

[All Director Options](https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts)

提供 導演變更 指令

使用方式:  
`!director <選項> [數值]`

聊天欄指令範例:  
`!director on` - 開啟導演  
`!director off` - 關閉導演  
`!director clear` - 清除導演選項  
(`SessionOptions`表 亦為 `ChallengeScript` 或 `g_ModeScript` 或 `MutationOption`)  
`!director list` - 列出使用中的導演選項  
`!director ShouldAllowSpecialsWithTank true` - 變更導演選項 `"ShouldAllowSpecialsWithTank"` 為 `true`  
`!director ShouldAllowSpecialsWithTank none` - 移除導演選項 `"ShouldAllowSpecialsWithTank"` (只有存在於`SessionOptions`表的會被移除)
