# Prevent Scope Cancel

[English](#english) | [中文](#中文)

> Steam Workshop: [Prevent Scope Cancel](https://steamcommunity.com/sharedfiles/filedetails/?id=3815303672) (`steam://url/CommunityFilePage/3815303672`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Prevent sniper rifles and SG552 from being forcibly unscoped (e.g. in mid-air), keeping you scoped in until you manually unscope or switch weapons.

### Setting file

Path: `\ems\preventscopecancel\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Targets` | `31` | Applies to:<br>1 = sg552.<br>2 = hunting rifle.<br>4 = military sniper rifle.<br>8 = scout.<br>16 = awp.<br>Add numbers together. |
| `Unscope` | `3` | In addition to switching weapons, also forcibly unscope in the following situations:<br>1 = reloading.<br>2 = shoving.<br>4 = being in the air.<br>8 = taking damage.<br>Add the numbers together. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

防止狙擊系與SG552被強制反開鏡(例如: 滯空) 除非手動取消開鏡或切換武器

### 設定檔

路徑: `\ems\preventscopecancel\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Targets` | `31` | 應用對象:<br>1 = sg552<br>2 = 獵槍<br>4 = 軍用狙擊槍<br>8 = scout<br>16 = awp<br>將數字相加 |
| `Unscope` | `3` | 除切換武器外 也在以下情況強制反開鏡<br>1 = 換彈<br>2 = 推<br>4 = 滯空<br>8 = 受到傷害<br>將數字相加 |
