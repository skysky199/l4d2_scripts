# Kill Infected Drop Item

[English](#english) | [中文](#中文)

> Steam Workshop: [Kill Infected Drop Item](https://steamcommunity.com/sharedfiles/filedetails/?id=3409013847) (`steam://url/CommunityFilePage/3409013847`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Drop items when infecteds die.  
※Default is 0%.

### Setting file

Path:  
`\ems\killinfecteddropitem\settings.tbl`  
`\ems\killinfecteddropitem\items.tbl`

Description of items:

| Item | Description |
| :--- | :--- |
| `weapon_xxxxx = Chance` | ※Chance = 0~100<br>※In addition to the default items, weapons (guns) should also work. |

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `HeadshotBonus` | `0` | Increase item drop chance if the infected is killed by a headshot.<br>※drop chance = original + `HeadshotBonus` |
| `SpecialItem` | `true` | If true, dropped items have a chance to have additional effects. |
| `SpecialType` | `2147483647` | (Medkit)<br>1 = Fully heal (to 100%)<br>2 = Extra health<br>4 = Adrenaline effect<br>8 = Decrease<br>16 = Delay<br>(Defibrillator)<br>32 = Fully revive (to 100%)<br>64 = Extra revive health<br>128 = Adrenaline effect<br>256 = Decrease<br>512 = Delay<br>(Pills)<br>1024 = Extra temp health<br>2048 = Adrenaline effect<br>4096 = Decrease<br>8192 = Delay<br>16384 = Reset incap times (no black white)<br>(Adrenaline)<br>32768 = Extra temp health<br>65536 = Adrenaline effect (duration+)<br>131072 = Decrease<br>262144 = Delay<br>524288 = Reset incap times (no black white)<br><br>Add numbers together. |
| `SpecialChance` | `1` | Probability of special effects.<br>※0~100 |
| `MaxDropAmount` | `50` | Maximum number of drops. |
| `MaxHealth`<br>`MaxTempHealth` | `500`<br>`500` | Extra health + original health will not exceed this value. |
| `ExtraHealthMedkit`<br>`ExtraHealthDefib`<br>`ExtraTempPills`<br>`ExtraTempAdren`<br>`AdrenalineDuration`<br>`DecreaseValue`<br>`DelayTime` | `Array` | Special items settings.<br>※[min max]<br><br>Example:<br>`ExtraHealthMedkit = [10 100]` means the `SpecialType` of Extra health (Medkit) will give 10~100 extra health. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

感染者死亡後會掉落物品  
※預設是 0%

### 設定檔

路徑:  
`\ems\killinfecteddropitem\settings.tbl`  
`\ems\killinfecteddropitem\items.tbl`

Description of items:

| 物品 | 說明 |
| :--- | :--- |
| `weapon_xxxxx = 機率` | ※機率 = 0~100<br>※除了預設的物品 武器(槍)應該也可以 |

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `HeadshotBonus` | `0` | 如果感染者被爆頭擊殺 增加物品掉落機率<br>※掉落機率 = 原始 + `HeadshotBonus` |
| `SpecialItem` | `true` | 如果為 true 掉落的物品有機率有額外功效 |
| `SpecialType` | `2147483647` | (包)<br>1 = 完全回復 (到 100%)<br>2 = 增加給血量<br>4 = 腎上腺素效果<br>8 = 減少給血量<br>16 = 延遲給血<br>(電)<br>32 = 完全回復 (到 100%)<br>64 = 增加給血量<br>128 = 腎上腺素效果<br>256 = 減少給血量<br>512 = 延遲給血<br>(藥)<br>1024 = 增加給血量<br>2048 = 腎上腺素效果<br>4096 = 減少給血量<br>8192 = 延遲給血<br>16384 = 重置狀態(解除黑白)<br>(針)<br>32768 = 增加給血量<br>65536 = 腎上腺素效果(延時)<br>131072 = 減少給血量<br>262144 = 延遲給血<br>524288 = 重置狀態(解除黑白)<br><br>將數字相加 |
| `SpecialChance` | `1` | 特殊效果的機率<br>※0~100 |
| `MaxDropAmount` | `50` | 掉落的物品最大次數 |
| `MaxHealth`<br>`MaxTempHealth` | `500`<br>`500` | 額外 + 原始血量不會超過此值 |
| `ExtraHealthMedkit`<br>`ExtraHealthDefib`<br>`ExtraTempPills`<br>`ExtraTempAdren`<br>`AdrenalineDuration`<br>`DecreaseValue`<br>`DelayTime` | `Array` | 特殊物品的設定<br>※[最大值 最小值]<br><br>例:<br>`ExtraHealthMedkit = [10, 100]` 表示增加給血量的特殊類型(包)將給予 10 至 100 點額外生命 |
