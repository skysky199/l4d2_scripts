# Change Level Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Change Level Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3621852281) (`steam://url/CommunityFilePage/3621852281`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Round Start Check](../../main/RoundStartCheck) (`steam://url/CommunityFilePage/3512687334`) *(optional)*

Custom map transition.  
※Transition of final map is equivalent to starting a new map.  
※Maps can transition between l4d1 map and l4d2 map, and vice versa.  
※<u>May not be playable.</u>

### Setting file

Path: `\ems\changelevelmodifier\settings.tbl`

Examples:
1. `c1m1_hotel = "c1m4_atrium"`  
   After finishing Dead Center map 1, transition to the map 4.
2. `c1m1_hotel = ["c9m2_lots", "c14m2_lighthouse"]`  
   After finishing Dead Center map 1, transition to Crash Course map 4 or The Last Stand map 2.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Round Start Check](../../main/RoundStartCheck) (`steam://url/CommunityFilePage/3512687334`) *(可選)*

自定義接關  
※救援接關等同開新一關  
※可以從1代圖變到2代圖 反之亦然  
※<u>不保證能玩</u>

### 設定檔

路徑: `\ems\changelevelmodifier\settings.tbl`

範例:
1. `c1m1_hotel = "c1m4_atrium"`  
   通關死亡都心圖1後 跳到同圖4
2. `c1m1_hotel = ["c9m2_lots", "c14m2_lighthouse"]`  
   通關死亡都心圖1後 跳到速成課程圖2 或 最後一刻圖2
