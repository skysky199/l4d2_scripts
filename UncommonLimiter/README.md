# Uncommon Limiter

[English](#english) | [中文](#中文)

> Steam Workshop: [Uncommon Limiter](https://steamcommunity.com/sharedfiles/filedetails/?id=3660883456) (`steam://url/CommunityFilePage/3660883456`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Limit the number of uncommon (rare common) infecteds that can spawn per round.

### Setting file

Path:  
`\ems\uncommonlimiter\maps\(map name).tbl`  
`\ems\uncommonlimiter\settings.tbl`

※Load `(map name).tbl` with priority.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `1` | `0` = Disable this script. |
| `Mode` | `0` | `0` = total count limit mode.<br>'1' = simultaneous in-game count limit mode. |
| `"Uncommons"` | `-1` for fallen survivor and jimmy,<br>`30` for others | The amount allowed to spawn per round.<br>※`-1` = unlimited |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

限制每回合能夠生成稀有普感的數量

### 設定檔

路徑:  
`\ems\uncommonlimiter\maps\(map name).tbl`  
`\ems\uncommonlimiter\settings.tbl`

※優先讀取 `(map name).tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `1` | `0` = 關閉腳本 |
| `Mode` | `0` | `0` = 總數限制模式.<br>`1` = 同時在場數限制模式 |
| `"Uncommons"` | `-1` for fallen survivor and jimmy,<br>`30` for others | 每回合允許生成的數量<br>※`-1` = 無限制 |
