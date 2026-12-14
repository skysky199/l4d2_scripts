# Allow Item Swap

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Item Swap](https://steamcommunity.com/sharedfiles/filedetails/?id=3723496479) (`steam://url/CommunityFilePage/3723496479`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow item switching.  
※Default key is +zoom (middle mouse button)  
※By default: 3 throwable types cycle, 4 backpack item types cycle, and 2 medicine item types cycle.

### Setting file

Path: `\ems\allowitemswap\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `HoldButton`<br>`Button` | `0`<br>`524288` | Switch by holding one button and then pressing another.<br>1 = Attack (left mouse)<br>2 = Jump (space)<br>4 = Duck (ctrl)<br>8 = Move forword (w)<br>16 = Move back (s)<br>32 = Use (e)<br>512 = Move Left (a)<br>1024 = Move right (d)<br>2048 = Shove (right mouse)<br>8192 = Reload (r)<br>65536 = Scoreboard (tab)<br>131072 = Walk (shift)<br>524288 = Zoom (middle mouse)<br>Add numbers together.<br><br>※If HoldButton = 0, you can switch by pressing only the Button. |
| `Swap` | `"table"` | Correspondence between items.<br>Examples:<br>`weapon_pipe_bomb = ["weapon_molotov"]`<br>- pipe bomb → molotov<br>`weapon_molotov = ["weapon_pipe_bomb", "", "weapon_vomitjar"]`<br>- molotov →<br>33.3% pipe bomb<br>33.3% vomit juice<br>33.3% disappear |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許切換物品  
※預設按 +zoom (滑鼠中鍵)  
※預設3種投擲物循環 4種背包物品循環 2種藥品循環

### 設定檔

路徑: `\ems\allowitemswap\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `HoldButton`<br>`Button` | `0`<br>`524288` | 按住...鍵並使用...鍵切換<br>1 = 攻擊 (滑鼠左鍵)<br>2 = 跳 (空白鍵)<br>4 = 蹲 (ctrl)<br>8 = 往前 (w)<br>16 = 往後 (s)<br>32 = 使用 (e)<br>512 = 往左 (a)<br>1024 = 往右 (d)<br>2048 = 推 (滑鼠右鍵)<br>8192 = 換彈 (r)<br>65536 = 記分板 (tab)<br>131072 = 走路 (shift)<br>524288 = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果HoldButton = 0 只需使用Button即可切換 |
| `Swap` | `"table"` | 物品與物品之間的對應關係<br>舉例:<br>`weapon_pipe_bomb = ["weapon_molotov"]`<br>- 小白炸彈 → 火瓶<br>`weapon_molotov = ["weapon_pipe_bomb", "", "weapon_vomitjar"]`<br>- 火瓶 →<br>33.3% 小白炸彈<br>33.3% 綠色果汁<br>33.3% 消失 |
