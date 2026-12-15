# Ladder Editor

[English](#english) | [中文](#中文)

> Steam Workshop: [Ladder Editor](https://steamcommunity.com/sharedfiles/filedetails/?id=3834586562) (`steam://url/CommunityFilePage/3834586562`)

---

## English

> Works on local servers only. Not available on dedicated servers.

### Requirements

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Ladder Spawner](../../main/LadderSpawner) (`steam://url/CommunityFilePage/3834586434`)

Clone an existing ladder. Once placed and configured, you can save it for use with Ladder Spawner.  
Basic workflow:  
`!ladder_draw` / `!ladder_show` to find ladders  
→ `!ladder_clone`  
→ `!ladder_move` / `!ladder_rotate` / `!ladder_stop` / `!ladder_pos` / `!ladder_ang`  
→ (Team restriction) `!ladder_team`  
→ `!ladder_save`

※If you plan to modify nav areas, abs refers to world coordinates, making it easier to spawn script_nav_blocker later.

Available Chat Commands:

| Command | Description |
| :--- | :--- |
| `!ladder_show` | Display information about all ladders on the map in the console. |
| `!ladder_draw` | Draw the boundaries (no thickness) of all ladders on the map for 60 seconds.<br>Sometimes it may not draw all the boundaries. You can use this cmd multiple times.<br>‐ Red: original map ladders.<br>‐ Blue: ladders that are neither original map ladders nor spawned by this script.<br>‐ Green: ladders spawned by this script. |
| `!ladder_clear` | Clear all drawn ladder boundaries. |
| `!ladder_clone` | Clone the ladder you are looking at and enter move mode. |
| `!ladder_clone entidx` | Clone the ladder of the entity index and enter move mode.<br>Ex: `!ladder_clone 123` |
| `!ladder_select` | Select or deselect the ladder you are looking at.<br>※Only for ladders spawned by this script. |
| `!ladder_move` | Enter/Leave move mode for the selected ladder. |
| `!ladder_rotate` | Enter/Leave rotation mode for the selected ladder. |
| `!ladder_stop` | Leave move/rotation mode for the selected ladder. |
| `!ladder_pos` | Display the position of the selected ladder. |
| `!ladder_pos x y z` | Set the position of the selected ladder.<br>Ex: `!ladder_pos 10 20 30` |
| `!ladder_ang` | Display the angle of the selected ladder. |
| `!ladder_ang y` | Set the angle of the selected ladder.<br>Ex: `!ladder_ang 90` |
| `!ladder_team` | Display the allowed teams for the selected ladder.<br>※Default is 0, meaning it is available to all players. |
| `!ladder_team i` | Set the allowed teams for the selected ladder.<br>Ex: `!ladder_team 2` |
| `!ladder_remove` | Remove the selected ladder entity. |
| `!ladder_remove_all` | Remove all ladder entities spawned by this script. |
| `!ladder_save` | Save the selected ladder to the corresponding file path:<br>`/ems/ladderspawner/maps/` |
| `!ladder_save_all` | Save all ladders spawned by this script to the corresponding file path. |

---

## 中文

> 僅於區域伺服器生效 專用伺服器不可用

### 需求

- [Lib Collections](../../main/LibCollections) (`steam://url/CommunityFilePage/3426183287`)
- [Ladder Spawner](../../main/LadderSpawner) (`steam://url/CommunityFilePage/3834586434`)

複製現存之梯子 放置並設定完成後可存檔給Ladder Spawner使用  
基本流程:  
`!ladder_draw` / `!ladder_show` 找梯子  
→ `!ladder_clone`  
→ `!ladder_move` / `!ladder_rotate` / `!ladder_stop` / `!ladder_pos` / `!ladder_ang`  
→ (限制隊伍) `!ladder_team`  
→ `!ladder_save`

※如果你有要修改導航的話 abs是指世界座標 方便後續生成script_nav_blocker

可用的聊天欄指令說明:

| 指令 | 說明 |
| :--- | :--- |
| `!ladder_show` | 在控制臺顯示地圖上所有梯子的資訊 |
| `!ladder_draw` | 繪製地圖上所有梯子的邊界(沒有厚度) 持續 60 秒<br>有時候會繪製不全 可以多輸入幾次<br>‐ 紅色: 地圖原有的梯子<br>‐ 藍色: 非地圖原有且非此腳本生成的梯子<br>‐ 綠色: 此腳本生成的梯子 |
| `!ladder_clear` | 清除所有已繪製的梯子邊界。 |
| `!ladder_clone` | 複製視線所對準的梯子 並進入移動模式 |
| `!ladder_clone entidx` | 複製指定實體索引(entity index)的梯子 並進入移動模式<br>例: `!ladder_clone 123` |
| `!ladder_select` | 選擇或取消選擇視線所對準的梯子<br>※限此腳本生成的梯子 |
| `!ladder_move` | 使選中的梯子進入/離開移動模式 |
| `!ladder_rotate` | 使選中的梯子進入/離開旋轉模式 |
| `!ladder_stop` | 使選中的梯子離開移動/旋轉模式 |
| `!ladder_pos` | 輸出選中梯子的位置 |
| `!ladder_pos x y z` | 設定選中梯子的位置<br>例: `!ladder_pos 10 20 30` |
| `!ladder_ang` | 輸出選中梯子的角度 |
| `!ladder_ang y` | 設定選中梯子的角度<br>例: `!ladder_ang 90` |
| `!ladder_team` | 輸出選中梯子允許通行的隊伍<br>※預設0 即所有玩家皆可使用 |
| `!ladder_team i` | 設定選中梯子允許通行的隊伍<br>例: `!ladder_team 2` |
| `!ladder_remove` | 移除選中梯子的實體 |
| `!ladder_remove_all` | 移除所有由此腳本生成的梯子實體 |
| `!ladder_save` | 將選中的梯子儲存至對應的檔案路徑:<br>`/ems/ladderspawner/maps/` |
| `!ladder_save_all` | 將所有由此腳本生成的梯子儲存至對應的檔案路徑 |
