# Custom Death's Door

[English](#english) | [中文](#中文)

> Steam Workshop: [Custom Death's Door](https://steamcommunity.com/sharedfiles/filedetails/?id=3349717631) (`steam://url/CommunityFilePage/3349717631`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Custom Death's Door mode.  
Effective in campaign type modes only.

Original script of Death's Door mutation: https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Decrypted_mutations

### Setting file

Path: `\ems\customdeathsdoor\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `true` | Can be set to true/false to activate/inactive the script at anytime. |
| `MaxHeal` | `100` | Old health + health given every round start<br>will not exceed this value.<br>Set the value to > maxhealth is meaningless.<br>Calculate when map transitions.<br>※"maxhealth/2" for official Death's Door mutation.<br>(= 50 for a default game) |
| `HealthTrans` | `100` | Health given every round start.<br>Will not exceed maxhealth.<br>Calculate when map transitions.<br>※Different equation for official one. |
| `TempTrans` | `0` | Temp health given every round start.<br>Will not exceed maxhealth.<br>Calculate when map transitions.<br>※Different equation for official one. |
| `HealthDefib` | `50` | Set health to this value<br>when you are revived by a defibrillator.<br>※"1" for official one. |
| `TempDefib` | `0` | Set temp health to this value<br>when you are revived by a defibrillator.<br>※"99" for official one. |
| `BlackWhite` | `false` | If your health reaches 1,<br>your screen will become black and white.<br>(Don't care about temp health.)<br>※"true" for official one. |
| `Heartbeat` | `false` | If your health is lower than "maxhealth/4",<br>start to play the sound of heartbeat.<br>(Don't care about temp health.)<br>※"true" for official one. |

Optional:  
(*) means it is the original feature in the official Death's Door mutation.

| Mod | Description |
| :--- | :--- |
| (*)<br>[No Temp Health Decay in Safe Area](https://steamcommunity.com/sharedfiles/filedetails/?id=3327311495) | Temp health won't decrease until someone has left the safe area. |
| (*)<br>[Weapons Converter](https://steamcommunity.com/sharedfiles/filedetails/?id=3340108080) | Convert medkit and adrenaline to pills |
| (*)<br>[Director Options Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3342885643) | Set<br>cm_ShouldHurry = true,<br>cm_AllowPillConversion = false,<br>(If the difficulty is not expert.)<br>cm_AllowSurvivorRescue = false.<br>(If the game mode is not realism.)<br>See [here](https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts#DirectorOptions) for details. |
| (*)<br>[Fallen Survivor Item Controller](https://steamcommunity.com/sharedfiles/filedetails/?id=3350332993) | Disallow fallen survivors from equipping a medkit. |
| (*)<br>[Default Item Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3353501992) | The default weapon is dual pistols. |
| [Director Options Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3342885643) | Mix Special Delivery, Flu Season, Riding My Survivor, ~~Death's Door(?)~~, or etc.<br>Use the script on the left<br>or<br>just use the official mutation and start a game. |
| [SI Spawner](https://steamcommunity.com/sharedfiles/filedetails/?id=3346370842) | Time-control based SI spawning method. |

Chat triggers:

| Command | Description |
| :--- | :--- |
| `!dd list` | List all settings in the **settings file**.<br>Require Admin permission. |
| `!dd <setting's name> <new value>` | Modify the value of `<setting's name>` to `<new value>`.<br>Require Admin permission. |

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\customdeathsdoor.tbl`  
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

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

自定義死神之門模式  
僅於戰役類模式生效

Original script of Death's Door mutation: https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Decrypted_mutations

### 設定檔

路徑: `\ems\customdeathsdoor\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `true` | 可在任何時候設定為 true啟動/fasle關閉 |
| `MaxHeal` | `100` | 上圖血量 + 每回合的回復血量不會超過此值.<br>設置 > maxhealth 無意義<br>過圖時計算.<br>※官方死神之門突變為 "最大血量/2"<br>(= 50 如果為預設遊戲) |
| `HealthTrans` | `100` | 每回合回復的血量. 過圖時計算<br>不會超過最大血量<br>※官方計算方式與此不同 |
| `TempTrans` | `0` | 每回合回復的虛血量. 過圖時計算<br>不會超過最大血量<br>※官方計算方式與此不同 |
| `HealthDefib` | `50` | 當你被電擊器救活時, 設定血量為此值.<br>※官方為 "1" |
| `TempDefib` | `0` | 當你被電擊器救活時, 設定虛血量為此值.<br>※官方為 "99" |
| `BlackWhite` | `false` | 當你的血量剩餘1, 畫面會變黑白<br>(不考慮虛血)<br>※官方為 "true" |
| `Heartbeat` | `false` | 當你的血量小於 "最大血量/4", 播放心跳聲<br>(不考慮虛血)<br>※官方為 "true" |

Optional:  
(*) 表示官方的死神之門突變模式原本有的功能

| 模組 | 說明 |
| :--- | :--- |
| (*)<br>[No Temp Health Decay in Safe Area](https://steamcommunity.com/sharedfiles/filedetails/?id=3327311495) | 尚未有人離開安全區域前, 虛血不會減少 |
| (*)<br>[Weapons Converter](https://steamcommunity.com/sharedfiles/filedetails/?id=3340108080) | 醫療包與針轉換為藥 |
| (*)<br>[Director Options Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3342885643) | 設定<br>cm_ShouldHurry = true,<br>cm_AllowPillConversion = false,<br>(如果難度不是專家)<br>cm_AllowSurvivorRescue = false.<br>(如果模式不是寫實)<br>詳細自行[參閱](https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts#DirectorOptions) |
| (*)<br>[Fallen Survivor Item Controller](https://steamcommunity.com/sharedfiles/filedetails/?id=3350332993) | 禁止墮落倖存者攜帶醫療包 |
| (*)<br>[Default Item Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3353501992) | 預設武器是雙小手槍 |
| [Director Options Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3342885643) | 混和限時快遞, 流感季節, 駕馭倖存者, ~~死神之門(?)~~等.<br>使用左邊的腳本<br>或<br>直接使用官方突變開始遊戲 |
| [SI Spawner](https://steamcommunity.com/sharedfiles/filedetails/?id=3346370842) | 基於時間控制的特感生成方式 |

指令:

| 指令 | 說明 |
| :--- | :--- |
| `!dd list` | 列出在 **settings file** 中的所有設定<br>需要管理員權限 |
| `!dd <setting's name> <new value>` | 變更 `<設定名>` 的數值為 `<新數值>`<br>需要管理員權限 |

翻譯詞可自定義 (類似於SourceMod), 檔案位於`\ems\translations\customdeathsdoor.tbl`  
所有可用的**API 語言碼**可在下面的網址找到  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
