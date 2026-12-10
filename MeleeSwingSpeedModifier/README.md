# Melee Swing Speed Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Melee Swing Speed Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3354845721) (`steam://url/CommunityFilePage/3354845721`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modifier for the attacking interval of melees.  
※This is **not** a weapon script.

Plugin version: [Melee Swing Speed](https://github.com/fbef0102/L4D2-Plugins/tree/master/l4d2_melee_swing)

### Setting file

Path:  
`\ems\meleeswingspeedmodifier\settings.tbl`  
`\ems\meleeswingspeedmodifier\simple.tbl`

※Set `SimpleMode` to `true` = don't modify the speed based on the swing direction. (will load `simple.tbl` only)

Default settings (in seconds):
```
    {
        baseball_bat = 
        {	
            a3 = 0.858 //←
            a5 = 0.858 //↘
            a7 = 0.858  //↙
        }
        cricket_bat = 
        {	
            a3 = 0.858 //←
            a5 = 0.858 //↘
            a7 = 0.858  //↙
        }
        crowbar =
        {
            a4 = 0.967 //←
            a6 = 0.9   //↘
            a8 = 0.967  //←
        }
        electric_guitar = 
        {
            a3 = 0.925	//←
            a5 = 0.925 //←
            a7 = 0.925 //↙
            a9 = 0.925 //→
            a11 = 0.925 //→
        }
        fireaxe = 
        {
            a3 = 0.925 //←(↙)
            a5 = 0.925 //←
            a7 = 0.925 //←
            a9 = 0.925 //→
            a11 = 0.925 //→
        }
        frying_pan = 
        {		
            a4 = 0.8  //←
            a6 = 1.0 //→
        }
        golfclub = 
        {
            a3 = 0.829 //←
            a5 = 0.725 //←
            a7 = 0.725  //→
            a9 = 0.829  //→
        }
        katana = 
        {
            a3 = 0.829 //←
            a5 = 0.725 //←(↙)
            a7 = 0.725 //→
            a9 = 0.829  //→(↘)
        }
        knife = 
        {
            a4 = 0.8    //→
        }
        machete = 
        {	
            a3 = 0.725 //↙
            a5 = 0.575 //↙
            a7 = 0.714  //↘
        }
        pitchfork = 
        {
            a3 = 0.794 //↑
            a5 = 0.781 //↖
            a7 = 1.0    //→
        }
        shovel = 
        {
            a3 = 0.882 //←
            a5 = 0.882 //↖
            a7 = 1.065 //→
            a9 = 0.968  //↘
        }
        tonfa = 
        {
            a3 = 0.725 //←
            a5 = 0.725 //←
            a7 = 0.725 //↙
            a9 = 0.6    //↘
        }
    }
```
※The arrows indicate the direction of the weapon's swing.  
※Try the minimum effective value yourself, as it varies by weapon and even by animation.  
※(Recommend) Unused settings can either be set to 0 or deleted.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更進近戰武器的攻擊間隔  
※並非武器腳本

Plugin version: [Melee Swing Speed](https://github.com/fbef0102/L4D2-Plugins/tree/master/l4d2_melee_swing)

### 設定檔

路徑:  
`\ems\meleeswingspeedmodifier\settings.tbl`  
`\ems\meleeswingspeedmodifier\simple.tbl`

※將 `SimpleMode` 設為 `true` = 不根據揮的方向分別設定速度 (只讀取 `simple.tbl`)

預設設定(秒):
```
    {
        baseball_bat = 
        {	
            a3 = 0.858 //←
            a5 = 0.858 //↘
            a7 = 0.858  //↙
        }
        cricket_bat = 
        {	
            a3 = 0.858 //←
            a5 = 0.858 //↘
            a7 = 0.858  //↙
        }
        crowbar =
        {
            a4 = 0.967 //←
            a6 = 0.9   //↘
            a8 = 0.967  //←
        }
        electric_guitar = 
        {
            a3 = 0.925	//←
            a5 = 0.925 //←
            a7 = 0.925 //↙
            a9 = 0.925 //→
            a11 = 0.925 //→
        }
        fireaxe = 
        {
            a3 = 0.925 //←(↙)
            a5 = 0.925 //←
            a7 = 0.925 //←
            a9 = 0.925 //→
            a11 = 0.925 //→
        }
        frying_pan = 
        {		
            a4 = 0.8  //←
            a6 = 1.0 //→
        }
        golfclub = 
        {
            a3 = 0.829 //←
            a5 = 0.725 //←
            a7 = 0.725  //→
            a9 = 0.829  //→
        }
        katana = 
        {
            a3 = 0.829 //←
            a5 = 0.725 //←(↙)
            a7 = 0.725 //→
            a9 = 0.829  //→(↘)
        }
        knife = 
        {
            a4 = 0.8    //→
        }
        machete = 
        {	
            a3 = 0.725 //↙
            a5 = 0.575 //↙
            a7 = 0.714  //↘
        }
        pitchfork = 
        {
            a3 = 0.794 //↑
            a5 = 0.781 //↖
            a7 = 1.0    //→
        }
        shovel = 
        {
            a3 = 0.882 //←
            a5 = 0.882 //↖
            a7 = 1.065 //→
            a9 = 0.968  //↘
        }
        tonfa = 
        {
            a3 = 0.725 //←
            a5 = 0.725 //←
            a7 = 0.725 //↙
            a9 = 0.6    //↘
        }
    }
```
※箭號代表武器揮的方向  
※最低有效秒數自行測試 每把武器甚至每個動作皆不同  
※(建議)沒用到的設定可設為 ０ 或 刪除
