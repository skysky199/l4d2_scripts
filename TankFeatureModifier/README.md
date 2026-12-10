# Tank Feature Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Tank Feature Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3387386613) (`steam://url/CommunityFilePage/3387386613`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modify Tank's abilities.

### Setting file

Path: `\ems\tankfeaturemodifier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `KnockBackNormal`<br>`KnockBackIncap`<br>`KnockBackRock` | `false`<br>`true`<br>`true` | If true, override the force applied to the victim. (will be knocked back)<br>※"Normal" will be knocked back by default. Setting it to true allows you to change the force value. (Can only increase) |
| `ForceNormal`<br>`ForceIncap`<br>`ForceRock` | `800.0`<br>`800.0`<br>`800.0` | The force value. (a.k.a. distance of the knockback) |
| `BileSpeed`<br>`BurnSpeed` | `1.0`<br>`1.0` | Being hit by vomit/being on fire will give a speed boost.<br>※new speed = original speed * `BileSpeed` * `BurnSpeed`, if you have both. |
| `MaxBurnTime` | `100.0` | After this many seconds, tank will be extinguished. |
| `ThrowJump` | `1` | Tank can jump while throwing a rock.<br>※Humans only.<br>0 = disable<br>1 = jump<br>2 = fly |
| `FriendlyRock` | `3` | Tank's rock will not give damage to the following targets:<br>1 = SI and tank<br>2 = CI and witch<br>※Add the numbers together. |

References:
1. [[L4D] Tank Jump Rock](https://forums.alliedmods.net/showthread.php?p=2231839)
2. [[L4D/L4D2]Realish_Tank_Physx](https://forums.alliedmods.net/showthread.php?t=284273)
3. [[L4D2] Tank-on-fire Speed Booster](https://forums.alliedmods.net/showthread.php?p=1059597)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更Tank的各種能力

### 設定檔

路徑: `\ems\tankfeaturemodifier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `KnockBackNormal`<br>`KnockBackIncap`<br>`KnockBackRock` | `false`<br>`true`<br>`true` | 如果為 true, 變更施加給對象的力量值 (將被擊退)<br>※Normal 原本就會被擊退 設定為true可以變更力量值 (只能變大) |
| `ForceNormal`<br>`ForceIncap`<br>`ForceRock` | `800.0`<br>`800.0`<br>`800.0` | 力量值 (亦即擊退的遠近) |
| `BileSpeed`<br>`BurnSpeed` | `1.0`<br>`1.0` | 被膽汁擊中或著火會獲得速度提升<br>※如果同時被膽與火 新速度 = 原速度 * `BileSpeed` * `BurnSpeed` |
| `MaxBurnTime` | `100.0` | 在 設定值 秒後，Tank 身上的火會被熄滅。 |
| `ThrowJump` | `1` | Tank 丟石頭時 可以跳<br>※真人玩家限定<br>0 = 關閉<br>1 = 跳<br>2 = 起飛 |
| `FriendlyRock` | `3` | Tank 的石頭不會對以下目標造成傷害<br>1 = 特感 與 Tank<br>2 = 普感 與 Witch<br>※將數字相加 |

References:
1. [[L4D] Tank Jump Rock](https://forums.alliedmods.net/showthread.php?p=2231839)
2. [[L4D/L4D2]Realish_Tank_Physx](https://forums.alliedmods.net/showthread.php?t=284273)
3. [[L4D2] Tank-on-fire Speed Booster](https://forums.alliedmods.net/showthread.php?p=1059597)
