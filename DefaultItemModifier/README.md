# Default Item Modifier

[English](#english) | [中文](#中文)

> Steam Workshop: [Default Item Modifier](https://steamcommunity.com/sharedfiles/filedetails/?id=3353501992) (`steam://url/CommunityFilePage/3353501992`)

---

## English

> Works on local/dedicated servers only.

### Requirements

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) (Can be used without enabling, but functionality is not guaranteed.)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

Modify the initial default items equipped by survivors.  
Initial = game starts/dead in previous map/revived by a defibrillator/respawned in rescue closets.

### Setting file

Path:  
`\ems\defaultitemmodifier\settings.txt`  
`\ems\defaultitemmodifier\weapons.tbl`

Description of settings:

| Setting | Default | Description |
| :--- | :---: | :--- |
| `IsRoundStartOnly` | `false` | If true, the settings for default items will only include 1 pistol after the round starts. |
| `Mode` | `0` | 0 = amount mode. Give the amount of items depending on the value.<br>1 = % mode. Give items with a probability that depends on the value. (0~100)<br>2 = group mode. Each group selects one weapon, and the values represent weighted probabilities. |
| `MaxAmount` | `0` | Initial default items limit.<br>0 = infinity.<br>※Invalid when Mode = 2. |

Part of default settings of `weapons.tbl`:

| Mode = 0 and 1 | Mode = 2 |
| :--- | :--- |
| `{`<br>`weapon_smg = 0`<br>`weapon_smg_silenced = 0`<br>`weapon_smg_mp5 = 0`<br>`weapon_shotgun_chrome = 0`<br>`weapon_pumpshotgun = 0`<br>`weapon_shotgun_spas = 0`<br>`weapon_autoshotgun = 0`<br>`weapon_rifle = 0`<br>`weapon_rifle_ak47 = 0`<br>`weapon_rifle_desert = 0`<br>`weapon_rifle_sg552 = 0`<br>`weapon_hunting_rifle = 0`<br>`weapon_sniper_military = 0`<br>`weapon_sniper_scout = 0`<br>`weapon_sniper_awp = 0`<br>`weapon_grenade_launcher = 0`<br>`weapon_rifle_m60 = 0`<br>`weapon_pistol = 1`<br>`weapon_pistol_magnum = 0`<br>`weapon_chainsaw = 0`<br>`baseball_bat = 0`<br>`cricket_bat = 0`<br>`crowbar = 0`<br>`electric_guitar = 0`<br>`fireaxe = 0`<br>`...`<br>`}` | `{`<br>`slot1 = `<br>`{`<br>`weapon_smg = 0`<br>`weapon_smg_silenced = 0`<br>`weapon_smg_mp5 = 0`<br>`weapon_shotgun_chrome = 0`<br>`weapon_pumpshotgun = 0`<br>`weapon_shotgun_spas = 0`<br>`weapon_autoshotgun = 0`<br>`weapon_rifle = 0`<br>`weapon_rifle_ak47 = 0`<br>`weapon_rifle_desert = 0`<br>`weapon_rifle_sg552 = 0`<br>`weapon_hunting_rifle = 0`<br>`weapon_sniper_military = 0`<br>`weapon_sniper_scout = 0`<br>`weapon_sniper_awp = 0`<br>`weapon_grenade_launcher = 0`<br>`weapon_rifle_m60 = 0`<br>`}`<br>`slot2 =`<br>`{`<br>`weapon_pistol = 1`<br>`weapon_pistol_magnum = 0`<br>`weapon_chainsaw = 0`<br>`baseball_bat = 0`<br>`cricket_bat = 0`<br>`crowbar = 0`<br>`electric_guitar = 0`<br>`fireaxe = 0`<br>`...`<br>`}`<br>`}` |

※Names can be arbitrary in group mode, as long as they are not duplicated.  
※Can be set to any positive integer, 0, or deleted, but real quantity is not guaranteed.  
※If you know the names of custom weapons from unofficial maps, adding them to the setting file may also work.

---

## 中文

> 僅於區域/專用伺服器生效

### 需求

- [Scripted Mode](../../main/EnableScriptedMode) (`steam://url/CommunityFilePage/3401924807`) (不開啟也可以 但不保證正常運作)
- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)

