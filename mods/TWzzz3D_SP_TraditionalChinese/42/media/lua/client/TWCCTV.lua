local function translate()
    if Translator.getLanguage():name()~="CH" or not CCTV_i18n then return end
    local t=CCTV_i18n
    t.NEXT_CAMERA="下一支 >"
    t.PREV_CAMERA="< 上一支"
    t.DISCONNECT_FROM_CCTV="結束監看"
    t.SIGNAL="訊號"
    t.CAMERA="鏡頭"
    t.ERROR_NOT_FOUND="沒有訊號，找不到已安裝的攝影機"
    t.CONNECT_TO_CCTV="連接監視攝影機（直連 15 格）"
    t.OUT_OF_RANGE="找不到鏡頭。請在電視 15 格內安裝攝影機，或加裝中繼器。"
    t.CAMERA_WAS_PLANTED="安裝成功！到附近電視右鍵連線。鏡頭座標"
    t.REPEATER_WAS_PLANTED="訊號中繼器已安裝"
    t.SETUP_CAMERA="安裝監視攝影機（先站到緊貼牆面的格子）"
    t.SETUP_REPEATER="在腳下安裝訊號中繼器"
    t.CAMERA_NEEDS_WALL="請站在緊貼實牆的格子，再右鍵物品選安裝。"
    t.CAMERA_TOO_CLOSE="距離其他攝影機太近，請至少相隔 5 格。"
end
Events.OnGameStart.Add(translate)

