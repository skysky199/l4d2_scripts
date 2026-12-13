# Weapon Transfer

[English](#english) | [中文](#中文)

> Steam Workshop: [Weapon Transfer](https://steamcommunity.com/sharedfiles/filedetails/?id=3550816710) (`steam://url/CommunityFilePage/3550816710`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows weapons (guns, melees) to be transferred <u>with bots</u>.  
※Default is to hold walk (shift) and press scoreboard (tab).

### Setting file path
`\ems\weapontransfer\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `GiveDistance`<br>`GrabDistance` | `150.0`/`150.0` | How close you have to be to transfer a weapon. |
| `TransferIdle` | `1` | If `0`, players will not be able to grab and switch items with idle players. |
| `TransferMethod` | `2` | Transfer weapons by<br>`1` = Shove<br>`2` = "Button"<br>Add numbers together. |
| `TransferButton`<br>`TransferHoldButton` | `65536`/`131072` | Transfer a weapon by holding one button and then pressing another.<br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>`2048` = Shove (right mouse)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together.<br><br>※If `TransferHoldButton` = `0`, you can transfer items by pressing only the `TransferButton`. |
| `TransferNotifies` | `7` | Notify on these types of transfers:<br>`1` = Grab<br>`2` = Switch<br>`4` = Give<br>Add numbers together. |
| `TransferSounds` | `1` | If `0`, don't play a sound to the person giving/receiving a weapon. |
| `TransferTypes` | `3` | Which type can transfer.<br>`1` = primary weapons<br>`2` = secondary weapons<br>Add numbers together. |

---

Translation phrases file is located at `\ems\translations\weapontransfer.tbl`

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

允許<u>與Bot</u>轉移武器(槍近戰)  
※預設是按住走路(shift)並按下記分板(tab)

### 設定檔路徑
`\ems\weapontransfer\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `GiveDistance`<br>`GrabDistance` | `150.0`/`150.0` | 你與對象的距離小於此值才能轉移武器 |
| `TransferIdle` | `1` | 如果為 `0`, 玩家無法與閒置的玩家交換或拿武器 |
| `TransferMethod` | `2` | 使用...轉移武器<br>`1` = 推<br>`2` = "按鍵"<br>將數字相加 |
| `TransferButton`<br>`TransferHoldButton` | `65536`/`131072` | 按住...鍵並使用...鍵轉換武器<br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>`2048` = 推 (滑鼠右鍵)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果`TransferHoldButton` = `0` 只需使用`TransferButton`即可轉移 |
| `TransferNotifies` | `7` | 轉移為這些種類時 進行通知<br>`1` = 拿<br>`2` = 交換<br>`4` = 給予<br>將數字相加 |
| `TransferSounds` | `1` | 如果為 `0` 不發送聲音給給予者/接收者 |
| `TransferTypes` | `3` | 玩家可以轉移哪些類型的武器<br>`1` = 主武器<br>`2` = 副武器<br>將數字相加 |

---

翻譯詞檔案位於`\ems\translations\weapontransfer.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
