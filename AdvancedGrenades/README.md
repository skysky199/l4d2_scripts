# Advanced Grenades

[English](#english) | [中文](#中文)

> Steam Workshop: [Advanced Grenades](https://steamcommunity.com/sharedfiles/filedetails/?id=3651653103) (`steam://url/CommunityFilePage/3651653103`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Add new grenades usage mechanics.  
Pipe bomb: Activate and attaches to the target.  
Molotov: Ignite the target for x seconds.  
Vomit juice: Hit the target with vomit for x seconds.  
※Default is shove(right mouse) the target.

### Setting file

Path: `\ems\advancedgrenades\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Targets` | `511/511/511` | Allowed targets:<br>`1` = Smoker<br>`2` = Boomer<br>`4` = Hunter<br>`8` = Spitter<br>`16` = Jockey<br>`32` = Charger<br>`64` = Witch<br>`128` = Tank<br>`256` = Common infecteds<br>`512` = Survivor<br>Add numbers together. |
| `StartleWitch` | `1` | If `1`, placing a pipe bomb on Witch will draw her attention. |
| `ForceInfectedRunAway` | `0` | If 1, placing a pipe bomb on a CI will make it run away. |
| `AllowThrowAttach` | `0` | If 1, allows pipe bomb to be thrown and attached to targets. |
| `IgniteTimes`<br>`VomitTimes` | `5`<br>`5` | Times molotov/vomit juice can ignite/hit with vomit.<br>※The vomit effect duration for CI and witch is fixed to infinite. |
| `IgniteDuration`<br>`VomitDuration` | `5.0`<br>`5.0` | molotov/vomit juice's burning/vomit effect duration in secs. |
| `ShoveOnly` | `1` | If `1`, ignore `Button` and effects are applied by shoving and touching the target only.<br><br>※`HoldButton` is always effective. |
| `Button`<br>`HoldButton` | `524288`<br>`0` | Apply effects by holding `HoldButton` and then pressing `Button`.<br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>`2048` = Shove (right mouse)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together.<br><br>※If `HoldButton` = `0`, you can apply effects by pressing `Button` only. |

References:  
1. [Grenade Shove (Script)](https://steamcommunity.com/sharedfiles/filedetails/?id=1909051730)
2. [Pipebomb Shove](https://forums.alliedmods.net/showthread.php?p=1733534)
3. [Everyone Vomit](http://forums.alliedmods.net/showthread.php?p=1496951)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

新增投擲物的使用方式  
小白炸彈: 啟動並附著到目標身上  
火瓶: 點燃目標x秒  
青汁: 嘔吐物抹到目標身上x秒  
※預設是推(滑鼠右鍵)目標

### 設定檔

路徑: `\ems\advancedgrenades\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Targets` | `511/511/511` | 允許應用的目標<br>`1` = Smoker<br>`2` = Boomer<br>`4` = Hunter<br>`8` = Spitter<br>`16` = Jockey<br>`32` = Charger<br>`64` = Witch<br>`128` = Tank<br>`256` = 所有普感<br>`512` = 倖存者<br>將數字相加 |
| `StartleWitch` | `1` | 如果是 `1` 放置小白炸彈在 Witch 身上會吸引 Witch 的注意 |
| `ForceInfectedRunAway` | `0` | 如果是 `1` 放置小白炸彈在普感身上會讓他跑走 |
| `AllowThrowAttach` | `0` | 如果是 `1` 允許用丟的附著小白炸彈 |
| `IgniteTimes`<br>`VomitTimes` | `5`<br>`5` | 火/膽 能夠點燃/上嘔吐物的次數<br>※膽汁效果對 CI 與 Witch 固定為無限 |
| `IgniteDuration`<br>`VomitDuration` | `5.0`<br>`5.0` | 火/膽 點燃/上嘔吐物的效果時間 (秒) |
| `ShoveOnly` | `1` | 如果 `1` 忽略 `Button` 且使用推並碰觸到目標才能應用效果<br><br>※`HoldButton` 始終有效 |
| `Button`<br>`HoldButton` | `524288`<br>`0` | 按住...鍵並使用...鍵應用效果<br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>`2048` = 推 (滑鼠右鍵)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果 `HoldButton` = `0` 只需使用 `Button` 即可應用 |

References:  
1. [Grenade Shove (Script)](https://steamcommunity.com/sharedfiles/filedetails/?id=1909051730)
2. [Pipebomb Shove](https://forums.alliedmods.net/showthread.php?p=1733534)
3. [Everyone Vomit](http://forums.alliedmods.net/showthread.php?p=1496951)
