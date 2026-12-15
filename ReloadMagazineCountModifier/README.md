# Reload Magazine Count Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Reload Magazine Count Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3842502794) (`steam://url/CommunityFilePage/3842502794`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Changes the weapon's reload behavior to shotgun-style reloading.  
Allows to specify how many bullets are added per reload.  
※Disabled for all weapons by default.  
※Not weapon scripts.

### Setting file

Path: `\ems\reloadmagazinecountmodifier\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `ReloadCount` | `"table"` | Specify the number of bullets added to the magazine after reloading for the selected weapons.<br>※ `-1` = not applied.<br>※For shotguns, the modification is applied each time a shell is loaded.<br>~~Set to 0 allows you to pretend to be busy.~~ |
| `StartFromZero` | `"table"` | `0` = reload the specified weapon starting from its current magazine.<br>`1` = reload the specified weapon starting with 0 magazine. |
| `AllowReloadingFire` | `1` | `0` = not allowed.<br>`1` = allow the selected weapons to fire while reloading, ending the reload process. (like shotguns).<br>※Shotguns are excluded. |
| `ContinueReloading` | `1` | `0` = reload only once per input.<br>`1` = automatically continue reloading until the magazine is full.<br>※Shotguns are excluded. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

將武器變更為類霰彈槍的補彈方式  
可以指定每次補幾發  
※預設是沒有應用於任何武器  
※不是武器腳本

### 設定檔

路徑: `\ems\reloadmagazinecountmodifier\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `ReloadCount` | `"table"` | 指定武器於換彈完成後 彈匣補充多少子彈數<br>※`-1`代表不應用<br>※霰彈槍為每次放入子彈時變更<br>~~設定為0可以裝忙~~ |
| `StartFromZero` | `"table"` | `0` = 指定武器從現有彈匣開始換彈<br>`1` = 指定武器從0彈匣開始換彈 |
| `AllowReloadingFire` | `1` | `0` = 不允許<br>`1` = 指定武器於換彈過程中 可以開火並中止換彈 (類霰彈槍)<br>※霰彈槍為對象外 |
| `ContinueReloading` | `1` | `0` = 每次只換彈一次<br>`1` = 換彈完成後會自動接下一次 直到彈匣最大值<br>※霰彈槍為對象外 |
