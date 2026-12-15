# Full Auto SCAR

[English](#english) | [中文](#中文)

> Steam Workshop: [Full Auto SCAR](https://steamcommunity.com/sharedfiles/filedetails/?id=3736172572) (`steam://url/CommunityFilePage/3736172572`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

<u>※Not recommended for use on (dedicated) servers (unless each client gets 5 ping), or the clients will be very happy.</u>

The SCAR (desert rifle) can be switched to full auto mode.  
※By default, press the +zoom (middle mouse button) to switch modes.  
※Prediction errors on the client side are probably unsolvable.  
※The crosshair will flicker. If this is unacceptable, use the plugin version instead.

Plugin versions:  
1. [[L4D2] Full Auto SCAR](https://forums.alliedmods.net/showthread.php?t=349202)  
2. [miuwiki_autoscar](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/miuwiki_autoscar) (Modified from 1.)

### Setting file

Path: `\ems\fullautoscar\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `DefaultMode` | `0` | Initial mode:<br>`0` = burst fire (vanilla).<br>`1` = full auto. |
| `Button`<br>`HoldButton` | `524288`<br>`0` | Switch modes by holding one button and then pressing another. ([all buttons](../../main/docs/button_value.md#english))<br>1 = Attack (left mouse)<br>2 = Jump (space)<br>4 = Duck (ctrl)<br>8 = Move forword (w)<br>16 = Move back (s)<br>32 = Use (e)<br>512 = Move Left (a)<br>1024 = Move right (d)<br>2048 = Shove (right mouse)<br>8192 = Reload (r)<br>65536 = Scoreboard (tab)<br>131072 = Walk (shift)<br>524288 = Zoom (middle mouse)<br>Add numbers together.<br><br>※If HoldButton = 0, you can switch modes by pressing only the Button. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

<u>※不推薦(專用)伺服器使用此腳本(除非人均 5 ping) 否則客戶端會很高興</u>

SCAR(三連發步槍)可以切換成全自動模式  
※預設是按+zoom(滑鼠中鍵)切換  
※客戶端會有預測誤差 應該是無解  
※準心會閃爍是正常現象 無法接受就改用插件

插件版本:  
1. [[L4D2] Full Auto SCAR](https://forums.alliedmods.net/showthread.php?t=349202)  
2. [miuwiki_autoscar](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/miuwiki_autoscar) (1的改版)

### 設定檔

路徑: `\ems\fullautoscar\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `DefaultMode` | `0` | 起始模式:<br>`0` = 三連發(原版)<br>`1` = 全自動 |
| `Button`<br>`HoldButton` | `524288`<br>`0` | 按住...鍵並使用...鍵切換模式 ([所有按鍵](../../main/docs/button_value.md#中文))<br>1 = 攻擊 (滑鼠左鍵)<br>2 = 跳 (空白鍵)<br>4 = 蹲 (ctrl)<br>8 = 往前 (w)<br>16 = 往後 (s)<br>32 = 使用 (e)<br>512 = 往左 (a)<br>1024 = 往右 (d)<br>2048 = 推 (滑鼠右鍵)<br>8192 = 換彈 (r)<br>65536 = 記分板 (tab)<br>131072 = 走路 (shift)<br>524288 = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果HoldButton = 0 只需使用Button即可 |
