# Low Health Black and White

[English](#english) | [中文](#中文)

> Steam Workshop: [Low Health Black and White](https://steamcommunity.com/sharedfiles/filedetails/?id=3850511654) (`steam://url/CommunityFilePage/3850511654`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Enters black and white state when health drops below a certain threshold. (Like death's door, but still able to incap)  
※You will still be incapped before reaching the true black and white state.

### Setting file

Path: `\ems\lowhealthbw\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Mode` | `0` | `0` = Permanent health only.<br>`1` = Permanent + temporary health (rounded).<br>`2` = Temporary health only (rounded). |
| `Threshold` | `40` | "a certain threshold" |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

血量低於一定值會進入黑白狀態 (類死門 但會倒地)  
※還沒到真正黑白狀態時 一樣會倒地

### 設定檔

路徑: `\ems\lowhealthbw\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Mode` | `0` | `0` = 只計算實血量<br>`1` = 計算實+虛血量 4捨5入<br>`2` = 只計算虛血量 4捨5入 |
| `Threshold` | `40` | "一定值" |
