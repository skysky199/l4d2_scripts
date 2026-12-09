# Suicide When Map Transitions

[English](#english) | [中文](#中文)

> Steam Workshop: [Suicide When Map Transitions](https://steamcommunity.com/sharedfiles/filedetails/?id=3337180175) (`steam://url/CommunityFilePage/3337180175`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

When map is about to transition, automatically commit suicide and save current weapons' data.
Automatically equip the weapons when next round start.

~~※(Optional, require SourceMod)
Solve player cannot commit suicide when invulnerability (god frame):
Unpack and compile the .sp file (file name doesn't matter) by Sourcemod.
Or copy the code in the discussion, save as .sp file and compile.~~
Partially fixed. Use this plugin if you feel it is insufficient.

### Setting file

Path: `\ems\suicidewhenmaptrans\settings.txt`

| Setting | Default | Description |
| :--- | :---: | :--- |
| `cmd_suicide` | `zs,killme`<br>(which means **cmd name** is "zs" or "killme") | Suicide command trigger<br>"" = Disable<br>Type !(**cmd name**) or /(**cmd name**) in chat to kill yourself |
| `cmd_incap` | `""` | Incap command trigger<br>"" = Disable<br>Type !(**cmd name**) or /(**cmd name**) in chat to incap yourself |
| `cmd_reg` | `autozs,autokill`<br>(which means **cmd name** is "autozs" or "autokill") | Register/Remove registration command trigger<br>Type !(**cmd name**) or /(**cmd name**) in chat to register/remove your ID on the suicide list<br>(IDs are saved to the **regplayers.txt** file)<br>"" = Disable |
| `SearchTarget` | `1` | 0 = Bots only<br>1 = Bots and registered humans<br>2 = All players |
| `Threshold` | `50` | Commit suicide when map transitions if health <= this value |
| `ThresholdTemp` | `0` | Don't commit suicide if health >=40 and temp health > this value<br>0 = Disable |
| `SkipHealing` | `true` | If the player is healing, will not commit suicide. |

### Translation

Translation phrases can be customized (like SourceMod), file is located at `\ems\translations\suicidewhenmaptrans.tbl`
All valid **API language code** can be found at 
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:
Beige (default color) = `\x01` = `{default}`
Bright green = `\x03` = `{lightgreen}`
Orange = `\x04` = `{orange}`
Olive green = `\x05` = `{olive}`

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

地圖將結算時, 自動執行自殺並保存武器資料
下關開始時自動裝備保存的武器

~~※(選擇性 必須有SourceMod) 
解決無敵幀無法自殺的問題:
解包並將.sp檔(檔名隨便)拉出至Sourcemod編譯
或是複製討論串的代碼 存為.sp檔並編譯~~
已部份解決 若你覺得不夠再使用

### 設定檔

路徑: `\ems\suicidewhenmaptrans\settings.txt`

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `cmd_suicide` | `zs,killme`<br>(which means **cmd name** is "zs" or "killme") | 自殺指令<br>在聊天欄中輸入 !(**指令名**) 或 /(**指令名**) 可自殺<br>"" = 關閉此功能 |
| `cmd_incap` | `""` | 倒地指令<br>在聊天欄中輸入 !(**指令名**) 或 /(**指令名**) 可使自己倒地<br>"" = 關閉此功能 |
| `cmd_reg` | `autozs,autokill`<br>(which means **cmd name** is "autozs" or "autokill") | 登錄/移除登錄自殺表指令<br>在聊天欄中輸入!(**指令名**) or /(**指令名**) 登錄你的ID到自殺表/從表中移除<br>"" = 關閉此功能<br>(IDs 被保存在 **regplayers.txt** 檔案) |
| `SearchTarget` | `1` | 0 = 所有電腦玩家<br>1 = 電腦玩家及自殺表上的玩家<br>2 = 所有玩家 |
| `Threshold` | `50` | 如果血量 <= 此值, 地圖將結算時 執行自殺 |
| `ThresholdTemp` | `0` | 如果血量 >=40 及 虛血 > 此值, 不會執行自殺<br>0 = 關閉此功能 |
| `SkipHealing` | `true` | 如果玩家正在治療, 不會執行自殺 |

### 翻譯檔

翻譯詞可自定義 (類似於SourceMod), 檔案位於 `\ems\translations\suicidewhenmaptrans.tbl`
所有可用的 **API 語言碼** 可在下面的網址找到 
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:
Beige (default color) = `\x01` = `{default}`
Bright green = `\x03` = `{lightgreen}`
Orange = `\x04` = `{orange}`
Olive green = `\x05` = `{olive}`
