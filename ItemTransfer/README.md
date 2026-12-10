# Item Transfer

[English](#english) | [中文](#中文)

> Steam Workshop: [Item Transfer](https://steamcommunity.com/sharedfiles/filedetails/?id=3401183314) (`steam://url/CommunityFilePage/3401183314`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows items (grenades, backpack items) to be transferred. Bots can auto give/grab items.

Plugin version: [[L4D & L4D2] Gear Transfer](https://forums.alliedmods.net/showthread.php?p=1294082)  
※Basically, this is a simplified version of the plugin ~~(and possibly a more laggy version)~~

### Setting file

Path: `\ems\itemtransfer\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `GiveDistance`<br>`GrabDistance` | `150.0`<br>`150.0` | How close you have to be to transfer an item, and how close the bots need to be for them to pick up an item.<br>※Also affects bots auto give range. |
| `TransferIdle` | `1` | If 0, players will not be able to grab and switch items with idle players. (But the player will auto give you) |
| `TransferSwitch` | `0` | When an item is transferred, the target:<br>0 = switch to current using weapon.<br>1 = switch to the item.<br>2 = switch to current using weapon and reset action. |
| `TransferMethod` | `3` | Transfer items by<br>1 = Shove<br>2 = "Button"<br>Add numbers together.<br>※Medkits can only be transferred by "Button". |
| `TransferButton`<br>`TransferHoldButton` | `8192`<br>`0` | Transfer an item by holding one button and then pressing another.<br>1 = Attack (left mouse)<br>2 = Jump (space)<br>4 = Duck (ctrl)<br>8 = Move forword (w)<br>16 = Move back (s)<br>32 = Use (e)<br>512 = Move Left (a)<br>1024 = Move right (d)<br>~~2048 = Shove (right mouse)~~<br>8192 = Reload (r)<br>65536 = Scoreboard (tab)<br>131072 = Walk (shift)<br>524288 = Zoom (middle mouse)<br>Add numbers together.<br><br>※If `TransferHoldButton` = 0, you can transfer items by pressing only the `TransferButton`.<br><br>※Not all, the others need to be bound. (Though it appears that there aren’t any other usable ones.)<br>(`bind <key> <button>`) |
| `TransferNotifies` | `7` | Notify on these types of transfers:<br>1 = Grab<br>2 = Switch<br>4 = Give<br>Add numbers together. |
| `TransferSounds`<br>`TransferVocalize` | `1`<br>`1` | If 0, don't play a sound/vocalize to the person giving/receiving an item. |
| `TransferStartAuto` | `0.0` | Block auto give and auto grab from round start for this many seconds. |
| `TransferTimeout` | `5.0` | Timeout to stop bots returning an item after switching with a player, and to prevent bots auto grabbing a recently dropped item. |
| `TransferTypesGive`<br>`TransferTypesGrab`<br>`TransferTypesHuman` | `511`<br>`511`<br>`511` | Which type can bots auto give/grab.<br>And which type humans can transfer.<br>※Still can transfer adrenaline and pain pills by shoving.<br>1 = Adrenaline<br>2 = Pain Pills<br>4 = Molotov<br>8 = Pipe Bomb<br>16 = Vomit Jar<br>32 = First Aid<br>64 = Explosive Rounds<br>128 = Incendiary Rounds<br>256 = Defibrillator<br>Add numbers together. |
| `TimerBotGive`<br>`TimerBotGrab` | `1.0`<br>`0.5` | 0 = Off<br>How often to check survivor bot positions to real players for auto give.<br>How often to check survivor bot positions to item positions for auto grab.<br>※0 or 0.1 ~ any decimal. |

References:
1. [[L4D & L4D2] Gear Transfer](https://forums.alliedmods.net/showthread.php?p=1294082)

Translation phrases file is located at `\ems\translations\itemtransfer.tbl`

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

允許轉移物品(投擲物包電) 電腦可以自動撿起與給予物品

Plugin version: [[L4D & L4D2] Gear Transfer](https://forums.alliedmods.net/showthread.php?p=1294082)  
※基本上是插件的簡化版 ~~(與可能比較lag版)~~

### 設定檔

路徑: `\ems\itemtransfer\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `GiveDistance`<br>`GrabDistance` | `150.0`<br>`150.0` | 你與對象的距離小於此值才能轉移物品 以及電腦與物品的距離小於此值才能拾取<br>※也會影響電腦自動給予物品的範圍 |
| `TransferIdle` | `1` | 如果為 0, 玩家無法與閒置的玩家交換或拿物品 (但他會自動給你) |
| `TransferSwitch` | `0` | 當物品被轉移時 目標:<br>0 = 切換到目前使用的武器<br>1 = 切換到物品<br>2 = 切換到目前使用的武器並重置動作 |
| `TransferMethod` | `3` | 使用...轉換物品<br>1 = 推<br>2 = "按鍵"<br>將數字相加<br>※醫療包只能用 "按鍵" 轉移 |
| `TransferButton`<br>`TransferHoldButton` | `8192`<br>`0` | 按住...鍵並使用...鍵轉換物品<br>1 = 攻擊 (滑鼠左鍵)<br>2 = 跳 (空白鍵)<br>4 = 蹲 (ctrl)<br>8 = 往前 (w)<br>16 = 往後 (s)<br>32 = 使用 (e)<br>512 = 往左 (a)<br>1024 = 往右 (d)<br>~~2048 = 推 (滑鼠右鍵)~~<br>8192 = 換彈 (r)<br>65536 = 記分板 (tab)<br>131072 = 走路 (shift)<br>524288 = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果`TransferHoldButton` = 0 只需使用`TransferButton`即可轉移<br><br>※非全部 其他的需要綁定 (雖說似乎也沒有其他可用)<br>(`bind <key> <button>`) |
| `TransferNotifies` | `7` | 轉移為這些種類時 進行通知<br>1 = 拿<br>2 = 交換<br>4 = 給予<br>將數字相加 |
| `TransferSounds`<br>`TransferVocalize` | `1`<br>`1` | 如果為 0 不發送聲音/語音給給予者/接收者 |
| `TransferStartAuto` | `0.0` | 回合開始後 設定秒內 禁止自動給予/拾取 |
| `TransferTimeout` | `5.0` | 暫停轉移時間 避免電腦在與玩家交換後歸還物品 與自動拾取剛掉落的物品 |
| `TransferTypesGive`<br>`TransferTypesGrab`<br>`TransferTypesHuman` | `511`<br>`511`<br>`511` | 電腦可以自動給予/拾取哪些的物品<br>玩家可以轉移哪些類型的物品<br>※仍可用推轉移藥/針<br>1 = 腎上腺素<br>2 = 止痛藥<br>4 = 燃燒瓶<br>8 = 鐵管炸彈<br>16 = 膽汁<br>32 = 急救包<br>64 = 爆炸彈藥包<br>128 = 燃燒彈藥包<br>256 = 電擊器<br>將數字相加 |
| `TimerBotGive`<br>`TimerBotGrab` | `1.0`<br>`0.5` | 0 = 關閉<br>檢查電腦與真人玩家之間距離的週期 (自動給予)<br>檢查電腦與物品之間距離的週期 (自動拾取)<br>※0 或 0.1 ~ 任意小數 |

References:
1. [[L4D & L4D2] Gear Transfer](https://forums.alliedmods.net/showthread.php?p=1294082)

翻譯詞檔案位於`\ems\translations\itemtransfer.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
