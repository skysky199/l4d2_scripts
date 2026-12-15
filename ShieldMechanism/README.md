# Shield Mechanism

[English](#english) | [中文](#中文)

> Steam Workshop: [Shield Mechanism](https://steamcommunity.com/sharedfiles/filedetails/?id=3806765944) (`steam://url/CommunityFilePage/3806765944`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Give a shield property to all survivors that reduces damage until it runs out.  
※Start with full shield value.  
※No restore when incapped or dead, and all shield value is lost.

### Setting file

Path: `\ems\shieldmechanism\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `RestoreMethod` | `0` | Shield restore method:<br>0 = restore over time.<br>1 = restore over time while crouching.<br>2 = restore over time while not moving.<br>3 = restore upon killing an infected. |
| `RestoreValue` | `1` | Shield restore value at a time. |
| `RestoreInterval` | `1.0` | The time interval (in seconds) for shield restore (over time). |
| `MaxValue` | `100` | Shield capacity. |
| `AttackedCooldown` | `5.0` | Pause restore for this many seconds after taking damage. (over time) |
| `RequireSufficient` | `0` | 0 = reduces damage proportionally based on missing shield value, no minimum required.<br>1 = requires enough shield value, no reduction otherwise. |
| `Hint` | `-1` | When to show remaining shield value?<br>1 = every time it decreases.<br>2 = when it reaches the maximum.<br>Add numbers together.<br><br>※-1 = enable all. |
| `HintPos` | `0` | Hint display position:<br>0 = center of the screen.<br>1 = chat box. |
| `HintCmd` | `"shield"` | Manual hint command:<br>Type !shield in chat box,<br>or<br>type scripted_user_func shield in the console. |
| `Decrease` | `"table"` | Reduces shield value when attacked by the corresponding attacker or the weapon used by a survivor.<br><br>※"general" is used as a default if no specific weapon setting is found.<br>※Comment out (//) any types you don't need. |
| `RestoreValueInfKilled` | `"table"` | When RestoreMethod = 3 and RestoreValue = 0, the restore value will instead be determined by this table.<br><br>※General = all other types not specifically listed. |

Translation phrases file is located at `\ems\translations\shieldmechanism.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

Special code name:

| Code | Description |
| :---: | :--- |
| `{1}` | Current shield value. |
| `{2}` | Maximum shield value. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

給每個倖存者護盾屬性 在數值消耗殆盡之前減免傷害  
※全滿開場  
※倒地與死亡時不會恢復 並損失所有護盾值

### 設定檔

路徑: `\ems\shieldmechanism\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `RestoreMethod` | `0` | 護盾恢復方法<br>0 = 隨時間恢復<br>1 = 持續蹲下狀態 隨時間恢復<br>2 = 持續非移動狀態 隨時間恢復<br>3 = 擊殺一感染者 |
| `RestoreValue` | `1` | 護盾恢復點數/一次 |
| `RestoreInterval` | `1.0` | 護盾每幾秒恢復一次 (時間恢復) |
| `MaxValue` | `100` | 護盾最大值 |
| `AttackedCooldown` | `5.0` | 受到攻擊後 暫停恢復幾秒 (時間恢復) |
| `RequireSufficient` | `0` | 0 = 不需具有足夠的護盾值 依缺少的部分等比例減傷<br>1 = 需要 否則不減免 |
| `Hint` | `-1` | 何時提示剩餘護盾值?<br>1 = 每次減少時<br>2 = 達最大值時<br>將數字相加<br><br>※-1 = 提示全開 |
| `HintPos` | `0` | 提示的位置<br>0 = 畫面中央<br>1 = 聊天欄 |
| `HintCmd` | `"shield"` | 手動提示的指令<br>聊天欄輸入!shield<br>或<br>控制台輸入scripted_user_func shield |
| `Decrease` | `"table"` | 受到對應攻擊者或倖存者使用的武器的攻擊時 減少護盾值<br><br>※"general"代表若找不到對應的武器設定值 則應用此值<br>※不需要的就註解(//)掉 |
| `RestoreValueInfKilled` | `"table"` | 當 RestoreMethod = 3 及 RestoreValue = 0 時<br>恢復量改為參考此表<br><br>※General = 其他類型以外全部 |

翻譯詞檔案位於`\ems\translations\shieldmechanism.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :---: | :--- |
| `{1}` | 剩餘護盾值 |
| `{2}` | 最大護盾值 |
