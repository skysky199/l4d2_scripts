# Custom Headshot! Mode

[English](#english) | [中文](#中文)

> Steam Workshop: [Custom Headshot! Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3356786895) (`steam://url/CommunityFilePage/3356786895`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`)
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Custom Headshot! mode.  
Effective in campaign type modes only.

Original script of Headshot! mutation: https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Decrypted_mutations

### Setting file

Path: `\ems\customheadshot\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `true` | Can be set to true/false to activate/inactive the script at anytime. |
| `HeadshotSI`<br>`HeadshotTank`<br>`HeadshotWitch`<br>`HeadshotCI` | `0`<br>`1`<br>`0`<br>`0` | If the SI/Tank/Witch/CI is not shot in the head, the damage will be multiplied by this value.<br>※Including melees<br>※Including shoving for SI<br>Effective value is 0~1.<br><br>If you want CI can not be killed by shoving, use [Director Options Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3342885643) and set `cm_HeadshotOnly = true`. (But CI will only be killed with headshots)<br>Or [Shove Damage Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3357223481). |
| `ShotgunSI`<br>`ShotgunTank` | `0.3`<br>`1` | If the weapon is a shotgun, the damage will be multiplied by this value.<br>※Shotgun does not have headshot detection for SI/Tank.<br>Effective value is 0~1. |

Chat triggers:

| Command | Description |
| :--- | :--- |
| `!hs list` | List all settings in the **settings file**.<br>Require Admin permission. |
| `!hs <setting's name> <new value>` | Modify the value of `<setting's name>` to `<new value>`.<br>Require Admin permission. |

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\customheadshot.tbl`  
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

自定義 爆頭! 模式  
僅於戰役類模式生效

Original script of Headshot! mutation: https://developer.valvesoftware.com/wiki/Left_4_Dead_2/Scripting/Decrypted_mutations

### 設定檔

路徑: `\ems\customheadshot\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `true` | 可在任何時候設定為 true啟動/fasle關閉 |
| `HeadshotSI`<br>`HeadshotTank`<br>`HeadshotWitch`<br>`HeadshotCI` | `0`<br>`1`<br>`0`<br>`0` | 如果 SI/Tank/Witch/CI 不是被射中頭部 傷害會乘以此值<br>※包含近戰<br>※SI包含推<br>有效值為 0~1<br><br>如果要讓CI推不死<br>使用[Director Options Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3342885643)並設定 `cm_HeadshotOnly = true` (不過CI會變成只能爆頭殺死)<br>或 使用[Shove Damage Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3357223481) |
| `ShotgunSI`<br>`ShotgunTank` | `0.3`<br>`1` | 如果武器是霰彈槍 傷害會乘以此值<br>※霰彈槍對SI/Tank沒有爆頭判定<br>有效值為 0~1 |

指令:

| 指令 | 說明 |
| :--- | :--- |
| `!hs list` | 列出在 **settings file** 中的所有設定<br>需要管理員權限 |
| `!hs <setting's name> <new value>` | 變更 `<設定名>` 的數值為 `<新數值>`<br>需要管理員權限 |

翻譯詞可自定義 (類似於SourceMod), 檔案位於`\ems\translations\customheadshot.tbl`  
所有可用的**API 語言碼**可在下面的網址找到  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
