# Weapon Count Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Weapon Count Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3749817237) (`steam://url/CommunityFilePage/3749817237`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modify the count of weapons that can be picked up.  
※Affects only spawner entities.  
※Including grenade launcher and m60.

### Setting file

Path: `\ems\weaponcountmodifier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `IgnoreInf` | `1` | `0` = do not ignore.<br>`1` = ignore weapons with infinite count. |
| `Weapons` | `"table"` | Modifies the corresponding weapon count to the specified value.<br>※`0` = no modification.<br>※Can be an array. For example: `weapon_smg = [1 10]` will randomly pick a value between 1 and 10. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更武器可拿取的數量  
※只影響Spawner實體  
※包含榴彈槍與m60

### 設定檔

路徑: `\ems\weaponcountmodifier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `IgnoreInf` | `1` | `0` = 不忽略<br>`1` = 忽略無限數量的武器 |
| `Weapons` | `"table"` | 修改對應之武器數量為設定值<br>※`0` = 不修改<br>※可以是陣列 例如:<br>`weapon_smg = [1 10]` 隨機挑選1~10的數值 |
