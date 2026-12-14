# Force Tongue Release on Timeout

[English](#english) | [中文](#中文)

> Steam Workshop: [Force Tongue Release on Timeout](https://steamcommunity.com/sharedfiles/filedetails/?id=3683465591) (`steam://url/CommunityFilePage/3683465591`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Force smoker to release his tongue if it hasn’t dragged the survivor to choke within a certain time.

### Setting file

Path: `\ems\forcetonguereleaseontimeout\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `TimeMul` | `2.0` | The "certain time".<br>Formula:<br>(distance / drag speed) * `TimeMul` |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

當 Smoker 拖行目標超過一定時間仍未讓其窒息時 強制釋放該目標

### 設定檔

路徑: `\ems\forcetonguereleaseontimeout\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `TimeMul` | `2.0` | "一定時間"<br>公式:<br>(距離 / 拖行速度) * `TimeMul` |
