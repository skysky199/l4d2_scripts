# Prop Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Prop Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3422119058) (`steam://url/CommunityFilePage/3422119058`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Delete/Add objects (entities) on the map.  
※By default, add 1 object to Dark Carnival map 3, which blocks the skip-event route.  
※The things that can be deleted are limited, since most of the props are `prop_static`.  
※Supports spawning entity group.  
※Supports deleting entities by searching for the HammerID.  
※If you don't understand the examples, use the [Addon](../../main/PropModifier_Addon) for assistance.

### Setting file

Path:  
`\ems\propmodifier\settings.tbl`  
`\ems\propmodifier\delete\(map name).tbl`  
`\ems\propmodifier\spawn\(map name).tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `FilesToLoad` | `"table"` | If defined, use the paths specified in the map definition.<br>Otherwise, use the map name as the path.<br><br>Ex:<br>`["c1m2_streets"] = ["c1m2_streets", "c1m2_streets_1"],`<br>This means that in the `c1m2_streets` map, it will load two files: `c1m2_streets.tbl` and `c1m2_streets_1.tbl`. |

Examples for <u>deleting</u>:
```
prop_delete_1 = 
{
  classname = "prop_minigun_l4d1"
  origin = "11.11 22.22 33.33"
  model = "models/w_models/weapons/w_minigun.mdl"
}

prop_delete_2 = 
{
  classname = "prop_physics"
  origin = "44.44 55.55 66.66"
  model = "models/props_fairgrounds/traffic_barrel.mdl"
}

prop_delete_3 = 
{
  hammerid = 1234567
}
```
※`model` is not necessary.

Examples for <u>spawning</u>:
```
prop_spawn_1 = 
{
  classname = "prop_minigun"
  origin = "11.11 22.22 33.33"
  angles = "44.44 55.55 66.66"
  model = "models/w_models/weapons/50cal.mdl"
  spawnflags = 0
  body = 0
  fadescale = 1
  MaxAnimTime = 10
  MaxPitch = 50
  MaxYaw = 65
  MinAnimTime = 5
  MinPitch = -25
  StartDisabled = false
}

prop_spawn_2 = 
{
  classname = "weapon_melee_spawn"
  origin = "55.55 66.66 77.77"
  angles = "88.88 99.99 11.11"
  melee_weapon = "fireaxe"
  weaponskin = -1
  spawnflags = 0
  count = 1
}

//An official entity group
prop_spawn_3 =
{
  name = "CarnivalgameStachewhacker"
  includepath = "entitygroups/carnivalgame_stachewhacker_group"
  origin = "11.11 22.22 33.33"
  angles = "44.44 55.55 66.66"
}

//An entity group defined in Admin System
prop_spawn_4 =
{
  name = "AlarmCar"
  includepath = "Admin_System/entitygroups/admin_alarmcar_group"
  origin = "55.55 66.66 77.77"
  angles = "88.88 99.99 11.11"
}
```
---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

刪除/新增地圖上的物件(實體)  
※預設新增1個實體於黑嘉-地圖3 阻擋跳事件的路  
※能刪除的東西有限 因為大部分都是`prop_static`  
※支援生成entity group  
※支援以HammerID搜尋並刪除  
※如果你看不懂範例 使用[Addon](../../main/PropModifier_Addon)輔助

### 設定檔

路徑:  
`\ems\propmodifier\settings.tbl`  
`\ems\propmodifier\delete\(map name).tbl`  
`\ems\propmodifier\spawn\(map name).tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `FilesToLoad` | `"table"` | 如果有定義 讀取該地圖定義之所有路徑<br>反之 以地圖名為路徑<br><br>例:<br>`["c1m2_streets"] = ["c1m2_streets", "c1m2_streets_1"],`<br>表示在 `c1m2_streets` 地圖讀取 `c1m2_streets.tbl` 與 `c1m2_streets_1.tbl` 兩個檔案 |

<u>移除</u>範例:
```
prop_delete_1 = 
{
  classname = "prop_minigun_l4d1"
  origin = "11.11 22.22 33.33"
  model = "models/w_models/weapons/w_minigun.mdl"
}

prop_delete_2 = 
{
  classname = "prop_physics"
  origin = "44.44 55.55 66.66"
  model = "models/props_fairgrounds/traffic_barrel.mdl"
}

prop_delete_3 = 
{
  hammerid = 1234567
}
```
※`model` 非必要

<u>生成</u>範例:
```
prop_spawn_1 = 
{
  classname = "prop_minigun"
  origin = "11.11 22.22 33.33"
  angles = "44.44 55.55 66.66"
  model = "models/w_models/weapons/50cal.mdl"
  spawnflags = 0
  body = 0
  fadescale = 1
  MaxAnimTime = 10
  MaxPitch = 50
  MaxYaw = 65
  MinAnimTime = 5
  MinPitch = -25
  StartDisabled = false
}

prop_spawn_2 = 
{
  classname = "weapon_melee_spawn"
  origin = "55.55 66.66 77.77"
  angles = "88.88 99.99 11.11"
  melee_weapon = "fireaxe"
  weaponskin = -1
  spawnflags = 0
  count = 1
}

//An official entity group
prop_spawn_3 =
{
  name = "CarnivalgameStachewhacker"
  includepath = "entitygroups/carnivalgame_stachewhacker_group"
  origin = "11.11 22.22 33.33"
  angles = "44.44 55.55 66.66"
}

//An entity group defined in Admin System
prop_spawn_4 =
{
  name = "AlarmCar"
  includepath = "Admin_System/entitygroups/admin_alarmcar_group"
  origin = "55.55 66.66 77.77"
  angles = "88.88 99.99 11.11"
}
```
