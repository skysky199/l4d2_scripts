# Explosive Prop Breaking Notifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Explosive Prop Breaking Notifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3784694435) (`steam://url/CommunityFilePage/3784694435`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Display a hint in the chat box when someone causes a gas can, propane tank, oxygen tank, firework crate, or explosive barrel to explode.  
※Due to technical limitations, gas cans may not always be displayed.

Translation phrases file is located at `\ems\translations\explosivepropbreakingnotifier.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

※If no language is set, that type of prop will not be displayed.

Special code name:

| Code | Description |
| :---: | :--- |
| `{1}` | Player's name. |
| `{2}` | The character name used by the player. |
| `{3}` | Replaced by gascan, propanetank, oxygentank, fireworkcrate, or barrel. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

有人引爆油桶/瓦斯罐/氧氣罐/煙火/爆炸桶時 在聊天欄提示  
※因技術性問題 油桶並不總是成功顯示

翻譯詞檔案位於`\ems\translations\explosivepropbreakingnotifier.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

※若未設定任何語言則不顯示該種類

特殊代號:

| 代號 | 說明 |
| :---: | :--- |
| `{1}` | 玩家的名字 |
| `{2}` | 玩家使用的角色名 |
| `{3}` | 依據 gascan, propanetank, oxygentank, fireworkcrate 與 barrel |
