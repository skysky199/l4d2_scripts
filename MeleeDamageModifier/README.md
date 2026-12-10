# Melee Damage Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Melee Damage Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3355543266) (`steam://url/CommunityFilePage/3355543266`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modifier for the attacking damage against individual SIs/CIs for melees.  
※This is **not** a weapon script.  
※Ineffective when CI is hit on the head.  
※Ineffective to riots.

Damage calculation process:  
 **-Percentage Damage-**(Approximate formula used by the official)  
  1. Calculate damage base & apply damage reduction of Charger dashing.  
  2. If the infected is Charger/Tank/Witch, use max health as the base value.  
  Otherwise, use current health.  
  3. Apply hit group bonuses.  
  (Use official ratio if it is Simple Mode.)  
  4. Take ceiling value.  
 ** -Fixed Damage- **  
  1. Calculate damage base & apply damage reduction of Charger dashing.  
  2. Apply hit group bonuses.  
  (Use official ratio if it is Simple Mode.)  
  3. Take ceiling value.

### Setting file

Path:  
`\ems\meleedamagemodifier\settings.tbl`  
`\ems\meleedamagemodifier\hitgroup.tbl`  
`\ems\meleedamagemodifier\hit.tbl`  
`\ems\meleedamagemodifier\damage.tbl`

**-File of settings.tbl-**  
Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `IsHitMode` | `true` | If true, melee damage is calculated as a percentage of the max health.<br>Fixed damage otherwise. |
| `IsSimpleMode` | `false` | If true, `hitgroup.tbl` will not be loaded and the default values will be used. |

**-File of hitgroup.tbl-**  
Damage bonus for specific hit areas.  
0 for Body, 1 for Head, 2-3 for Arms, 4-5 for Legs  
or 1 for Head, 2-3 for Body, 4-5 for Arms, 6-7 for Legs.

**-File of hit.tbl-**  
If `IsHitMode` is true, read this file.  
Damage base is equal to maximum health of SI / setting value.

**-File of damage.tbl-**  
If `IsHitMode` is false, read this file.  
Damage base is equal to setting value.

Default of `hitgroup.tbl`:

    {
        Smoker	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}
        Boomer	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}
        Hunter	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}
        Spitter	= {G0 = 1.0, G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0                      }
        Jockey	= {G0 = 1.0, G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0                      }
        Charger	= {G0 = 1.3, G1 = 5.2, G2 = 1.3, G3 = 1.625, G4 = 1.3, G5 = 1.3                      }
        Witch	= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }
        Tank	= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }
        CI		= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }
    }

Part of `hit.tbl`:

    weapon_melee    = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}

Part of `damage.tbl`:

    weapon_melee    = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}

※`weapon_melee` represents all melee weapons, but specific melee weapon names have priority.  
※For hitgroup and hit, it can be set to any positive decimal.  
※Unused settings can either be set to -1 or deleted.

※If you know the names of custom weapons from unofficial maps, adding them to the setting file may also work.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更近戰武器對於個別SI/CI的攻擊傷害  
※並非武器腳本  
※爆頭CI時 傷害設定無效  
※對鎮暴警察無效

傷害計算順序:  
 **-百分比傷害-**(近似官方使用的公式)  
  1. 計算傷害基數 & 加成Charger衝鋒減傷  
  2. 如果特感是Charger/Tank/Witch 基數為最大血量 否則為目前血量  
  3. 加成命中位置  
  (如果是Simple Mode 使用官方倍率)  
  4. 向上取整  
 **-固定傷害-**  
  1. 計算傷害基數 & 加成Charger衝鋒減傷  
  2. 加成命中位置  
  (如果是Simple Mode 使用官方倍率)  
  3. 向上取整

### 設定檔

路徑:  
`\ems\meleedamagemodifier\settings.tbl`  
`\ems\meleedamagemodifier\hitgroup.tbl`  
`\ems\meleedamagemodifier\hit.tbl`  
`\ems\meleedamagemodifier\damage.tbl`

**-File of settings.tbl-**  
設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `IsHitMode` | `true` | 如果為 true 進戰傷害為百分比傷害<br>否則為固定傷害 |
| `IsSimpleMode` | `false` | 如果為 true 不讀取 `hitgroup.tbl` 並使用預設值 |

**-File of hitgroup.tbl-**  
命中部位的傷害加成.  
0 身體, 1 頭, 2-3 手, 4-5 腳  
或 1 頭, 2-3 身體, 4-5 手, 6-7 腳

**-File of hit.tbl-**  
如果 `IsHitMode` 的設定為 true, 讀取此設定  
傷害基數為最大血量/設定值

**-File of damage.tbl-**  
如果 `IsHitMode` 的設定為 false, 讀取此設定  
傷害基數為設定值

`hitgroup.tbl`的預設設定:
```
    {
        Smoker	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}
        Boomer	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}
        Hunter	= {          G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0, G6 = 0.75, G7 = 0.75}
        Spitter	= {G0 = 1.0, G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0                      }
        Jockey	= {G0 = 1.0, G1 = 4.0, G2 = 1.0, G3 = 1.25,  G4 = 1.0, G5 = 1.0                      }
        Charger	= {G0 = 1.3, G1 = 5.2, G2 = 1.3, G3 = 1.625, G4 = 1.3, G5 = 1.3                      }
        Witch	= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }
        Tank	= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }
        CI		= {          G1 = 1.0, G2 = 1.0, G3 = 1.0,   G4 = 1.0, G5 = 1.0, G6 = 1.0,  G7 = 1.0 }
    }
```
`hit.tbl`的部分設定:
```
    weapon_melee    = {Smoker = 1.0, Boomer = 1.0, Hunter = 1.0, Spitter = 1.0, Jockey = 1.0, Charger = 2.0, Witch = 4.0, Tank = 20.0, CI = 1.0}
```
`damage.tbl`的部分設定:
```
    weapon_melee    = {Smoker = 250.0, Boomer = 250.0, Hunter = 250.0, Spitter = 250.0, Jockey = 250.0, Charger = 250.0, Witch = 250.0, Tank = 250.0, CI = 50.0}
```
※ `weapon_melee` 代表所有近戰 但近戰名稱優先  
※ `hitgroup` 與 `hit` 可以設定為任意正小數  
※ 可以設定為任意正小數  
※ 沒用到的設定可設為 -1 或 刪除  

※ 如果你知道非官方圖中自定義武器的名字 輸入到設定裡應該也有效
