local _, ns = ...
if GetLocale() ~= "zhCN" then return end

-- AI-assisted Simplified Chinese (zhCN) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "召唤坐骑 / 下来"

L.SET_DEFAULT = "设为默认"
L.CLEAR_DEFAULT = "清除默认"
L.SET_DEFAULT_TOOLTIP = "将所选坐骑设为 SwiftMount 的默认坐骑。"
L.CLEAR_DEFAULT_TOOLTIP = "取消此坐骑的默认设置，恢复随机召唤最快坐骑。"
L.DEFAULT_OVERRIDE_HINT = "按下快捷键时按住 Shift 或输入 /mount random 可随机召唤最快坐骑。"
L.DEFAULT_BADGE_TOOLTIP = "SwiftMount 默认坐骑"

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
L.ERR_FLYING_PROTECTED = "飞行时已阻止下坐骑（已启用安全飞行下坐骑）。"
L.ERR_OPEN_OPTIONS_COMBAT = "战斗中无法打开插件选项。"
L.OPTIONS_UNAVAILABLE = "当前客户端状态下插件选项不可用。"
L.MSG_DEFAULT_SET = "默认坐骑已设为 %s。"
L.MSG_DEFAULT_CLEARED = "默认坐骑已清除，正在使用随机最快坐骑。"
L.MSG_HELP = "用法: /mount [random|clear|options|help] — 召唤默认或随机最快坐骑，或下坐骑。按住 Shift 可强制随机。"

L.OPT_PREFER_FASTEST = "优先选择最快坐骑"
L.OPT_PREFER_FASTEST_TT = "仅从符合你当前骑术等级的最快坐骑中随机选择。"
L.OPT_ACCOUNT_DEFAULT = "账号共用默认坐骑"
L.OPT_ACCOUNT_DEFAULT_TT = "在所有角色间共享默认坐骑，而不是按角色单独保存。"
L.OPT_PREFER_AQUATIC = "水中优先水生坐骑"
L.OPT_PREFER_AQUATIC_TT = "在水面游泳时优先选择水生坐骑（水下始终优先）。"
L.OPT_SAFE_FLYING_DISMOUNT = "安全飞行下坐骑"
L.OPT_SAFE_FLYING_DISMOUNT_TT = "防止在空中误按 SwiftMount 快捷键或 /mount 而摔落。"

_G.BINDING_NAME_SWIFTMOUNT_SUMMON = L.BINDING_SUMMON
