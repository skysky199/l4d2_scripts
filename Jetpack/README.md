# Jetpack

[English](#english) | [中文](#中文)

> Steam Workshop: [Jetpack](https://steamcommunity.com/sharedfiles/filedetails/?id=3719372750) (`steam://url/CommunityFilePage/3719372750`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allows oxygen tanks to be used to build a jetpack.

⨀Building / refueling method:  
Hold an oxygen tank and hold +reload (r key).

⨀Flight controls:  
Press `+jump` (space key) twice to enter/exit flight mode.  
`+jump` (space key) to go up.  
`+speed` (shift key) to go down.  
Movement keys for horizontal movement.

⨀Removing the jetpack:  
Hold `+reload` (r key) and press `+zoom` (middle mouse button).

### Setting file

Path: `\ems\jetpack\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `BuildingDuration`<br>`RefuelingDuration` | `5.0`<br>`2.0` | Building duration.<br>Refueling duration. |
| `Speed`<br>`DownSpeed`<br>`UpSpeed` | `200.0`<br>`300.0`<br>`200.0` | Horizontal movement speed.<br>Descending speed.<br>Ascending speed. |
| `FuelSize`<br>`FuelAmount` | `9000`<br>`4500` | Fuel tank capacity.<br>Amount of fuel replenished.<br>※In 1/ticks. |
| `FuelLoss`<br>`FuelLossDown`<br>`FuelLossUp` | `2`<br>`1`<br>`4` | Horizontal movement fuel consumption rate.<br>Descending movement fuel consumption rate.<br>Ascending movement fuel consumption rate.<br>※In 1/ticks. |
| `SlowFalling` | `0` | `0` = disable this feature.<br>`1` = adds a slow-fall effect under certain conditions (prevents fall damage). |
| `VelocityEasing` | `1` | `0` = instantly reach maximum speed.<br>`1` = gradually reach maximum speed. |
| `DisplayFuel` | `1` | `0` = do not display.<br>`1` = display remaining fuel (in %) at the center of the screen while flying. |
| `RandomColor` | `0` (for all) | Color of particle effects.<br>`0` = fixed color.<br>`1` = random color.<br>`2` = rainbow. |
| `Color1`<br>`Color2`<br>`Color3` | `"array"s` | Color for fixed color mode.<br>`Color1`: Color when going down.<br>`Color2`: Color when moving horizontally.<br>`Color3`: Color when going up. |

References:  
1. [[L4D & L4D2] Jet Pack](https://forums.alliedmods.net/showthread.php?p=1520496)
  
Translation phrases file is located at `\ems\translations\jetpack.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

Color Codes:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許使用氧氣罐製作噴射背包

⨀製作/補充燃料方法:  
拿著氧氣罐並按住 +reload (R鍵)

⨀飛行方法:  
連續按兩次 `+jump` (空白鍵) 進入/退出飛行狀態  
`+jump` (空白鍵)上升  
`+speed` (shift鍵)下降  
移動鍵水平移動

⨀脫下噴氣背包方法:  
按住 `+realod` (R鍵) 並按下 `+zoom` (滑鼠中鍵)

### 設定檔

路徑: `\ems\jetpack\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `BuildingDuration`<br>`RefuelingDuration` | `5.0`<br>`2.0` | 建造所需時間<br>加燃料所需時間 |
| `Speed`<br>`DownSpeed`<br>`UpSpeed` | `200.0`<br>`300.0`<br>`200.0` | 水平移動速度<br>下降速度<br>上升速度 |
| `FuelSize`<br>`FuelAmount` | `9000`<br>`4500` | 燃料箱大小<br>補充的燃料量<br>※以1/ticks為單位 |
| `FuelLoss`<br>`FuelLossDown`<br>`FuelLossUp` | `2`<br>`1`<br>`4` | 水平移動燃料消耗速度<br>下降燃料消耗速度<br>上升燃料消耗速度<br>※以1/ticks為單位 |
| `SlowFalling` | `0` | `0` = 關閉此功能<br>`1` = 特定情況下 附加緩降效果(不會摔傷) |
| `VelocityEasing` | `1` | `0` = 立即達到最高速<br>`1` = 非立即到達最高速 |
| `DisplayFuel` | `1` | `0` = 不顯示<br>`1` = 飛行時 顯示剩餘燃料量(%)於畫面中央 |
| `RandomColor` | `0` (全部) | 粒子效果的顏色<br>`0` = 固定顏色<br>`1` = 隨機顏色<br>`2` = ~~電競~~七彩霓虹燈 |
| `Color1`<br>`Color2`<br>`Color3` | `"array"s` | 固定顏色的顏色<br>`Color1`: 下降時的顏色<br>`Color2`: 水平移動時<br>`Color3`: 上升時 |

References:  
1. [[L4D & L4D2] Jet Pack](https://forums.alliedmods.net/showthread.php?p=1520496)
  
翻譯詞檔案位於 `\ems\translations\jetpack.tbl`

API language code:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
