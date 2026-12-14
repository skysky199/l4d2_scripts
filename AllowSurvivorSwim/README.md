# Allow Survivor Swim

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Survivor Swim](https://steamcommunity.com/sharedfiles/filedetails/?id=3658195725) (`steam://url/CommunityFilePage/3658195725`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow survivors swim and dive in water.  
※Press `+jump` (space bar) to float.  
※Control is restricted when incapped.

### Setting file

Path: `\ems\allowsurvivorswim\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `AllowDive` | `0` | `0` = auto float.<br>`1` = sink. |
| `SinkWhenCaught`<br>`SinkWhenIncapped` | `1`<br>`1` | When caught by SI/incapped:<br>`0` = float.<br>`1` = sink.<br>※If you have both at the same time, `SinkWhenCaught` takes priority. |
| `Air` | `300` | Breath-holding capacity. |
| `AirLossRate` | `1` | Oxygen consumption rate in 1/ticks. (Default game is 1/30.)<br>Time conversion: `Air / (AirLossRate * ticks) = 10.0 seconds (def.)` |
| `PrintAir` | `1` | If `0`, don't display the remaining oxygen in % at the center of the screen. |
| `DrowningDamage` | `5.0` | When the remaining oxygen reaches `0`, take this damage. |
| `DamageCooldown` | `1.0` | Interval between drowning damages. |
| `UpSpeed`<br>`DownSpeed`<br>`DuckDownSpeed`<br>`JumpSpeed` | `15.0`<br>`-30.0`<br>`-30.0`<br>`400.0` | `Up`: float speed.<br>`Down`: sink speed.<br>`DuckDown`: sink speed while holding duck button.<br>`Jump`: jump speed from the water surface.<br>(All are vertical speeds) |

References:  
1. [[L4D & L4D2] Swimming](https://forums.alliedmods.net/showthread.php?t=187565)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許倖存者在水中游泳和潛水  
※使用 `+jump` (空白鍵)上浮  
※倒地時按鍵無用

### 設定檔

路徑: `\ems\allowsurvivorswim\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `AllowDive` | `0` | `0` = 自動上浮<br>`1` = 下沉 |
| `SinkWhenCaught`<br>`SinkWhenIncapped` | `1`<br>`1` | 當被特感抓/倒地:<br>`0` = 上浮<br>`1` = 下沉<br>※如果兩者都有 `SinkWhenCaught` 優先 |
| `Air` | `300` | 肺活量 |
| `AirLossRate` | `1` | 氧氣消耗速度 單位是1/ticks (預設遊戲是1/30)<br>秒換算: `Air / (AirLossRate * ticks) = 10.0 秒(def.)` |
| `PrintAir` | `1` | 如果是 `0` 不將剩氧量以%顯示在畫面中央 |
| `DrowningDamage` | `5.0` | 當剩氧量為 `0` 受到此傷害 |
| `DamageCooldown` | `1.0` | 2次溺水傷害之間的時間 |
| `UpSpeed`<br>`DownSpeed`<br>`DuckDownSpeed`<br>`JumpSpeed` | `15.0`<br>`-30.0`<br>`-30.0`<br>`400.0` | `Up`: 上浮速度<br>`Down`: 下沉速度<br>`DuckDown`: 按住蹲下時的下沉速度<br>`Jump`: 從水面躍起速度<br>(皆為垂直速度) |

References:  
1. [[L4D & L4D2] Swimming](https://forums.alliedmods.net/showthread.php?t=187565)
