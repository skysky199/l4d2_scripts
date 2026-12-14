# Weapon Pickup Restriction

[English](#english) | [中文](#中文)

> Steam Workshop: [Weapon Pickup Restriction](https://steamcommunity.com/sharedfiles/filedetails/?id=3683468304) (`steam://url/CommunityFilePage/3683468304`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Drop restricted weapons from the player’s inventory when picking up a weapon, according to the settings.

### Setting file

Path:  
`\ems\weaponpickuprestriction\settings.tbl`  
`\ems\weaponpickuprestriction\playerlist.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Rules` | `"table"` | When picking up a configured weapon, check if the inventory contains any items in the restricted array.<br>※Can be a melee weapon name. If both melee name and `weapon_melee` exist, only the melee name will be used.<br><br>Example:<br>`weapon_rifle_m60 = ["weapon_grenade_launcher", "weapon_chainsaw"]`<br>When picking up a M60, drop the grenade launcher and chainsaw from the inventory if exist. |
| `Blacklist` | `1` | `0` = only players whose IDs are in the List are restricted.<br>`1` = players whose IDs are excluded from the restriction. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

撿起武器時 若身上有被禁止之武器 將被禁止之武器丟出

### 設定檔

路徑:  
`\ems\weaponpickuprestriction\settings.tbl`  
`\ems\weaponpickuprestriction\playerlist.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Rules` | `"table"` | 撿起設定的武器時 檢查物品欄是否存在於禁止陣列中<br>※可以是近戰名稱<br>與 `weapon_melee` 同時存在的話 只會使用近戰名稱<br><br>舉例:<br>`weapon_rifle_m60 = ["weapon_grenade_launcher", "weapon_chainsaw"]`<br>撿起 M60 時 從身上丟出榴彈槍與電鋸 (如果存在) |
| `Blacklist` | `1` | `0` = 只有 List 中的ID玩家受限制<br>`1` = List 中的ID玩家不受限制 |
