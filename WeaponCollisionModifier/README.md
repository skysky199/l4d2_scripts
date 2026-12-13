# Weapon Collision Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Weapon Collision Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3616097654) (`steam://url/CommunityFilePage/3616097654`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(If you want PreventMelee function)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(same as above)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Changes the collision from all weapons or carryables to collide only with the world and static stuff.

### Setting file

Path: `\ems\weaponcollisionmodifier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `RemoveTargets` | all weapons (an array) | Targets to modify.<br>Commenting out or deleting an entry means the weapon will not be modified.<br>※If only this is set, propane tanks/oxygen tanks still cannot pass through the player. |
| `PreventMelee` | gascan and fireworks (an array) | Since `RemoveTargets` can make carryable items triggered by melees, this setting can be used to fix that. |
| `AllowPassPlayer` | none (an array) | Allow weapons to pass through the player. Weapons cannot be pushed (shoved) by players.<br>※Setting this without setting in `RemoveTargets` is valid.<br>※Can apply to guns and other weapons, but it’s not very effective. |

### References
1. [[L4D1 & L4D2] Remove Weapons/Carryables Collision](https://forums.alliedmods.net/showthread.php?p=2723746)

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) *(如果你要 PreventMelee 功能)*
- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`) *(同上)*
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

修改武器的碰撞 使之只會與世界與物件碰撞

### 設定檔

路徑: `\ems\weaponcollisionmodifier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `RemoveTargets` | all weapons (an array) | 修改對象<br>註解掉 或 刪除代表此武器不修改<br>※僅設定這個 則瓦斯罐/氧氣瓶仍無法穿過玩家 |
| `PreventMelee` | gascan and fireworks (an array) | 由於 `RemoveTargets` 會使可攜帶類物品可用近戰觸發<br>此設定可修復 |
| `AllowPassPlayer` | none (an array) | 允許武器穿過玩家/武器不會被推<br>※僅設定這個 但 `RemoveTargets` 未設定是合法操作<br>※可以放槍等類 但沒啥用 |

### References
1. [[L4D1 & L4D2] Remove Weapons/Carryables Collision](https://forums.alliedmods.net/showthread.php?p=2723746)
