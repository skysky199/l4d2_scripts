# Projectile Line Predict

[English](#english) | [中文](#中文)

> Steam Workshop: [Projectile Line Predict](https://steamcommunity.com/sharedfiles/filedetails/?id=3736897864) (`steam://url/CommunityFilePage/3736897864`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

When holding a throwable item/using grenade launcher, pressing a button displays a predicted line for reference.  
※Default is pressing +use (E).  
※Reflections cannot be calculated. (VScript limitation)  
※Cannot be displayed to only a specific client. (VScript limitation)  
※The grenade launcher’s accuracy is limited.

Plugin version:  
[[L4D2] Projectile Line Predict](https://forums.alliedmods.net/showthread.php?p=2833420)

### Setting file

Path: `\ems\projectilelinepredict\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Targets` | `3` | Valid targets:<br>1 = grenades. (molotov/pipe bomb/vomit juice)<br>2 = grenade launcher.<br>Add numbers together. |
| `KeepHolding` | `0` | `0` = press buttons once to toggle the predicted line.<br>`1` = press buttons once and keep holding the Button, or the predicted line will be removed. |
| `Button`<br>`HoldButton` | `32`<br>`0` | Show predicted line by holding one button and then pressing another.<br>1 = Attack (left mouse)<br>2 = Jump (space)<br>4 = Duck (ctrl)<br>8 = Move forword (w)<br>16 = Move back (s)<br>32 = Use (e)<br>512 = Move Left (a)<br>1024 = Move right (d)<br>2048 = Shove (right mouse)<br>8192 = Reload (r)<br>65536 = Scoreboard (tab)<br>131072 = Walk (shift)<br>524288 = Zoom (middle mouse)<br>Add numbers together.<br><br>※If HoldButton = 0, You can only press the Button to show it. |
| `Width` | `2.0` | Line width. |
| `Color` | `[255 255 255]` | Line color. |

References:  
1. [[L4D2] Projectile Line Predict](https://forums.alliedmods.net/showthread.php?p=2833420)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

拿著投擲物/使用榴彈發射器時按按鍵可顯示預測線供參考  
※預設是按 +use (E)  
※無法計算反彈 (VScript限制)  
※無法僅顯示給某個客戶端 (VScript限制)  
※榴彈發射器精度有限

插件版:  
[[L4D2] Projectile Line Predict](https://forums.alliedmods.net/showthread.php?p=2833420)

### 設定檔

路徑: `\ems\projectilelinepredict\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Targets` | `3` | 有效的對象:<br>1 = 投擲物御三家<br>2 = 榴彈發射器<br>將數字相加 |
| `KeepHolding` | `0` | `0` = 按按鍵切換顯示預測線<br>`1` = 按按鍵顯示並需要持續按著Button 否則關閉預測線 |
| `Button`<br>`HoldButton` | `32`<br>`0` | 按住...鍵並使用...鍵顯示預測線<br>1 = 攻擊 (滑鼠左鍵)<br>2 = 跳 (空白鍵)<br>4 = 蹲 (ctrl)<br>8 = 往前 (w)<br>16 = 往後 (s)<br>32 = 使用 (e)<br>512 = 往左 (a)<br>1024 = 往右 (d)<br>2048 = 推 (滑鼠右鍵)<br>8192 = 換彈 (r)<br>65536 = 記分板 (tab)<br>131072 = 走路 (shift)<br>524288 = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果HoldButton = 0 只需使用Button即可 |
| `Width` | `2.0` | 線寬 |
| `Color` | `[255 255 255]` | 線顏色 |

References:  
1. [[L4D2] Projectile Line Predict](https://forums.alliedmods.net/showthread.php?p=2833420)
