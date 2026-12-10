# Freely Healing

[English](#english) | [中文](#中文)

> Steam Workshop: [Freely Healing](https://steamcommunity.com/sharedfiles/filedetails/?id=3466220150) (`steam://url/CommunityFilePage/3466220150`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Medkits can be used while moving.  
※The progress bar text may display incorrectly.

### Setting file

Path: `\ems\freelyhealing\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `PlayAnim` | `1` | 0 = disable.<br>1 = play animation while healing. |
| `ThirdPerson` | `0` | 0 = disable.<br>1 = third-person view while healing. |
| `SpeedMod` | `0` | Modify movement speed (friction) while healing.<br>Any non-zero integer.<br>Higher values = slower movement speed.<br>0 = No modification. |

Translation phrases files are located at `\ems\translations\freelyhealing.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

If you don’t want to display the texts in the chat box, you can delete or comment out the default three languages.
```
XXX = 
{
}
```
---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許邊走邊使用醫療包  
※進度條上的文字會bug

### 設定檔

路徑: `\ems\freelyhealing\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `PlayAnim` | `1` | 0 = 關閉<br>1 = 補血時播放動畫 |
| `ThirdPerson` | `0` | 0 = 關閉<br>1 = 補血時為第三人稱視角 |
| `SpeedMod` | `0` | 補血時 修改速度(摩擦力)<br>任意非0整數<br>數值越大 移動速度越慢<br>0 = 不修改 |

翻譯詞檔案位於 `\ems\translations\freelyhealing.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

如果你不想顯示文字 可將預設的3種語言刪除或註解
```
XXX = 
{
}
```
