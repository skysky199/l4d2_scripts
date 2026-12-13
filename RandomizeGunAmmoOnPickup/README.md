# Randomize Gun Ammo On Pickup

[English](#english) | [中文](#中文)

> Steam Workshop: [Randomize Gun Ammo On Pickup](https://steamcommunity.com/sharedfiles/filedetails/?id=3625128452) (`steam://url/CommunityFilePage/3625128452`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [M60 Drop Patch](../../main/M60DropPatch) (`steam://url/CommunityFilePage/3625128452`) *(optional)*

Change the gun’s <u>initial</u> reserve ammo and ammo in clip (magazine). That is, it no longer has full ammo and magazine on pickup. (Resets at every round start)  
※Only applies to "spawner" entities. Does not work with weapons given by `give` command or similar.  
※Re-pickup gives the same amount.

### Setting file

Path: `\ems\randomizegunammoonpickup\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Reserve` | `"table"` | Reserve ammo.<br>Can exceed the weapon’s maximum, but refilling ammo is limited by the weapon’s maximum.<br>`[min max]` |
| `Clip` | `"table"` | Ammo in clip.<br>Can exceed the maximum, and returns to normal after reloading.<br>`[min max]` |

※Reserve ammo over 1024 or ammo in clip over 255 will cause display bugs. - Can be fixed by using [SendTable Extension](https://github.com/Crimson-DawnLight/L4D2MutiMod/tree/main/extensions/sendtable) ([release](https://github.com/Crimson-DawnLight/L4D2MutiMod/releases?q=sendtable)).  
※Unused weapons can either be set to `-1`/comment out/delete.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [M60 Drop Patch](../../main/M60DropPatch) (`steam://url/CommunityFilePage/3625128452`) *(可選)*

變更槍的<u>初始</u>備彈與彈匣內子彈數 即 撿起時不再是滿備彈滿彈匣的狀態 (每回合重置)  
※只對"spawner"實體有效 對 `give` 指令之類的無效  
※重複撿取只會得到一樣的量

### 設定檔

路徑: `\ems\randomizegunammoonpickup\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Reserve` | `"table"` | 備彈量<br>可以突破武器上限 但補彈被限制在武器上限<br>`[min max]` |
| `Clip` | `"table"` | 彈匣內子彈數<br>可以突破上限 換彈後恢復正常<br>`[min max]` |

※備彈超過1024 彈匣子彈數超過255 會有顯示bug - 可使用 [SendTable Extension](https://github.com/Crimson-DawnLight/L4D2MutiMod/tree/main/extensions/sendtable) ([release](https://github.com/Crimson-DawnLight/L4D2MutiMod/releases?q=sendtable)) 修復  
※沒用到的武器可 `-1`/註解/刪除
