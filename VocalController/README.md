# Vocalization Controller

[English](#english) | [中文](#中文)

> Steam Workshop: [Vocalization Controller](https://steamcommunity.com/sharedfiles/filedetails/?id=3427065163) (`steam://url/CommunityFilePage/3427065163`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Control vocalization outputs, the savior of your ears.  
※This is not Vocalizer.

### Setting file

Path:  
`\ems\vocalcontroller\settings.tbl`  
`\ems\vocalcontroller\admins.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `MuteAll` | `false` | If true, mute all survivors. |
| `WhitelistMode` | `false` | If true, change `Disable` to mean “Allowed”. |
| `Disable` | `[ ]` | Concept in the array will be restricted.<br>Meaning that survivors can not vocalize that type of line.<br>※Not always work.<br><br>Example:<br>```<br>Disable = <br>[<br>"PlayerDeath"<br>]<br>```<br>This prevents the "Death Scream" from being used. |
| `AutoMuteTimes`<br>`AutoMuteSeconds` | `15`<br>`10.0` | If the number of vocalizations used within `AutoMuteSeconds` seconds is greater than `AutoMuteTimes`, mute the player. |
| `AutoUnmuteSeconds` | `0.0` | Unmute the player after this many seconds.<br>Valid value: `0` or `0.1` ~ positive decimal.<br>※`0` = unmute at the next round. |
| `PrintConcept` | `false` | Print concept in console. |

Description of admins:  
※Can be `"abc"`.

| Flag | Description |
| :--- | :--- |
| `"z"` | Includes all of the following immunities. |
| `"a"` | Ignore the `"AutoMute"`. |
| `"b"` | Ignore the `"Disable"`. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

控制語音輸出 耳朵的救星  
※這不是語音雷達

### 設定檔

路徑:  
`\ems\vocalcontroller\settings.tbl`  
`\ems\vocalcontroller\admins.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `MuteAll` | `false` | 如果為`true` 靜音所有倖存者 |
| `WhitelistMode` | `false` | 如果為`true` `Disable`變更為"允許語音" |
| `Disable` | `[ ]` | 陣列中的Concept將被限制<br>即倖存者無法發出該類型的語音<br>※並非總是有效<br><br>例:<br>```<br>Disable = <br>[<br>"PlayerDeath"<br>]<br>```<br>這會使"死亡尖叫"無法使用 |
| `AutoMuteTimes`<br>`AutoMuteSeconds` | `15`<br>`10.0` | `AutoMuteSeconds` 秒內 語音發送次數 大於 `AutoMuteTimes`<br>將該玩家靜音 |
| `AutoUnmuteSeconds` | `0.0` | 在設定秒數後解除靜音該玩家<br>有效值: `0` 或 `0.1` ~ 正小數<br>※`0` = 在下一回合解除靜音 |
| `PrintConcept` | `false` | 顯示 Concept 在控制台中 |

管理員說明:  
※可以是`"abc"`

| 權限代號 | 說明 |
| :--- | :--- |
| `"z"` | 包含以下所有特權 |
| `"a"` | 無視 `"AutoMute"` |
| `"b"` | 無視 `"Disable"` |
