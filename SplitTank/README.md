# Split Tank

[English](#english) | [中文](#中文)

> Steam Workshop: [Split Tank](https://steamcommunity.com/sharedfiles/filedetails/?id=3365557104) (`steam://url/CommunityFilePage/3365557104`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Split Tank Models](../../misc/SplitTankModels) (`steam://url/CommunityFilePage/3369643084`) *(optional)*

When a tank dies, it will split into multiple tanks.

### Setting file

Path: `\ems\splittank\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `true` | Can be set to true/false to activate/inactive the script at anytime. |
| `Finale` | `false` | If false, turn off the script when finale has started. |
| `MaxTimes`<br>`MinTimes` | `2` | Tank will split this many times. |
| `Chance` | `100` | Probability of the split in %. |
| `MaxNums`<br>`MinNums` | `2` | Tank will split into these many numbers. |
| `Health`<br>`Damage` | `[0.5 0.25]` | Split tank's health and attack damage will be multiplied by this number.<br><br>The first split tank will be multiplied by the first value in the array, the second one will be the second value, and so on. |

Chat triggers:

| Command | Description |
| :--- | :--- |
| `!st list` | List all settings in the **settings file**.<br>Require Admin permission. |
| `!st <setting's name> <new value>` | Modify the value of `<setting's name>` to `<new value>`.<br>Require Admin permission. |

※`!spt` also works.  
※Format of the array is **1,2,3**. `[1 2 3]` is used for the setting file.  
※Example: `!st health 1,0.75,2` equals to write `[1 0.75 2]` in the setting file.

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\splittank.tbl`  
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

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Split Tank Models](../../misc/SplitTankModels) (`steam://url/CommunityFilePage/3369643084`) *(可選)*

Tank死亡後會分裂成數個Tank

### 設定檔

路徑: `\ems\splittank\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `true` | 可在任何時候設定為 true啟動/fasle關閉 |
| `Finale` | `false` | 如果為 false, 救援開始後關閉腳本 |
| `MaxTimes`<br>`MinTimes` | `2` | Tank 的分裂次數 |
| `Chance` | `100` | 分裂的百分比機率 |
| `MaxNums`<br>`MinNums` | `2` | Tank分裂成的數量 |
| `Health`<br>`Damage` | `[0.5 0.25]` | 分裂的Tank的血量與攻擊傷害會乘上此值<br><br>第一次分裂的坦克會乘上陣列中的第一個值 第二次乘第二個 以此類推 |

指令:

| 指令 | 說明 |
| :--- | :--- |
| `!st list` | 列出在 **settings file** 中的所有設定<br>需要管理員權限 |
| `!st <setting's name> <new value>` | 變更 `<設定名>` 的數值為 `<新數值>`<br>需要管理員權限 |

※`!spt`也可以.  
※陣列格式為**1,2,3**. `[1 2 3]`為設定檔用  
※舉例: `!sw health 1,0.75,2`等於在設定檔寫入`[1 0.75 2]`  


翻譯詞可自定義 (類似於SourceMod), 檔案位於`\ems\translations\splittank.tbl`  
所有可用的**API 語言碼**可在下面的網址找到  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
