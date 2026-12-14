# Allow Chainsaw Refuel

[English](#english) | [中文](#中文)

> Steam Workshop: [Allow Chainsaw Refuel](https://steamcommunity.com/sharedfiles/filedetails/?id=3656147466) (`steam://url/CommunityFilePage/3656147466`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow chainsaw refueling.  
Method: Use `+use` (default `E`) on the chainsaw while holding the specified item.  
※By default, gas cans and molotovs are usable, refilling 100% and 10% respectively.  
※Will not enter refueling state if fuel is full. (will pick up the chainsaw)

### Setting file

Path: `\ems\allowchainsawrefuel\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Method` | `0` | `1` = Change "on the chainsaw" to "looking straight down", enter refill state if valid.<br>※For pickable items (such as gascans), the camera should look downward <u>when picking up</u>, not while holding them. |
| `Items` | `"a table"` | Items usable for refueling. Not limited to the default two items.<br>`amount`: The refuel amount in %.<br>`duration`: Time in seconds required to refuel.<br>※Any item that can be held in hand should be valid.<br>※Will not exceed the fuel tank’s maximum value. |
| `HoldButton` | `0` | If not `0`, the button must be held before using `+use` to refuel.<br><br>`1` = Attack (left mouse)<br>`2` = Jump (space)<br>`4` = Duck (ctrl)<br>`8` = Move forword (w)<br>`16` = Move back (s)<br>`32` = Use (e)<br>`512` = Move Left (a)<br>`1024` = Move right (d)<br>`2048` = Shove (right mouse)<br>`8192` = Reload (r)<br>`65536` = Scoreboard (tab)<br>`131072` = Walk (shift)<br>`524288` = Zoom (middle mouse)<br>Add numbers together. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

允許電鋸補充燃料  
方法: 拿著指定物品對電鋸用 `+use` (預設 `E` 鍵)  
※預設可用油桶與火瓶 補量分別為100%與10%  
※滿油時不會進入補充狀態 (會撿起電鋸)

### 設定檔

路徑: `\ems\allowchainsawrefuel\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Method` | `0` | `1` = "對電鋸" 改為 "視角垂直向下" 如果合法就進入補充狀態<br>※可拿的物品(如油桶)需要在<u>撿起時</u>視角向下 非拿著並視角向下 |
| `Items` | `"a table"` | 可以補燃料的物品 不限於預設的2種物品<br>`amount`: 補充的量 以%表示<br>`duration`: 補充需要的時間 以秒表示<br>※只要你可以拿在手上的應該都可以<br>※不會超過油箱最大值 |
| `HoldButton` | `0` | 如果不是 `0` 在使用 `+use` 前需要按住該按鍵才能補燃料<br><br>`1` = 攻擊 (滑鼠左鍵)<br>`2` = 跳 (空白鍵)<br>`4` = 蹲 (ctrl)<br>`8` = 往前 (w)<br>`16` = 往後 (s)<br>`32` = 使用 (e)<br>`512` = 往左 (a)<br>`1024` = 往右 (d)<br>`2048` = 推 (滑鼠右鍵)<br>`8192` = 換彈 (r)<br>`65536` = 記分板 (tab)<br>`131072` = 走路 (shift)<br>`524288` = 縮放 (滑鼠中鍵)<br>將數字相加 |
