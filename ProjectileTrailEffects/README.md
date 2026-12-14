# Projectile Trail Effects

[English](#english) | [中文](#中文)

> Steam Workshop: [Projectile Trail Effects](https://steamcommunity.com/sharedfiles/filedetails/?id=3704041840) (`steam://url/CommunityFilePage/3704041840`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Network Tweaks](../../main/NetworkTweaks) (`steam://url/CommunityFilePage/3728948119`) *(optional)*

Adds a trail effect to thrown projectiles  
※Including spitter goo and tank rocks.  
※For multiplayer games, you (server-side) must at least set the ConVar **net_maxcleartime** to 0.00001, or it will cause lag due to network congestion.  
※Cannot be displayed to only a specific client. (VScript limitation)

### Setting file

Path: `\ems\projectiletraileffects\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Texture` | `"materials/sprites/laserbeam.vmt"` | Effect name.<br>※Set to `""` to disable trail effect for this type. |
| `Width` | `1.0` | Effect width. |
| `Tapered` | `0.05` | Effect width decay rate.<br>※`0.0` = no decay. |
| `LifeTime` | `0.5` | Effect lifetime in secs.<br>※Affects trail length.<br>※Longer trails require more entities. |
| `SampleTime` | `0.05` | Effect sampling interval in secs.<br>※Affects trail smoothness.<br>※Lower interval requires more entities. |
| `RandomColor` | `1` | `0` = fixed color.<br>`1` = random color.<br>`2` = rainbow. |
| `Color` | `"array"` | Color for fixed color mode. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Network Tweaks](../../main/NetworkTweaks) (`steam://url/CommunityFilePage/3728948119`) *(可選)*

投擲系投出時 會有拖尾效果  
※包含Spitter痰與Tank石頭  
※多人遊戲下 (伺服端)至少需要設定ConVar **net_maxcleartime** 為 0.00001 否則會因網路塞車而lag  
※無法僅顯示給某個客戶端 (VScript限制)

### 設定檔

路徑: `\ems\projectiletraileffects\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Texture` | `"materials/sprites/laserbeam.vmt"` | 效果名稱<br>※設定為 `""` 則該種類不會有拖尾效果 |
| `Width` | `1.0` | 效果寬度 |
| `Tapered` | `0.05` | 效果寬度漸小比率<br>※`0.0` = 不會變小 |
| `LifeTime` | `0.5` | 效果持續時間 (秒)<br>※影響拖尾長度<br>※越長需要的實體就越多 |
| `SampleTime` | `0.05` | 效果取樣週期 (秒)<br>※影響拖尾平滑度<br>※越短需要的實體就越多 |
| `RandomColor` | `1` | `0` = 固定顏色<br>`1` = 隨機顏色<br>`2` = ~~電競~~七彩霓虹燈 |
| `Color` | `"array"` | 固定顏色的顏色 |
