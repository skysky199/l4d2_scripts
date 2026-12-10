# Max Health Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Max Health Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3419809171) (`steam://url/CommunityFilePage/3419809171`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Change special/common infecteds' health based on difficulty.  
※Ignore ConVar settings.  
※No matter the settings, headshot, burn, explosion, melee, etc., can still instantly kill CIs.  
※For melee, you can use [Melee Damage Modifier](../../main/MeleeDamageModifier) instead; for GL, [Gun Damage Multiplier](../../mainGunDamageMultiplier).

### Setting file

Path:  
`\ems\maxhealthmodifier\settings.tbl`  
`\ems\maxhealthmodifier\health.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Mode` | `0` | 0 = change max health and health.<br>1 = change health only.<br><br>※What's the difference?<br>Some weapons' damage is "percentage of max health", such as melees, grenades, sniper rifles in non-realism mode, etc.<br>For example, when you set Witch's health to 500 in mode 0, you still need to hit her with melee 4 times to kill her.<br>But in mode 1, only 2 hits are needed.<br><br>※Percentage damage of sniper rifles in non-realism mode:<br>CI = 100%<br>UnCI = 100% (Fallen survivor 50%)<br><br>※Burn Witch is **Not** % damage. |

Description of health:  
Value is set to `0` = don't modify  
`Easy` = easy difficulty  
`Normal` = normal difficulty  
`Hard` = advanced difficulty  
`Impossible` = expert difficulty

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

根據遊戲難度 變更特感/普感的血量  
※無視ConVar設定  
※無論設定為何 爆頭/火燒/爆炸/近戰等仍可秒殺普感  
※對於進戰 可改為使用[變更進戰傷害](../../main/MeleeDamageModifier) 榴彈發射器則使用[變更槍傷害](../../mainGunDamageMultiplier)

### 設定檔

路徑:  
`\ems\maxhealthmodifier\settings.tbl`  
`\ems\maxhealthmodifier\health.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Mode` | `0` | 0 = 變更最大血量與血量<br>1 = 只變更血量<br><br>※有何不同?<br>有些武器的傷害是"最大血量的百分比", 比如近戰, 榴彈, 非寫實模式下的狙擊槍等.<br>舉例, 當 `Mode` 為 0 且你設定 Witch 的血量為 500, 你仍然需要近戰敲4下才會死.<br>但是當 `Mode` 為 1, 敲2下就會死.<br><br>※非寫實模式下狙擊槍的百分比傷害:<br>CI = 100%<br>稀有CI = 100% (墮落倖存者 50%)<br><br>※火燒Witch並**非**百分比傷害 |

health設定說明:  
數值為`0` = 不修改  
`Easy` = 簡單難度  
`Normal` = 普通難度  
`Hard` = 進階難度 (高級難度)  
`Impossible` = 專家難度