變更倖存者的初始裝備  
初始 = 遊戲開始/上關死亡/被電活/從廁所復活

### 設定檔

路徑:  
`\ems\defaultitemmodifier\settings.txt`  
`\ems\defaultitemmodifier\weapons.tbl`

設定說明:

| 設定 | 預設值 | 說明 |
| :--- | :---: | :--- |
| `IsRoundStartOnly` | `false` | 如果為 true, 回合開始後 設定會變成1把小槍(pistol) |
| `Mode` | `0` | 0 = 數量模式 設定值為多少就給多少<br>1 = 機率模式 設定值為多少就有機率是此武器 (0~100)<br>2 = 群組模式 每個群組取一種武器 數值代表權重機率 |
| `MaxAmount` | `0` | 初始裝備數量上限<br>0 = 無限<br>※Mode = 2 時無效 |

`weapons.tbl` 的部分預設設定:

| Mode = 0 與 1 | Mode = 2 |
| :--- | :--- |
| `{`<br>`weapon_smg = 0`<br>`weapon_smg_silenced = 0`<br>`weapon_smg_mp5 = 0`<br>`weapon_shotgun_chrome = 0`<br>`weapon_pumpshotgun = 0`<br>`weapon_shotgun_spas = 0`<br>`weapon_autoshotgun = 0`<br>`weapon_rifle = 0`<br>`weapon_rifle_ak47 = 0`<br>`weapon_rifle_desert = 0`<br>`weapon_rifle_sg552 = 0`<br>`weapon_hunting_rifle = 0`<br>`weapon_sniper_military = 0`<br>`weapon_sniper_scout = 0`<br>`weapon_sniper_awp = 0`<br>`weapon_grenade_launcher = 0`<br>`weapon_rifle_m60 = 0`<br>`weapon_pistol = 1`<br>`weapon_pistol_magnum = 0`<br>`weapon_chainsaw = 0`<br>`baseball_bat = 0`<br>`cricket_bat = 0`<br>`crowbar = 0`<br>`electric_guitar = 0`<br>`fireaxe = 0`<br>`...`<br>`}` | `{`<br>`slot1 = `<br>`{`<br>`weapon_smg = 0`<br>`weapon_smg_silenced = 0`<br>`weapon_smg_mp5 = 0`<br>`weapon_shotgun_chrome = 0`<br>`weapon_pumpshotgun = 0`<br>`weapon_shotgun_spas = 0`<br>`weapon_autoshotgun = 0`<br>`weapon_rifle = 0`<br>`weapon_rifle_ak47 = 0`<br>`weapon_rifle_desert = 0`<br>`weapon_rifle_sg552 = 0`<br>`weapon_hunting_rifle = 0`<br>`weapon_sniper_military = 0`<br>`weapon_sniper_scout = 0`<br>`weapon_sniper_awp = 0`<br>`weapon_grenade_launcher = 0`<br>`weapon_rifle_m60 = 0`<br>`}`<br>`slot2 =`<br>`{`<br>`weapon_pistol = 1`<br>`weapon_pistol_magnum = 0`<br>`weapon_chainsaw = 0`<br>`baseball_bat = 0`<br>`cricket_bat = 0`<br>`crowbar = 0`<br>`electric_guitar = 0`<br>`fireaxe = 0`<br>`...`<br>`}`<br>`}` |

※群組模式的名稱隨意 不重複就可以  
※可以設定為任意正整數與0或刪除 但不保證真實數量  
※如果你知道非官方圖中自定義武器的名字 輸入到設定裡應該也有效
