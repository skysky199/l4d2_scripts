# Keep Temp Health on Heal Success

[English](#english) | [中文](#中文)

> Steam Workshop: [Keep Temp Health on Heal Success](https://steamcommunity.com/sharedfiles/filedetails/?id=3709964239) (`steam://url/CommunityFilePage/3709964239`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Retain temp health after healing.

### Setting file

Path: `\ems\keeptemphealthonhealsuccess\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Overflow` | `1` | `0` = real + temp health cannot exceed max health.<br>`1` = can exceed. |
| `TotalMax` | `0.0` | Real + temporary health will not exceed this value.<br>※`0.0` = no limit. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

補血後保留虛血

### 設定檔

路徑: `\ems\keeptemphealthonhealsuccess\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Overflow` | `1` | `0` = 實+虛血不會超過最大血量<br>`1` = 可超過 |
| `TotalMax` | `0.0` | 實+虛血量不允許超過該值<br>※`0.0` = 無限制 |
