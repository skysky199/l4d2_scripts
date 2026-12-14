# Laser Beam Bullets

[English](#english) | [中文](#中文)

> Steam Workshop: [Laser Beam Bullets](https://steamcommunity.com/sharedfiles/filedetails/?id=3703131040) (`steam://url/CommunityFilePage/3703131040`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Network Tweaks](../../main/NetworkTweaks) (`steam://url/CommunityFilePage/3728948119`) *(optional)*

Shows a laser for straight-flying fired projectiles.  
※Machine guns are excluded.  
※For multiplayer games, you (server-side) must at least set the ConVar **net_maxcleartime** to 0.00001, or it will cause lag due to network congestion.  
※Cannot be displayed to only a specific client. (VScript limitation)

### Setting file

Path: `\ems\laserbeambullets\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `MaxCount`<br>`MaxCountBot` | `32`/`32` | Maximum number of lasers displayed simultaneously per person. |
| `ColorRandom`<br>`ColorRandomBot` | `1`/`1` | `0` = fixed color.<br>`1` = random color. |
| `Color`<br>`ColorBot` | `"array"`/`"array"` | Color for fixed color mode. |
| `ColorAlpha`<br>`ColorAlphaBot` | `100`/`70` | Color opacity.<br>`0` = fully transparent.<br>`255` = fully opaque. |
| `LaserLife` | `0.8` | Duration of lasers in seconds. |
| `LaserWidth` | `1.0` | Laser width. |
| `LaserOffset` | `36.0` | Distance between the laser and the eye. |
| `BlackList` | `1` | `0` = white list.<br>Black list otherwise. |
| `List` | `"array"` | Weapons on the list will not emit lasers (if BlackList = 1) |

References:  
1. [l4d_lasertag](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d_lasertag)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Network Tweaks](../../main/NetworkTweaks) (`steam://url/CommunityFilePage/3728948119`) *(可選)*

開槍會有子彈光線  
※機槍是對象外  
※多人遊戲下 (伺服端)至少需要設定ConVar **net_maxcleartime** 為 0.00001 否則會因網路塞車而lag  
※無法僅顯示給某個客戶端 (VScript限制)

### 設定檔

路徑: `\ems\laserbeambullets\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `MaxCount`<br>`MaxCountBot` | `32`/`32` | 最大同時顯示的光線數量/每人 |
| `ColorRandom`<br>`ColorRandomBot` | `1`/`1` | `0` = 固定顏色<br>`1` = 隨機顏色 |
| `Color`<br>`ColorBot` | `"array"`/`"array"` | 固定顏色的顏色 |
| `ColorAlpha`<br>`ColorAlphaBot` | `100`/`70` | 顏色的透明度<br>`0` = 完全透明<br>`255` = 不透明 |
| `LaserLife` | `0.8` | 光線存在多久 (秒) |
| `LaserWidth` | `1.0` | 光線寬度 |
| `LaserOffset` | `36.0` | 光線與眼睛之間的距離 |
| `BlackList` | `1` | `0` = 白名單<br>否則為黑名單 |
| `List` | `"array"` | 名單內武器不會發射光線 (如果BlackList = 1) |

References:  
1. [l4d_lasertag](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d_lasertag)
