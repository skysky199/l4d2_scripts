# Weapon Cleaner

[English](#english) | [中文](#中文)

> Steam Workshop: [Weapon Cleaner](https://steamcommunity.com/sharedfiles/filedetails/?id=3709493275) (`steam://url/CommunityFilePage/3709493275`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Clears dropped weapons on the ground after a delay.

### Setting file

Path: `\ems\weaponcleaner\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Life` | `300` | "delay" (in seconds) |
| `InitDelay` | `1.0` | How long after the round starts before checking begins. (in seconds)<br>※Weapons spawned before this will not be counted. |
| `RealTime` | `0` | `0` = only counts dropped weapons.<br>`1` = includes spawned weapons. (e.g. spawned by scripts) |
| `IgnoreSpawner` | `1` | `0` = all weapons are counted.<br>`1` = ignores all `"_spawner"` entities except for ammo pile.<br>※Meaningless when `RealTime` = `0` |
| `Visible` | `0` | When:<br>`0` = do nothing.<br>`1` = the weapon is in line of sight.<br>`2` = looking at the weapon. |
| `VisibleMode` | `1` | `0` = pause timer countdown.<br>`1` = reset timer countdown. |
| `Effect` | `1` | `1` = transparent blink.<br>`2` = glow.<br>Add numbers together. |
| `EffectTime` | `80` | Effect is enabled when the remaining time <= `EffectTime`. (in %)<br>Example:<br>`Life` = `300`<br>`EffectTime` = `80`<br>Effect is enabled when the remaining time is <= `240` seconds. |
| `GlowRange` | `1000` | Glow range. |
| `GlowColor` | `[128 128 128]` | Glow color. |
| `BlackList` | `1` | `0` = whitelist.<br>Blacklist otherwise. |
| `List` | `"array"` | When `BlackList` = `1`, weapons in the list will not be counted. |

References:  
1. [Weapon Cleaner](https://forums.alliedmods.net/showthread.php?p=2644083)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

定時清除在地上的武器

### 設定檔

路徑: `\ems\weaponcleaner\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Life` | `300` | "定時" (秒) |
| `InitDelay` | `1.0` | 回合開始後多久才開始檢查 (秒)<br>※在此之前生成的實體不會被計算 |
| `RealTime` | `0` | `0` = 只計算丟出的物品<br>`1` = 包含憑空生成的 (腳本生成之類) |
| `IgnoreSpawner` | `1` | `0` = 所有武器皆會計算<br>`1` = 忽略彈藥堆以外的 `"_spawner"` 實體<br>※`RealTime` = `0` 時無意義 |
| `Visible` | `0` | 當:<br>`0` = 無作用<br>`1` = 武器在視線內<br>`2` = 看著武器 |
| `VisibleMode` | `1` | `0` = 暫停倒數<br>`1` = 重置倒數 |
| `Effect` | `1` | `1` = 透明閃爍<br>`2` = 發光<br>將數字相加 |
| `EffectTime` | `80` | 當倒數剩餘時間 <= `EffectTime` (%) 啟用 Effect 效果<br>舉例:<br>`Life` = `300`<br>`EffectTime` = `80`<br>倒數 <= `240` 秒時啟用效果 |
| `GlowRange` | `1000` | 發光距離 |
| `GlowColor` | `[128 128 128]` | 發光顏色 |
| `BlackList` | `1` | `0` = 白名單.<br>否則為黑名單 |
| `List` | `"array"` | 當`BlackList` = `1`<br>列表內的武器不會被計算 |

References:  
1. [Weapon Cleaner](https://forums.alliedmods.net/showthread.php?p=2644083)
