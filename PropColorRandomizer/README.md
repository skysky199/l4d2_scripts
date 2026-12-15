# Prop Color Randomizer

[English](#english) | [中文](#中文)

> Steam Workshop: [Prop Color Randomizer](https://steamcommunity.com/sharedfiles/filedetails/?id=3763459647) (`steam://url/CommunityFilePage/3763459647`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Randomizes prop (entities with a "prop_" prefix) colors once at the start of each round.

### Setting file

Path: `\ems\propcolorrandomizer\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `IsBlacklist` | `1` | 0 = only randomize the matching entities in Filter.<br>1 = exclude the matching entities in Filter. |
| `Filter` | `"table"` | **classnames**: exclude / only affect entities with matching classnames.<br>**models**: exclude / only affect entities with matching model names. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

回合開始時 隨機變換物件( "prop_" 開頭的實體)的顏色一次

### 設定檔

路徑: `\ems\propcolorrandomizer\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `IsBlacklist` | `1` | 0 = 只變換 Filter 中的對應實體<br>1 = 排除 Filter 中的對應實體 |
| `Filter` | `"table"` | **classnames**: 排除 / 只變換對應的classname的實體<br>**models**: 排除 / 只變換對應的模型名稱的實體 |
