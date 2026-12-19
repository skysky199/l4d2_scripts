# Skill Display in Chat

[English](#english) | [中文](#中文)

> Steam Workshop: [Skill Display in Chat](https://steamcommunity.com/sharedfiles/filedetails/?id=3409013996) (`steam://url/CommunityFilePage/3409013996`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(optional, required for some detections to function)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(same as above)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Detects and display skills.

### Setting file

Path: `\ems\skilldisplayinchat\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `BlacklistMode` | `true` | If true, messages will not be sent to the IDs listed in the **blacklist.txt** file.<br>Otherwise, messages will only be sent to the IDs listed in the **whitelist.txt** file. |
| `ShowType` | `2147483647` | 1 = skeet hunter<br>2 = skeet jockey<br>4 = deadstop hunter<br>8 = deadstop jockey<br>16 = hunter high-pounce<br>32 = jockey high-pounce<br>64 = level charger<br>128 = self clear smoker<br>256 = save from smoker by team<br>512 = save from hunter by team<br>1024 = save from jockey by team<br>2048 = save from charger by team<br>4096 = charger death-charge<br>8192 = stop boomer from vomiting<br>16384 = stop spitter from spitting<br>32768 = break rock<br>65536 = trigger car alarm<br>131072 = insta-kill witch<br>262144 = bunnyhop<br>Add numbers together. |
| `HeadshotSkeetOnly` | `false` | Display skeet only when killed by a headshot. (setting is for bullets only) |
| `HighPounceHeightMin`<br>`DeathChargeHeightMin` | `200.0`<br>`200.0` | How high is considered as high-pounce/death-charge. (Ignore if drowned) |
| `DeathChargeIncludeIncap` | `true` | If true, incap victim is considered as death-charge too. (Ignore if drowned) |
| `ClearTimeMax`<br>`StopTimeMax` | `2.0`<br>`1.0` | If clear time/stop time is more than this value, don't display. |
| `BHopTimesMin`<br>`BHopSpeedMin` | `3`<br>`300.0` | Display bunnyhop when jump times >= `BHopTimesMin`,<br>and top speed greater than `BHopSpeedMin`. |

Chat triggers:

| Command | Description |
| :--- | :--- |
| `!skill` | Add/Remove your ID to/from the **blacklist.txt /whitelist.txt**, depend on the setting of `BlacklistMode`. |

References:
1. [l4d2_skill_detect](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_skill_detect)

Translation phrases files are located at  
`\ems\translations\skilldisplayinchat_1.tbl`  
`\ems\translations\skilldisplayinchat_2.tbl`  
`\ems\translations\skilldisplayinchat_3.tbl`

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

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(可選 一部分檢測功能需要)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(同上)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

顯示各種裝13技巧

### 設定檔

路徑: `\ems\skilldisplayinchat\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `BlacklistMode` | `true` | 如果為 true, 訊息不會發送給ID在 **blacklist.txt** 中的人.<br>否則, 訊息只會發送給ID在 **whitelist.txt** 中的人. |
| `ShowType` | `2147483647` | 1 = 空爆 hunter<br>2 = 空爆 jockey<br>4 = 推停 hunter<br>8 = 推停 jockey<br>16 = hunter 高撲<br>32 = jockey 高撲<br>64 = 進戰砍死 衝鋒charger<br>128 = 自解 smoker<br>256 = 隊友救援 (smoker)<br>512 = 隊友救援 (hunter)<br>1024 = 隊友救援 (jockey)<br>2048 = 隊友救援 (charger)<br>4096 = charger 死亡衝鋒<br>8192 = 中斷 boomer 噴<br>16384 = 中斷 spitter 吐痰<br>32768 = 碎石<br>65536 = 觸發汽車警報<br>131072 = 秒殺 witch<br>262144 = 連跳 (bunnyhop)<br>將數字相加 |
| `HeadshotSkeetOnly` | `false` | 空爆僅在被爆頭擊殺時顯示 (此設定限子彈) |
| `HighPounceHeightMin`<br>`DeathChargeHeightMin` | `200.0`<br>`200.0` | 多高才算是 高撲/死亡衝鋒 (溺水不限) |
| `DeathChargeIncludeIncap` | `true` | 如果為 true 倒地也算是 死亡衝鋒 (溺水不限) |
| `ClearTimeMax`<br>`StopTimeMax` | `2.0`<br>`1.0` | 如果 救援時間/中斷時間 超過此數值 則不顯示 |
| `BHopTimesMin`<br>`BHopSpeedMin` | `3`<br>`300.0` | 如果 跳躍次數 >= `BHopTimesMin` 且 最高速度 大於 `BHopSpeedMin` 顯示連跳 |

指令:

| 指令 | 說明 |
| :--- | :--- |
| `!skill` | 根據`BlacklistMode`的設定決定 加入/移除你的ID 到/從 **blacklist.txt /whitelist.txt**. |

References:
1. [l4d2_skill_detect](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d2_skill_detect)

翻譯詞檔案位於  
`\ems\translations\skilldisplayinchat_1.tbl`  
`\ems\translations\skilldisplayinchat_2.tbl`  
`\ems\translations\skilldisplayinchat_3.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
