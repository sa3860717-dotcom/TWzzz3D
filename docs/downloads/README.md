# 下載包對照

| 檔名 | 內容 |
| --- | --- |
| TWzzz3D-SP.zip | 兩份清單、兩個沙盒、以下三個補丁。工坊模組仍需訂閱 |
| Presets.zip | 只有兩份清單和兩個沙盒 |
| TraditionalChinese.zip | 單獨更新繁中補譯 |
| BurnDrop.zip | 單獨更新燒毀檯面物品落地修正 |
| BathWater.zip | 立體浴缸水面、六種浴鹽及稻草人測試元件 |
| Guide.zip | 離線首頁、全模組指引、兩本百科及所有安裝與設定包。解壓開啟 index.html |

## 可選畫面包



第一次安裝先下載 TWzzz3D-SP.zip。**以下只選一包**。Windows 桌面按右鍵 → 顯示設定 → 查看「顯示器解析度」，照建議值選。

| 螢幕解析度 | 下載並解壓縮 | 雙擊執行 |
| --- | --- | --- |
| 1920 × 1080 | [1K 全螢幕](TWzzz3D-1080p.zip) | `1-Apply-1080p.cmd` |
| 2560 × 1440 | [2K 全螢幕](TWzzz3D-1440p.zip) | `1-Apply-1440p.cmd` |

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