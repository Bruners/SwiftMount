local _, ns = ...
if GetLocale() ~= "zhTW" then return end

-- AI-assisted Traditional Chinese (zhTW) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "召喚坐騎 / 下馬"

L.SET_DEFAULT = "設為預設"
L.CLEAR_DEFAULT = "清除預設"
L.SET_DEFAULT_TOOLTIP = "將所選坐騎設為 SwiftMount 的預設坐騎。"
L.CLEAR_DEFAULT_TOOLTIP = "取消此坐騎的預設設定，恢復隨機召喚最快坐騎。"
L.DEFAULT_OVERRIDE_HINT = "即使已設定預設坐騎，也可以輸入 /mount random 隨機召喚最快坐騎。"
L.PREFER_FAVORITES_SHORT = "優先最愛"
L.FAVORITES_JOURNAL_HINT = "在坐騎日誌中右鍵點擊任意坐騎並選擇設為最愛，即可建立你的最愛坐騎清單。"

L.KEYBIND_LABEL = "快捷鍵: %s"
L.KEYBIND_UNBOUND = "未綁定"
L.KEYBIND_PRESS_KEY = "請按鍵... (Esc 取消)"
L.KEYBIND_TOOLTIP = "點擊為 SwiftMount 綁定快捷鍵。"
L.KEYBIND_CLEAR_HINT = "右鍵點擊以清除此快捷鍵。"
L.KEYBIND_COMBAT_LOCKED = "戰鬥中無法變更快捷鍵。"
L.KEYBIND_BOUND_MSG = "SwiftMount 快捷鍵已綁定為 %s。"
L.KEYBIND_UNBOUND_MSG = "SwiftMount 快捷鍵已清除。"
L.KEYBIND_CONFLICT_MSG = "已取代 %s 的原有快捷鍵。"

L.MENU_SET_DEFAULT = "設為預設坐騎"
L.MENU_CLEAR_DEFAULT = "清除預設坐騎"

L.ERR_IN_COMBAT = "戰鬥中無法召喚坐騎。"
L.ERR_NO_USABLE_MOUNT = "找不到可用的坐騎。"
L.ERR_OPEN_OPTIONS_COMBAT = "戰鬥中無法開啟插件選項。"
L.ERR_OPEN_JOURNAL_COMBAT = "戰鬥中無法開啟坐騎日誌。"
L.OPTIONS_UNAVAILABLE = "目前用戶端狀態下插件選項不可用。"
L.OPTIONS_BUTTON = "選項"
L.OPTIONS_BUTTON_TT = "開啟 SwiftMount 設定（戰鬥中無法使用）。"
L.MSG_DEFAULT_SET = "預設坐騎已設為 %s。"
L.MSG_DEFAULT_CLEARED = "預設坐騎已清除，正在使用隨機最快坐騎。"
L.MSG_HELP = "用法: /mount [random|clear|options|help] — 召喚預設或隨機最快坐騎，或下坐騎。"

L.OPT_PREFER_FASTEST = "優先選擇最快坐騎"
L.OPT_PREFER_FASTEST_TT = "僅從符合你目前騎術等級的最快坐騎中隨機選擇。"
L.OPT_PREFER_FAVORITES = "優先最愛坐騎"
L.OPT_PREFER_FAVORITES_TT = "隨機召喚坐騎日誌中最快且可用的最愛坐騎（若無可用最愛坐騎則回退至所有最快坐騎）。"
L.OPT_PREFER_RARER = "優先稀有坐騎"
L.OPT_PREFER_RARER_TT = "在隨機選擇時提高稀有掉落、團隊副本、聲望與特殊坐騎的權重，使其比初始種族坐騎更常出現（所有符合條件的坐騎仍可能出現）。"
L.OPT_ACCOUNT_DEFAULT = "帳號共用預設坐騎"
L.OPT_ACCOUNT_DEFAULT_TT = "在此角色上使用帳號共用的預設坐騎。取消勾選可設定角色專屬預設坐騎，而不會覆蓋帳號預設值。"
L.OPT_PREFER_AQUATIC = "水中優先水生坐騎"
L.OPT_PREFER_AQUATIC_TT = "在水面游泳時優先選擇水生坐騎（水下始終優先）。"
L.OPT_MOBILITY_FALLBACK = "職業位移技能備援"
L.OPT_MOBILITY_FALLBACK_TT = "在室內、移動中或戰鬥中無法上坐騎時，透過 SwiftMount 快捷鍵自動施放職業位移技能（旅行形態、水棲形態、獵豹形態、鬼魂之狼、獵豹守護、疾跑或閃現術）。依角色儲存。"
L.OPT_MOUNT_JOURNAL = "坐騎日誌"
L.OPT_OPEN_MOUNT_JOURNAL = "開啟坐騎日誌"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "關閉設定並開啟坐騎日誌，以管理你的預設坐騎、最愛坐騎與快捷鍵。"

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
