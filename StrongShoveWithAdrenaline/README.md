# Strong Shove with Adrenaline

[English](#english) | [中文](#中文)

> Steam Workshop: [Strong Shove with Adrenaline](https://steamcommunity.com/sharedfiles/filedetails/?id=3837899806) (`steam://url/CommunityFilePage/3837899806`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

During the adrenaline effect, you can shove all types of infecteds and survivor, causing them to stagger and/or be knocked back.  
※By default, only chargers, tanks, and witches will be staggered, knockback is not enabled.

### Setting file

Path: `\ems\strongshovewithadrenaline\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Type` | `1` for charger, tank, and witch,<br>`0` for others | `0` = disabled.<br>`1` = stagger.<br>`2` = knockback.<br>`3` = knockback, then stagger upon landing.<br><br>※`1` has no effect on infecteds that can already be staggered by default.<br>※`3` has no effect on witch and common infected, as they must be staggered after being knocked back.<br>※Sometimes, witches may fall through the floor after being knocked back. The cause is unknown. |
| `Force` | `1600.0` for witch and CI,<br>`400.0` for others | Knockback force (i.e. distance).<br><br>※Witch and common infected use a different calculation method from other infected types, so their knockback behaves differently. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

腎上腺素期間 能 推 所有類型感染者/倖存者 造成 僵直/擊飛  
※預設只能僵直Charger/Tank/Witch 沒有開啟擊飛

### 設定檔

路徑: `\ems\strongshovewithadrenaline\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Type` | 適用 charger、tank、witch 為 `1`，<br>其餘為 `0` | `0` = 關閉<br>`1` = 僵直<br>`2` = 擊飛<br>`3` = 擊飛 落地後再僵直<br><br>※`1`對原本就會僵直的無作用<br>※`3`對Witch與普感無作用 因為擊飛後必須僵直<br>※有時候Witch被擊飛後會穿過地板 原因不明 |
| `Force` | witch 與 普感 為 `1600.0`，<br>其餘為 `400.0` | 擊飛的力道 (即遠近)<br><br>※Witch/普感與其他類算法不同 就比較特性 |
