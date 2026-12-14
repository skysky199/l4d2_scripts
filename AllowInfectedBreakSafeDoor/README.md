# Allow Infected Break Safe Door

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Infected Break Safe Door](https://steamcommunity.com/sharedfiles/filedetails/?id=3651579592) (`steam://url/CommunityFilePage/3651579592`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow common infected to break saferoom doors.  
※Ineffective for the door of the starting saferoom, since they don't attack it.

### Setting file

Path: `\ems\allowinfectedbreaksafedoor\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `OnlyOpen` | `false` | If true, breaking is replaced with opening. |
| `UnbreakableDoors` | `false` | If true, invincible doors (freezer doors, ceda trailer doors) are also considered safe doors. |
| `Chance` | `1` | Chance to break the door per hit (%). |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許 普通感染者 將安全室的門打壞  
※起點安全室的門不會被攻擊 所以無效

### 設定檔

路徑: `\ems\allowinfectedbreaksafedoor\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `OnlyOpen` | `false` | 如果為true 破壞改為強制開門 |
| `UnbreakableDoors` | `false` | 如果為true 無敵門(冷凍庫門 ceda拖車門)也算是安全門 |
| `Chance` | `1` | 破門的 % 機率/每次攻擊 |
