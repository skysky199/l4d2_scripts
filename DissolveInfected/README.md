# Dissolve Infected

[English](#english) | [中文](#中文)

> Steam Workshop: [Dissolve Infected](https://steamcommunity.com/sharedfiles/filedetails/?id=3607089864) (`steam://url/CommunityFilePage/3607089864`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Dissolves the witch, common or special infected when killed.

Plugin version: [[L4D & L4D2] Dissolve Infected](https://forums.alliedmods.net/showthread.php?t=306789)  
※With a slight modification to the original, ~and all clients need to install the [texture fix](../../misc/DissolveMissingTextures), otherwise, black and purple blocks will appear.~ As long as DissolveTime is 0.3 seconds or less, the black and purple blocks won't appear.  
If you don’t want the hassle, don’t want special effects, or don’t know how to use plugins, you can use [Ragdoll Fader](../../main/RagdollFader) instead.

### Setting file

Path: `\ems\dissolveinfected\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `DissolveChance` | `100` | The % chance to dissolve. |
| `DissolveInfected` | `511` | Targets to dissolve:<br>`1` = common<br>`2` = witch<br>`4` = smoker<br>`8` = boomer<br>`16` = hunter<br>`32` = spitter<br>`64` = jockey<br>`128` = charger<br>`256` = tank<br>Add numbers together. |
| `DissolveTime`<br>`DissolveTimeMin`<br>`DissolveTimeMax` | `0.2` / `0.0` / `0.0` | Dissolve duration in secs.<br>※Recommended: `0.0` ~ `0.8`<br>※When min and max are not `0.0`, the dissolve time will randomly be set to a value between these. |
| `DissolveFader` | `0` | Ragdoll fade method<br>`0` = global<br>`1` = local<br><br>※If your settings are:<br>`DissolveChance = 100`<br>`DissolveInfected = 511`<br>It is recommended to set this to global. |

### References
1. [[L4D & L4D2] Dissolve Infected](https://forums.alliedmods.net/showthread.php?t=306789)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Witch/普感/特感死亡後 ~~驅魔~~消散掉

插件版: [[L4D & L4D2] Dissolve Infected](https://forums.alliedmods.net/showthread.php?t=306789)  
※微改 ~並且所有客戶端都需要裝[材質修復](../../misc/DissolveMissingTextures) 否則會出現黑紫格子~ 只要 DissolveTime 不大於0.3秒就不會有紫黑格子  
如果你不想這麼麻煩/不想要特效/不會用插件 可以用[Ragdoll Fader](../../main/RagdollFader)代替

### 設定檔

路徑: `\ems\dissolveinfected\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `DissolveChance` | `100` | 消散的百分比機率 |
| `DissolveInfected` | `511` | 消散對象:<br>`1` = common<br>`2` = witch<br>`4` = smoker<br>`8` = boomer<br>`16` = hunter<br>`32` = spitter<br>`64` = jockey<br>`128` = charger<br>`256` = tank<br>將數字相加 |
| `DissolveTime`<br>`DissolveTimeMin`<br>`DissolveTimeMax` | `0.2` / `0.0` / `0.0` | 消散持續時間(秒)<br>※建議 `0.0` ~ `0.8`<br>※當最小值和最大值不為 `0.0` 時 消散時間將會隨機設為介於兩者之間的值 |
| `DissolveFader` | `0` | 布娃娃(Ragdoll)淡出方法<br>`0` = 全域<br>`1` = 區域<br><br>※如果你的設定值為<br>`DissolveChance = 100`<br>`DissolveInfected = 511`<br>建議設為全域 |

### References
1. [[L4D & L4D2] Dissolve Infected](https://forums.alliedmods.net/showthread.php?t=306789)
