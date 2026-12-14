# Explosive Flash

[English](#english) | [中文](#中文)

> Steam Workshop: [Explosive Flash](https://steamcommunity.com/sharedfiles/filedetails/?id=3713924891) (`steam://url/CommunityFilePage/3713924891`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Network Tweaks](../../main/NetworkTweaks) (`steam://url/CommunityFilePage/3728948119`) *(optional)*

Creates a dynamic light flash on various explosions.  
※Warning: dynamic lights are expensive.  
※For multiplayer games, you (server-side) must at least set the ConVar **net_maxcleartime** to 0.00001, or it will cause lag due to network congestion.

### Setting file

Path: `\ems\explosiveflash\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `FlashMax` | `16` | Maximum number of simultaneous flashes. |
| `Distance` | `500.0` (for all) | Radius of the flash.<br>※If set to `0.0`, no light will be spawned. |
| `Speed` | `0.4` (for all) | Fade out speed of the flash.<br>The higher the value, the slower it fades. |
| `RandomColor` | `0` (for all) | `0` = fixed color.<br>`1` = random color.<br>`2` = rainbow. |
| `Color` | `[255 50 0]` (for all) | Color for fixed color mode. |

### References

1. [[L4D & L4D2] Explosive Flash](https://forums.alliedmods.net/showthread.php?p=2812567)

---

## 中文

> 僅於區域/專用伺服器生效

References:
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Network Tweaks](../../main/NetworkTweaks) (`steam://url/CommunityFilePage/3728948119`) *(可選)*

爆炸時產生動態閃光效果  
※警告: 動態光源很貴  
※多人遊戲下 (伺服端)至少需要設定ConVar **net_maxcleartime** 為 0.00001 否則會因網路塞車而lag

### 設定檔

路徑: `\ems\explosiveflash\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `FlashMax` | `16` | 同時閃光的最大數量 |
| `Distance` | `500.0` (全部) | 閃光的範圍半徑<br>※設為`0.0`則不會生成光源 |
| `Speed` | `0.4` (全部) | 閃光的淡出速度<br>越高則越慢 |
| `RandomColor` | `0` (全部) | `0` = 固定顏色<br>`1` = 隨機顏色<br>`2` = ~~電競~~七彩霓虹燈 |
| `Color` | `[255 50 0]` (全部) | 固定顏色的顏色 |

References:
1. [[L4D & L4D2] Explosive Flash](https://forums.alliedmods.net/showthread.php?p=2812567)
