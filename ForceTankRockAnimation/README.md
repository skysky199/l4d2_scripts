# Force Tank Rock Animation

[English](#english) | [中文](#中文)

> Steam Workshop: [Force Tank Rock Animation](https://steamcommunity.com/sharedfiles/filedetails/?id=3770277771) (`steam://url/CommunityFilePage/3770277771`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Force tank to throw rocks in a custom animation loop.

### Setting file

Path: `\ems\forcetankrockanimation\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Initial` | `1` | 0 = start at first array element.<br>1 = start at random element. |
| `Sequence`<br>`SequenceBot` | `[49, 50, 51]`<br>`[49, 50, 51]` | Default: cycles 49-50-51-49-...<br>Add or delete as needed.<br>49 = the one-handed high throw animation<br>50 = the two-handed low.<br>51 = the two-handed high. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

強制 Tank 依照自訂的動作循環丟石頭

### 設定檔

路徑: `\ems\forcetankrockanimation\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Initial` | `1` | 0 = 起點為陣列的第一個元素<br>1 = 隨機起點 |
| `Sequence`<br>`SequenceBot` | `[49, 50, 51]`<br>`[49, 50, 51]` | 預設循環為 49-50-51-49...<br>自行增減<br>49 = 一手高的投擲動畫<br>50 = 二手都低的<br>51 = 二手都高的 |
