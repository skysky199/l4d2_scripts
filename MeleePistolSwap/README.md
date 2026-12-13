# Melee Pistol Swap

[English](#english) | [中文](#中文)

> Steam Workshop: [Melee Pistol Swap](https://steamcommunity.com/sharedfiles/filedetails/?id=3550817072) (`steam://url/CommunityFilePage/3550817072`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

You can swap to a pistol if your secondary weapon is a melee.  
While in pistol mode, picking up any secondary weapon will end the mode.  
※When dying in pistol mode, the original melee weapon will be dropped.  
※Default is to press zoom (middle mouse).

### Setting file path
`\ems\meleepistolswap\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `HoldButton`<br>`Button` | `0`/`524288` | Switch by holding one button and then pressing another.<br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>~~`2048` = Shove (right mouse)~~<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together.<br><br>※If `HoldButton` = `0`, you can switch by pressing only the `Button`. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

副武器為近戰時 可以切換為小槍  
小槍狀態時 撿起任何副武器會結束狀態  
※以小槍狀態死亡時 掉落原近戰  
※預設是按下縮放(滑鼠中鍵)

### 設定檔路徑
`\ems\meleepistolswap\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `HoldButton`<br>`Button` | `0`/`524288` | 按住...鍵並使用...鍵切換<br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>~~`2048` = 推 (滑鼠右鍵)~~<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加<br><br>※如果`HoldButton` = `0` 只需使用`Button`即可切換 |
