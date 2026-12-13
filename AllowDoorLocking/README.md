# Allow Door Locking

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Door Locking](https://steamcommunity.com/sharedfiles/filedetails/?id=3550817404) (`steam://url/CommunityFilePage/3550817404`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows doors to be locked. No effect on doors that are originally locked.  
※Default is to hold walk (shift) or duck (ctrl) and press use (e).  
※Press again to unlock.

### Setting file path
`\ems\allowdoorlocking\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `Button` | `131076` | Lock doors by holding one button and then pressing use (e).<br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>`2048` = Shove (right mouse)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together. |
| `LockedSound` | `"doors/latchlocked2.wav"` | Play this sound when locking a door or attempting to open a locked door.<br><br>`""` = disable.<br>※All sound can be found at <u>(path)\Left 4 Dead 2\left4dead2\sound</u>. |
| `Hint` | `0` | `0` = disable.<br>`1` = print a message to chat box when locking and unlocking a door. |
| `Glow` | `0` | `0` = disable.<br>`1` = glow when the door is locked. |
| `GlowColor` | `[255, 255, 0]` | Glow color. |

---

Translation phrases file is located at `\ems\translations\allowdoorlocking.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

Special code name:

| Code | Description |
| :--- | :--- |
| `{1}` | Player's name. |
| `{2}` | The character name used by the player. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許鎖門 對原本就鎖上的無效  
※預設是按住走路(shift)或蹲(ctrl)並按下使用(e)  
※再按一次可以解鎖

### 設定檔路徑
`\ems\allowdoorlocking\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `Button` | `131076` | 按住...鍵並使用 使用(e) 鍵鎖門<br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>`2048` = 推 (滑鼠右鍵)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加 |
| `LockedSound` | `"doors/latchlocked2.wav"` | 鎖門與嘗試開鎖著的門時 播放此聲音<br><br>`""` = 關閉<br>※所有聲音可在 <u>(path)\Left 4 Dead 2\left4dead2\sound</u> 找到 |
| `Hint` | `0` | `0` = 不提示<br>`1` = 於聊天欄顯示提示 |
| `Glow` | `0` | `0` = 不提示<br>`1` = 鎖門狀態時發光 |
| `GlowColor` | `[255, 255, 0]` | 發光顏色 |

---

翻譯詞檔案位於`\ems\translations\allowdoorlocking.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :--- | :--- |
| `{1}` | 玩家的名字 |
| `{2}` | 玩家使用的角色名 |
