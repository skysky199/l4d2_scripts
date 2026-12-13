# Drop Secondary Weapon on Death \<Custom\>

[English](#english) | [中文](#中文)

> Steam Workshop: [Drop Secondary Weapon on Death \<Custom\>](https://steamcommunity.com/sharedfiles/filedetails/?id=3536084579) (`steam://url/CommunityFilePage/3536084579`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Same as [Drop Secondary Weapon on Death \<Varient\>](../../main/DropSecondaryWeaponVarient), but you can customize which secondary weapons will drop.

### Setting file path
`\ems\dropsecondaryweapon\settings.tbl`

`Blacklist` = `true` means the weapons listed below are not allowed to drop.  
You can add weapons according to the specified format.  
※Model names take priority over weapon names. Arrays can be empty. (They default to empty arrays)  
※`"//"` mean comment out, delete it if you want to use the name.  
※When `NameBlacklist` = `false` and any melee weapon is allowed, be sure to include `"weapon_melee"` as well.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

同 [Drop Secondary Weapon on Death \<Varient\>](../../main/DropSecondaryWeaponVarient) 但可以自定義哪些副武器可以掉落

### 設定檔路徑
`\ems\dropsecondaryweapon\settings.tbl`

`Blacklist` = `true` 代表下列清單中的武器不可掉落  
可按照格式新增武器  
※模型名優先於武器名 可以是空陣列 (不如說預設就是空陣列)  
※`"//"`代表註解 如果你想套用這個武器名 移除他  
※當`NameBlacklist` = `false`且允許任一近戰時 記得也將`"weapon_melee"`加入
