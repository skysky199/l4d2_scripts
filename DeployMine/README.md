# Deploy Mine

[English](#english) | [中文](#中文)

> Steam Workshop: [Deploy Mine](https://steamcommunity.com/sharedfiles/filedetails/?id=3688489120) (`steam://url/CommunityFilePage/3688489120`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Deploy a mine instead of an upgrade ammo pack.  
※Deal an additional 2000 damage to SI and tank.

### Setting file

Path: `\ems\deploymine\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Type` | `3` | Which type to convert?<br>`1` = incendiary ammo pack<br>`2` = explosive ammo pack<br>Add the numbers together. |
| `Infinity` | `0` | If `1`, deployment has no usage limit. |
| `AllowRemove` | `0` | `0` = not allowed<br>`1` = press use (`+use`) on the mine to remove it.<br>`2` = press use (`+use`) on the mine to remove it and refund the ammo pack. |
| `RemoveDuration` | `1.0` | Time in seconds required to remove a mine. |
| `GlowColor` | `"255 0 0"` | Glow color of the mine.<br>※`""` means no glow. |

### References

1. [[L4D2] Mine](https://forums.alliedmods.net/showthread.php?p=2795791)

Translation phrases file is located at `\ems\translations\deploymine.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

部署升級彈藥包改為部署地雷  
※對特感與 Tank 額外造成 2000 傷害

### 設定檔

路徑: `\ems\deploymine\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Type` | `3` | 轉換哪個?<br>`1` = 燃燒彈藥包<br>`2` = 爆炸彈藥包<br>將數字相加 |
| `Infinity` | `0` | 如果為`1` 部署無次數限制 |
| `AllowRemove` | `0` | `0` = 不允許<br>`1` = 對地雷使用(`+use`)可移除<br>`2` = 對地雷使用(`+use`)可移除 移除後返還彈藥包 |
| `RemoveDuration` | `1.0` | 移除地雷所需的時間 (秒) |
| `GlowColor` | `"255 0 0"` | 地雷的發光顏色<br>※`""` 表示不發光 |

### References

1. [[L4D2] Mine](https://forums.alliedmods.net/showthread.php?p=2795791)

翻譯詞檔案位於 `\ems\translations\deploymine.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages
