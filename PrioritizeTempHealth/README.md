# Prioritize Temp Health

[English](#english) | [中文](#中文)

> Steam Workshop: [Prioritize Temp Health](https://steamcommunity.com/sharedfiles/filedetails/?id=3709964553) (`steam://url/CommunityFilePage/3709964553`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Damage is taken from temp health first.

### Setting file

Path: `\ems\prioritizetemphealth\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Multiplier` | `1.0` | Damage done to temp health multiplier. |
| `Negate` | `0` | `0` = no damage reduction.<br>`1` = reduce overflow damage when temp health is exceeded.<br>※No effect when damage >= total health. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

受到攻擊時 優先扣除虛血

### 設定檔

路徑: `\ems\prioritizetemphealth\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Multiplier` | `1.0` | 虛血額外傷害倍率 |
| `Negate` | `0` | `0` = 不減免<br>`1` = 傷害超過虛血時 減免剩餘傷害<br>※若傷害 >= 總血量 該設定無效 |
