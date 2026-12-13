# Reserve Ammo Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Reserve Ammo Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3631273818) (`steam://url/CommunityFilePage/3631273818`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Change weapon's reserve ammo.  
※Not weapon script & modifies ConVars.  
※Should work for any weapon that has reserve ammo.  
※If the value is lower than the default (ConVar), bots will keep trying to refill.  
You can fix this by setting the `ammo_*` ConVar to `1`, but it may cause other side effects.  
※If the current reserve ammo exceeds the setting value, it will be capped when picking up ammo.

Plugin version: [Reserve (Ammo) Control](https://forums.alliedmods.net/showthread.php?t=334274)  
(newer) [l4d_reserve_ammo_control](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d_reserve_ammo_control)  
※The plugin version does not have the above issue.

### Setting file

Path: `\ems\reserveammomodifier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Weapons` | `"table"` | Weapons to apply.<br>※Unused weapons can be set to `-1`/commented out/deleted.<br>※Remove the comment markers (`//`) to use. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更武器的備彈量  
※不是武器腳本 & 改ConVar  
※只要武器具有備彈 應該都有效  
※如果比預設(ConVar)低 Bot會一直想補子彈  
可以將 `ammo_*` 的 ConVar 修改為 `1` 解決 但會有其他副作用  
※如果目前備彈比設定值還高 拿子彈時 多餘的會消失

Plugin version: [Reserve (Ammo) Control](https://forums.alliedmods.net/showthread.php?t=334274)  
(newer) [l4d_reserve_ammo_control](https://github.com/fbef0102/L4D1_2-Plugins/tree/master/l4d_reserve_ammo_control)  
※插件版本不會有上述問題

### 設定檔

路徑: `\ems\reserveammomodifier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Weapons` | `"table"` | 應用的武器對象<br>※沒用到的可以 `-1`/註解/刪除<br>※移除註解(`//`)後使用 |
