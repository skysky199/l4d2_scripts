# Finale Tank Amount Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Finale Tank Amount Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3362600432) (`steam://url/CommunityFilePage/3362600432`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Override the number of tanks spawned by the director in the finale defined in the map script and supplements it with zspawn.  
※May not work.  
※When the finale starts, the overridden situation can be checked in the console.  
※Music modifications won't work without the corresponding finale script and type.

### Setting file

Path:  
`\ems\finaletank\settings.tbl`  
`\ems\finaletank\tankamount.tbl`  
`\ems\finaletank\music.tbl`  
`\ems\finaletank\maps\(map name).tbl`

※The `(map name).tbl` file takes priority.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Enable` | `true` | If false, it will not override the tank amount in the finale script. |
| `IsLeastMode` | `true` | If true, and the original amount in the map script is greater than or equal to the setting value, the amount will not be overridden.<br>※When loaded from `(map name).tbl`, this setting is forced to false. |

Default settings of `tankamount.tbl`:
```
    {
        Wave1 = 1
        Wave2 = 1
        Wave3 = 1
        WaveGauntlet = 1
        WaveEscape = 1
    }
```
※There may be `Wave4`, `Wave5`, etc., in some maps. Add them yourself. (Such as there are 30 Tank waves in Tank Challenge)  
※`WaveGauntlet` is used for gauntlet finale. (Such as The Parish)  
※`WaveEscape` is used for the moment when the rescue vehicle arrives.  
※Can be 0. (But why?)  
※Unused settings can be deleted.

Default settings of `music.tbl`:
```
    {
        Music1 = -1
        Music2 = -1
        Music3 = -1
    }
```
※There may be `Music4`, `Music5`, etc., in some maps. Add them yourself.  
※1 = force playing metal music in this tank wave.  
※2 = force playing the first tank music of c2m5.  
※3 = force playing the second tank music of c2m5.  
※0 = force disabling custom music if any.  
※Unused settings can be deleted or set to -1.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

覆寫地圖腳本中救援的導演Tank生成數量 並以 zspawn 輔助  
※不一定有效  
※救援開始時 可在控制台確認覆寫情況  
※必須有對應的救援腳本與類型 修改音樂才有效

### 設定檔

路徑:  
`\ems\finaletank\settings.tbl`  
`\ems\finaletank\tankamount.tbl`  
`\ems\finaletank\music.tbl`  
`\ems\finaletank\maps\(map name).tbl`

※`(map name).tbl` 優先讀取

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Enable` | `true` | 如果為 false 不覆寫救援腳本中Tank的數量 |
| `IsLeastMode` | `true` | 如果為 true 以及地圖腳本中的設定數量大於或等於此腳本, 不變更數量<br>※如果是以 `(map name).tbl` 讀取 此設定固定為false |

Default settings of `tankamount.tbl`:
```
    {
        Wave1 = 1
        Wave2 = 1
        Wave3 = 1
        WaveGauntlet = 1
        WaveEscape = 1
    }
```
※有些圖有 `Wave4`, `Wave5`... 可自行新增 (如Tank Challenge有30個Tank Wave)  
※`WaveGauntlet` 為突進型救援專用 (如教區)  
※`WaveEscape` 為救援載具到達之時專用  
※可為0 (不過為什麼要?)  
※沒用到的可以刪除

Default settings of `music.tbl`:
```
    {
        Music1 = -1
        Music2 = -1
        Music3 = -1
    }
```
※有些圖有 `Music4`, `Music5`... 可自行新增  
※1 = 強制播放重金屬音樂於此Tank波數  
※2 = 強制播放c2m5第一個Tank音樂  
※3 = 強制播放c2m5第二個Tank音樂  
※0 = 強制不播放任何自訂音樂(如果有)  
※沒用到的可以刪除或-1
