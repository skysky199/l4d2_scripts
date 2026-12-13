# Admin Commands \<Others\>

[English](#english) | [中文](#中文)

> Steam Workshop: [Admin Commands \<Others\>](https://steamcommunity.com/sharedfiles/filedetails/?id=3489715922) (`steam://url/CommunityFilePage/3489715922`)

---

## English

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"y"`

Provides Miscellaneous commands.

Usage:  
`!drop_fire` – spawn a molotov at the aimed location.  
`!drop_spit` – spawn a pool of acid at the aimed location.  
`!script <code>` – executes VScript code.  
`!vomit <name>` – hit with vomit.  
`!ignite <name>` – set on fire.  
`!extinguish <name>` – extinguish fire.  
`!mapname` – get current map's name.  
`!uninfinite_ammo` – reset all infinite ammo modes.  
`!infinite_ammo <name>` – toggle infinite ammo mode on player.  
`!infinite_upgrade <name> <upgrade>` – toggle infinite upgrade ammo mode on player.  
(`upgrade` = `incendiary_ammo`/`explosive_ammo` or `0`/`1`)  
`!unlimited_ammo <name>` – toggle infinite reserve ammo mode on player.  
`!ent_fire <targetname> <action> [value] [delay]` – Execute entity input command.  
`!freeze <target>` – Freeze target entity.  
`!unfreeze <target>` – Unfreeze target entity.

Chat box commands examples:
```
!script SessionOptions.LockTempo <- true
!script Director.WarpAllSurvivorsToFinale()
!script self.GiveItem("fireaxe")
!vomit skysky199
!vomit @boomer
!ignite @tank
!extinguish @i
!infinite_upgrade @s 0
!infinite_upgrade @s explosive_ammo
!ent_fire infected Kill
!ent_fire weapon* kill
!freeze @sb
!unfreeze witch
```

---

## 中文

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Admin Commands \<Core\>](../../main/AdminCommands_Core) (`steam://url/CommunityFilePage/3489710284`)

※flag = `"y"`

提供 各式 指令

使用方式:  
`!drop_fire` - 生成一瓶燃燒瓶到瞄準的位置  
`!drop_spit` - 生成一團酸液到瞄準的位置  
`!script <code>` - 執行 VScript  
`!vomit <name>` - 賦予膽汁  
`!ignite <name>` - 點燃  
`!extinguish <name>` - 滅火  
`!mapname` – 查詢目前地圖名稱  
`!uninfinite_ammo` – 重置所有無限彈藥模式  
`!infinite_ammo <name>` – 開/關無限彈藥模式  
`!infinite_upgrade <name> <upgrade>` – 開/關無限升級彈藥模式  
(`upgrade` = `incendiary_ammo`/`explosive_ammo` or `0`/`1`)  
`!unlimited_ammo <name>` – 開/關無限備用彈藥模式  
`!ent_fire <targetname> <action> [value] [delay]` – 執行實體輸入指令  
`!freeze <target>` – 凍結目標實體  
`!unfreeze <target>` – 解凍目標實體

聊天欄指令範例:
```
!script Director.WarpAllSurvivorsToCheckpoint()
!script DirectorScript.MapScript.DirectorOptions.MaxSpecials <- 3
!script self.GiveItem("fireaxe")
!vomit skysky199
!vomit @boomer
!ignite @tank
!extinguish @i
!infinite_upgrade @s 0
!infinite_upgrade @s explosive_ammo
!ent_fire infected Kill
!ent_fire weapon* kill
!freeze @sb
!unfreeze witch
```
