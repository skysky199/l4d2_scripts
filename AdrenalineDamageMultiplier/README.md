# Adrenaline Damage Multiplier

[English](#english) | [中文](#中文)

> Steam Workshop: [Adrenaline Damage Multiplier](https://steamcommunity.com/sharedfiles/filedetails/?id=3838415696) (`steam://url/CommunityFilePage/3838415696`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Human/Bot survivor takes a damage multiplier while under the effects of adrenaline.

### Setting file

Path: `\ems\adrenalinedamagemultiplier\multiplier.tbl`

Default settings:

```
{
Bot = 1.0
Human = 1.0

AddUp = 0.0
AddUpTimes = 0
}
```

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `AddUp` | `0.0` | After each use, the multiplier is additionally increased by this value (can be negative).<br>Formula: `Bot or Human + (AddUp * (number of uses - 1))`<br>The usage count resets when the effect ends. |
| `AddUpTimes` | `0` | Maximum number of uses. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

腎上腺素效果中的 真人/Bot 倖存者 受到的傷害具有加成

### 設定檔

路徑: `\ems\adrenalinedamagemultiplier\multiplier.tbl`

預設值:

```
{
Bot = 1.0
Human = 1.0

AddUp = 0.0
AddUpTimes = 0
}
```

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `AddUp` | `0.0` | 每次使用後倍率額外加上此值 (可以是負數)<br>公式: `Bot or Human + (AddUp * (使用次數 - 1))`<br>效果結束後重置次數 |
| `AddUpTimes` | `0` | 使用次數的最大值 |