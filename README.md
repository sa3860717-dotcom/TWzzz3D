# TWzzz3D ｜ Project Zomboid 單人整合包

[下載](#下載) · [檔案位置](#檔案位置) · [沙盒比較](#沙盒比較) · [百科](#百科) · [補丁](#補丁)

## 下載

[Steam 模組合集](https://steamcommunity.com/sharedfiles/filedetails?id=3867330415)　·　[兩份清單＋兩種沙盒＋三個補丁](docs/downloads/TWzzz3D-SP.zip)　·　[只下載預設](docs/downloads/Presets.zip)

點 ZIP 後選 **Download raw file**。第三方模組由 Steam 下載。

## 檔案位置

下載包已排好資料夾，解壓後把裡面的資料夾放進 `%USERPROFILE%\Zomboid\`。

| 內容 | 放置位置 |
| --- | --- |
| [模組清單](Lua/pz_modlist_settings.cfg) | `Zomboid\Lua\pz_modlist_settings.cfg` |
| [兩個沙盒](Sandbox%20Presets) | `Zomboid\Sandbox Presets\` |

兩份清單可共存，已包含載入順序。**188** 含弓弩與視角支援，**186** 無弓弩。獨立排序檔另存於 [188](orders/188/default.txt) 和 [186](orders/186/default.txt)，一般使用不必替換 default.txt。

> [!WARNING]
> 覆蓋同名檔案會取代原有內容，包含自訂模組清單與收藏。需要保留時請自行備份，或只將兩行清單加入原檔。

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

| 檔名 | 內容 |
| --- | --- |
| TWzzz3D-SP.zip | 兩份清單、兩個沙盒、以下三個補丁。工坊模組仍需訂閱 |
| Presets.zip | 只有兩份清單和兩個沙盒 |
| TraditionalChinese.zip | 單獨更新繁中補譯 |
| BurnDrop.zip | 單獨更新燒毀檯面物品落地修正 |
| BathWater.zip | 單獨更新立體浴缸水面 |
| Guide.zip | 離線首頁、全模組指引、兩本百科及上面五包。解壓開啟 index.html |


[離線網站 ZIP](docs/downloads/Guide.zip)　解壓後開啟 **index.html**，可查槍械、弓弩、水電、農業、地下室、監控與房車。

## 補丁

| 個別下載 | 功能 |
| --- | --- |
| [繁體中文](docs/downloads/TraditionalChinese.zip) | 補充模組選單、物品與配方翻譯 |
| [BurnDrop](docs/downloads/BurnDrop.zip) | 修正桌面燒毀後物品浮空 |
| [BathWater](docs/downloads/BathWater.zip) | 在 Viewpoint 顯示浴缸水位與清濁，測試版 |

[回到下載](#下載)

