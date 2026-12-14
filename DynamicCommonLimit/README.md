# Dynamic Common Limit

[English](#english) | [中文](#中文)

> Steam Workshop: [Dynamic Common Limit](https://steamcommunity.com/sharedfiles/filedetails/?id=3660883284) (`steam://url/CommunityFilePage/3660883284`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Dynamically adjust CI-related director options based on the number of valid survivors.  
※Override the count settings in map scripts.

### Setting file

Path:  
`\ems\dynamiccommonlimit\maps\(map name).tbl`  
`\ems\dynamiccommonlimit\settings.tbl`

※Load `(map name).tbl` with priority.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `1` | `0` = Disable this script. |
| `Concern` | `3` | Who are considered valid survivors?<br>`1` = excluding bots.<br>`2` = excluding the deads.<br>Add numbers together.<br>(So `3` means alive human survivors.)<br>※If the valid count is `0`, it will be forced to `1` survivor count. |
| `"Director Options"` | `"array"` | Array from left to right:<br>Default - valid survivor count 1 - 2 - 3 - 4 - …<br>If the valid survivor count is 8 and there is no definition in the array, the default is used.<br>※`-1` means do not modify this director option.<br><br>(See [official documentation](https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts#Spawning_limits) for details.)<br>`CommonLimit`: maximum number of CIs in game at the same time.<br>`MobMaxSize`: maximum number of CIs spawned per normal horde.<br>`MobMinSize`: minimum number of CIs spawned per normal horde.<br>`MegaMobSize`: number of CIs spawned per event horde.<br>`BileMobSize`: number of CIs spawned per bile horde. (including caused by boomers) (Only effective when finale has started or when [Scripted Mode](../../main/EnableScriptedMode) is enabled)<br><br>※Setting it to 200 does not guarantee 200 spawns. It all depends on the director's decisions. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

根據有效倖存者數量 變更部分跟普感有關的導演選項  
※覆蓋地圖腳本中的數量設定

### 設定檔

路徑:  
`\ems\dynamiccommonlimit\maps\(map name).tbl`  
`\ems\dynamiccommonlimit\settings.tbl`

※優先讀取 `(map name).tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `1` | `0` = 關閉腳本 |
| `Concern` | `3` | 哪些為有效的倖存者?<br>`1` = Bot以外<br>`2` = 已死亡以外<br>將數值相加<br>(所以 `3` 就是活著的真人倖存者的意思)<br>※若有效倖存者數量為 `0` 則強制數量為 `1` |
| `"Director Options"` | `"array"` | 陣列由左到右:<br>預設-有效倖存者數量1-2-3-4-..<br>假設有效倖存者數量為8 且陣列中未有定義 則使用預設<br>※`-1` 代表不修改此導演選項<br><br>(詳細自行看[官方說明](https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts#Spawning_limits))<br>`CommonLimit`: CI同時在場上最大數量<br>`MobMaxSize`: 一般屍朝CI最大生成數量/每次<br>`MobMinSize`: 一般屍朝CI最小生成數量/每次<br>`MegaMobSize`: 事件屍朝CI生成數量/每次<br>`BileMobSize`: 膽汁屍朝CI生成數量/每次 (包含被boomer噴) (只在救援有效 或 需要[開啟Scripted Mode](../../main/EnableScriptedMode))<br><br>※並不是設為200就會出200 一切看導演心情 |
