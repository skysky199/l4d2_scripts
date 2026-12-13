# Round Start Check

[English](#english) | [中文](#中文)

> Steam Workshop: [Round Start Check](https://steamcommunity.com/sharedfiles/filedetails/?id=3512687334) (`steam://url/CommunityFilePage/3512687334`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

At the start of the round, check the following and attempt to fix them:
1. Whether the players have been respawned successfully.
2. Whether the spawn position is outside the map boundaries.
3. Whether the spawn position is too far from the starting area.

※These issues typically occur on custom maps or when using map-changing plugins.  
※May not work for maps with broken NavMesh.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

回合開始時 檢查
1. 是否成功重生
2. 是否重生於地圖外
3. 是否重生於距離開始區域過遠的地方
並嘗試修正

※通常發生於非官方地圖或使用換圖插件時  
※對NavMesh混亂的地圖可能無效
