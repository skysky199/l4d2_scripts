# Admin System Kill Command Patch

[English](#english) | [中文](#中文)

> Steam Workshop: [Admin System Kill Command Patch](https://steamcommunity.com/sharedfiles/filedetails/?id=3360625887) (`steam://url/CommunityFilePage/3360625887`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Admin System](https://steamcommunity.com/sharedfiles/filedetails/?id=214630948) (`steam://url/CommunityFilePage/214630948`)

Add player's property check for "m_takedamage". (a.k.a god)  
Add player's property check for "movetype". (a.k.a noclip)

Allow to delete entities, no longer limited to players and infecteds. (Use with caution)  
Example:  
**!kill prop_physics**: Deletes all entities with the [classname](https://developer.valvesoftware.com/wiki/List_of_L4D2_Entities) "prop_physics" (such as cars that can be knocked away by a Tank).  
**!kill weapon_spawn**: Deletes all weapons spawned by the director (may not delete all of them).

Added 6 command filters (excluding weapons with classnames ending in "_spawn"):  
**!kill slot0**: Deletes all primary weapons on the ground.  
**!kill slot1**: Deletes all secondary weapons on the ground.  
**!kill slot2**: Deletes all throwable items on the ground.  
**!kill slot3**: Deletes all medkit items on the ground.  
**!kill slot4**: Deletes all medicine on the ground.  
**!kill slot5**: Deletes all grabable items, like gascan, on the ground.  
**!kill allslot**: Deletes all weapons and items mentioned above.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Admin System](https://steamcommunity.com/sharedfiles/filedetails/?id=214630948) (`steam://url/CommunityFilePage/214630948`)

增加玩家的"m_takedamage"(即無敵)屬性檢查  
增加玩家的"movetype"(即noclip)屬性檢查

允許刪除實體 不再僅限於玩家與感染者 (小心使用)  
舉例:  
**!kill prop_physics**: 清除所有[classname](https://developer.valvesoftware.com/wiki/List_of_L4D2_Entities)為"prop_physics"的實體 (車之類可以被Tank擊飛的物體)  
**!kill weapon_spawn**: 清除所有導演生成的武器(可能沒有全部)

增加6個指令篩選器 (不包含武器分類結尾為"_spawn"的目標):  
**!kill slot0**: 清除所有在地上的主武器  
**!kill slot1**: 清除所有在地上的副武器  
**!kill slot2**: 清除所有在地上的投擲物  
**!kill slot3**: 清除所有在地上的包類物品  
**!kill slot4**: 清除所有在地上的藥品  
**!kill slot5**: 清除所有在地上的油桶等可拿的物品  
**!kill allslot**: 清除上述所有武器/物品
