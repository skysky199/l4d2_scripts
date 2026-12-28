# Advanced Upgrade Packs

[English](#english) | [中文](#中文)

> Steam Workshop: [Advanced Upgrade Packs](https://steamcommunity.com/sharedfiles/filedetails/?id=3686261154) (`steam://url/CommunityFilePage/3686261154`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

When carrying an upgrade ammo pack, every weapon reload converts the bullets into upgraded ammo.  
Double-tap reload key (`+reload`) to switch whether the conversion is applied and force a reload.

### Setting file

Path: `\ems\advancedupgradepacks\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `3` | Which one allows conversion?<br>`1` = incendiary ammo pack<br>`2` = explosive ammo pack<br>Add numbers together. |
| `AllowDeploy` | `0` | If conversion is allowed, which one allows deploying?<br>`1` = incendiary ammo pack<br>`2` = explosive ammo pack<br>Add numbers together. |
| `BotChance` | `50` | If a bot has an upgraded ammo pack, each reload has a chance (in %) to reload upgraded ammo. |
| `ForceReload` | `3` | Trigger forced reload:<br>1 = shotguns.<br>2 = non-shotguns.<br>Add numbers together. |
| `SwitchWhenFull` | `0` | Magazine ammo must >= max magazine size to trigger switching:<br>1 = shotguns.<br>2 = non-shotguns.<br>Add numbers together. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

攜帶升級彈藥包時 每次武器換彈時將子彈轉為升級彈藥  
連按2次換彈鍵(`+reload`)切換是否應用並強制換彈

### 設定檔

路徑: `\ems\advancedupgradepacks\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `3` | 哪些升級彈藥包可以轉換?<br>`1` = 燃燒彈藥包<br>`2` = 爆炸彈藥包<br>將數字相加 |
| `AllowDeploy` | `0` | 如果可以轉換 哪些升級彈藥包可以部署?<br>`1` = 燃燒彈藥包<br>`2` = 爆炸彈藥包<br>將數字相加 |
| `BotChance` | `50` | 如果Bot 身上有升級彈藥包 每次換彈有此機率(%)變成升級彈藥 |
| `ForceReload` | `3` | 觸發強制換彈:<br>1 = 霰彈槍<br>2 = 霰彈槍以外<br>將數字相加 |
| `SwitchWhenFull` | `0` | 彈匣數必須 >= 最大彈匣數才能觸發切換:<br>1 = 霰彈槍<br>2 = 霰彈槍以外<br>將數字相加 |
