# Weapons Converter

[English](#english) | [中文](#中文)

> Steam Workshop: [Weapons Converter](https://steamcommunity.com/sharedfiles/filedetails/?id=3340108080) (`steam://url/CommunityFilePage/3340108080`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

Convert weapons when round starts.
* Weapons = guns/melees/grenades/backpack items/upgrade things/held items.
* This is **not** achieved by using `AllowWeaponSpawn` and `ConvertWeaponSpawn` in `DirectionOption` table.
* The trade-off of avoiding conflicts is that the conversion isn't 100% successful.
* For disallowing fallen survivors to equip certain items, use **Fallen Survivor Item Controller**.
* Because default setting is nothing to convert, it's necessary to modify the setting, or the script will **not** work.

### Setting files

Paths:
* `\ems\weaponsconverter\settings.tbl`
* `\ems\weaponsconverter\convert.tbl`
* `\ems\weaponsconverter\codenames.tbl`

#### `settings.tbl`

| Setting | Default | Description |
| :--- | :---: | :--- |
| `WeaponCount`<br>`PistolCount`<br>`MagnumCount`<br>`MeleeCount`<br>`GernadeCount` | `[4 4]`<br>`[4 4]`<br>`[4 4]`<br>`[1 1]`<br>`[1 1]` | Weapon/Pistol/Magnum/Melee/Grenade amount of the converted one.<br>Excluding m60 and grenade launcher.<br>※`[min max]`<br>※>= 0 |
| `StartCheckpoint`<br>`EndCheckpoint`<br>`Finale` | `true`<br>`true`<br>`true` | If false, weapons in the areas will not be converted. |
| `ValidateMelee` | `false` | If true, it will check if the melee is really spawned.<br>If it fails to spawn, a random melee will be selected and retry. |
| `ReplaceSame` | `false` | If true, bypass the check for whether the weapons of the convert and the converted are the same. |
| `PrintConsole` | `false` | If true, print the conversions in console. |

#### `convert.tbl`

Can be `""` (represents delete), code name or `rng_(code name)`.<br>※The difference between having or not having `rng_` is shown in the two images above.

Examples:
```
weapon_smg = "weapon_pipe_bomb"
weapon_smg_silenced = "weapon_gascan"
weapon_grenade_launcher = "tier2_any"
electric_guitar = "any_upgrade"
weapon_first_aid_kit = ""
weapon_gascan = "rng_any_item"
```

#### `codenames.tbl`

* `codenames default` is the predefined code name set for you.
* `codenames` is an empty file.
* Both `codenames default` and `codenames` will be loaded. Choose one that you prefer to edit.
* ※Pay attention to the format and case sensitivity.

Example:
Set following code name in codenames.tbl.
```
{
    NoPipe =
    [
        "weapon_vomitjar"
        "weapon_molotov"
    ]
}
```

Set the convert.tbl like this
```
...
	weapon_pipe_bomb = "NoPipe"
...
```

or

```
...
	weapon_pipe_bomb = "rng_NoPipe"
...
```

This converts pipe bombs to molotovs or vomit jars randomly.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](https://steamcommunity.com/workshop/filedetails/?id=3426183287) (`steam://url/CommunityFilePage/3426183287`)

回合開始時 轉換武器
* 武器 = 槍/近戰/投擲物/包電/藥/升級類/可以拿的物品
* 並非使用 `DirectionOption` table 中的 `AllowWeaponSpawn` 與 `ConvertWeaponSpawn`
* 避免衝突的代價是沒有 100% 成功轉換
* 對於禁止墮落倖存者裝備特定物品，使用 [Fallen Survivor Item Controller](https://steamcommunity.com/sharedfiles/filedetails/?id=3350332993)
* 由於預設是無武器進行轉換，所以需要修改設定，否則腳本無效

### 設定檔

路徑：
* `\ems\weaponsconverter\settings.tbl`
* `\ems\weaponsconverter\convert.tbl`
* `\ems\weaponsconverter\codenames.tbl`

#### `settings.tbl`

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `WeaponCount`<br>`PistolCount`<br>`MagnumCount`<br>`MeleeCount`<br>`GernadeCount` | `[4 4]`<br>`[4 4]`<br>`[4 4]`<br>`[1 1]`<br>`[1 1]` | 轉換的武器/小槍/麥格農/近戰/投擲物數量。<br>不包含 m60 與榴彈發射器。<br>※`[min max]`<br>※>= 0 |
| `StartCheckpoint`<br>`EndCheckpoint`<br>`Finale` | `true`<br>`true`<br>`true` | 如果為 false 在那些區域的武器不會被轉換 |
| `ValidateMelee` | `false` | 如果為 true 檢查近戰是否確實生成 <br>如果沒有生成，隨機選擇其他近戰再嘗試生成 |
| `ReplaceSame` | `false` | 如果為 true 跳過轉換和被轉換的武器是否相同的檢查 |
| `PrintConsole` | `false` | 如果為 true 在控制台顯示轉換情況 |

#### `convert.tbl`

可以是 `""`（代表刪除）、代號，或是 `rng_代號`。<br>※有無 `rng_` 的差別看上面 2 圖

範例：
```
weapon_smg = "weapon_pipe_bomb"
weapon_smg_silenced = "weapon_gascan"
weapon_grenade_launcher = "tier2_any"
electric_guitar = "any_upgrade"
weapon_first_aid_kit = ""
weapon_gascan = "rng_any_item"
```

#### `codenames.tbl`

* `codenames default` 為預先定義好的代號
* `codenames` 為空白檔案
* `codenames default` 及 `codenames` 皆會被讀取，選擇偏好的檔案進行編輯
* ※注意格式與大小寫

範例:
在 codenames.tbl 設定以下:
```
{
    NoPipe =
    [
        "weapon_vomitjar"
        "weapon_molotov"
    ]
}
```

然後在 convert.tbl 設定以下
```
...
	weapon_pipe_bomb = "NoPipe"
...
```


或

```
...
	weapon_pipe_bomb = "rng_NoPipe"
...
```

這會將土製炸彈隨機轉換為汽油彈或膽汁罐
