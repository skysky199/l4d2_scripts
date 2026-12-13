# Upgrades Amount Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Upgrades Amount Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3534168974) (`steam://url/CommunityFilePage/3534168974`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modifier for the number of upgrade ammo packs that can be picked up, the amount of ammo they replenish, and convert them into other types of upgrade items.

### Setting file path
`\ems\upgradesamountmodifier\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `PickTimes` | `[4 4]` | The number of times the corresponding ammo pack can be picked up.<br>`0` = infinite.<br>Randomly select a value within the specified range. |
| `Magzine` | `[1 1]` | The number of magazines given by the corresponding ammo pack.<br>`0` is not allowed.<br>Randomly select a value within the specified range.<br>※The number of upgraded bullets cannot exceed 1 byte (i.e. `255`). This is the game limitation. |
| `Conversion` | `[a b c]` | The corresponding upgrade item will be converted into another upgrade item at the start of the round.<br>`a` = incendiary ammo pack<br>`b` = explosive ammo pack<br>`c` = laser sight<br>※The total probability (weights) of the three items does **NOT** need to equal `100`. |
| `Deployment` | `[a b c]` | The corresponding upgrade item will be converted into another upgrade item when deployed.<br>`a` = incendiary ammo pack<br>`b` = explosive ammo pack<br>`c` = laser sight<br>※The total probability (weights) of the three items does **NOT** need to equal `100`. |
| `RemoveTime` | `[0.0]` | If the corresponding ammo pack has infinite uses, it will be removed after this many seconds.<br>Randomly select a value from the array.<br>`0.0` = infinite.<br>※`[0.0 3.4  0.0 3.4 3.4]` is a valid setting. |
| `M60` | `0` | `0` = default behavior.<br>`1` = refill ammo to match the upgraded ammo amount. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

自定義升級彈藥包的數量/補充的彈匣量/轉換為其他升級類物品

### 設定檔路徑
`\ems\upgradesamountmodifier\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `PickTimes` | `[4 4]` | 對應之彈藥包可以拿取的次數<br>`0` = 無限<br>隨機選取範圍內的值 |
| `Magzine` | `[1 1]` | 對應之彈藥包給予的彈匣數<br>不可為 `0`<br>隨機選取範圍內的值<br>※升級子彈不能超過1位元(即`255`) 此為遊戲限制 |
| `Conversion` | `[a b c]` | 對應之升級類物品 回合開始時轉換為其他升級類物品<br>`a` = 燃燒彈藥包<br>`b` = 高爆彈藥包<br>`c` = 雷射指示器<br>※3項機率(權重)加總<u>沒必要</u>為`100` |
| `Deployment` | `[a b c]` | 對應之升級類物品 部屬時轉換為其他升級類物品<br>`a` = 燃燒彈藥包<br>`b` = 高爆彈藥包<br>`c` = 雷射指示器<br>※3項機率(權重)加總<u>沒必要</u>為`100` |
| `RemoveTime` | `[0.0]` | 如果對應之彈藥包為無限使用 經過此秒數後會被刪除<br>隨機選取陣列內的值<br>`0.0` = 無限<br>※`[0.0 2.4 2.4 4.2 0.0]` 是合法的設定 |
| `M60` | `0` | `0` = 預設<br>`1` = 補充彈藥至與升級後的彈藥數量相同 |
