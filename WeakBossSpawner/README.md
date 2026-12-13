# Weak Boss Spawner

[English](#english) | [中文](#中文)

> Steam Workshop: [Weak Boss Spawner](https://steamcommunity.com/sharedfiles/filedetails/?id=3600244493) (`steam://url/CommunityFilePage/3600244493`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

When spawning SIs, there is a chance to additionally spawn extra (weak) Tanks or Witches.  
※Both are in the triggered state.

### Setting file path
`\ems\weakbossspawner\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `Chance` | `50` | ‰ chance to additionally spawn bosses. |
| `Amount` | `[1 2]` | The number of additional spawns when success. |
| `Cooldown` | `15.0` | Cooldown after success. (in seconds) |
| `Health` | `125` for Tank, `100` for Witch | Health multiplier.<br>Formula: current health * multiplier / 1000<br><br>※Maximum health unchanged. i.e. % damage remains unaffected. |
| `Color` | `"255 200 200"` | Color of weak Tank.<br><br>※Ineffective against Witch. Therefore, the setting does not exist. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

生成特感時 有機率額外生成額外的(弱)Tank/Witch  
※皆為已觸發狀態

### 設定檔路徑
`\ems\weakbossspawner\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `Chance` | `50` | 額外生成的機率 以千分比表示 |
| `Amount` | `[1 2]` | 成功時 額外生成的數量 |
| `Cooldown` | `15.0` | 成功後的冷卻時間 (秒) |
| `Health` | `125` for Tank, `100` for Witch | 血量倍率<br>公式: 現血量*倍率/1000<br><br>※未變更最大血量 意即%攻擊傷害不變 |
| `Color` | `"255 200 200"` | 弱坦克的顏色<br><br>※對女巫無效 所以設定不存在 |
