# Change Difficulty After Retry

[English](#english) | [中文](#中文)

> Steam Workshop: [Change Difficulty After Retry](https://steamcommunity.com/sharedfiles/filedetails/?id=3625513388) (`steam://url/CommunityFilePage/3625513388`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Automatically change difficulty after retries.  
Reset difficulty to initial value on next map.

### Setting file

Path: `\ems\changedifficultyafterretry\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Thresholds` | `"table"` | When retry count = setting value, change the difficulty to the corresponding value<br>Example:<br>`{`<br>`  ["1"] = "Hard",`<br>`  ["2"] = "Easy",`<br>`  ["4"] = "Impossible",`<br>`  ["5"] = "Normal",`<br>`}`<br><br>This means:<br>When retry count = 1, change to Advanced.<br>When retry count = 2, change to Easy.<br>When retry count = 4, change to Expert.<br>When retry count = 5, change to Normal. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

團滅後 自動變更難度  
下關變回初始難度

### 設定檔

路徑: `\ems\changedifficultyafterretry\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Thresholds` | `"table"` | 重來次數 = 設定值<br>變更難度為對應值<br>設定參考:<br>`{`<br>`  ["1"] = "Hard",`<br>`  ["3"] = "Normal",`<br>`  ["8"] = "Easy",`<br>`  ["20"] = "Impossible",`<br>`}`<br>表示<br>重來1次時改為進階<br>第3次時為一般<br>第8次時改為簡單<br>第20次時改為專家 |
