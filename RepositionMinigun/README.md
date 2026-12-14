# Reposition Minigun

[English](#english) | [中文](#中文)

> Steam Workshop: [Reposition Minigun](https://steamcommunity.com/sharedfiles/filedetails/?id=3725772240) (`steam://url/CommunityFilePage/3725772240`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows the minigun gun to be removed and repositioned.  
※By default, type !rpm in chat box.

### Setting file

Path: `\ems\repositionminigun\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `KeepHolding` | `0` | `0` = press buttons once to remove/place minigun.<br>`1` = press buttons once and keep holding the Button, or the minigun will be placed. |
| `Button`<br>`HoldButton` | `0`<br>`0` | Remove/ Place minigun by holding one button and then pressing another.<br>See [here](https://steamcommunity.com/workshop/filedetails/discussion/3426183287/569289747256700368/) for all button values.<br>Add numbers together.<br><br>※If HoldButton = 0, you can remove/place minigun by pressing only the Button. |
| `ChatCmd` | `"rpm"` | Typing !(ChatCmd) in the chat box = pressing buttons. |
| `ConsoleCmd` | `""` | ※Requires [enable Scripted Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3401924807) and [this](https://steamcommunity.com/sharedfiles/filedetails/?id=3426183582).<br><br>Typing scripted_user_func (ConsoleCmd) in the console = pressing buttons. |
| `BlockAttack` | `0` | While moving a minigun gun:<br>`1` = block shooting.<br>`2` = block shoving.<br>Add the numbers together. |
| `BlockJump` | `0` | While moving a minigun gun:<br>`0` = nothing.<br>`1` = block jumping. |
| `SpeedMod` | `0` | Modify movement speed (friction) while moving a minigun gun.<br>Any non-zero integer.<br>Higher values = slower movement speed.<br>`0` = No modification. |
| `PlayAnim` | `0` | When moving a minigun gun:<br>`0` = no animation.<br>`1` = play dragging animation. |
| `PlaceMode` | `0` | When moving a minigun gun:<br>`0` = place the minigun in front of the player.<br>`1` = place the minigun in front of the player and perform trace check and ground check. |
| `LockAngle` | `0` | When moving a minigun gun:<br>`0` = keep the minigun's angle aligned with the player's angle.<br>`1` = keep the minigun's at its initial angle.<br>`2` = Keep the minigun's angle aligned with (initial + player's offset) angle. |
| `AngleOffset` | `0.0` | Horizontal angle offset. (in degrees) |
| `HideViewModel` | `0` | When moving a minigun gun:<br>`0` = nothing.<br>`1` = hide the viewmodel (hands). |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

可移除並重新放置機槍  
※預設是在聊天欄輸入 !rpm

### 設定檔

路徑: `\ems\repositionminigun\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `KeepHolding` | `0` | `0` = 按按鍵移除/放置機槍<br>`1` = 按按鍵顯示並需要持續按著Button 否則放置機槍 |
| `Button`<br>`HoldButton` | `0`<br>`0` | 按住...鍵並使用...鍵移除/放置機槍<br>所有的按鍵看[這裡](https://steamcommunity.com/workshop/filedetails/discussion/3426183287/569289747256700368/)<br>將數字相加<br><br>※如果HoldButton = 0 只需使用Button即可 |
| `ChatCmd` | `"rpm"` | 在聊天欄輸入 !(ChatCmd) 等同按按鍵 |
| `ConsoleCmd` | `""` | ※需要 [開啟Scripted Mode](https://steamcommunity.com/sharedfiles/filedetails/?id=3401924807) 跟 [這個](https://steamcommunity.com/sharedfiles/filedetails/?id=3426183582)<br><br>在控制台輸入 scripted_user_func (ConsoleCmd) 等同按按鍵 |
| `BlockAttack` | `0` | 移動機槍時:<br>`1` = 禁止射擊<br>`2` = 禁止推<br>將數字相加 |
| `BlockJump` | `0` | 移動機槍時:<br>`0` = 不做事<br>`1` = 禁止跳 |
| `SpeedMod` | `0` | 移動機槍時 修改速度(摩擦力)<br>任意非0整數<br>數值越大 移動速度越慢<br>`0` = 不修改 |
| `PlayAnim` | `0` | 移動機槍時:<br>`0` = 不播放<br>`1` = 播放托拽動畫 |
| `PlaceMode` | `0` | 移動機槍時:<br>`0` = 機槍放置位置為玩家前方<br>`1` = 機槍放置位置為玩家前方 並進行射線檢查與地面檢查 |
| `LockAngle` | `0` | 移動機槍時:<br>`0` = 機槍角度維持與玩家角度相同<br>`1` = 機槍角度維持初始角度<br>`2` = 機槍角度維持(初始 + 玩家偏移)角度 |
| `AngleOffset` | `0.0` | 水平角度偏移 (度) |
| `HideViewModel` | `0` | 移動機槍時:<br>`0` = 不做事<br>`1` = 隱藏手部模型 |
