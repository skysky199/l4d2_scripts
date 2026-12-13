# Upgrade Deployed Notifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Upgrade Deployed Notifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3635969806) (`steam://url/CommunityFilePage/3635969806`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Display a hint in chat box when someone deploys an upgrade ammo pack.

Translation phrases file is located at `\ems\translations\upgradedeployednotifier.tbl`

API language code: [Steamworks Localization Languages](https://partner.steamgames.com/doc/store/localization/languages)

Color Codes:
- Beige (default color) = `"\x01"` = `"{default}"`
- Bright green = `"\x03"` = `"{lightgreen}"`
- Orange = `"\x04"` = `"{orange}"`
- Olive green = `"\x05"` = `"{olive}"`

Special code name:

| Code | Description |
| :---: | :--- |
| `{1}` | Player's name. |
| `{2}` | The character name used by the player. |
| `{3}` | Replaced by `upgrade_ammo_explosive` or `upgrade_ammo_incendiary`. |
| `{4}` | Replaced by `upgrade_ammo`. |

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

有人部署升級彈藥時 在聊天欄提示

翻譯詞檔案位於 `\ems\translations\upgradedeployednotifier.tbl`

API language code: [Steamworks Localization Languages](https://partner.steamgames.com/doc/store/localization/languages)

顏色代碼:
- Beige (default color) = `"\x01"` = `"{default}"`
- Bright green = `"\x03"` = `"{lightgreen}"`
- Orange = `"\x04"` = `"{orange}"`
- Olive green = `"\x05"` = `"{olive}"`

特殊代號:

| 代號 | 說明 |
| :---: | :--- |
| `{1}` | 玩家的名字 |
| `{2}` | 玩家使用的角色名 |
| `{3}` | 依據 `upgrade_ammo_explosive` 與 `upgrade_ammo_incendiary` |
| `{4}` | 依據 `upgrade_ammo` |
