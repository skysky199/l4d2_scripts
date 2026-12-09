# SI Spawner

[English](#english) | [中文](#中文)

> Steam Workshop: [SI Spawner](https://steamcommunity.com/sharedfiles/filedetails/?id=3346370842) (`steam://url/CommunityFilePage/3346370842`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3401924807) (`steam://url/CommunityFilePage/3401924807`) (Otherwise, functionality will be limited.)
- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

Use "z_spawn" to spawn SIs (sepcial infecteds) based on time/distance instead of spawning by director, or mix them together. (Optional)
Effective in campaign type modes only.

※Optional: Requires Sourcemod  
Includes a simple menu. Unpack the .vpk and compile the .sp file yourself.  
You can customize the menu contents in `\sourcemod\data\si_spawner_menu.cfg`, and the menu text in `\sourcemod\translations\si spawner.phrases.txt`.  

### Setting file

Setting file path:
- `\ems\si spawner\option.tbl`
- `\ems\si spawner\settings.tbl`
- `\ems\si spawner\maps\(map name).tbl`
- `\ems\si spawner\quick.tbl`

※Load `(map name).tbl` with priority.

Description of settings.tbl:
| Setting's name | Description |
| :--- | :--- |
| General | finale_* settings apply after the finale starts.<br>Use -1 to leave unchanged.<br>Director-related settings start with director_.<br>Timer-related settings start with timer_.<br>Distance-related settings start with distance_.<br>All other settings are general settings. |
| Enable<br>(Default: 1) | Can be set to 1/0 to activate/deactivate the script at any time. (Not recommended) |
| director_cm_MaxSpecials<br>*_MaxSI<br>*_TotalSI<br>(Default: timer: 8, others: 0) | *_TotalSI: Stop spawning if the number of SIs in the game exceeds this value.<br>director_cm_MaxSpecials: Maximum number of SIs spawned **by the director** per wave.<br>timer_MaxSI: Maximum number of SIs spawned **by the timer** per wave.<br>distance_MaxSI: Maximum number of SIs spawned **by distance** per wave.<br><br>※ *_TotalSI = -1 means *_MaxSI will be used instead.<br>※ director_TotalSI is recommended to be used in combination with director_LimitMode = 2.<br><br>Official default is 2.<br>**Maximum value is 14** if you don't have [L4DToolZ](https://forums.alliedmods.net/showthread.php?t=93600).<br>([New L4DToolZ](https://github.com/lakwsh/l4dtoolz/releases)) |
| *_BoomerLimit<br>*_ChargerLimit<br>*_HunterLimit<br>*_JockeyLimit<br>*_SmokerLimit<br>*_SpitterLimit<br>(Default: 5) | Maximum number of each individual SI type per wave.<br>**The sum must be >= MaxSI.** |
| *_LimitMode<br>(Default:<br>director: 0<br>others: 2) | Number of each SI type per wave.<br>(director)<br>0 = do nothing.<br>1 = prioritize equal numbers.<br>2 = random. (maximum of 5 per type)<br>3 = multiply by the individual SI limits defined in map script.<br>(others)<br>0 = distribute evenly.<br>1 = prioritize equal numbers.<br>2 = random. |
| *_TankLower<br>(Default: 0) | When a Tank is present, reduce the maximum SI count per wave by this value. |
| *_WithTank<br>(Default: 0 for all) | When a Tank is present:<br>(director)<br>0 = do nothing<br>1 = set ShouldAllowSpecialsWithTank = true<br>2 = disable director spawning<br>(timer)<br>0 = do nothing<br>1 = stop countdown (spawn SIs by director)<br>2 = stop countdown (don't spawn SIs) |
| director_cm_AggressiveSpecials<br>director_SpecialInfectedAssault<br>(Default: 1/0) | SIs actively attack survivors. |
| director_RelaxMaxFlowTravel<br>director_RelaxMinInterval<br>director_RelaxMaxInterval<br>(Default: -1) | Director's maximum flow travel distance and duration during the RELAX phase. |
| director_cm_SpecialRespawnInterval<br>timer_Interval<br>(Default: 15) | Spawn countdown duration in seconds.<br>Official default is 45 (10 during finales). |
| director_SpecialInitialSpawnDelayMin<br>director_SpecialInitialSpawnDelayMax<br>*_InitialMin<br>*_InitialMax<br>(Default: 30) | (distance)<br>Distance in HU that survivors must travel before distance-based spawning is activated.<br>(timer and director)<br>Countdown duration in seconds before the first wave spawns.<br>Official default is 30~60. |
| director_RelaxMode<br>(Default: 0) | 0 = do nothing.<br>1 = prioritize map script values.<br>2 = compare with map script values and use the smaller value.<br><br>Targets:<br>- director_RelaxMaxFlowTravel<br>- director_RelaxMaxInterval<br>- director_RelaxMinInterval<br>※Only checked when the value is >= 0. |
| timer_ReCountDown<br>(Default: 0) | When should the countdown timer be reset?<br>0 = when all SIs have finished spawning.<br>1 = when an SI is killed.<br>2 = when all SIs are killed. |
| timer_FinaleSpawnBlock<br>(Default: 1) | 0 = do nothing.<br>1 = stop the countdown if all survivors are in the finale area and the finale has not started. |
| timer_IncapBonus<br>(Default: 0) | When an SI incapacitates a survivor, increase the countdown by this value (in seconds). |
| timer_KillBonus<br>(Default: 0) | When an SI is killed, increase the countdown by this value (in seconds). |
| distance_Distance<br>(Default: 1000) | Spawn SIs when survivors move forward and the distance traveled exceeds this value (in HU). |
| distance_TargetMode<br>(Default: 0) | Reference point for distance-based spawning:<br>0 = average.<br>1 = leading survivor.<br>2 = trailing survivor. |
| distance_SpanSpawn<br>(Default: 0) | Trigger spawning when the distance between the leading and trailing survivors exceeds this value.<br>※ 0 = disabled. |
| distance_SpanSpawnInterval<br>(Default: 15) | Spawn cooldown (in seconds) between distance_SpanSpawn triggers. |
| distance_ReCountDown<br>(Default: 0) | 0 = do nothing.<br>1 = reset the timer-based spawning countdown when distance-based spawning is triggered. |
| *_ManualSearch<br>(Default: 0) | 1 = manually search for a position to spawn an SI. |
| *_SearchRangeMin<br>*_SearchRangeMax<br>(Default: 2000/3000) | Search range for manual spawning. |
| *_AllowVisible<br>(Default: 0) | When using manual spawning:<br>0 = positions not visible to survivors (not guaranteed).<br>1 = both visible and non-visible positions.<br>2 = positions visible to survivors. |
| KickWhenDead<br>(Default: 0) | 0 = do nothing.<br>1 = immediately kick the SI upon death. |
| *_NoDirector<br>(Default: 1) | ※ Only available in the cut-down version of the script.<br>0 = do nothing.<br>1 = disable director spawning. |

`option.tbl`:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Selection` | `0` | `0` = enable all features.<br>`1` = enable director modification only.<br>`2` = enable timer spawning only and disable director spawning.<br>`3` = enable distance spawning only and disable director spawning.<br>※The map-based loading feature is only available when Selection = 0. |
| `SIPool` | `0` | `1` = support for [SI Pool Plus](https://forums.alliedmods.net/showthread.php?p=2830339).<br>※If the menu plugin is installed, it will be detected automatically. |

`quick.tbl`:
Quick setting name and settings. If no defined, default values will be used.
(menu sm plugin:)
Edit `si_spawner.phrases.txt` to customize the names shown in the menu.

Chat triggers:

| Command | Description |
| :--- | :--- |
| `!si`<br>`(scripted_user_func si)` | See the current settings of MaxSI, Interval, and Distance. |
| `!si list`<br>`(scripted_user_func si,list)` | List all settings in the **settings file**.<br>Require Admin permission. |
| `!si <setting's name> <new value>`<br>`(scripted_user_func si,<>,<>)` | Modify the value of `<setting's name>` to `<new value>`.<br>Require Admin permission.<br>※If the director setting is changed from x to -1, it will take effect in the next round.<br>If necessary, manually clear them using the admin script. |
| `!si <quick setting's name>`<br>`(scripted_user_func si,<>)` | Load and apply the `<quick setting's name>` from `quick.tbl`.<br>Require Admin permission. |

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\si spawner.tbl`
All valid **API language code** can be found at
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

- [Scripted Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3401924807) (`steam://url/CommunityFilePage/3401924807`) (否則功能受限)
- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

使用 "z_spawn" 基於時間/距離生成特感而非讓導演決定生成 或者混在一起 (可選)
僅於戰役類模式生效

※選擇性 需有Sourcemod  
內附簡易菜單 自行拆包 .vpk 並編譯 .sp 檔  
可於 `\sourcemod\data\si_spawner_menu.cfg` 自行調整菜單內容  
於 `\sourcemod\translations\si spawner.phrases.txt` 調整菜單文字  

### 設定檔

Setting file path:
- `\ems\si spawner\option.tbl`
- `\ems\si spawner\settings.tbl`
- `\ems\si spawner\maps\(map name).tbl`
- `\ems\si spawner\quick.tbl`

※優先讀取 `(map name).tbl`

設定說明:
| 設定名 | 說明 |
| :--- | :--- |
| General<br>通用 | finale_* 代表救援開始後改用此設定<br>-1 代表不修改<br>Director 相關為 director_ 開頭<br>Timer 相關為 timer_ 開頭<br>Distance 相關為 distance_ 開頭<br>其他則為通用 |
| Enable<br>(Default: 1) | 可在任何時候設定為 1 啟動/0 關閉 (但不建議) |
| director_cm_MaxSpecials<br>*_MaxSI<br>*_TotalSI<br>(Default: timer: 8, others: 0) | *_TotalSI: 遊戲中的特感數量超過此值則不生成<br>director_cm_MaxSpecials: 每波最大特感**導演**生成數<br>timer_MaxSI: 每波最大特感**計時器**生成數<br>distance_MaxSI: 每波最大特感**距離**生成數<br><br>※ *_TotalSI = -1 表示使用 *_MaxSI 的值.<br>※ director_TotalSI 建議配合 director_LimitMode = 2 服用<br><br>官方預設值為 2<br>如果你沒有 [L4DToolZ](https://forums.alliedmods.net/showthread.php?t=93600), **最大設定值為 14**<br>([新版L4DToolZ](https://github.com/lakwsh/l4dtoolz/releases)) |
| *_BoomerLimit<br>*_ChargerLimit<br>*_HunterLimit<br>*_JockeyLimit<br>*_SmokerLimit<br>*_SpitterLimit<br>(Default: 5) | 最大個別特感生成數/每波<br>**加總必須 >= MaxSI** |
| *_LimitMode<br>(Default:<br>director: 0<br>others: 2) | 每波 每種特感數量<br>(director)<br>0 = 不做事<br>1 = 相同優先<br>2 = 隨機挑選 (每種限 5)<br>3 = 乘上地圖腳本的個別特感數量限制<br>(其他)<br>0 = 平均挑選<br>1 = 相同優先<br>2 = 隨機挑選 |
| *_TankLower<br>(Default: 0) | 當有 Tank 存在時 每波最大特感數下降此值 |
| *_WithTank<br>(Default: 0 for all) | 有 Tank 在場上時<br>(director)<br>0 = 不做事<br>1 = 設定 ShouldAllowSpecialsWithTank = true<br>2 = 關閉導演生成<br>(timer)<br>0 = 繼續倒數<br>1 = 停止倒數 (由導演生成特感)<br>2 = 停止倒數 (不生成特感) |
| director_cm_AggressiveSpecials,<br>director_SpecialInfectedAssault<br>(Default: 1) | 特感主動進攻 |
| director_RelaxMaxFlowTravel<br>director_RelaxMinInterval<br>director_RelaxMaxInterval<br>(Default: -1) | 導演在 RELAX 階段最大導航距離與持續時間 |
| director_cm_SpecialRespawnInterval, timer_Interval<br>(Default: 15) | 生成的倒數秒數 單位為秒<br>官方預設值為 45 (救援為 10) |
| director_SpecialInitialSpawnDelayMin<br>director_SpecialInitialSpawnDelayMax<br>*_InitialMin<br>*_InitialMax<br>(Default: 30) | (distance)<br>初始移動此距離 (HU) 後 啟動距離計算<br>(timer 與 director)<br>第一波生成的倒數秒數 單位為秒<br>官方預設值為 30~60 |
| director_RelaxMode<br>(Default: 0) | 0 = 不做事<br>1 = 地圖腳本優先<br>2 = 與地圖比較 使用較小的值<br><br>對象為:<br>- director_RelaxMaxFlowTravel<br>- director_RelaxMaxInterval<br>- director_RelaxMinInterval<br>※ >= 0 才會檢查 |
| timer_ReCountDown<br>(Default: 0) | 何時重置倒數計時器<br>0 = 當特感生成完成時<br>1 = 當有特感死亡時<br>2 = 當所有特感都死亡時 |
| timer_FinaleSpawnBlock<br>(Default: 1) | 0 = 不做事<br>1 = 所有人在救援區且救援未開始時, 停止倒數 |
| timer_IncapBonus<br>(Default: 0) | 當特感讓倖存者倒地時 倒數計時延長此秒數 |
| timer_KillBonus<br>(Default: 0) | 當特感死亡時 倒數計時延長此秒數 |
| distance_Distance<br>(Default: 1000) | 當倖存者向前移動並距離超過此值時 生成特感 單位為 HU |
| distance_TargetMode<br>(Default: 0) | 距離生成的參考基準<br>0 = 平均<br>1 = 領頭倖存者<br>2 = 隊尾倖存者 |
| distance_SpanSpawn<br>(Default: 0) | 領頭與隊尾倖存者距離超過此值 觸發生成<br>※ 0 = 不開啟此功能 |
| distance_SpanSpawnInterval<br>(Default: 15) | distance_SpanSpawn 之間的生成冷卻時間 (秒) |
| distance_ReCountDown<br>(Default: 0) | 0 = 不做事<br>1 = 當距離生成被觸發時 重置 (計時器生成的) 倒數 |
| *_ManualSearch<br>(Default: 0) | 1 = 手動尋找一個位置生成 SI |
| *_SearchRangeMin<br>*_SearchRangeMax<br>(Default: 2000/3000) | 手動尋找的範圍 |
| *_AllowVisible<br>(Default: 0) | 手動時:<br>0 = 倖存者看不到的位置 (不保證)<br>1 = 看得到與看不到的位置<br>2 = 看得到的位置 |
| KickWhenDead<br>(Default: 0) | 0 = 不做事<br>1 = 特感死亡後立即踢出遊戲 |
| *_NoDirector<br>(Default: 1) | ※只存在於閹割版腳本<br>0 = 不做事<br>1 = 關閉導演生成 |

`option.tbl`:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Selection` | `0` | `0` = 全功能啟用<br>`1` = 僅啟用修改導演功能<br>`2` = 僅啟用時間生成功能並禁止導演生成<br>`3` = 僅啟用距離生成功能並禁止導演生成<br>※依地圖讀取的功能僅 Selection = 0 時可用 |
| `SIPool` | `0` | `1` = 支援 [SI Pool Plus](https://forums.alliedmods.net/showthread.php?p=2830339)<br>※若有安裝menu插件 則會自動檢查 |

`quick.tbl`:
快速設定的名稱與設定內容 若無定義則使用預設值
(menu sm插件:)
自行修改 `si spawner.phrases.txt` 以命名在 menu 中的名字

指令:

| 指令 | 說明 |
| :--- | :--- |
| `!si`<br>`(scripted_user_func si)` | 查看目前 MaxSI Interval Distance 的設定 |
| `!si list`<br>`(scripted_user_func si,list)` | 列出在 **settings file** 中的所有設定<br>需要管理員權限 |
| `!si <setting's name> <new value>`<br>`(scripted_user_func si,<>,<>)` | 變更 `<設定名>` 的數值為 `<新數值>`<br>需要管理員權限<br>※導演由 x 設定為 -1 時 下回合才會生效<br>有需要的話 自行使用管理員腳本手動清除 |
| `!si <quick setting's name>`<br>`(scripted_user_func si,<>)` | 讀取並應用 `quick.tbl` 中的 `<快速設定名>`<br>需要管理員權限 |

翻譯詞可自定義 (類似於SourceMod), 檔案位於`\ems\translations\si spawner.tbl`
所有可用的**API 語言碼**可在下面的網址找到
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`  
