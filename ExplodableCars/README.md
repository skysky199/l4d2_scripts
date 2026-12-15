# Explodable Cars

[English](#english) | [中文](#中文)

> Steam Workshop: [Explodable Cars](https://steamcommunity.com/sharedfiles/filedetails/?id=3850511298) (`steam://url/CommunityFilePage/3850511298`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Cars can be blown up.  
※Based on [Explosive Cars](https://steamcommunity.com/sharedfiles/filedetails/?id=2931178538). No further explanation needed, I think.

### Setting file

Path:  
`\ems\explodablecars\maps\(map name).tbl`  
`\ems\explodablecars\settings.tbl`

※`(map name).tbl` takes priority.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `1` | `0` = disable script.<br>`1` = enable. |
| `PerformanceMode` | `0` | `1` = disable some explosion effects.<br>`2` = disable burning car effects.<br>`4` = disable explosion created by `env_explosion`.<br>Add numbers together.<br><br>※`env_explosion` may cause the game to crash under certain conditions. [source](https://developer.valvesoftware.com/wiki/Env_explosion) |
| `HealthMin`<br>`HealthMax` | `2500`<br>`2500` | Vehicle health. Randomly picked between Min and Max. |
| `ExplosionRadius`<br>`ExplosionMagnitude` | `420`<br>`100` | `env_explosion`'s blast<br>radius (Radius)<br>and<br>power (Magnitude, i.e., max damage). |
| `AutoExplosion`<br>`AutoExplosionTime` | `1`<br>`30.0` | When `AutoExplosion` = 1,<br>the vehicle detonates after `AutoExplosionTime` seconds once its health drops low enough (flashing stage). |
| `ExtinguishTime` | `60.0` | Remove the on-fire effect after this many seconds.<br>※`-1` = do not remove. |
| `RemoveTime` | `90.0` | Remove the exploded vehicle after this many seconds.<br>※`-1` = do not remove. |
| `SpawnFire` | `1` | `0` = disable<br>`1` = spawn an inferno (by gascan) upon explosion. |
| `FireLifeTime` | `0.0` | Limit burning duration (in seconds).<br>※0.0 = no limit. |
| `StaggerTargets` | `3` | Stagger target:<br>1 = survivors.<br>2 = infected.<br>Add numbers together. |
| `StaggerRange` | `300.0` | Stagger search radius. |
| `PanicType` | `0` | 0 = panic event.<br>1 = normal horde. (mob) |
| `PanicChance` | `100` | Chance (%) of triggering a horde upon explosion. |
| `Glow` | `1` | `0` = disable<br>`1` = the vehicle glows based on its remaining health:<br>yellow ‐> orange ‐> red ‐> flashing red. |
| `GlowRange` | `500` | Glow display range. |
| `Hint` | `0` | In chat box:<br>1 = show who blew a car up.<br>2 = show horde trigger.<br>Add numbers together. |
| `CarImpulseVecMin`<br>`CarImpulseVecMax`<br>`CarImpulseAngMin`<br>`CarImpulseAngMax` | `"array"`s | Explosion force and rotation direction on the vehicle |
| `WreckedCar` | `1` | `0` = disable.<br>`1` = some cars will switch to damaged models when they explode. |
| `DamageMul` | `"table"` | Damage multiplier for specific weapons to vehicles.<br>※Upgrade ammo and gun stacks multiplicatively.<br>※Supports melee name & melee name take priority. |

References:
1. [Explosive Cars](https://steamcommunity.com/sharedfiles/filedetails/?id=2931178538)
2. [[L4D2] Explosive Cars](https://forums.alliedmods.net/showthread.php?p=1304463)

※The file will only be generated after `Hint` is set.

Translation phrases file is located at `\ems\translations\explodablecars.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

Special code name:

| Code | Description |
| :--- | :--- |
| `{1}` | Player's name. |
| `{2}` | Player's character name. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

車可以被打爆  
※基於[Explosive Cars](https://steamcommunity.com/sharedfiles/filedetails/?id=2931178538) 應該不用更多說明了吧

### 設定檔

路徑:  
`\ems\explodablecars\maps\(map name).tbl`  
`\ems\explodablecars\settings.tbl`

※`(map name).tbl` 優先

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `1` | `0` = 關閉腳本<br>`1` = 開啟 |
| `PerformanceMode` | `0` | `1` = 停用部分爆炸特效<br>`2` = 停用車輛著火特效<br>`4` = 停用`env_explosion`製造爆炸效果<br>將數字相加<br><br>※`env_explosion`在部分條件下會導致遊戲崩潰 [來源](https://developer.valvesoftware.com/wiki/Env_explosion) |
| `HealthMin`<br>`HealthMax` | `2500`<br>`2500` | 車輛的血量 隨機挑選Min~Max |
| `ExplosionRadius`<br>`ExplosionMagnitude` | `420`<br>`100` | `env_explosion`的<br>爆炸半徑(Radius)<br>與<br>大小(Magnitude 即最大傷害) |
| `AutoExplosion`<br>`AutoExplosionTime` | `1`<br>`30.0` | 如果`AutoExplosion` = 1<br>當車輛血量過低(閃爍階段)時會在 `AutoExplosionTime` 秒後引爆 |
| `ExtinguishTime` | `60.0` | 幾秒後移除著火特效<br>※`-1` = 不移除 |
| `RemoveTime` | `90.0` | 幾秒後移除該爆炸過後的車輛<br>※`-1` = 不移除 |
| `SpawnFire` | `1` | `0` = 不生成<br>`1` = 爆炸時伴隨火焰燃燒 (使用油桶生成) |
| `FireLifeTime` | `0.0` | 限制燃燒多久(秒)<br>※0.0 = 不限制 |
| `StaggerTargets` | `3` | 僵直目標:<br>1 = 倖存者<br>2 = 感染者<br>將數字相加 |
| `StaggerRange` | `300.0` | 僵直的搜索範圍 |
| `PanicType` | `0` | 0 = 事件屍潮(panic event)<br>1 = 普通屍潮(mob) |
| `PanicChance` | `100` | 爆炸時伴隨屍潮的機率 (%) |
| `Glow` | `1` | `0` = 關閉<br>`1` = 根據血量發光<br>黃‐>橘‐>紅‐>閃紅 |
| `GlowRange` | `500` | 發光顯示範圍 |
| `Hint` | `0` | 在聊天欄:<br>1 = 顯示誰打爆<br>2 = 顯示觸發屍潮<br>將數字相加 |
| `CarImpulseVecMin`<br>`CarImpulseVecMax`<br>`CarImpulseAngMin`<br>`CarImpulseAngMax` | `"array"`s | 爆炸施加於車的力量方向與旋轉方向 |
| `WreckedCar` | `1` | `0` = 不會<br>`1` = 部分車爆炸時會轉為損壞模型 |
| `DamageMul` | `"table"` | 指定武器對車輛有傷害加乘<br>※升級彈藥與槍會互相加乘 (相乘)<br>※支援近戰名稱 & 近戰名稱優先 |

References:
1. [Explosive Cars](https://steamcommunity.com/sharedfiles/filedetails/?id=2931178538)
2. [[L4D2] Explosive Cars](https://forums.alliedmods.net/showthread.php?p=1304463)

※需要先設定`Hint`才會生成檔案

翻譯詞檔案位於`\ems\translations\explodablecars.tbl`

API語言碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :--- | :--- |
| `{1}` | 玩家名稱 |
| `{2}` | 玩家使用的角色名稱 |
