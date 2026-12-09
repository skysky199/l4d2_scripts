# Director Options Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Director Options Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3342885643) (`steam://url/CommunityFilePage/3342885643`)

---

## English

> Works on local/dedicated servers only.  
> If nothing unexpected happens, this won’t be updated anymore.  
> [Integrated ver.](https://steamcommunity.com/sharedfiles/filedetails/?id=3489714385) (`steam://url/CommunityFilePage/3489714385`)  

### Requirements

- [Scripted Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3401924807) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

Change the value of directior options in non-mutation mode. (Not all of them are effective.)
Usage: play normal campaign-mode game but with certain mutation mode settings.

What are directior options:
https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts#DirectorOptions

Console Variables modifier:
→ [Portal](https://steamcommunity.com/sharedfiles/filedetails/?id=3356288201)

### Setting file

Admin file path: `\ems\directoroptionsmodifier\admins.txt`

Setting file path: `\ems\directoroptionsmodifier\director_options.tbl`

Default settings of this script: Hard 8 (a mutation name) + SI assault.

    {
    cm_SpecialRespawnInterval = 15
    SpecialRespawnInterval = 15
    cm_MaxSpecials = 8
    MaxSpecials = 8
    cm_BaseSpecialLimit = 2
    SpecialInitialSpawnDelayMax = 30
    SpecialInitialSpawnDelayMin = 30
    DominatorLimit = 4
    SpecialInfectedAssault = true
    cm_AggressiveSpecials = true
    }

※Theoretically, you can just set cm_* options (if exist), since cm_* option has a higher priority.

Chat triggers:

| Command | Description |
| :--- | :--- |
| `!do <operation> <do's name> <value>` | `<operation>` = add/del/list/refresh/"do's name"<br>※See pictures above for example.<br><br>1. Add/modify the director option into/value from **setting file** and director option table.<br>2. Delete the director option from **setting file** and director option table.<br>3. Lookup the setting value of director options.<br>4. Refresh all director option settings to the game in **setting file** manually.<br>5. Director option's table position: ses/base/map/local/cha/act<br>ses = SessionOptions ※This script modifies this table<br>base = DirectorScript.DirectorOptions<br>map = DirectorScript.MapScript.DirectorOptions<br>local = DirectorScript.MapScript.LocalScript.DirectorOptions<br>cha = DirectorScript.MapScript.ChalengeScript.DirectorOptions<br>act = the table used by the game. (One of the above)<br><br>Require admin permission. |

Commonly used options (maybe?):

| Option's name | Description |
| :--- | :--- |
| `cm_AggressiveSpecials`<br>`SpecialInfectedAssault` | Special Infected will always go straight after the Survivors instead of possibly waiting around.<br><br>*cm_AggressiveSpecials* has effect on all SIs. (Seems to be no effect for boomers)<br>*SpecialInfectedAssault* has effect on SIs except for Tanks.<br>Can turn them on at the same time. |
| `cm_MaxSpecials`<br>`MaxSpecials` | Maximum number of Director spawned Special Infected allowed to be in play simultaneously. |
| `cm_SpecialRespawnInterval`<br>`SpecialRespawnInterval` | Time in seconds before a Special Infected slot can respawn an infected. |
| `cm_DominatorLimit`<br>`DominatorLimit` | Maximum number of dominator SI types. Maximum effective value = 4 (Hunter, Smoker, Jockey and Charger).<br><br>Note: cm_DominatorLimit seems to be broken. |
| `cm_BaseSpecialLimit`<br>`BoomerLimit`<br>`ChargerLimit`<br>`HunterLimit`<br>`JockeyLimit`<br>`SmokerLimit`<br>`SpitterLimit`<br>`TankLimit`<br>`cm_TankLimit`<br>`WitchLimit`<br>`cm_WitchLimit` | Maximum number of individual SI allowed to be in play simultaneously.<br>Notice that if you set any of individual special limits (except for tank and witch), cm_BaseSpecialLimit will be overridden.<br><br>cm_BaseSpecialLimit = 2<br>equals to<br>BoomerLimit = 2<br>ChargerLimit = 2<br>HunterLimit = 2<br>JockeyLimit = 2<br>SmokerLimit = 2<br>SpitterLimit = 2<br><br>Note 1: witch ≠ witch bride. |
| `SpecialInitialSpawnDelayMin`<br>`SpecialInitialSpawnDelayMax` | Specials cannot spawn for this many time after the survivors exited the saferoom. Campaign type modes only. |
| `CommonLimit`<br>`cm_CommonLimit`<br>`MobMaxSize`<br>`MobMinSize`<br>`MobSpawnSize`<br>`MegaMobSize`<br>`BileMobSize`<br>`NoMobSpawns` | Part of CI amount limit and horde size related options.<br>(Not sure if these will work.) |
| `cm_HeadshotOnly`<br>`ZombieTankHealth`<br>`TankHitDamageModifierCoop`<br>`ShouldAllowMobsWithTank`<br>`ShouldAllowSpecialsWithTank`<br>`ZombieDiscardRange`<br>`cm_BaseCommonAttackDamage`<br>`AllowWitchesInCheckpoints`<br><br>`cm_AutoReviveFromSpecialIncap`<br>`cm_NoSurvivorBots`<br>`cm_VIPTarget`<br>`cm_AllowSurvivorRescue`<br>`cm_AllowPillConversion` | Some other options.<br><br>Note 1: Not recommend to change ZombieDiscardRange to less than default value (2500) at finale, since may be fail to spawn SIs.<br><br>Note 2: cm_AllowSurvivorRescue is effective for realism mode only if ConVar sv_rescue_disabled = 0.<br><br>Note 3: Even if you set TankHitDamageModifierCoop to negative, damages will not be minus and you still will be incapped by props. |

※Has translations at ems\translations.

---

## 中文

> 僅於區域/專用伺服器生效  
> 沒意外的話 此處不再更新  
> [整合版](https://steamcommunity.com/sharedfiles/filedetails/?id=3489714385) (`steam://url/CommunityFilePage/3489714385`)  

### 需求

- [Scripted Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3401924807) (`steam://url/CommunityFilePage/3401924807`)
- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

在非突變模式下 變更導演選項設定 (不是所有的選項都有效)
用途: 在普通戰役類模式達到部分突變模式的玩法

What are directior options:
https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Director_Scripts#DirectorOptions
(不建議看中文版頁面 因為有缺漏)

變更控制台變數:
→ [Portal](https://steamcommunity.com/sharedfiles/filedetails/?id=3356288201)

### 設定檔

Admin file path: `\ems\directoroptionsmodifier\admins.txt`

Setting file path: `\ems\directoroptionsmodifier\director_options.tbl`

此腳本的預設設定: 八方風雨(一種突變模式) + 特感進攻

    {
    cm_SpecialRespawnInterval = 15
    SpecialRespawnInterval = 15
    cm_MaxSpecials = 8
    MaxSpecials = 8
    cm_BaseSpecialLimit = 2
    SpecialInitialSpawnDelayMax = 30
    SpecialInitialSpawnDelayMin = 30
    DominatorLimit = 4
    SpecialInfectedAssault = true
    cm_AggressiveSpecials = true
    }

(※理論上可以只設定cm_*的選項就好(如果有的話), 因cm_*的選項具有較高的優先權)

指令:

| 指令 | 說明 |
| :--- | :--- |
| `!do <operation> <do's name> <value>` | `<operation>` = add/del/list/refresh/"do's name"<br>※使用方法參考上面的圖片<br><br>1. 新增導演選項到**setting file**/變更**setting file**中的導演選項的值及導演選項表<br>2. 刪除**setting file**中的導演選項設定及導演選項表<br>3. 查看導演選項設定值<br>4. 手動更新在**setting file**中的所有設定到遊戲中<br>5. 導演選項表位置: ses/base/map/local/cha/act<br>ses = SessionOptions ※此腳本使用此表<br>base = (看左邊)<br>map = (看左邊)<br>local = (看左邊)<br>cha = ( 看左邊)<br>act = 遊戲所使用的表(上述其一)<br><br>需要管理員權限 |

一些常用的選項(應該吧?):

| 選項名稱 | 說明 |
| :--- | :--- |
| `cm_AggressiveSpecials`<br>`SpecialInfectedAssault` | 特感會主動去找倖存者們出來打球而不是在偷懶<br><br>*cm_AggressiveSpecials* 對所有特感有效 (似乎對boomer無效)<br>*SpecialInfectedAssault* 對Tank以外的特感有效<br>可以同時開啟 |
| `cm_MaxSpecials`<br>`MaxSpecials` | 特感同時在場上的上限 |
| `cm_SpecialRespawnInterval`<br>`SpecialRespawnInterval` | 特感的重生時間 |
| `cm_DominatorLimit`<br>`DominatorLimit` | 允許控場類特感同時在場上的最大種類數量<br>設定 > 4 無意義 (因為就只有4種)<br><br>注: cm_DominatorLimit 似乎是壞了 |
| `cm_BaseSpecialLimit`<br>`BoomerLimit`<br>`ChargerLimit`<br>`HunterLimit`<br>`JockeyLimit`<br>`SmokerLimit`<br>`SpitterLimit`<br>`TankLimit`<br>`cm_TankLimit`<br>`WitchLimit`<br>`cm_WitchLimit` | 個別特感種類同時在場上的最大數量限制<br>注意 若設定了個別種類限制(Tank與Witch外), 則cm_BaseSpecialLimit的設定會被無效<br><br>cm_BaseSpecialLimit = 2<br>等效於<br>BoomerLimit = 2<br>ChargerLimit = 2<br>HunterLimit = 2<br>JockeyLimit = 2<br>SmokerLimit = 2<br>SpitterLimit = 2<br><br>注1: witch ≠ 新娘witch |
| `SpecialInitialSpawnDelayMin`<br>`SpecialInitialSpawnDelayMax` | 第一波特感的生成延遲時間<br>僅於戰役類模式有效 |
| `CommonLimit`<br>`cm_CommonLimit`<br>`MobMaxSize`<br>`MobMinSize`<br>`MobSpawnSize`<br>`MegaMobSize`<br>`BileMobSize`<br>`NoMobSpawns` | 部分 CI數量限制 與 屍朝爆走生成數 相關選項<br>(不確定是否有用) |
| `cm_HeadshotOnly`<br>`ZombieTankHealth`<br>`TankHitDamageModifierCoop`<br>`ShouldAllowMobsWithTank`<br>`ShouldAllowSpecialsWithTank`<br>`ZombieDiscardRange`<br>`cm_BaseCommonAttackDamage`<br>`AllowWitchesInCheckpoints`<br><br>`cm_AutoReviveFromSpecialIncap`<br>`cm_NoSurvivorBots`<br>`cm_VIPTarget`<br>`cm_AllowSurvivorRescue`<br>`cm_AllowPillConversion` | 一些其他選項<br><br>注1: 不建議在救援時變更 ZombieDiscardRange 為小於預設值(2500), 因為特感可能會生不出來.<br><br>注2: cm_AllowSurvivorRescue 在寫實模式需ConVar sv_rescue_disabled = 0才有效.<br><br>注3: 即使將 TankHitDamageModifierCoop 設為負數, 傷害不會是負數且你仍會被物件撞倒地. |

※Has translations at ems\translations.
