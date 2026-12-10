# Tank Rock Ex

[English](#english) | [中文](#中文)

> Steam Workshop: [Tank Rock Ex](https://steamcommunity.com/sharedfiles/filedetails/?id=3387386804) (`steam://url/CommunityFilePage/3387386804`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Add more effects to the Tank's rock.

### Setting file

Path: `\ems\tankrockex\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `RockTypeLimit` | `"a table"` | **Normal** = default rock<br>**Molotov** = spawn a molotov projectile at the rock-hit position<br>**Spit** = spawn a spit projectile at the rock-hit position<br>**Bile** = hit the survivors near the rock-hit position with vomit<br>**Teleport** = warp to the rock-hit position<br>**Invisible** = make rock invisible<br>**Bomber** = throw yourself instead of rock<br>**Witch** = spawn a witch at the rock-hit position when the rock hits, if no survivors are hit.<br>**Frozen** = make the survivors near the rock-hit position unable to move.<br>**SI** = throw a random SI instead of rock (may be failed)<br>**CI** = spawn CIs at the rock-hit position<br>**Giant** = make rock looks bigger<br>**Car** = throw a car instead of rock<br>**Explosive** = spawn an explosion at the rock-hit position<br><br>※Press "attack" or "shove" can change type when you are throwing.<br>※If all the rocks have reached the using limit, the tank will throw nothing. |
| `FrozenTime` | `3.0` | Survivors will be unfrozen after this amount of time. |
| `CIRockAmount` | `10` | CI amount be spawned when the rock hits. |
| `GiantRockScale` | `2.0` | Giant rock scaling ratio. |
| `FriendlyFire` | `0` | ※Requires [enable Scripted Mode](../../main/EnableScriptedMode) and [this](../../main/ScriptedModeHooksLoader).<br><br>Molotov damage targets:<br>0 = everyone.<br>1 = everyone except the tank that threw the rock.<br>2 = everyone except all infected. |
| `NormalRockOnEmpty` | `0` | 0 = throw nothing when out of rocks.<br>1 = allow throwing normal rock. |
| `PositionCheck` | `0` | 0 = do not check.<br>1 = after 1 sec of teleporting, if stuck, teleport to a nearby valid spot (if found).<br><br>※For Teleport / Bomber. |
| `SelectMode` | `0` | 0 = save previous type selection to the next throwing.<br>1 = randomly select a type for the next throw.<br>2 = randomly select a type for the next throw and can not be changed. |

Translation phrases file is located at `\ems\translations\tankrockex.tbl`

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

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

增加 Tank 石頭的效果

### 設定檔

路徑: `\ems\tankrockex\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `RockTypeLimit` | `"a table"` | **Normal** = 預設石頭<br>**Molotov** = 在石頭擊中位置生成一個燃燒瓶<br>**Spit** = 在石頭擊中位置生成一個 spitter 的痰<br>**Bile** = 膽在石頭擊中位置附近的倖存者們<br>**Teleport** = 瞬移到石頭擊中位置<br>**Invisible** = 使石頭隱形<br>**Bomber** = 投擲自己<br>**Witch** = 如果沒有倖存者被擊中 則在石頭擊中位置生成 Witch<br>**Frozen** = 使石頭擊中位置附近的倖存者們無法移動<br>**SI** = 投擲隨機特感而不是石頭 (可能會失敗)<br>**CI** = 在石頭擊中位置生成普感<br>**Giant** = 使石頭看起來比較大<br>**Car** = 投擲一台車而不是石頭<br>**Explosive** = 在石頭擊中位置生成爆炸<br><br>※丟石頭時按下 "攻擊" 或 "推" 可以換種類<br>※如果所有的石頭都達到使用上限 Tank 將投擲不出任何東西 |
| `FrozenTime` | `3.0` | 倖存者將在這段時間後解除冰凍 |
| `CIRockAmount` | `10` | 當石頭擊中時 生成此數量的普感 |
| `GiantRockScale` | `2.0` | 巨石的縮放比例 |
| `FriendlyFire` | `0` | ※需要 [enable Scripted Mode](../../main/EnableScriptedMode) 與 [這個](../../main/ScriptedModeHooksLoader)<br><br>燃燒瓶的傷害對象:<br>0 = 全部<br>1 = 除丟出石頭的tank<br>2 = 除所有感染者 |
| `NormalRockOnEmpty` | `0` | 0 = 石頭用盡時 丟空氣<br>1 = 允許丟普通石頭 |
| `PositionCheck` | `0` | 0 = 不檢查<br>1 = 傳送1秒後 如果卡住則傳送到附近的有效位置(如果有)<br><br>※對象: Teleport / Bomber |
| `SelectMode` | `0` | 0 = 下次投擲的類型與上次相同<br>1 = 下次投擲隨機選擇一個類型<br>2 = 下次投擲隨機選擇一個類型 並且無法換類型 |

翻譯詞檔案位於`\ems\translations\tankrockex.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
