# Stumble Infected When Shot

[English](#english) | [中文](#中文)

> Steam Workshop: [Stumble Infected When Shot](https://steamcommunity.com/sharedfiles/filedetails/?id=3631278135) (`steam://url/CommunityFilePage/3631278135`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Stumble common infected when being shot at close range, like shotguns.  
※Only effective for bullets, grenades and others are ineffective.

### Setting file

Path: `\ems\stumbleinfectedwhenshot\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Allowed` | `"array"` | Ammo types to apply.<br>※`14` won’t make bile stumble CI.<br>※If you have modified weapon scripts, the corresponding weapon in the comments is for reference only.<br>※Unused types can be commented out/deleted. |
| `Distance` | `250.0` | The distance to CI must be less than this value to be effective.<br>※The default shotgun is about `250.0`. |
| `Chance` | `100` | Stumble chance (in %). |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

普通感染者在近距離被射擊時會被僵直 類被霰彈槍擊中的效果  
※只對子彈有效 榴彈等無效

### 設定檔

路徑: `\ems\stumbleinfectedwhenshot\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Allowed` | `"array"` | 應用的子彈類型對象<br>※並不是設定 `14` 就能讓膽汁僵直CI喔 不是這樣子<br>※如果你有修改武器腳本 註解的對應武器僅供參考<br>※沒用到的可以 註解/刪除 |
| `Distance` | `250.0` | 與CI之間的距離 < 此值 才有效<br>※預設的霰彈槍應該是 `250.0` |
| `Chance` | `100` | 僵直的機率(%) |
