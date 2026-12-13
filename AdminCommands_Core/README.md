# Admin Commands \<Core\>

[English](#english) | [中文](#中文)

> Steam Workshop: [Admin Commands \<Core\>](https://steamcommunity.com/sharedfiles/filedetails/?id=3489710284) (`steam://url/CommunityFilePage/3489710284`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(required for some functions)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(same as above)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Filter Patch\>](../../main/AdminCommands_FilterPatch) (`steam://url/CommunityFilePage/3489716246`) *(optional)*
- [Admin Commands \<Ban\>](../../main/AdminCommands_Ban) (`steam://url/CommunityFilePage/3489711267`) *(optional)*
- [Admin Commands \<ConVar\>](../../main/AdminCommands_ConVar) (`steam://url/CommunityFilePage/3489712176`) *(optional)*
- [Admin Commands \<Director\>](../../main/AdminCommands_Director) (`steam://url/CommunityFilePage/3489714385`) *(optional)*
- [Admin Commands \<Drop\>](../../main/AdminCommands_Drop) (`steam://url/CommunityFilePage/3489713688`) *(optional)*
- [Admin Commands \<Entity\>](../../main/AdminCommands_Entity) (`steam://url/CommunityFilePage/3489715639`) *(optional)*
- [Admin Commands \<Finale\>](../../main/AdminCommands_Finale) (`steam://url/CommunityFilePage/3489714777`) *(optional)*
- [Admin Commands \<Give\>](../../main/AdminCommands_Give) (`steam://url/CommunityFilePage/3489712756`) *(optional)*
- [Admin Commands \<God\>](../../main/AdminCommands_God) (`steam://url/CommunityFilePage/3489711551`) *(optional)*
- [Admin Commands \<Health\>](../../main/AdminCommands_Health) (`steam://url/CommunityFilePage/3489715360`) *(optional)*
- [Admin Commands \<Kick\>](../../main/AdminCommands_Kick) (`steam://url/CommunityFilePage/3489710994`) *(optional)*
- [Admin Commands \<Kill\>](../../main/AdminCommands_Kill) (`steam://url/CommunityFilePage/3489712473`) *(optional)*
- [Admin Commands \<Noclip\>](../../main/AdminCommands_Noclip) (`steam://url/CommunityFilePage/3489711905`) *(optional)*
- [Admin Commands \<Others\>](../../main/AdminCommands_Others) (`steam://url/CommunityFilePage/3489715922`) *(optional)*
- [Admin Commands \<Revive\>](../../main/AdminCommands_Revive) (`steam://url/CommunityFilePage/3489715100`) *(optional)*
- [Admin Commands \<Teleport\>](../../main/AdminCommands_Teleport) (`steam://url/CommunityFilePage/3489714092`) *(optional)*
- [Admin Commands \<ZSpawn\>](../../main/AdminCommands_ZSpawn) (`steam://url/CommunityFilePage/3489713155`) *(optional)*
- [Admin Commands \<Remove\>](../../main/AdminCommands_Remove) (`steam://url/CommunityFilePage/3495311368`) *(optional)*
- [Admin Commands \<Search\>](../../main/AdminCommands_Search) (`steam://url/CommunityFilePage/3528566548`) *(optional)*
- [Admin Commands \<Timescale\>](../../main/AdminCommands_Timescale) (`steam://url/CommunityFilePage/3603758021`) *(optional)*
- [Admin Commands \<Upgrade\>](../../main/AdminCommands_Upgrade) (`steam://url/CommunityFilePage/3677745569`) *(optional)*

[Sourcemod ver.](../../main/AdminCommands_SM)

※All scripts are optional, except for `<Core>`, Lib Collections and Scripted Mode Hooks Loader.

※All commands support input via chat with:
```
!cmd args
/cmd args
!cmd args;;!cmd args
/cmd args;;cmd args
```
and via console with:
```
scripted_user_func cmd,arg1,arg2
```

### Setting file

Path: `\ems\admincommands\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `PrintMessage` | `2147483647` | Print message to chat box.<br><br>1 = core<br>2 = kick<br>4 = ban<br>8 = god<br>16 = noclip<br>32 = convar<br>64 = kill<br>128 = give<br>256 = zspawn<br>512 = drop<br>1024 = teleport<br>2048 = director<br>4096 = finale<br>8192 = revive<br>16384 = health<br>32768 = entity<br>65536 = others<br>131072 = remove<br>262144 = search<br>524288 = timescale<br>1048576 = upgrade<br>Add numbers together. |
| `TargetSelf` | `true` | If no target is specified, some commands will default to yourself. |
| `ZSpawnNoLimit` | `false` | If true, when spawning SI, SI limit will be temporarily set to above max players. |
| `CanKillSelf`<br>`CanDropSelf` | `false`<br>`false` | If true, non-admin player can use `!kill` to commit suicide, `!drop` to drop their own weapons. |

### Chat box commands

- `!add_admin <name> [flag]`
- `!remove_admin <name>`
- `!refresh_admin`
- `!console <cmd>`

※Valid flags: `"a"` to `"z"`, can be `"qwertyu"`.  
※`"z"` grants access to all commands. `"b"` grants access to all commands except `add_admin`, `remove_admin`, and `console` commands.  
※The command’s flag can be modified through `overrides.tbl`.

Command targets can be [filters](../../main/docs/target_filters.md#english). For example:
```
!kill @i
!drop @s
!kick @bots
```

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(部分功能需要)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(同上)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Filter Patch\>](../../main/AdminCommands_FilterPatch) (`steam://url/CommunityFilePage/3489716246`) *(可選)*
- [Admin Commands \<Ban\>](../../main/AdminCommands_Ban) (`steam://url/CommunityFilePage/3489711267`) *(可選)*
- [Admin Commands \<ConVar\>](../../main/AdminCommands_ConVar) (`steam://url/CommunityFilePage/3489712176`) *(可選)*
- [Admin Commands \<Director\>](../../main/AdminCommands_Director) (`steam://url/CommunityFilePage/3489714385`) *(可選)*
- [Admin Commands \<Drop\>](../../main/AdminCommands_Drop) (`steam://url/CommunityFilePage/3489713688`) *(可選)*
- [Admin Commands \<Entity\>](../../main/AdminCommands_Entity) (`steam://url/CommunityFilePage/3489715639`) *(可選)*
- [Admin Commands \<Finale\>](../../main/AdminCommands_Finale) (`steam://url/CommunityFilePage/3489714777`) *(可選)*
- [Admin Commands \<Give\>](../../main/AdminCommands_Give) (`steam://url/CommunityFilePage/3489712756`) *(可選)*
- [Admin Commands \<God\>](../../main/AdminCommands_God) (`steam://url/CommunityFilePage/3489711551`) *(可選)*
- [Admin Commands \<Health\>](../../main/AdminCommands_Health) (`steam://url/CommunityFilePage/3489715360`) *(可選)*
- [Admin Commands \<Kick\>](../../main/AdminCommands_Kick) (`steam://url/CommunityFilePage/3489710994`) *(可選)*
- [Admin Commands \<Kill\>](../../main/AdminCommands_Kill) (`steam://url/CommunityFilePage/3489712473`) *(可選)*
- [Admin Commands \<Noclip\>](../../main/AdminCommands_Noclip) (`steam://url/CommunityFilePage/3489711905`) *(可選)*
- [Admin Commands \<Others\>](../../main/AdminCommands_Others) (`steam://url/CommunityFilePage/3489715922`) *(可選)*
- [Admin Commands \<Revive\>](../../main/AdminCommands_Revive) (`steam://url/CommunityFilePage/3489715100`) *(可選)*
- [Admin Commands \<Teleport\>](../../main/AdminCommands_Teleport) (`steam://url/CommunityFilePage/3489714092`) *(可選)*
- [Admin Commands \<ZSpawn\>](../../main/AdminCommands_ZSpawn) (`steam://url/CommunityFilePage/3489713155`) *(可選)*
- [Admin Commands \<Remove\>](../../main/AdminCommands_Remove) (`steam://url/CommunityFilePage/3495311368`) *(可選)*
- [Admin Commands \<Search\>](../../main/AdminCommands_Search) (`steam://url/CommunityFilePage/3528566548`) *(可選)*
- [Admin Commands \<Timescale\>](../../main/AdminCommands_Timescale) (`steam://url/CommunityFilePage/3603758021`) *(可選)*
- [Admin Commands \<Upgrade\>](../../main/AdminCommands_Upgrade) (`steam://url/CommunityFilePage/3677745569`) *(可選)*

[Sourcemod版本.](../../main/AdminCommands_SM)

※除了 `<Core>`、Lib Collections 與 Scripted Mode Hooks Loader 其餘皆為可選

※所有指令支持聊天欄輸入:
```
!cmd args
/cmd args
!cmd args;;!cmd args
/cmd args;;cmd args
```
與控制台輸入:
```
scripted_user_func cmd,arg1,arg2
```

### 設定檔

路徑: `\ems\admincommands\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `PrintMessage` | `2147483647` | 列印訊息到聊天欄<br><br>1 = core<br>2 = kick<br>4 = ban<br>8 = god<br>16 = noclip<br>32 = convar<br>64 = kill<br>128 = give<br>256 = zspawn<br>512 = drop<br>1024 = teleport<br>2048 = director<br>4096 = finale<br>8192 = revive<br>16384 = health<br>32768 = entity<br>65536 = others<br>131072 = remove<br>262144 = search<br>524288 = timescale<br>1048576 = upgrade<br>將數字相加 |
| `TargetSelf` | `true` | 部分指令 未輸入目標代表自己 |
| `ZSpawnNoLimit` | `false` | 如果為 `true` 生成特感時會暫時允許超出特感上限 |
| `CanKillSelf`<br>`CanDropSelf` | `false`<br>`false` | 如果為 `true` 非管理員玩家可以使用 `!kill` 自殺 `!drop` 丟自身物品 |

### 聊天欄指令

- `!add_admin <name> [flag]`
- `!remove_admin <name>`
- `!refresh_admin`
- `!console <cmd>`

※合法的flag: `"a"` 到 `"z"` 可以是 `"asdfgh"`  
※`"z"` 可以使用所有的指令 `"b"` 可以使用除了 `add_admin`/`remove_admin`/`console` 以外的所有指令  
※指令的flag可以透過 `overrides.tbl` 進行修改

指令目標可以是[過濾器](../../main/docs/target_filters.md#中文) 舉例:
```
!kill @i
!drop @s
!kick @bots
```
