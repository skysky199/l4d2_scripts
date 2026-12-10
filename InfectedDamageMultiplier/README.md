# Infected Damage Multiplier

[English](#english) | [中文](#中文)

> Steam Workshop: [Infected Damage Multiplier](https://steamcommunity.com/sharedfiles/filedetails/?id=3366043543) (`steam://url/CommunityFilePage/3366043543`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Multiplier for infecteds' attacking damages.  
Damage will be original attacking damage * setting value.

※Setting Modes:  
Simple: simply changes damage.  
Normal: based on attack type. (claw attacks, charges, rock, etc.)  
Advanced: based on attack type and victim.

### Setting file

Path:  
`\ems\infecteddamagemultiplier\multiplier.tbl`  
`\ems\infecteddamagemultiplier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Option` | `1` | 0 = Simple setting mode<br>1 = Normal setting mode<br>2 = Advanced setting mode<br><br>※After changing, you must manually remove or update `multiplier.tbl`. |
| `DifficultyOnly` | `-1` | Only modify the damage when the difficulty is equal to:<br>-1 = all difficulties<br>0 = easy<br>1 = normal<br>2 = advanced<br>3 = expert |

※Effective value is 0 and positive decimals.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更感染者的攻擊傷害  
傷害為原本傷害*設定值

※設定模式:  
簡易: 單純變更傷害  
普通: 根據攻擊種類 (爪擊 衝撞 石頭之類的)  
進階: 根據攻擊種類及被攻擊者

### 設定檔

路徑:  
`\ems\infecteddamagemultiplier\multiplier.tbl`  
`\ems\infecteddamagemultiplier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Option` | `1` | 0 = 簡易設定模式<br>1 = 普通設定模式<br>2 = 進階設定模式<br><br>※修改後須手動移除/更新 `multiplier.tbl` |
| `DifficultyOnly` | `-1` | 只有當難度等於以下時才修改傷害:<br>-1 = 所有難度<br>0 = 簡單<br>1 = 普通<br>2 = 進階<br>3 = 專家 |

※有效值為0與正小數
