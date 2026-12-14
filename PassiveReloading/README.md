# Passive Reloading

[English](#english) | [中文](#中文)

> Steam Workshop: [Passive Reloading](https://steamcommunity.com/sharedfiles/filedetails/?id=3678572861) (`steam://url/CommunityFilePage/3678572861`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows background reloading.
- Allows reloading to continue while the weapon is not in use.  
※Reload must be started before switching weapons.  
※Reloading canceled if the weapon is re-equipped during background reloading.

### Setting file

Path: `\ems\pasivereloading\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `duration` | `1.0` | Background reloading speed multiplier.<br>The higher the multiplier, the slower the reload speed. |
| `stepload` | `1` for shotguns,<br>`0` for others | Reload Mode:<br>`0` = refill all at once.<br>`1` = reload one bullet at a time.<br>※For non-shotguns, each bullet takes 0.1 seconds. (affected by the `duration` setting) |
| `playsounds` | `3` | `1` = play sound when reload is complete. (`sound`)<br>`2` = play sound after each bullet is reloaded. (`stepsound`)<br>Add numbers together. |
| `sound`<br>`stepsound` | `"path"` | Sound file paths.<br>※If `stepsound` = `""`, `sound` will be played instead. |

References:  
1. [[L4D & L4D2] BackGround Reloading (QuickSwitch Plus)](https://forums.alliedmods.net/showthread.php?t=340675)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許背景換彈
- 可在武器未使用時繼續換彈  
※需要先開始換彈再切換武器  
※若於換彈時又切回去 取消背景換彈

### 設定檔

路徑: `\ems\pasivereloading\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `duration` | `1.0` | 背景換彈速度加乘<br>越高則速度越慢 |
| `stepload` | `1` for shotguns,<br>`0` for others | 換彈方式:<br>`0` = 一次性補滿<br>`1` = 一顆一顆補 ~~(咖咖咖ASMR)~~<br>※霰彈槍以外固定為0.1秒一顆 (受 `duration` 影響) |
| `playsounds` | `3` | `1` = 換彈完成時播放音效 (`sound`)<br>`2` = 補完一顆時播放音效 (`stepsound`)<br>將數字相加 |
| `sound`<br>`stepsound` | `"path"` | 音效路徑名稱<br>※若 `stepsound` = `""` 則播放 `sound` |

References:  
1. [[L4D & L4D2] BackGround Reloading (QuickSwitch Plus)](https://forums.alliedmods.net/showthread.php?t=340675)
