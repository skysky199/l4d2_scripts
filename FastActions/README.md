# Fast Actions in Safe and Finale Area

[English](#english) | [中文](#中文)

> Steam Workshop: [Fast Actions in Safe and Finale Area](https://steamcommunity.com/sharedfiles/filedetails/?id=3323821505) (`steam://url/CommunityFilePage/3323821505`)

---

## English

> Works on local/dedicated servers only.

Change using duration of medkits, defibrillators, upgrade ammo packs and reviving incapped survivors.

### Requirements

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

### Enable conditions

1. In safe (start) area.
2. All survivors are in finale area, no specials in game, and finale has not started.

### Additional function

Block healing when the target's health >= 80 and one of the rest survivors' < 80 until someone has left the safe area.

### Setting file

Path: `\ems\fastactions\settings.tbl`

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Duration` | `0.1` | Using duration of actions if enable. Can be 0.<br>(in seconds) |
| `UseConVarHeal`<br>`UseConVarDefib`<br>`UseConVarDeploy`<br>`UseConVarRevive` | `true`<br>`true`<br>`true`<br>`true` | If false, it will not use ConVars to speed up the action.<br>※This may resolve some conflicts.<br>※Duration must not exceed ConVars. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

變更醫療包/電擊器/彈藥包/拉人的執行時間

### 啟動時機

1. 在(初始)安全區
2. 所有人在救援區 無特感且救援未開始

### 附加功能

尚未有人離開安全區域前 當補血目標 HP >= 80 及任一隊友 HP < 80 取消補血

### 設定檔

路徑: `\ems\fastactions\settings.tbl`

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Duration` | `0.1` | 啟動時 動作的執行時間 可為0<br>(以秒為單位) |
| `UseConVarHeal`<br>`UseConVarDefib`<br>`UseConVarDeploy`<br>`UseConVarRevive` | `true`<br>`true`<br>`true`<br>`true` | 如果為 false, 腳本不會用 ConVars 加快使用速度<br>※可能可以解決腳本衝突<br>※Duration 不可以超過 ConVar 秒數 |
