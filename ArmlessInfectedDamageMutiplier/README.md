# Armless Infected Damage Mutiplier

[English](#english) | [中文](#中文)

> Steam Workshop: [Armless Infected Damage Mutiplier](https://steamcommunity.com/sharedfiles/filedetails/?id=3687931071) (`steam://url/CommunityFilePage/3687931071`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Damage multiplier for CI when they are armless.

### Setting file

Path: `\ems\armlessinfecteddamagemutiplier\multiplier.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `SingleHalfArm` | `1.0` | Use this multiplier when a single arm is damaged and only the upper arm remains. |
| `SingleArm` | `1.0` | Use this multiplier when a single arm is damaged and no part of it remains. |
| `ArmHalfArm` | `1.0` | Use this multiplier when both arms are damaged, with one arm missing and the other only the upper arm remaining. |
| `BothHalfArm` | `1.0` | Use this multiplier when both arms are damaged and only the upper arms remain. |
| `BothArm` | `1.0` | Use this multiplier when both arms are damaged and completely missing. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

斷手的普感具有傷害加成

### 設定檔

路徑: `\ems\armlessinfecteddamagemutiplier\multiplier.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `SingleHalfArm` | `1.0` | 僅單手損壞 且剩半臂時 使用該倍率 |
| `SingleArm` | `1.0` | 僅單手損壞 且無臂時 使用該倍率 |
| `ArmHalfArm` | `1.0` | 雙手損壞 且一邊半臂一邊無臂時 使用該倍率 |
| `BothHalfArm` | `1.0` | 雙手損壞 且兩邊皆半臂時 使用該倍率 |
| `BothArm` | `1.0` | 雙手損壞 且兩邊皆無臂時 使用該倍率 |
