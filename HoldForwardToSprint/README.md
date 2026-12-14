# Hold Forward to Sprint

[English](#english) | [中文](#中文)

> Steam Workshop: [Hold Forward to Sprint](https://steamcommunity.com/sharedfiles/filedetails/?id=3678573978) (`steam://url/CommunityFilePage/3678573978`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Survivors holding the move forward key (`+forward`) for a set time increases movement speed by x times.  
Speed resets when off the ground, stopped, takes damage above a certain threshold, or health is too low.

### Setting file

Path: `\ems\holdforwardtosprint\settings.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `Acceleration` | `0.01` | Acceleration of speed increase.<br>Unit: x times per 0.1 seconds. |
| `MaxMultiplier` | `2.0` | Speed can be increased up to x times. |
| `InitialDelay` | `2.0` | Hold for x seconds to start accelerating. |
| `DamageThreshold` | `10` | Taking x damage within 1 second resets acceleration.<br>※`-1` = Infinite damge. |
| `HealthThreshold` | `40` | Health (raw + temp) must be >= this value to accelerate. |
| `ExtraJumpForce` | `0` | `0` = remain normal jump speed.<br>`1` = apply additional jump speed multiplier based on current speed. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

倖存者按住前進鍵(`+forward`)一定時間後 移動速度提升 x 倍  
離開地球表面/停止/受傷達一定值/血量不足時 重置移動速度

### 設定檔

路徑: `\ems\holdforwardtosprint\settings.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `Acceleration` | `0.01` | 速度提升的加速度<br>單位是 提升 x 倍 / 0.1秒 |
| `MaxMultiplier` | `2.0` | 最高提升 x 倍 |
| `InitialDelay` | `2.0` | 需要按住 x 秒後才會開始加速 |
| `DamageThreshold` | `10` | 在 1 秒內受到 x 點傷害會重置加速<br>※`-1` = 無限點 |
| `HealthThreshold` | `40` | 血量(實+虛)必須 >= 此值才可加速 |
| `ExtraJumpForce` | `0` | `0` = 維持正常跳躍速度<br>`1` = 跳躍速度額外加乘目前速度提升倍率 |
