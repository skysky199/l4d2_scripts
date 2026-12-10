# Prop Modifier Addon

[English](#english) | [中文](#中文)

> Steam Workshop: [Prop Modifier Addon](https://steamcommunity.com/sharedfiles/filedetails/?id=3422127512) (`steam://url/CommunityFilePage/3422127512`)

---

## English

> Works on local/dedicated servers only. (Require Admin System for dedicated servers)

### Requirements

- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Prop Modifier](../../main/PropModifier) (`steam://url/CommunityFilePage/3422119058`)

※It is recommended to only activate this when necessary.

Edit props (objects) and save it into the setting files of Prop Modifier.  
※<u>This does not include spawning-object command.</u> You need to use a script that has it, such as Admin System.  
※Only basic keyvalues are provided. For other settings, go to Valve Developer Community, look them up, and add them to the file manually.  
※Entity group is not supported.

### Delete Object

1. Type `!lock` to lock a object. Locked object will glow yellow.
2. Type `!prop_del`, done.

### Add Object

1. Spawn an object. In the example, Admin System was used to spawn a mini gun.
2. Type `!lock` to lock an object. Locked object will glow yellow.
3. Type `!ang <decimal>` to change the rotating step size. Type `!angzero` to reset the object's angle to `(0, 0, 0)`.  
   Type `!pos <decimal>` to change the moving step size. Type `!lookpos` to set the object's position to the looking position.
4. <u>Hold</u> the attack key (left mouse button) and press `w`/`a`/`s`/`d`/`Tab`/`Shift`/`Ctrl` to adjust the value in x, y, or z axis.  
   When rotating: `w` = +x, `s` = -x, `a` = +y, `d` = -y, `Tab`/`Shift` (scoreboard/walking) = +z, `Ctrl` (crouch) = -z.  
   When moving: `w` = move forward, `s` = move backward, `a` = move left, `d` = move right, `Tab`/`Shift` = +z, `Ctrl` = -z.
5. Type `!prop_save` to save the object.  
   If it's not a weapon, you can type `!prop_save 0` (fixed, default), `!prop_save 1` (moveable), or `!prop_save 2` (can pass through).
6. Done.

### Other Commands

| Command | Description |
| :--- | :--- |
| `!unlock` | Unlock the object, and the yellow glow will disappear. |
| `!prop_look` | Look up information about the object your crosshair is pointing at. |
| `!prop_clone` | Clone the locked prop. If no prop is locked, clone the prop you're looking at. |
| `!prop_remove` | Remove the locked prop (not saved). |
| `!prop_move` | Toggle move mode for the locked prop. |
| `!prop_rotate` | Toggle rotation mode for the locked prop. |
| `!prop_stop` | Leave move/rotation mode for the locked prop. |
| `!prop_pos` | View the position of the locked prop. |
| `!prop_pos x y z` | Set the position of the locked prop. Ex: `!prop_pos 12.3 45.6 78.9` |
| `!prop_ang` | View the angles of the locked prop. |
| `!prop_ang x y z` | Set the angles of the locked prop. Ex: `!prop_ang 12.3 45.6 78.9` |

---

## 中文

> 僅於區域/專用伺服器生效 (專用伺服器必須有Admin System)

### 需求

- [Scripted Mode Hooks Loader](../../main/ScriptedModeHooksLoader) (`steam://url/CommunityFilePage/3426183582`)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Prop Modifier](../../main/PropModifier) (`steam://url/CommunityFilePage/3422119058`)

※建議僅在需要的時候再啟動

編輯物件 並存入Prop Modifier設定檔中  
※<u>本身不包含生成物件指令</u> 需使用具有此指令的腳本 如Admin System.  
※僅提供基本的 Keyvalue, 其他設定值自行到 Valve Developer Community 查詢並手動添加到設定檔中  
※不支援entity group

### 刪除物件

1. 輸入 `!lock` 鎖定物件, 被鎖定的物件會發黃光
2. 輸入 `!prop_del`, 完成

### 新增物件

1. 生成物件, 例子中使用 Admin System 生成一機槍
2. 輸入 `!lock` 鎖定物件, 被鎖定的物件會發黃光
3. 輸入 `!ang <小數>` 變更轉動步長, 輸入 `!angzero` = 設定物件角度為 `(0,0,0)`  
   輸入 `!pos <小數>` 變更移動步長, 輸入 `!lookpos` = 設定物件位置為看的位置
4. <u>按住</u>攻擊鍵(滑鼠左鍵) 並按下`w`/`a`/`s`/`d`/`Tab`/`Shift`/`Ctrl`變更 x y z 軸大小  
   其中 轉動時: `w` = +x, `s`= -x, `a` = +y, `d` = -y, `Tab`/`Shift` (計分表/走路) = +z, `Ctrl`(蹲下) = -z.  
   移動時: `w` = 前進, `s` = 後退, `a` = 向左, `d` = 向右, `Tab`/`Shift` = +z, `Ctrl` = -z.
5. 輸入 `!prop_save`  
   如果不是武器 可輸入 `!prop_save 0` (固定不動, 預設) `!prop_save 1` (會移動) 或 `!prop_save 2` (可穿透)
6. 完成

### 其他指令

| 指令 | 說明 |
| :--- | :--- |
| `!unlock` | 解除鎖定物件, 黃光消失 |
| `!prop_look` | 查看準心物件的資訊 |
| `!prop_clone` | 複製鎖定之物件 若無鎖定則複製準心物件 |
| `!prop_remove` | 移除鎖定之物件(非儲存) |
| `!prop_move` | 鎖定之物件進入/離開移動模式 |
| `!prop_rotate` | 鎖定之物件進入/離開旋轉模式 |
| `!prop_stop` | 鎖定之物件離開移動/旋轉模式 |
| `!prop_pos` | 查看鎖定之物件之位置 |
| `!prop_pos x y z` | 設定鎖定之物件之位置 例: `!prop_pos 12.3 45.6 78.9` |
| `!prop_ang` | 查看鎖定之物件之角度 |
| `!prop_ang x y z` | 設定鎖定之物件之角度 例: `!prop_pos 12.3 45.6 78.9` |
