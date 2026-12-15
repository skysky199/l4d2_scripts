# Infected Gascan Drop in Scavenge Finale

[English](#english) | [中文](#中文)

> Steam Workshop: [Infected Gascan Drop in Scavenge Finale](https://steamcommunity.com/sharedfiles/filedetails/?id=3775692068) (`steam://url/CommunityFilePage/3775692068`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Infecteds will drop gas cans after the scavenge finale starts.  
※Only SI and tank drop gascans by default.

### Setting file

Path: `\ems\infectedgascandropinscavengefinale\settings.tbl`

※Only loaded on the corresponding map.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `DropMax` | `-1` | Maximum number of gascans that can drop.<br>※-1 = unlimited |
| `DropChance` | `"table"` | Chance (in %) for each infected type to drop a gascan. |
| `Glow` | `0` | Make dropped gascans glow.<br>0 = no glow.<br>1 = constant.<br>2 = flashing. |
| `GlowDuration` | `0.0` | Glow duration in seconds.<br>※0.0 = infinite. |
| `GlowColor` | `[255 165 0]` | Glow color. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

感染者在收油救援開始後會掉油桶  
※預設只有特感與Tank

### 設定檔

路徑: `\ems\infectedgascandropinscavengefinale\settings.tbl`

※只有在對應地圖時才會讀取

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `DropMax` | `-1` | 最多掉幾罐<br>※-1 = 無限 |
| `DropChance` | `"table"` | 對應感染者種類掉落油桶的機率(%) |
| `Glow` | `0` | 讓掉落的油桶發光<br>0 = 不發光<br>1 = 長亮<br>2 = 閃爍 |
| `GlowDuration` | `0.0` | 發光多久(秒)<br>※0.0 = 無限 |
| `GlowColor` | `[255 165 0]` | 發光顏色 |
