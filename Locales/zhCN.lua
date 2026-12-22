local _, ns = ...
if GetLocale() ~= "zhCN" then return end

-- AI-assisted Simplified Chinese (zhCN) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "召唤坐骑 / 下来"

L.SET_DEFAULT = "设为默认"
L.CLEAR_DEFAULT = "清除默认"
L.SET_DEFAULT_TOOLTIP = "将所选坐骑设为 SwiftMount 的默认坐骑。"
L.CLEAR_DEFAULT_TOOLTIP = "取消此坐骑的默认设置，恢复随机召唤最快坐骑。"
L.DEFAULT_OVERRIDE_HINT = "即使已设置默认坐骑，也可以输入 /mount random 随机召唤最快坐骑。"
L.PREFER_FAVORITES_SHORT = "优先偏好"
L.FAVORITES_JOURNAL_HINT = "在坐骑日志中右键点击任意坐骑并选择设为偏好，即可创建你的偏好坐骑列表。"

L.KEYBIND_LABEL = "快捷键: %s"
L.KEYBIND_UNBOUND = "未绑定"
L.KEYBIND_PRESS_KEY = "请按键... (Esc 取消)"
L.KEYBIND_TOOLTIP = "点击为 SwiftMount 绑定快捷键。"
L.KEYBIND_CLEAR_HINT = "右键点击以清除此快捷键。"
L.KEYBIND_COMBAT_LOCKED = "战斗中无法更改快捷键。"
L.KEYBIND_BOUND_MSG = "SwiftMount 快捷键已绑定为 %s。"
L.KEYBIND_UNBOUND_MSG = "SwiftMount 快捷键已清除。"
L.KEYBIND_CONFLICT_MSG = "已替换 %s 的原有快捷键。"

L.MENU_SET_DEFAULT = "设为默认坐骑"
L.MENU_CLEAR_DEFAULT = "清除默认坐骑"

L.ERR_IN_COMBAT = "战斗中无法召唤坐骑。"
L.ERR_NO_USABLE_MOUNT = "未找到可用的坐骑。"
L.ERR_OPEN_OPTIONS_COMBAT = "战斗中无法打开插件选项。"
L.ERR_OPEN_JOURNAL_COMBAT = "战斗中无法打开坐骑日志。"
L.OPTIONS_UNAVAILABLE = "当前客户端状态下插件选项不可用。"
L.OPTIONS_BUTTON = "选项"
L.OPTIONS_BUTTON_TT = "打开 SwiftMount 设置（战斗中不可用）。"
L.MSG_DEFAULT_SET = "默认坐骑已设为 %s。"
L.MSG_DEFAULT_CLEARED = "默认坐骑已清除，正在使用随机最快坐骑。"
L.MSG_HELP = "用法: /mount [random|clear|options|help] — 召唤默认或随机最快坐骑，或下坐骑。"

L.OPT_PREFER_FASTEST = "优先选择最快坐骑"
L.OPT_PREFER_FASTEST_TT = "仅从符合你当前骑术等级的最快坐骑中随机选择。"
L.OPT_PREFER_FAVORITES = "优先偏好坐骑"
L.OPT_PREFER_FAVORITES_TT = "随机召唤坐骑日志中最快且可用的偏好坐骑（若无可用偏好坐骑则回退到所有最快坐骑）。"
L.OPT_PREFER_RARER = "优先稀有坐骑"
L.OPT_PREFER_RARER_TT = "在随机选择时提高稀有掉落、团队副本、声望和特殊坐骑的权重，使其比初始种族坐骑更常出现（所有符合条件的坐骑仍可能出现）。"
L.OPT_ACCOUNT_DEFAULT = "账号共用默认坐骑"
L.OPT_ACCOUNT_DEFAULT_TT = "在此角色上使用账号共用的默认坐骑。取消勾选可设置角色专属默认坐骑，而不会覆盖账号默认值。"
L.OPT_PREFER_AQUATIC = "水中优先水生坐骑"
L.OPT_PREFER_AQUATIC_TT = "在水面游泳时优先选择水生坐骑（水下始终优先）。"
L.OPT_MOBILITY_FALLBACK = "职业位移技能回退"
L.OPT_MOBILITY_FALLBACK_TT = "在室内、移动中或战斗中无法上坐骑时，通过 SwiftMount 快捷键自动施放职业位移技能（旅行形态、水栖形态、猎豹形态、幽魂之狼、猎豹守护、疾跑或闪现术）。按角色保存。"
L.OPT_MOUNT_JOURNAL = "坐骑日志"
L.OPT_OPEN_MOUNT_JOURNAL = "打开坐骑日志"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "关闭设置并打开坐骑日志，以管理你的默认坐骑、偏好坐骑和快捷键。"

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
