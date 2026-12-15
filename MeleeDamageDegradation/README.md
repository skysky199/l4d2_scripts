# Melee Damage Degradation

[English](#english) | [中文](#中文)

> Steam Workshop: [Melee Damage Degradation](https://steamcommunity.com/sharedfiles/filedetails/?id=3774562406) (`steam://url/CommunityFilePage/3774562406`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Melee weapons gain an additional damage multiplier after extended use.  
※Not limited to degradation. It can also be enhanced, or both.  
※0 damage will not increase the count.

### Setting file

Path: `\ems\meleedamagedegradation\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Melees` | `"table"` | **thresholds**: degradation thresholds. Empty array means no modification.<br>**multipliers**: multipliers for each threshold range. If the count does not match, missing values are automatically filled with 0.0.<br><br>Default:<br>0\~50: 1.0<br>51\~100: 0.75<br>101\~150: 0.5<br>151\~200: 0.25<br>201\~: 0.0<br><br>※weapon_melee represents all melee weapons, but specific melee names take priority.<br>※Remove the comments (//) before use. |
| `HintText` | `1` | 1 = display a hint every time a melee weapon is picked up.<br>2 = display a hint every time a threshold is reached.<br>Add numbers together. |
| `DisplayCmd` | `"mdd"` | Type !(DisplayCmd) in chat box to display the hint. |
| `DisplayButton` | `0` | Press DisplayButton to display the hint.<br>See [here](../../main/docs/button_value.md#english) for all button values.<br>Add the numbers together. |
| `DisplayPosition` | `1` | 0 = chat box.<br>1 = center of the screen. |

Translation phrases file is located at `\ems\translations\meleedamagedegradation.tbl`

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

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

近戰用久了有額外的傷害倍率  
※不限於劣化 可以優化也可以我全都要  
※0傷不會增加計數

### 設定檔

路徑: `\ems\meleedamagedegradation\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Melees` | `"table"` | **thresholds**: 劣化閥值 空陣列表示不修改<br>**multipliers**: 閥值區間對應的倍率 數量對不上會自動填0.0<br><br>預設為<br>0\~50: 1.0<br>51\~100: 0.75<br>101\~150: 0.5<br>151\~200: 0.25<br>201\~: 0.0<br><br>※weapon_melee表示所有近戰 但近戰名優先<br>※移除註解(//)後使用 |
| `HintText` | `1` | 1 = 每次撿起近戰時提示<br>2 = 每次閥值到達時提示<br>將數字相加 |
| `DisplayCmd` | `"mdd"` | 聊天欄輸入 !(DisplayCmd) 顯示提示 |
| `DisplayButton` | `0` | 按 DisplayButton 按鍵 顯示提示<br>所有的按鍵看[這裡](../../main/docs/button_value.md#中文)<br>將數字相加 |
| `DisplayPosition` | `1` | 提示位置:<br>0 = 聊天欄<br>1 = 畫面中央 |

翻譯詞檔案位於`\ems\translations\meleedamagedegradation.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
