# Glowing Tank Rock

[English](#english) | [中文](#中文)

> Steam Workshop: [Glowing Tank Rock](https://steamcommunity.com/sharedfiles/filedetails/?id=3703349562) (`steam://url/CommunityFilePage/3703349562`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Rocks glow when thrown by the tank.

### Setting file

Path: `\ems\glowingtankrock\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Fake` | `0` | `1` = glowing by a proxy entity, avoid conflicts with other scripts. |
| `Timing` | `0` | Glow timing.<br>`0` = on grabbed.<br>`1` = on thrown. |
| `Penetration` | `0` | `0` = glow brightness blocked by objects.<br>`1` = not blocked. |
| `Flashing` | `0` | `1` = glow blinks. |
| `RandomColor` | `1` | `0` = fixed color.<br>`1` = random color.<br>`2` = rainbow. |
| `Color` | `"array"` | Color for fixed color mode. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Tank丟石頭時 石頭會發光

### 設定檔

路徑: `\ems\glowingtankrock\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Fake` | `0` | `1` = 由代亮物發光 避免與其他腳本衝突 |
| `Timing` | `0` | 發光的時機<br>`0` = 抓起時<br>`1` = 丟出時 |
| `Penetration` | `0` | `0` = 光亮不允許穿透物體<br>`1` = 允許 |
| `Flashing` | `0` | `1` = 閃爍 |
| `RandomColor` | `1` | `0` = 固定顏色<br>`1` = 隨機顏色<br>`2` = ~~電競~~七彩霓虹燈 |
| `Color` | `"array"` | 固定顏色的顏色 |
