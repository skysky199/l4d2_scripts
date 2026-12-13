# Custom Boss Spawner

[English](#english) | [中文](#中文)

> Steam Workshop: [Custom Boss Spawner](https://steamcommunity.com/sharedfiles/filedetails/?id=3528198747) (`steam://url/CommunityFilePage/3528198747`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Custom Tanks and Witches location spawner.  
Can be configured based on maps.  
※The unit of location is a % relative to the map length.  
※Automatically disables after finale starts.

### Setting file path
`\ems\custombossspawner\settings.tbl`  
`\ems\custombossspawner\maps\(map name).tbl`

※`(map name).tbl` is loaded with priority.

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `Types` | — | `Sitting` = sitting witch.<br>`Wandering` = wandering witch.<br>`Normal` = normal tank.<br>`Ambush` = ambush tank (prefer to spawn behind).<br>`Surprising` = surprising tank (prefer to spawn inside the rescue closet, do not spawn if none exists). |
| `DisableScript` | `false` | If `true`, script is disabled and tanks/witches will be spawned by director.<br>And all the settings below are invalid. |
| `DisableOnFinale` | `3` | When finale starts:<br>`1` = disable `TankSuicideRespawn`.<br>`2` = prevent the script from spawning bosses.<br>Add numbers together. |
| `DisableDirector` | `3` | `1` = prevent the director from spawning witches.<br>`2` = prevent the director from spawning tanks.<br>`4` = partially prevent the director from spawning witches.<br>`8` = partially prevent the director from spawning tanks.<br>Add numbers together. |
| `Synchronous` | `0` | Spawn position synchronization.<br>`0` = asynchronous.<br>`1` = according to `WitchThreshold`.<br>`2` = according to `TankThreshold`. |
| `TankSuicideRespawn` | `0` | After Tank commits suicide:<br>`0` = do nothing<br>`1` = spawn an ambush Tank<br>`2` = spawn a normal Tank<br>`3` = randomly spawn either type `1` or `2`<br>※Does not take up the spawn limit. |
| `TankReinforcement` | `0` | `0` = all tanks spawn at the same time.<br>`1` = only one tank is spawned initially, and the remaining tanks spawn one by one after it is triggered.<br>`2` = randomly selects one tank currently in game as the initial tank. Once it is triggered, the Tanks will spawn sequentially. If no tank is available, the next spawned tank will be selected instead. |
| `EndIsRescueCloset` | `false` | If `true`, the end safe area is considered a rescue closet. |
| `OnEscapeRoute` | `false` | If `true`, check whether the bosses are on the escape route (main path) after they spawn. |
| `ManualSearch` | `false` | If `true`, the corresponding type will be spawned by manually selecting a suitable location. |
| `SearchDistance` | `arrays` | If using manually search, search range in hammer unit (`HU`). |
| `RoundLimit`<br>`WaveLimit` | `99` for all | Round and wave amount limit. |
| `Times` | `[0 1]` | Number of threshold attempts.<br>※Setting it to `[2 2]` does not mean bosses will be spawned `2` times (waves).<br>※Any positive number guarantees at least one time. |
| `Amount` | `[1 2]` | Number of tanks/witches to be spawned per wave.<br>※Sometimes spawning may fail, so the actual number may not match the setting. |
| `Threshold` | `[10 90]` | Spawn location relative to map length. (in %)<br>Randomly selected. |
| `MinInterval` | `40` | Minimum required distance (in %) between waves. |
| `MercyLevel` | `0` | Spawning depends on health and healing items.<br>`0` = always spawns.<br>`10` = almost never spawns.<br><br>Formula: Normalized Health * `5` + Normalized Items * `5`<br>Take floor value.<br>health = `1`, temp health = `0.5`<br>medkit = `1`, defib = `0.5`<br>pills = `0.5`, adrenaline = `0.25`<br><br>Reference:<br>Each person has `100` health = `5`.<br>Each person has `1` health, medkits and pills = `5`.<br>Each person has `50` health and medkits = `5`.<br>Each person has `50` health and pills = `4`. |

Example:  
If you don’t want to use this script in Death Center map 1,  
make a copy of the setting file and rename it to `c1m1_hotel.tbl`.  
Then move it to `\ems\custombossspawner\maps` and set `DisableScript` = `true`.  

If you only want to use it in Death Center map 1,  
make a copy of the setting file and rename it to `c1m1_hotel.tbl`.  
Move it to `\ems\custombossspawner\maps`.  
Set `DisableScript` = `true` in `\ems\custombossspawner\settings.tbl`.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

自定義Tank與Witch位置生成器  
可分別地圖設定  
※位置的單位為相對於地圖長度之百分比  
※救援開始後自動關閉

### 設定檔路徑
`\ems\custombossspawner\settings.tbl`  
`\ems\custombossspawner\maps\(map name).tbl`

※優先讀取`(map name).tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `Types` | — | `Sitting` = 坐著的 Witch<br>`Wandering` = 站著的 Witch<br>`Normal` = 一般 Tank<br>`Ambush` = 埋伏型 Tank (優先生在後面)<br>`Surprising` = 驚喜型 Tank (優先生在復活室 若沒有則不生成) |
| `DisableScript` | `false` | 如果為`true` 腳本關閉 並由導演生成 Tank/Witch<br>並且下面所有設定無效 |
| `DisableOnFinale` | `3` | 救援開始時:<br>`1` = 關閉`TankSuicideRespawn`<br>`2` = 停止腳本生成<br>將數字加總 |
| `DisableDirector` | `3` | `1` = 禁止導演生成Witch<br>`2` = 禁止導演生成Tank<br>`4` = 部分禁止導演生成Witch<br>`8` = 部分禁止導演生成Tank<br>將數字加總 |
| `Synchronous` | `0` | 同步生成位置<br>`0` = 非同步<br>`1` = 依 `WitchThreshold`<br>`2` = 依 `TankThreshold` |
| `TankSuicideRespawn` | `0` | Tank自殺後:<br>`0` = 不做事<br>`1` = 生成埋伏型Tank<br>`2` = 生成普通Tank<br>`3` = `1` `2`隨機<br>※不占用生成上限 |
| `TankReinforcement` | `0` | `0` = 全部一起生成<br>`1` = 只生成一Tank 其他等該Tank觸發後依序生成<br>`2` = 隨機選取場上一Tank 等該Tank觸發後依序生成 若無則選取下次生成的Tank |
| `EndIsRescueCloset` | `false` | 如果為`true` 終點安全室也算是復活室 |
| `OnEscapeRoute` | `false` | 如果為`true` 生成後檢查是否在正規路線上 |
| `ManualSearch` | `false` | 如果為`true` 生成對應類型將會使用手動方式搜尋適合的點生成 |
| `SearchDistance` | `arrays` | 如果為手動搜尋 搜尋範圍為此 (單位為hammer unit, `HU`) |
| `RoundLimit`<br>`WaveLimit` | `99` for all | 回合與每波數量限制 |
| `Times` | `[0 1]` | 取閥值的次數<br>※設定為`[2 2]`不代表Tank/Witch一定會有`2`波<br>※任意正數保證有`1`波 |
| `Amount` | `[1 2]` | 每波生成的Tank/Witch數量<br>※有時候無法生成 所以數量會對不上 |
| `Threshold` | `[10 90]` | 生成位置相對於地圖長度(以百分比表示)<br>隨機選取 |
| `MinInterval` | `40` | 波與波之間至少需相隔多遠(以百分比表示) |
| `MercyLevel` | `0` | 依照血量/補品數量決定要不要生成<br>`0` = 100%<br>`10` = 聖母<br><br>公式: 歸一化血量*`5`+歸一化物品*`5`<br>向下取整<br>實血 = `1` 虛血 = `0.5`<br>包 = `1` 電 = `0.5`<br>藥 = `0.5` 針 = `0.25`<br><br>參考:<br>每人`100`血量 = `5`<br>每人`1`血量且有包藥 = `5`<br>每人`50`血量且有包 = `5`<br>每人`50`血量且有藥 = `4` |

例子:  
不想在死亡都心1使用:  
複製一份設定並重新命名為`c1m1_hotel.tbl`  
移動到`\ems\custombossspawner\maps` 並設定 `DisableScript`= `true`  

只想在死亡都心1使用:  
複製一份設定並重新命名為`c1m1_hotel.tbl`  
移動到`\ems\custombossspawner\maps`  
將`\ems\custombossspawner\settings.tbl` 的 `DisableScript` = `true`
