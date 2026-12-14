# Tank Rock Aim Assist

[English](#english) | [中文](#中文)

> Steam Workshop: [Tank Rock Aim Assist](https://steamcommunity.com/sharedfiles/filedetails/?id=3703265092) (`steam://url/CommunityFilePage/3703265092`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Aim assist when the tank throws a rock.  
※Controls the rock, not the tank.  
※Depending on the settings, it can either hit a target by simply pressing the right mouse button or basically never hit.

### Setting file

Path: `\ems\tankrockaimassist\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `VerticalOffset`<br>`VerticalOffsetBot` | `"array"s` | Initial z (vertical) velocity offset of the rock.<br>※At around `+100.0`, it cannot be dodged by moving straight backward. (unless you’re very far away)<br>※Each time a rock is thrown, a value is randomly selected from the array.<br>※Can be repeated, can be negative. (Remember to include a comma, otherwise it will be treated as an equation.) |
| `CorrectionRatio`<br>`CorrectionRatioBot` | `"array"s` | xy trajectory correction ratio.<br>`0.0` = no correction.<br>`1.0` = directly aim at the target.<br>※At `0.1`, it’s already hard to dodge.<br>※Each time a rock is thrown, a value is randomly selected from the array.<br>※Can be repeated. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Tank丟石頭時輔助瞄準  
※控制的是石頭 不是Tank  
※根據設定的不同 可以是按按右鍵就會中 或者是基本上不會中

### 設定檔

路徑: `\ems\tankrockaimassist\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `VerticalOffset`<br>`VerticalOffsetBot` | `"array"s` | 石頭的初始z(垂直)速度偏移<br>※大約 `+100.0` 直線向後閃不掉 (除非離很遠)<br>※每次丟石頭時隨機挑選陣列中的值<br>※可以重複 可以是負的(記得加逗號 否則會被當方程式) |
| `CorrectionRatio`<br>`CorrectionRatioBot` | `"array"s` | xy軌道修正比率<br>`0.0` = 不修正<br>`1.0` = 直接對準目標<br>※`0.1`已經不好閃了<br>※每次丟石頭時隨機挑選陣列中的值<br>※可以重複 |
