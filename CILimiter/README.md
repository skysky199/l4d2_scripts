# Common Infected Limiter

[English](#english) | [中文](#中文)

> Steam Workshop: [Common Infected Limiter](https://steamcommunity.com/sharedfiles/filedetails/?id=3380941515) (`steam://url/CommunityFilePage/3380941515`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Limit the number of CIs to avoid game lag.

※Using it together with [lag_preventor_plus](https://github.com/Mineralcr/L4D2_Public_Plugins/tree/main/map_lag_preventor)(recommended, but requires Sourcemod)  
or [Potential stutter fix on custom maps](https://steamcommunity.com/sharedfiles/filedetails/?id=2998356463&searchtext=potential+stutter)  
plus [network tweaks](../../main/NetworkTweaks)  
can solve most map lag issues.

### Setting file

Path:  
`\ems\cilimiter\maps\(map name).tbl`  
`\ems\cilimiter\settings.tbl`

※Load `(map name).tbl` with priority.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `1` | 0 = disable scanning. |
| `Interval` | `40.0` | Scan period (for CI amount) in seconds. |
| `Threshold` | `120` | If the CI amount exceeds this value, decrease it to this value.<br><br>※Setting ref: When CI amount greater than 200 (approximately), the game starts to lag.<br>※Most maps will not exceed 60. |
| `Mode` | `0` | 0 = Limiter mode<br>1 = Deleter mode |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

限制普感的數量 避免遊戲lag

※配合 [lag_preventor_plus](https://github.com/Mineralcr/L4D2_Public_Plugins/tree/main/map_lag_preventor)(較推薦 但需要Sourcemod)  
或 [Potential stutter fix on custom maps](https://steamcommunity.com/sharedfiles/filedetails/?id=2998356463&searchtext=potential+stutter)  
再加上[網路調整](../../main/NetworkTweaks)  
一起使用可解決大部分地圖lag問題

### 設定檔

路徑:  
`\ems\cilimiter\maps\(map name).tbl`  
`\ems\cilimiter\settings.tbl`

※優先讀取 `(map name).tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `1` | 0 = 不掃描 |
| `Interval` | `40.0` | 掃描(普感數量)的週期 以秒為單位 |
| `Threshold` | `120` | 如果普感數量超過此值 下降數量到此值<br><br>※設定參考: 當普感數量 大於 200(大約) 時 遊戲會開始lag<br>※大部分地圖不會超過60 |
| `Mode` | `0` | 0 = 限制模式<br>1 = 刪除模式 |
