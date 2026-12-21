# Common Infected Group Damage Multiplier

[English](#english) | [中文](#中文)

> Steam Workshop: [Common Infected Group Damage Multiplier](https://steamcommunity.com/sharedfiles/filedetails/?id=3860439386) (`steam://url/CommunityFilePage/3860439386`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Common infected have a damage multiplier to survivors when grouped together.

~CI together strong~

Formula: `new damage = old damage * (1.0 + (CI count - Threshold) * Step)`

### Setting file

Path: `\ems\commoninfectedgroupdamagemultiplier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Step` | `0.1` | Damage increases by Step for each additional common infected. |
| `Range` | `200.0` | Detection range. |
| `Threshold` | `0` | Minimum CI count.<br>※Excludes the attacker. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

普感聚在一起時 對倖存者具有傷害加成

~普感 一起 強大~

公式: `新傷 = 舊傷 * (1.0 + (CI數 - Threshold)*Step)`

### 設定檔

路徑: `\ems\commoninfectedgroupdamagemultiplier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Step` | `0.1` | 每多1隻普感 傷害增加 Step 倍 |
| `Range` | `200.0` | 判定範圍 |
| `Threshold` | `0` | 最少幾隻普感<br>※不包含攻擊者 |