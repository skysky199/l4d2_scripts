# Spawn Weapons on Round Start

[English](#english) | [中文](#中文)

> Steam Workshop: [Spawn Weapons on Round Start](https://steamcommunity.com/sharedfiles/filedetails/?id=3706303006) (`steam://url/CommunityFilePage/3706303006`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Spawn weapons on the ground at round start.  
※No weapons are spawned by default.  
※Not guaranteed to spawn at the starting area.

### Setting file

Path: `\ems\spawnweaponsonroundstart\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `DisableCollision` | `0` | `1` = collision is disabled when weapons are spawned. |
| `Weapons` | `"table"` | **chance**: % chance for the weapon to spawn.<br>**count**: number of this weapon to spawn, randomly selected within the given range.<br>※`weapon_melee` represents any melee weapon.<br>※Custom melee weapons can be added. |
| `MeleeBanned` | `"array"` | When the spawned weapon is `"weapon_melee"`, melee weapons in the list will not be spawned.<br>※This may result in no melee being spawned. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

回合開始時 生成武器於地上  
※預設啥也不生  
※不保證生成在起點區域

### 設定檔

路徑: `\ems\spawnweaponsonroundstart\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `DisableCollision` | `0` | `1` = 武器生成時 取消碰撞 |
| `Weapons` | `"table"` | **chance**: 生成該武器的%機率<br>**count**: 生成多少個該武器 隨機挑選範圍中的值<br>※`weapon_melee`代表任意近戰<br>※可自行新增自定義近戰 |
| `MeleeBanned` | `"array"` | 當生成的武器為 `"weapon_melee"` 時<br>禁止列表中的近戰生成<br>※可能會導致生成不出來 |
