# Shove Mechanic Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Shove Mechanic Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3656118142) (`steam://url/CommunityFilePage/3656118142`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modify the shove mechanic, including the required number of shoves within a certain time before taking damage, the damage dealt, and forced stumble.  
Valid targets include survivors, all special, normal, and uncommon infecteds.

### Setting file

Path: `\ems\shovemechanicmodifier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `AllowAmbush` | `true` | If `false`, ambush instant kills on CIs are not allowed. |
| `Threshold` | `"a table"` | "required number of shoves".<br>※`-1` = don't apply this to the target. |
| `Interval` | `"a table"` | "within a certain time".<br>※`0.0` = infinite. |
| `ForceStumble` | `"a table"` | If `true`, targets are forced to stumble (stagger).<br>※For Chargers, only the `z_charger_allow_shove` ConVar is used. |
| `Percentage` | `false` | If `true`, `Damage` below is in %.<br>※Represents a percentage of the target’s maximum health. |
| `Damage` | `5.0 for Survivor, 250.0 for others` | Amount of "taking damage". |

References:  
1. [[L4D & L4D2] Shove Handler](https://forums.alliedmods.net/showthread.php?t=337808)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更推的機制 包含受傷害前需要在一定時間內推幾下/傷害/強制僵直  
可應用對象包倖存者/所有特感/一般普感/稀有普感

### 設定檔

路徑: `\ems\shovemechanicmodifier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `AllowAmbush` | `true` | 如果為 `false` 不允許背後偷襲秒殺CI |
| `Threshold` | `"a table"` | "推幾下"<br>※`-1` = 不要應用於此對象 |
| `Interval` | `"a table"` | "一定時間"<br>※`0.0` = 無限 |
| `ForceStumble` | `"a table"` | 如果 `true` 強制僵直對象<br>※對於Charger 僅使用了 `z_charger_allow_shove` ConVar |
| `Percentage` | `false` | 如果為 `true` 下面的 `Damage` 為%表示<br>※為最大血量的百分比 |
| `Damage` | `5.0 for Survivor, 250.0 for others` | "受傷害" 的值 |

References:  
1. [[L4D & L4D2] Shove Handler](https://forums.alliedmods.net/showthread.php?t=337808)
