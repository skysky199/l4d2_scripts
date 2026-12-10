# Friendly Fire Damage Multiplier

[English](#english) | [中文](#中文)

> Steam Workshop: [Friendly Fire Damage Multiplier](https://steamcommunity.com/sharedfiles/filedetails/?id=3360678274) (`steam://url/CommunityFilePage/3360678274`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Multiplier for friendly fire damages. (Can be reflected.)  
Damage will be original attacking damage * setting value.  
(original damage = weapon damage * ConVar)

### Setting file

Path:  
`\ems\ffdamagemultiplier\multiplier.tbl`  
`\ems\ffdamagemultiplier\settings.tbl`  
`\ems\ffdamagemultiplier\reflect.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `IncapNoReflect` | `false` | If true, damage will not be returned if the victim is currently incapacitated. |
| `BotNoReflect` | `true` | If true, damage will not be returned if the victim is a bot. |
| `ReflectMode` | `0` | When the reflect requirement is met:<br>0 = set the victim's damage to 0.<br>1 = set the victim's damage to original damage * setting value in `reflect.tbl`. |

※Effective value is any decimals.  
※In `multiplier.tbl`, setting a negative value will cause the damage be returned to the attacker. Reflected damage at the same tick does not stack.  
※All Bullet types do not multiply with/affect each other.  
※Chainsaw is excluded from Melee.  
※The final damage is rounded down.

Examples when `ReflectMode = 1`:  
(1)  
`multiplier.tbl = -0.5`  
`reflect.tbl = 1.0`  
Result:  
victim = 100%  
attacker = 50%  
(2)  
`multiplier.tbl = -1.5`  
`reflect.tbl = 0.1`  
Result:  
victim = 10%  
attacker = 150%

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更對自己與倖存者隊友的友好傷害(可反射)  
傷害為原本傷害*設定值  
(原本傷害為武器傷害*ConVar)

### 設定檔

路徑:  
`\ems\ffdamagemultiplier\multiplier.tbl`  
`\ems\ffdamagemultiplier\settings.tbl`  
`\ems\ffdamagemultiplier\reflect.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `IncapNoReflect` | `false` | 如果 true, 當被攻擊者為倒地狀態時將不會返還傷害 |
| `BotNoReflect` | `true` | 如果 true, 當被攻擊者為BOT時將不會返還傷害 |
| `ReflectMode` | `0` | 當符合反射條件時:<br>0 = 將被攻擊者的傷害設為 0<br>1 = 將被擊者的傷害設定為原始傷害 * `reflect.tbl` 的設定值 |

※有效值為任意小數  
※`multiplier.tbl` 中 設定為負數會將傷害返還給攻擊者 反射傷害同刻不累計  
※所有Bullet類型不互相加成/影響  
※Melee不包含Chainsaw  
※最終傷害為無條件捨去

`ReflectMode = 1` 舉例:  
(1)  
`multiplier.tbl = -0.5`  
`reflect.tbl = 1.0`  
結果:  
victim = 100%  
attacker = 50%  
(2)  
`multiplier.tbl = -1.5`  
`reflect.tbl = 0.1`  
結果:  
victim = 10%  
attacker = 150%
