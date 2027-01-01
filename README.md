# TWzzz3D ｜ 從安裝到進入 3D 世界

Windows · Steam · 單人整合包　｜　核對版本 B42.23、Viewpoint 0.1.7.2、OldPoint 0.6.183

[下載](#下載) · [安裝](#安裝) · [畫面設定](#畫面設定) · [第一次開遊戲](#第一次開遊戲) · [按鍵](#按鍵) · [和朋友玩](#和朋友玩) · [沙盒比較](#沙盒比較) · [百科](#百科) · [補丁](#補丁)

## 下載

**先下載遊戲模組和本機補丁。畫面設定可在安裝後另選。**

1. 開啟 [Steam 模組合集](https://steamcommunity.com/sharedfiles/filedetails?id=3867330415)，按「訂閱全部」，等 Steam 下載完成。保留訂閱，之後靠 Steam 更新。
2. **[第一次安裝下載這包 ↓](docs/downloads/TWzzz3D-SP.zip)**　點進去按 **Download raw file**（右上角向下箭頭），再右鍵 ZIP 選「解壓縮全部」。

大包已含模組清單、載入順序、兩種世界設定和三個本機補丁。**不用再下載小包。**

<details><summary>已裝齊最新版繁中、BurnDrop、BathWater，只想更新清單和世界設定？</summary>

[只更新清單和沙盒 ↓](docs/downloads/Presets.zip)　只有 Lua 和 Sandbox Presets 兩個資料夾。要取得新版浴鹽、稻草人或中文提示，請用上方大包。

</details>

## 安裝

### ① 把資料夾放對地方

按 **Win + R**，貼上 `%USERPROFILE%\Zomboid`，按 Enter。如果找不到，先從 Steam 開到遊戲主選單一次再退出。

將解壓後的 **Lua、Sandbox Presets、mods** 三個資料夾一起複製進去，與原資料夾合併。看到以下位置就對了。

| 放好後的位置 | 用途 |
| --- | --- |
| `Zomboid\Lua\pz_modlist_settings.cfg` | 兩份模組清單和排序 |
| `Zomboid\Sandbox Presets\` | 滅絕、啟示錄兩個世界設定檔 |
| `Zomboid\mods\TWzzz3D_BathWater\` 等三個資料夾 | 浴缸水與稻草人、燒毀物落地、繁中補譯 |

> 覆蓋同名檔會取代自己的清單和收藏，需要保留時請自行備份。不要放成 `mods\mods`。

### ② 安裝 ZombieBuddy 啟動工具

1. 到 [作者的 Windows 安裝頁](https://github.com/zed-0xff/ZombieBuddy/releases/tag/windows_installer)，展開 **Assets**，下載並執行 **ZombieBuddyInstaller.exe**。
2. 選 **Install or update ZombieBuddy**。若有啟動模式選項，選 **Both**。若要求關閉 Steam，依提示操作。
3. Steam 收藏庫右鍵 **Project Zomboid → 內容 → 一般 → 啟動選項**。若安裝程式已設定，無須重複輸入。使用原生啟動模式時核對下列內容。

```text
-agentlib:zbNative --
```

## 畫面設定

第一次安裝先完成上面的步驟。**以下只選一包**。Windows 桌面按右鍵 → 顯示設定 → 查看「顯示器解析度」，照建議值選。

| 螢幕解析度 | 下載並解壓縮 | 雙擊執行 |
| --- | --- | --- |
| 1920 × 1080 | [1K 全螢幕](docs/downloads/TWzzz3D-1080p.zip) | `1-Apply-1080p.cmd` |
| 2560 × 1440 | [2K 全螢幕](docs/downloads/TWzzz3D-1440p.zip) | `1-Apply-1440p.cmd` |

1. 遊戲至少開到主選單一次，退出遊戲後再執行上表檔案。看到「畫面設定已套用」就完成了。
2. **想把英文授權提示換成中文**，再執行同包的 `2-Chinese-Optional.cmd`。Steam 右鍵遊戲 → 管理 → 瀏覽本機檔案，在跳出的選檔視窗選該資料夾內的 `ProjectZomboid64.json`，核對後按「是」。遊戲語言選繁體中文。
3. 從 Steam 重開。出現附加元件授權時，先看名稱和權限，再把滑鼠停在 **Accept（接受）** 上，等按鈕可按再點。**Esc 或 Cancel（取消）會拒絕**。漏按可從 Delete → 附加元件重新啟用。

兩包使用相同的畫質和 100% 渲染比例，差別只有全螢幕解析度。會合併畫面、OldPoint 俯視與附加元件設定，保留個人按鍵、清單與授權。需要保留舊畫面設定時請自行備份 `options.ini` 和 `viewpoint-live.properties`。

中文工具需已下載 ViewpointI18n，會在個人 Zomboid 資料夾建立獨立翻譯副本，經確認後在遊戲啟動檔加入翻譯路徑。已有自訂路徑會保留。遊戲更新後如提示又變成英文，可重新執行。

### Delete 開啟後要選什麼？

**著色器只選一個。** 畫面包偵測到已安裝的 **True Weathers & Lighting** 就沿用，沒裝就選 **Default（預設）**。目前合集未包含這套天氣著色器，不用另外找它才能玩。

**圖形 → 模型包開啟**。在「附加元件」核對以下各組，檔案已帶入 18 項啟用順序。只允許認得且信任的元件。可見物資要排在 6336 模型包上面。

| 功能 | 核對名稱 |
| --- | --- |
| 浴鹽水色與稻草人 | TWzzz3D Bath Salts and Scarecrow（浴鹽與稻草人）、TWzzz3D_BathWater（浴缸水面），兩個都開 |
| 車內與鏡頭 | Vehicle Interiors（車內空間）、Hands-On Camera（鏡頭動作） |
| 水電與農業 | Live Wire、Live Water、FE_RTS |
| 物資與原木牆 | Visible Loot、Log Wall |
| 室內外模型 | DGVCurtains、DGVWindows3D、WallVines3D、ViewpointLowpolyBushes、Railings3D、CeilingLights |
| 基礎場景 | 6336 3D models、ViewpointRoofs、ViewpointFences |

如果提示 **Has Lua: not checked by Viewpoint**，意思是這個元件含有 Viewpoint 沒有檢查的 Lua 腳本。**It asks for** 列出它要求的權限，**models** 是模型。沒有看到元件時先核對模組清單及本機補丁，再重新啟動。

## 第一次開遊戲

1. **主選單 → 模組**，從清單選 **TWzzz3D-SP-188-含弓弩** 或 **TWzzz3D-SP-186-無弓弩**，套用後等遊戲重新載入。兩份可一起放，玩時選一份。
2. 遇到 **ZombieBuddy** 授權，核對來源，只對信任的項目勾 **Allow**。**Trust author** 留空，勾 **Save decisions to disk**，按 **OK**。如有其他提示，出現時依序處理。
3. 若 Viewpoint 顯示橘色 **SWITCH IT AND CLOSE THE GAME**，按下後遊戲會關閉。從 Steam 重開，依提示完成設定。
4. **單人 → 自訂沙盒**，先選「啟示錄 SP」熟悉操作。想挑戰高密度殭屍選「滅絕 SP」。[查看差異](#沙盒比較)
5. 進世界後按 **O** 看立體場景，再按 **Home** 試旋轉俯視。按 **Delete** 檢查附加元件，若要浴鹽水色與稻草人，核對並啟用 **TWzzz3D 浴鹽與稻草人（TWzzz3D Bath Salts and Scarecrow）**。依提示重開。

**缺少 3D 畫面？** 清單已排好順序，先看這四項有沒有下載和啟用。

[ZombieBuddy](https://steamcommunity.com/workshop/filedetails/?id=3619862853) → [Viewpoint](https://steamcommunity.com/sharedfiles/filedetails/?id=3809306528) → [6336 物件模型包](https://steamcommunity.com/sharedfiles/filedetails/?id=3810302175) → [OldPoint](https://steamcommunity.com/sharedfiles/filedetails/?id=3815999052)

<details><summary>進階選項 · 遊戲需要更多記憶體時再看</summary>

退出遊戲，Steam 右鍵遊戲 → 管理 → 瀏覽本機檔案。用記事本開啟 `ProjectZomboid64.json`，搜尋 `-Xmx`。若原為 `-Xmx3072m`，可試 `-Xmx4096m`（4 GB）。電腦記憶體充足可試 `-Xmx8192m`（8 GB）。只改原本那一項，已設定就不用加第二行。

</details>

## 按鍵

| 按鍵 | 功能 |
| --- | --- |
| O | 原版與 3D 視角切換 |
| Shift + O | 第一／第三人稱切換。若跳出裝填器，先改掉裝填器的 O 鍵 |
| Home | 進出 OldPoint 俯視 |
| 滑鼠中鍵拖曳／滾輪 | 俯視旋轉／縮放 |
| Delete | Viewpoint 設定與附加元件 |

## 和朋友玩

這份清單以單人測試。連線前向房主確認**遊戲版本、模組版本、伺服器位址、連接埠和密碼**。先完成上面的單人測試，再從主選單選「加入」，填入房主提供的資料，依遊戲提示同步伺服器模組。多人世界由房主設定，加入者不用另開沙盒。

遇到問題請提供錯誤截圖、發生時間及當次的 `%USERPROFILE%\Zomboid\console.txt`，分享前遮掉個人資料。



## 沙盒比較

兩款皆為一天 90 分鐘，關閉殭屍重生。兩份模組清單都能搭配。

| | [滅絕 · 高密度生存](Sandbox%20Presets/滅絕SP-01高密度生存.cfg) | [啟示錄 · 自由探索](Sandbox%20Presets/啟示錄SP-02自由探索.cfg) |
| --- | --- | --- |
| 適合 | 搜刮、守據點、長期生存 | 熟悉模組、試車、建設 |
| 殭屍密度 | 開局 1.8 倍，第 28 天達 2.4 倍 | 固定 0.15 倍 |
| 水電 | 0～30 天內停水、停電 | 不會自然停水、停電 |
| 開局 | 自行探索地圖，沒有新手包 | 全圖已知，附新手包 |
| 物資 | 食物 0.4、彈藥 0.2、工具 0.4 | 食物 2、彈藥 3、工具 3 |
| 車輛 | 一般生成，需自行處理車況 | 更多車、車況較好、開啟簡易用車 |
| 房車 | 沿用模組預設 | DeadWorks 總生成率、Dale、Nomad 均設為 **1000** |

房車設定以 100 為基準。自由探索的總倍率 ×10，再乘車款倍率 ×10，兩款在適用區域的生成權重為預設的 **100 倍**。實際出現機率仍受其他車款與地點影響。

## 百科

[下載離線說明書](docs/downloads/Guide.zip)　解壓後開啟 **index.html**。可搜尋全部模組、槍械弓弩、生存與建設。

<details><summary>各下載檔包含什麼？</summary>

| 檔名 | 內容 |
| --- | --- |
| TWzzz3D-SP.zip | 兩份清單、兩個沙盒、以下三個補丁。工坊模組仍需訂閱 |
| Presets.zip | 只有兩份清單和兩個沙盒 |
| TraditionalChinese.zip | 單獨更新繁中補譯 |
| BurnDrop.zip | 單獨更新燒毀檯面物品落地修正 |
| BathWater.zip | 單獨更新立體浴缸水面 |
| Guide.zip | 離線首頁、全模組指引、兩本百科及所有下載包。解壓開啟 index.html |


</details>

## 補丁

| 個別下載 | 功能 |
| --- | --- |
| [繁體中文](docs/downloads/TraditionalChinese.zip) | 補充模組選單、物品與配方翻譯 |
| [BurnDrop](docs/downloads/BurnDrop.zip) | 修正桌面燒毀後物品浮空 |
| [BathWater](docs/downloads/BathWater.zip) | 浴缸水位與清濁，附六色浴鹽及稻草人 3D 測試元件 |

[回到下載](#下載)

