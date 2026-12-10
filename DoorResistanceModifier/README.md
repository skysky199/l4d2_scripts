# Door Resistance Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Door Resistance Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3442047460) (`steam://url/CommunityFilePage/3442047460`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Change doors' resistance. (gun/explosion/burn/shove/infecteds)  
※Does not affect certain doors, such as the respawn room door (if not yet opened).

※Fun facts:  
1. Shoving can deal 10 damages to doors.  
2. In realism mode on Easy difficulty, the Witch can break doors.  
3. When a door’s health is below 200, if the bullet damage is less than the door’s health, the door’s health will not decrease.

### Setting file

Path: `\ems\doorresistancemodifier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `RealismWitch` | `false` | If true, witch can break the door in realism.<br>※This setting is invalid if `Witch` is set to 2. |
| `Situation` | `0` | Apply settings when:<br>0 = always<br>1 = non-final map or finale has not started<br>2 = finale starts |
| `"Others"` | `0` | 0 = don't apply.<br>1 = door will be broken with a single hit.<br>2 = door is invulnerable to hit. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更門的抗打擊能力 (槍/炸/火/推/感染者)  
※對部分門 如重生室的門(未開過) 無效

※冷知識:  
1. 推可以對門造成 10點傷害  
2. 簡單難度的寫實模式 witch可以破門  
3. 當門的血量低於200 如果子彈傷害小於門的血量 則門不會扣血

### 設定檔

路徑: `\ems\doorresistancemodifier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `RealismWitch` | `false` | 如果為`true` 寫實witch可以破門<br>※如果`Witch`設為2 此設定無效 |
| `Situation` | `0` | 當...時應用設定<br>0 = 任何時候<br>1 = 非救援或救援尚未開始<br>2 = 救援開始 |
| `"Others"` | `0` | 0 = 不修改<br>1 = 被打1次 門就會壞<br>2 = 門不會被打壞 |
