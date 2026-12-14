# Rescue Vehicle Indicator

[English](#english) | [中文](#中文)

> Steam Workshop: [Rescue Vehicle Indicator](https://steamcommunity.com/sharedfiles/filedetails/?id=3692031332) (`steam://url/CommunityFilePage/3692031332`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Place a glowing non-solid entity at the rescue vehicle when it is about to arrive.  
※May not work on all campaigns.

### Setting file

Path: `\ems\rescuevehicleindicator\settings.tbl`  
※Only loaded when the current map is a final map.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Models` | `"array"` | Which model entity should be placed?<br>※One will be selected at random. |
| `Colors` | `"array"` | Glow color.<br>※One will be selected at random. |
| `Flashing` | `1` | `0` = constant glow.<br>`1` = flashing glow. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

救援載具來臨時 在載具處放置一個會發光的透明實體  
※可能不是每張戰役都有效

### 設定檔

路徑: `\ems\rescuevehicleindicator\settings.tbl`  
※只在救援圖讀取

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Models` | `"array"` | 放置哪個模型實體?<br>※隨機選取其中一個 |
| `Colors` | `"array"` | 發光顏色<br>※隨機選取其中一個 |
| `Flashing` | `1` | `0` = 長亮<br>`1` = 閃爍 |
