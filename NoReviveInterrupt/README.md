# No Revive Interrupt

[English](#english) | [中文](#中文)

> Steam Workshop: [No Revive Interrupt](https://steamcommunity.com/sharedfiles/filedetails/?id=3506353460) (`steam://url/CommunityFilePage/3506353460`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183075`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Revival will not be interrupted when an incapacitated survivor is hurt by infecteds or traps.  
※Aiming at another incapped target during this time will interrupt the process.

### Setting file path
`\ems\noreviveinterrupt\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `TrapOnly` | `false` | If true, script is effective for traps only. (non-infected or similar) |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183075`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

當倒地的倖存者被感染者或陷阱攻擊時 拉人不會被中斷  
※期間不可瞄準其他倒地目標 否則失效

### 設定檔路徑
`\ems\noreviveinterrupt\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `TrapOnly` | `false` | 如果為true 腳本只對陷阱有效 (非感染者之類的) |
