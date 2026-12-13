# Remove Slow Movement

[English](#english) | [中文](#中文)

> Steam Workshop: [Remove Slow Movement](https://steamcommunity.com/sharedfiles/filedetails/?id=3608548480) (`steam://url/CommunityFilePage/3608548480`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Remove the slow effect.  
Such as in water-filled areas, the single log bridge in Cold Stream, and the mountain of trash(?) in The Sacrifice.

### Setting file

Path:  
`\ems\removeslowmovement\settings.tbl`  
`\ems\removeslowmovement\maps\(map name).tbl`

※Load `(map name).tbl` with priority.

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `Target` | `0` | `-1` = do nothing.<br>`0` = all slowdown areas.<br>`1` = only non-water slowdown areas.<br>`2` = only water slowdown areas. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

移除緩速效果  
如 水窪地 冷澗溪流獨木橋 犧牲垃圾(?)山

### 設定檔

路徑:  
`\ems\removeslowmovement\settings.tbl`  
`\ems\removeslowmovement\maps\(map name).tbl`

※優先讀取 `(map name).tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `Target` | `0` | `-1` = 不做事<br>`0` = 所有減速區域<br>`1` = 非水域的減速區域<br>`2` = 水域的減速區域 |
