# Fallen Survivor Item Controller

[English](#english) | [中文](#中文)

> Steam Workshop: [Fallen Survivor Item Controller](https://steamcommunity.com/sharedfiles/filedetails/?id=3350332993) (`steam://url/CommunityFilePage/3350332993`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) (Not required, but only ForceItem will work.)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Control the items equipped by fallen survivors -  
allowing them to have a chance to equip items or forcing them to equip items when they spawn.  
※Medkit/Molotov/Pipe bomb/Pills only

Plugin version: [Fallen Survivor Item Control](https://forums.alliedmods.net/showthread.php?p=2818850)

### Setting file

Path: `\ems\fallensurvivoritemcontroller\items.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `AllowItem` | `true` for all items | If true, allow them to have a chance to equip this item.<br>Otherwise, they will not equip this item when spawning. |
| `ForceItem` | `false` for all items | If true, force them to equip this item, no matter what you set in AllowItem.<br>Otherwise, do nothing. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) (可以不開啟 但只有ForceItem有效)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

控制墮落倖存者的裝備  
生成時, 允許以一定機率裝備物品 或者 強制裝備物品  
※只有醫療包/生命之水/小白炸彈/止痛藥

Plugin version: [Fallen Survivor Item Control](https://forums.alliedmods.net/showthread.php?p=2818850)

### 設定檔

路徑: `\ems\fallensurvivoritemcontroller\items.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `AllowItem` | `true` (所有物品) | 如果為 true, 允許以一定機率裝備此物品<br>否則, 生成時不會裝備此物品 |
| `ForceItem` | `false` (所有物品) | 如果為 true, 強制裝備此物品, 無論 AllowItem 的設定值為何.<br>否則, 什麼都不做 |
