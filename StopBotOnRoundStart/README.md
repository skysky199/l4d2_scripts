# Stop Bot on Round Start

[English](#english) | [中文](#中文)

> Steam Workshop: [Stop Bot on Round Start](https://steamcommunity.com/sharedfiles/filedetails/?id=3759731481) (`steam://url/CommunityFilePage/3759731481`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Prevents survivor bots from taking any actions on round start until a few seconds after the first human player finishes loading.

### Setting file

Path: `\ems\stopbotonroundstart\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `FirstRoundOnly` | `1` | 1 = only prevent them on the first round.<br>0 = prevent them on every round. |
| `Duration` | `10.0` | Duration to prevent them (in seconds). |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

回合開始時 禁止倖存者Bot執行動作 直至第一位真人玩家讀取完成後數秒

### 設定檔

路徑: `\ems\stopbotonroundstart\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `FirstRoundOnly` | `1` | 1 = 只有第一回合禁止<br>0 = 每回合都禁止 |
| `Duration` | `10.0` | 禁止多久 (秒) |
