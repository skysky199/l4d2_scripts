# Screen Fade On Friendly Fire

[English](#english) | [中文](#中文)

> Steam Workshop: [Screen Fade On Friendly Fire](https://steamcommunity.com/sharedfiles/filedetails/?id=3656117724) (`steam://url/CommunityFilePage/3656117724`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Apply a screen effect to players who deal friendly fire.  
The default effects are black screen and white screen.

### Setting file

Path: `\ems\screenfadeonff\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Colors` | `"a table"` | Screen Color<br>Randomly select one of the sets.<br>`[ Red Green Blue Alpha ]` |
| `Effect` | `0` | `0` = hold<br>`1` = fade in - hold<br>`2` = hold - fade out<br>`3` = fade in - hold - fade out |
| `Duration` | `1.0/1.0/1.0` | Fade in, hold, and fade out durations. |
| `Cooldown` | `10.0` | Delay required after the effect ends before applying a new effect. |
| `HumanOnly` | `false` | If `true`, damage dealt to bots does not count as friendly fire. |
| `ExcludeMelee` | `false` | If `true`, damage from melee and chainsaw does not count as friendly fire. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

對造成友好傷害的人放螢幕效果  
預設是黑屏與白屏

### 設定檔

路徑: `\ems\screenfadeonff\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Colors` | `"a table"` | 畫面顏色<br>隨機選取其中一組<br>`[ 紅 綠 藍 透明度 ]` |
| `Effect` | `0` | `0` = 維持<br>`1` = 淡入-維持<br>`2` = 維持-淡出<br>`3` = 淡入-維持-淡出 |
| `Duration` | `1.0/1.0/1.0` | 淡入 維持 淡出的持續時間 |
| `Cooldown` | `10.0` | 效果結束後 需等待此時間後才可應用新效果 |
| `HumanOnly` | `false` | 如果是 `true` 受到傷害的人是Bot 不算造成友傷 |
| `ExcludeMelee` | `false` | 如果是 `true` 近戰與電鋸造成的傷害不算是友傷 |
