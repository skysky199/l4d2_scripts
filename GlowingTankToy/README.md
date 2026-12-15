# Glowing Tank Toy

[English](#english) | [中文](#中文)

> Steam Workshop: [Glowing Tank Toy](https://steamcommunity.com/sharedfiles/filedetails/?id=3749281168) (`steam://url/CommunityFilePage/3749281168`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Props glow when hit by the tank.

### Setting file

Path: `\ems\glowingtanktoy\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `RealTime` | `0` | `0` = ignore newly spawned props (e.g. via scripts).<br>`1` = real-time check. |
| `Fake` | `0` | `1` = glowing by a proxy entity, avoid conflicts with other scripts. |
| `Penetration` | `1` | `0` = glow brightness blocked by objects. (This setting works poorly because props themselves block the view.)<br>`1` = not blocked. |
| `Flashing` | `0` | `1` = glow blinks. |
| `RandomColor` | `1` | `0` = fixed color.<br>`1` = random color.<br>`2` = rainbow. |
| `Color` | `"array"` | Color for fixed color mode. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Tank擊飛物件時 物件會發光

### 設定檔

路徑: `\ems\glowingtanktoy\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `RealTime` | `0` | `0` = 不考慮後來生成的物件 (由腳本之類的)<br>`1` = 即時檢查 |
| `Fake` | `0` | `1` = 由代亮物發光 避免與其他腳本衝突 |
| `Penetration` | `1` | `0` = 光亮不允許穿透物體 (因為物件本身會擋視線 所以此設定效果很差)<br>`1` = 允許 |
| `Flashing` | `0` | `1` = 閃爍 |
| `RandomColor` | `1` | `0` = 固定顏色<br>`1` = 隨機顏色<br>`2` = ~~電競~~七彩霓虹燈 |
| `Color` | `"array"` | 固定顏色的顏色 |
