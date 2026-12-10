# Console Variables Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Console Variables Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3356288201) (`steam://url/CommunityFilePage/3356288201`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollectiobs) (`steam://url/CommunityFilePage/3426183287`)

[Integrated ver.](../../main/AdminCommands_ConVar)

※If nothing unexpected happens, this won’t be updated anymore.

Change the value of console variables. (Not all of them are effective.)  
※Variables starting with "cl_" can only be used by the client, meaning they cannot be used on dedicated servers.

What are console variables:  
https://developer.valvesoftware.com/wiki/List_of_Left_4_Dead_2_console_commands_and_variables  
※Console variables created by SourceMod also count. (But if you have SourceMod, you don't need this.)

If you are searching for the Director Options modifier:  
→ [Portal](../../main/DirectorOptionsModifier)

### Setting file

Admin file path: `\ems\convar modifier\admins.txt`

Setting file path: `\ems\convar modifier\autoexec.tbl`

Console variables in `autoexec.tbl` will be automatically executed every round start.

Default setting:
```
{
   sv_consistency = 0
}
```
Chat triggers:

| Command | Description |
| :--- | :--- |
| `!cvar` | Usage: `cvar <ConVar's name> <value>`<br>If `<value>` is empty, see the current setting value of the console variable.<br>Otherwise, change the console variable to the value.<br>Require admin permission.<br><br>※The setting value will only be retained for 1 map. |

Some examples:

| Feature | Command |
| :--- | :--- |
| Used in realism will make survivors and items glow. | `sv_disable_glow_survivors = 0`<br>`sv_disable_glow_faritems = 0` |
| Low violence mode simulater. | `g_ragdoll_lvfadespeed 200`<br>`g_ragdoll_fadespeed 200`<br>`cl_ragdoll_maxcount 0` |
| Force headshot effect. | `z_head_damage_causes_wounds = 1` |
| No friendly fire. (gun and melee damage) | `survivor_friendly_fire_factor_easy = 0`<br>`survivor_friendly_fire_factor_normal = 0`<br>`survivor_friendly_fire_factor_hard = 0`<br>`survivor_friendly_fire_factor_expert = 0` |
| Force to spawn at least 1 Tank/Witch every maps. (not always works) | `director_force_tank = 1`<br>`director_force_witch = 1` |
| Change the cooldown time for spray. | `decalfrequency = 10` |
| Change the gravity. | `sv_gravity = 800` |

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\convar modifier.tbl`  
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

- [Lib Collections](../../main/LibCollectiobs) (`steam://url/CommunityFilePage/3426183287`)

[整合版](../../main/AdminCommands_ConVar)

※沒意外的話 此處不再更新

變更控制台變數的設定值 (不是所有的變數都有效)  
※"cl_"開頭的變數只能用於自己 亦即專用伺服器不可使用

What are console variables:  
https://developer.valvesoftware.com/wiki/List_of_Left_4_Dead_2_console_commands_and_variables  
※SourceMod 建立的控制台變數也算 (但是你有SourceMod就可以把這個拉進垃圾車了)

如果你在找變更導演選項的:  
→ [Portal](../../main/DirectorOptionsModifier)

### 設定檔

管理員檔案路徑: `\ems\convar modifier\admins.txt`

設定檔路徑: `\ems\convar modifier\autoexec.tbl`

在 `autoexec.tbl` 中的控制台變數會在每個回合開始時自動執行

預設設定:
```
{
  sv_consistency = 0
}
```
指令:

| 指令 | 說明 |
| :--- | :--- |
| `!cvar` | 使用方式: `cvar <控制台變數名> <數值>`<br>如果 `<數值>` 為空白, 查看目前控制台變數的設定值<br>否則, 變更控制台變數為此值<br>需要管理員權限<br><br>※設定值只會保留1個地圖的時間. |

舉例:

| 功能 | 指令 |
| :--- | :--- |
| 在寫實模式使用會使倖存者與物品發光 | `sv_disable_glow_survivors = 0`<br>`sv_disable_glow_faritems = 0` |
| 類 低暴力模式 | `g_ragdoll_lvfadespeed 200`<br>`g_ragdoll_fadespeed 200`<br>`cl_ragdoll_maxcount 0` |
| 強制爆頭特效 | `z_head_damage_causes_wounds = 1` |
| 無友傷 (槍與進戰傷害) | `survivor_friendly_fire_factor_easy = 0`<br>`survivor_friendly_fire_factor_normal = 0`<br>`survivor_friendly_fire_factor_hard = 0`<br>`survivor_friendly_fire_factor_expert = 0` |
| 強制每張圖出Tank/Witch (不一定有用) | `director_force_tank = 1`<br>`director_force_witch = 1` |
| 變更噴漆的冷卻時間 | `decalfrequency = 10` |
| 變更重力 | `sv_gravity = 800` |

翻譯詞可自定義 (類似於SourceMod), 檔案位於`\ems\translations\convar modifier.tbl`  
所有可用的**API 語言碼**可在下面的網址找到  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
