# Survivor Self-Revival

[English](#english) | [中文](#中文)

> Steam Workshop: [Survivor Self-Revival](https://steamcommunity.com/sharedfiles/filedetails/?id=3574579299) (`steam://url/CommunityFilePage/3574579299`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Allow survivor to self-revive.  
※By default, press `+duck`(ctrl) or `+jump`(space) (if allowed).

### Setting file path
`\ems\survivorselfrevival\settings.tbl`

| Setting's name | Default | Description |
| :--- | :--- | :--- |
| `Times` | `-1` | Times you can revive yourself.<br><br>`Total`: sum of the below.<br>`Attack`: grabbed by SI.<br>`Ledge`: hanging from a ledge.<br>`Ground`: downed on the ground.<br>※`-1` = infinite |
| `ReviveDuration` | `30.0`/`0.1`/`1.5`/`0.2`/`0.0` | Self-revive duration.<br><br>`Total`: Total required time.<br>`Hold`: Time reduced per tick while holding.<br>`Tap`: Time reduced per tap.<br>`Loss`: Time increased per tick when not pressed.<br>`HurtLoss`: Time increase per damage taken. |
| `StaggerDuration` | `3.0`/`1.2`/`3.5`/`1.2` | After self-revival from `Attack`, the attacker is staggered for this duration. |
| `Requires` | `"an array"` | If defined, the item is required to self-revival.<br><br>`item`: required item.<br>`raw`: after self-revival, the real health changes to this value. Undefined = no modification.<br>`temp`: temporary health. Undefined = no modification.<br>`reset`: reset (black and white) status. Undefined = no modification.<br>`remove`: `true` = Remove the item. Undefined = `true`. |
| `Hint` | `"a table"` | `Type`:<br>`1` = allowed.<br>`2` = no required item.<br>`4` = in cooldown.<br>`8` = no remaining count.<br>`16` = not enough health.<br>`32` = too many incapped times.<br>`Method`:<br>`0` = print in chat box.<br>`1` = instructor hint.<br>`Color`:<br>If `Method` = `1`, the text color.<br>`Duration`:<br>If `Method` = `1`, the hint display duration. |
| `Button`<br>`HoldButton` | `6`/`0` | Self-revivial by holding one button and then pressing another.<br>See [here](../../main/docs/button_value.md#english) for all valid buttons.<br>Add numbers together.<br><br>※If `HoldButton` = `0`, pressing only the `Button` can self-revival. |
| `Cooldown` | `10.0` | Self-revival can be performed again only after this duration. |
| `ReviveCount` | `2` | If incapped count > this value, self-revival is not allowed.<br>※Black and white = `2` (default) |
| `MinHealth` | `0` | If current health < this value, self-revival is not allowed. |
| `KillChance` | `0` | Chance (%) for SIs to be killed.<br>※If not, they are staggered. |
| `StayDown` | `0` | If `1`, remain incapped state after self-revival from `Attack`. |
| `HealthLoss` | `1` | Health decreases (this value * hanging duration) when self-revival from `Ledge`. |
| `StartTongueStruggle`<br>`StartChargeStruggle` | `0`/`0` | If `1`, self-revival is available upon being grabbed by smoker/charger. |
| `DisableDeathCheck` | `0` | If `1` and self-revival is allowed, death check is disabled (the round will not end).<br>`0` = do nothing. |
| `LockView` | `0` | `0` = do nothing.<br>`1` = the camera locks to an overhead view during self-revival.<br>`2` = the camera locks to a user-defined view during self-revival. |
| `CameraPos`<br>`CameraAng` | `[0.0,0.0,100.0]`<br>`[90.0,0.0,0.0]` | Camera position and angle relative to the player when `LockView` = `2`. |
| `Animation` | `1` | If set to `1`, play animations during self-revival. |
| `ThirdPerson` | `0` | If set to `1`, forces third-person view during self-revival.<br>※`LockView` takes priority. |
| `CheckCrawl` | `0` | If set to `1`, reset self-revival state while crawling. |
| `BlockAttack` | `0` | If set to `1`, blocks firing weapons during self-revival. |

---

Translation phrases file is located at `\ems\translations\survivorselfrevival.tbl`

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

允許倖存者自救  
※預設是按`+duck`(ctrl)或`+jump`(space)(如果允許)

### 設定檔路徑
`\ems\survivorselfrevival\settings.tbl`

| 名稱 | 預設值 | 說明 |
| :--- | :--- | :--- |
| `Times` | `-1` | 可自救的次數<br><br>`Total`: 下面總和<br>`Attack`: 被特感控<br>`Ledge`: 掛邊<br>`Ground`: 倒地<br>※`-1` = 無限 |
| `ReviveDuration` | `30.0`/`0.1`/`1.5`/`0.2`/`0.0` | 自救需要的時間<br><br>`Total`: 總需求時間<br>`Hold`: 按住時 減少此時間/每tick<br>`Tap`: 按下時 減少此時間/每次<br>`Loss`: 沒按時 增加此時間/每tick<br>`HurtLoss`: 受傷時 增加此時間/每次 |
| `StaggerDuration` | `3.0`/`1.2`/`3.5`/`1.2` | 從`Attack`自救後 攻擊者僵直此時間 |
| `Requires` | `"an array"` | 如果有定義 需要該物品才能自救<br><br>`item`: 需要的物品<br>`raw`: 自救後 實血量變更為此值 未定義 = 不修改<br>`temp`: 虛血量 未定義 = 不修改<br>`reset`: 重置(黑白)狀態 未定義 = 不修改<br>`remove`: `true` = 移除該物品 未定義 = `true` |
| `Hint` | `"a table"` | `Type`:<br>`1` = 允許<br>`2` = 無需所需物品<br>`4` = 冷卻中<br>`8` = 無剩餘次數<br>`16` = 血量不足<br>`32` = 倒地次數過多<br>`Method`:<br>`0` = 顯示在聊天欄<br>`1` = 指導系統提示<br>`Color`:<br>當`Method` = `1` 時 提示的文字顏色<br>`Duration`:<br>當`Method` = `1`時 提示的顯示持續時間 |
| `Button`<br>`HoldButton` | `6`/`0` | 按住...並使用...鍵自救<br>所有的按鍵看[這裡](../../main/docs/button_value.md#中文)<br>將數字相加<br><br>※如果`HoldButton` = `0` 只需使用`Button`即可自救 |
| `Cooldown` | `10.0` | 自救後 需過此時間後才可自救 |
| `ReviveCount` | `2` | 倒地次數 > 此值 不能自救<br>※黑白狀態 = `2` (預設) |
| `MinHealth` | `0` | 目前血量 < 此值 不能自救 |
| `KillChance` | `0` | 特感被處死的%機率<br>※非處死則為僵直 |
| `StayDown` | `0` | 如果`1` 從`Attack`自救後保留倒地狀態 |
| `HealthLoss` | `1` | 從掛邊自救後 生命值會減少(此值 * 掛邊時間) |
| `StartTongueStruggle`<br>`StartChargeStruggle` | `0`/`0` | 如果為`1` 被smoker/charger抓住的當下即可自救 |
| `DisableDeathCheck` | `0` | 如果為`1` 如果允許自救 關閉death check (不會結束回合)<br>`0` = 無操作 |
| `LockView` | `0` | `0` = 不做事<br>`1` = 自救時視角鎖定為鳥瞰<br>`2` = 自救時視角鎖定為使用者自訂 |
| `CameraPos`<br>`CameraAng` | `[0.0,0.0,100.0]`<br>`[90.0,0.0,0.0]` | `LockView` = `2`時 相機相對於玩家的位置與角度 |
| `Animation` | `1` | 如果為`1` 自救時播放動畫 |
| `ThirdPerson` | `0` | 如果為`1` 自救時強制為第三人稱視角<br>※`LockView`優先 |
| `CheckCrawl` | `0` | 如果為`1` 爬行時 重置自救狀態 |
| `BlockAttack` | `0` | 如果為`1` 自救時 禁止使用武器 |

---

翻譯詞檔案位於`\ems\translations\survivorselfrevival.tbl`

API語言代碼:  
https://partner.steamgames.com/doc/store/localization/languages

顏色代碼:  
Beige (default color) = `"\x01"` = `"{default}"`  
Bright green = `"\x03"` = `"{lightgreen}"`  
Orange = `"\x04"` = `"{orange}"`  
Olive green = `"\x05"` = `"{olive}"`
