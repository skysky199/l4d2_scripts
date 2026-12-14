# Quiet Director Based on Kill Count

[English](#english) | [中文](#中文)

> Steam Workshop: [Quiet Director Based on Kill Count](https://steamcommunity.com/sharedfiles/filedetails/?id=3677209348) (`steam://url/CommunityFilePage/3677209348`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Temporarily stop the director from spawning based on the number of infected kills.  
※The infected mentioned above does not include Tanks or Witches.

### Setting file

Path: `\ems\quietdirectorbasedonkillcount\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `CounterX` | `222`/`33`/`99` | The "number of infected kills".<br>Stop the director when the kill count >= this value.<br><br>`Total` = `SI` + `CI`<br>`SI` = Special Infected<br>`CI` = Common Infected<br><br>※`0` = Do not record. |
| `QuietX` | `3`/`1`/`2` | Stop infected spawning:<br>`1` = SI<br>`2` = CI<br>Add the numbers together. |
| `DurationX` | `10.0`/`10.0`/`10.0` | How long to stop? (seconds)<br><br>※If a stop is triggered again during the stop period, it will overwrite the previous one instead of adding to it.<br>※If 5 seconds remain on the current stop and a `Total` stop is triggered with `DurationTotal` = `0.1`, the remaining time is set to `0.1` seconds. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

根據感染者擊殺數量 暫時停止導演生成  
※上述感染者不包含 Tank 與 Witch

### 設定檔

路徑: `\ems\quietdirectorbasedonkillcount\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `CounterX` | `222`/`33`/`99` | "擊殺數量"<br>當擊殺數量 >= 此值時 停止導演生成<br><br>`Total` = `SI` 與 `CI`<br>`SI` = 特殊感染者<br>`CI` = 普通感染者<br><br>※`0` = 不記錄 |
| `QuietX` | `3`/`1`/`2` | 停止感染者生成:<br>`1` = 特感<br>`2` = 普感<br>將數字相加 |
| `DurationX` | `10.0`/`10.0`/`10.0` | 關閉多久? (秒)<br><br>※如關閉期間又觸發關閉 則直接覆蓋 非疊加<br>※假設目前暫停剩餘5秒<br>此時觸發 `Total` 且 `DurationTotal` = `0.1`<br>則剩餘時間變為 `0.1` 秒 |
