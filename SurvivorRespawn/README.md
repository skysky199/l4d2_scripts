# Survivor Respawn

[English](#english) | [中文](#中文)

> Steam Workshop: [Survivor Respawn](https://steamcommunity.com/sharedfiles/filedetails/?id=3778642810) (`steam://url/CommunityFilePage/3778642810`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Dead survivors will be respawned after a specified amount of time.  
※Default location is the last known rescue closet.

### Setting file

Path: `\ems\survivorrespawn\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `RespawnTimes` | `-1` | How many times each survivor can respawn.<br>※-1 = Infinite |
| `RespawnDelay` | `[30.0, 60.0]` | "after a specified amount of time"<br>In seconds.<br>Randomly select a value within the range.<br>※If it fails, the countdown restarts instead of continuously retrying. |
| `RespawnDelayIncremental` | `0` | 0 = do nothing.<br>1 = increases the respawn countdown based on the number of living survivors. |
| `Incremental` | `"array"` | How much to increase the delay. From left to right: 0, 1 , 2 survivors, etc. Add more array elements if needed.<br>※If the number of living survivors is not defined, the 0-survivor value will be used.<br>※Negative values are allowed. |
| `RespawnWeapons` | `"array"` | Initial weapon after respawn. |
| `RespawnWeaponGroups` | `"empty array"` | After respawning, the player is given a randomly selected weapon set from the array. |
| `RespawnHealth` | `[100, 100]` | Initial real health after respawn.<br>Randomly select a value within the range.<br>※ > 1 |
| `RespawnTempHealth` | `[0.0, 0.0]` | Initial temp health after respawn.<br>Randomly select a value within the range.<br>※ >= 0.0, <= 200.0 |
| `RespawnPosition` | `1` | Respawn at:<br>0 = near the rearmost survivor.<br>1 = last known rescue closet. (based on the rearmost survivor)<br>2 = last known rescue closet, near the rearmost survivor if none.<br><br>※Can be an array and randomly pick one (per respawn).<br>For example:<br>[0, 1, 2, 1]<br>25% chance of 0.<br>50% chance of 1.<br>25% chance of 2. |
| `RespawnMethod` | `0` | Respawn method:<br>0 = direct respawn.<br>1 = revive by defibrillator.<br><br>※Can be an array and randomly pick one (per respawn).<br>For example:<br>[0, 1, 1, 1]<br>25% chance of method 0.<br>75% chance of method 1. |
| `RespawnTimeLimit` | `0.0` | How many seconds after leaving the safe area can players enter the respawn countdown.<br>※0.0 = unlimited.<br><br>※Can be an array. A random value within the specified range will be selected.<br><br>For example:<br>[0.0, 100.0]<br>Means 0.0 \~ 100.0 seconds (with a chance of being unlimited). |
| `RespawnTimeDeathIncrease` | `"array"` | Increase the countdown time (in sec) based on the number of deaths.<br>From left to right: 0, 1 , 2 deaths, etc. Add more array elements if needed.<br>※If the death count is not defined, the 0-death value will be used.<br>※Negative values are allowed. |
| `ClosetUsageLimit` | `-1` | The number of times each rescue closet can be selected.<br>※-1 = unlimited.<br><br>※Can be an array and randomly pick one (per closet).<br>For example:<br>[0, -1, 1, 1]<br>25% chance of unlimited.<br>25% chance of 0.<br>50% chance of 1. |
| `ClosetDistance` | `[0.0, 0.0]` | The straight-line distance between the rescue closet and the reference survivor must be within this range to be selected.<br>※0.0 = unlimited.<br>※[min, max] |
| `Hint` | `0` | 0 = no hints.<br>1 = display the remaining time in the center of the screen.<br>2 = display the remaining time in the chat box. |
| `HintInterval` | `0.0` | Display a hint upon death, at 3.0 seconds remaining, and whenever the remaining time reaches a multiple of the set interval.<br>※ <1.0 = Only display hints upon death and at 3.0 seconds remaining. |

※In non-coop modes (such as realism), there is no rescue closet by default. So, if you want to use this, you can:
- Modify the RespawnPosition setting.  
or
- [Enable Scripted Mode](../../main/EnableScriptedMode) and set the Director Option "cm_AllowSurvivorRescue" to 1.  
(Having a rescue closet ≠ it can be used by game.)

Translation phrases file is located at `\ems\translations\survivorrespawn.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

倖存者死亡一定時間後會復活  
※預設地點為最後的已知復活室

### 設定檔

路徑: `\ems\survivorrespawn\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `RespawnTimes` | `-1` | 每個人可以復活幾次<br>※-1 = 無限 |
| `RespawnDelay` | `[30.0, 60.0]` | "一定時間後"<br>以秒為單位<br>隨機選擇範圍內的值<br>※如果失敗 是重新倒數而不是持續重試 |
| `RespawnDelayIncremental` | `0` | 0 = 關閉<br>1 = 根據活著的倖存者數量增加倒數時間 |
| `Incremental` | `"array"` | 增加多久 由左到右為0-1-2人...有需要更多就自行新增陣列元素<br>※若人數未定義在內則使用0人的設定值<br>※可為負數 |
| `RespawnWeapons` | `"array"` | 復活後 起始武器 |
| `RespawnWeaponGroups` | `"empty array"` | 復活後 給予陣列內的武器組合 隨機挑選1組 |
| `RespawnHealth` | `[100, 100]` | 復活後 起始實血量<br>隨機選擇範圍內的值<br>※ > 1 |
| `RespawnTempHealth` | `[0.0, 0.0]` | 復活後 起始虛血量<br>隨機選擇範圍內的值<br>※ >= 0.0, <= 200.0 |
| `RespawnPosition` | `1` | 復活於:<br>0 = 隊伍最後一位倖存者附近<br>1 = 最後的已知復活室 (以最後一位倖存者為基準)<br>2 = 最後的已知復活室 若無則隊伍最後一位倖存者附近<br><br>※可以是陣列 隨機挑選/每次復活<br>舉例:<br>[0, 1, 2, 1]<br>25%機率為0<br>50%機率為1<br>25%機率為2 |
| `RespawnMethod` | `0` | 復活方法:<br>0 = 直接復活<br>1 = 電起<br><br>※可以是陣列 隨機挑選/每次復活<br>舉例:<br>[0, 1, 1, 1]<br>25%機率為0<br>75%機率為1 |
| `RespawnTimeLimit` | `0.0` | 離開安全區多久以內(秒) 玩家可進入復活倒數<br>※0.0 = 無限<br><br>※可以是陣列 隨機挑選範圍內的值<br>舉例:<br>[0.0, 100.0]<br>表示 0.0 \~ 100.0秒 (有機率無限) |
| `RespawnTimeDeathIncrease` | `"array"` | 根據死亡次數 增加倒數時間 (秒)<br>由左到右為0-1-2次...有需要更多就自行新增陣列元素<br>※若次數未定義在內則使用0次的設定值<br>※可為負數 |
| `ClosetUsageLimit` | `-1` | 每個復活室各自可被選中的次數<br>※-1 = 無限制<br><br>※可以是陣列 隨機挑選/每個復活室<br>舉例:<br>[0, -1, 1, 1]<br>25%機率為無限<br>25%機率為0<br>50%機率為1 |
| `ClosetDistance` | `[0.0, 0.0]` | 復活室與基準倖存者之間的直線距離必須在此範圍內才能被選中<br>※0.0 = 無限制<br>※[min, max] |
| `Hint` | `0` | 0 = 不提示<br>1 = 提示剩餘時間於畫面中央<br>2 = 提示剩餘時間於聊天欄 |
| `HintInterval` | `0.0` | 死亡與剩3.0秒時 和每次剩餘設定秒數的倍數時 提示一次<br>※ <1.0 = 只會在死亡與剩3.0秒時提示 |

※非戰役模式(比如寫實)預設不會有復活室 但如果你想使用此功能 你可以:
- 修改 RespawnPosition 設定  
或
- [開啟Scripted Mode](../../main/EnableScriptedMode) 並設定導演選項 "cm_AllowSurvivorRescue" 為 1  
(有復活室 ≠ 會被遊戲被使用)

翻譯詞檔案位於`\ems\translations\survivorrespawn.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
