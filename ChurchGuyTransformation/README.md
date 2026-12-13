# Church Guy Transformation

[English](#english) | [中文](#中文)

> Steam Workshop: [Church Guy Transformation](https://steamcommunity.com/sharedfiles/filedetails/?id=3622497015) (`steam://url/CommunityFilePage/3622497015`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

The church guy (in Death Toll) can transform into other types of infected.  
※This doesn’t modify `population.txt`, but it’s still considered a population modification? The downside(?) is that this only works for the church in the official map. (Although it should also be possible to make it work for custom campaigns.)  
※It’s smoker only by default. Modify it to another infected yourself.

### Setting file

Path: `\ems\churchguytransformation\settings.tbl`  
※You need to start the corresponding map to have the file available.

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `"infected type"` | `100` for smoker, `0` for others | Transform into weighted probabilities for the corresponding infected type. (sum does not need to be 100)<br>※If all values are 0, no infected will be spawned. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

(死亡喪鐘)教堂裡的那傢伙可以變成其他種類的感染者  
※不是修改 `population.txt` 但算是修改population? 缺點(?)是只對官方圖的那個教堂有效 (雖然應該也可以讓它對非官圖有效啦)  
※預設只會選 Smoker 自行修改成別的

### 設定檔

路徑: `\ems\churchguytransformation\settings.tbl`  
※需要開對應的地圖才會有檔案

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `"感染者類型"` | `100` for smoker, `0` for others | 轉換為對應種類的權重機率 (加總不用100)<br>※全部都是 0 則不會生成任何感染者 |
