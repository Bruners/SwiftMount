local _, ns = ...
if GetLocale() ~= "koKR" then return end

-- AI-assisted Korean (koKR) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "탈것 소환 / 내리기"

L.SET_DEFAULT = "기본 설정"
L.CLEAR_DEFAULT = "기본 해제"
L.SET_DEFAULT_TOOLTIP = "선택한 탈것을 SwiftMount의 기본 탈것으로 설정합니다."
L.CLEAR_DEFAULT_TOOLTIP = "이 탈것을 기본 탈것에서 해제하고 가장 빠른 무작위 탈것으로 되돌립니다."
L.DEFAULT_OVERRIDE_HINT = "기본 탈것이 설정되어 있어도 /mount random을 입력하면 가장 빠른 무작위 탈것을 소환합니다."
L.PREFER_FAVORITES_SHORT = "즐겨찾기 우선"
L.FAVORITES_JOURNAL_HINT = "탈것 도감에서 탈것을 우클릭하고 즐겨찾기 설정을 선택해 목록을 구성하세요."

L.KEYBIND_LABEL = "단축키: %s"
L.KEYBIND_UNBOUND = "지정되지 않음"
L.KEYBIND_PRESS_KEY = "키를 누르세요... (Esc 취소)"
L.KEYBIND_TOOLTIP = "클릭하여 SwiftMount 단축키를 지정합니다."
L.KEYBIND_CLEAR_HINT = "우클릭하여 이 단축키를 지웁니다."
L.KEYBIND_COMBAT_LOCKED = "전투 중에는 단축키를 변경할 수 없습니다."
L.KEYBIND_BOUND_MSG = "SwiftMount 단축키가 %s(으)로 지정되었습니다."
L.KEYBIND_UNBOUND_MSG = "SwiftMount 단축키가 지워졌습니다."
L.KEYBIND_CONFLICT_MSG = "기존 %s 단축키를 대체했습니다."

L.MENU_SET_DEFAULT = "기본 탈것으로 설정"
L.MENU_CLEAR_DEFAULT = "기본 탈것 해제"

L.ERR_IN_COMBAT = "전투 중에는 탈것을 소환할 수 없습니다."
L.ERR_NO_USABLE_MOUNT = "사용할 수 있는 탈것을 찾을 수 없습니다."
L.ERR_OPEN_OPTIONS_COMBAT = "전투 중에는 애드온 설정을 열 수 없습니다."
L.ERR_OPEN_JOURNAL_COMBAT = "전투 중에는 탈것 도감을 열 수 없습니다."
L.OPTIONS_UNAVAILABLE = "현재 클라이언트 상태에서는 애드온 설정을 사용할 수 없습니다."
L.OPTIONS_BUTTON = "설정"
L.OPTIONS_BUTTON_TT = "SwiftMount 설정 열기 (전투 중에는 사용할 수 없음)."
L.MSG_DEFAULT_SET = "기본 탈것이 %s(으)로 설정되었습니다."
L.MSG_DEFAULT_CLEARED = "기본 탈것이 해제되었습니다. 가장 빠른 무작위 탈것을 사용합니다."
L.MSG_HELP = "사용법: /mount [random|clear|options|help] — 기본 또는 가장 빠른 무작위 탈것을 소환하거나 내립니다."

L.OPT_PREFER_FASTEST = "가장 빠른 탈것 우선"
L.OPT_PREFER_FASTEST_TT = "현재 탑승 숙련도에서 가장 빠른 탈것들 중에서만 선택합니다."
L.OPT_PREFER_FAVORITES = "즐겨찾기 탈것 우선"
L.OPT_PREFER_FAVORITES_TT = "탈것 도감에서 즐겨찾기한 탈것 중 가장 빠르고 사용 가능한 탈것을 무작위로 소환합니다 (즐겨찾기가 없으면 전체에서 선택)."
L.OPT_PREFER_RARER = "희귀 탈것 우선"
L.OPT_PREFER_RARER_TT = "무작위 선택 시 희귀 드롭, 공격대, 명예 및 특별 탈것에 기본 종족 탈것보다 높은 가중치를 부여합니다 (모든 탈것이 나올 수 있습니다)."
L.OPT_ACCOUNT_DEFAULT = "계정 공용 기본 탈것"
L.OPT_ACCOUNT_DEFAULT_TT = "이 캐릭터에서 계정 공용 기본 탈것을 사용합니다. 해제하면 계정 기본값을 덮어쓰지 않고 캐릭터별 기본 탈것을 설정할 수 있습니다."
L.OPT_PREFER_AQUATIC = "물에서 수중 탈것 우선"
L.OPT_PREFER_AQUATIC_TT = "수면에서 헤엄칠 때 수중 탈것을 우선합니다 (잠수 시에는 항상 우선)."
L.OPT_MOBILITY_FALLBACK = "직업 이동기 자동 대체"
L.OPT_MOBILITY_FALLBACK_TT = "실내, 이동 중 또는 전투 중 탈것 소환이 불가능할 때 SwiftMount 단축키로 직업 이동기(여행 변신, 바다표범 변신, 표범 변신, 늑대 정령, 치타의 상, 전력 질주, 점멸)를 자동 시전합니다. 캐릭터별로 저장됩니다."
L.OPT_MOUNT_JOURNAL = "탈것 도감"
L.OPT_OPEN_MOUNT_JOURNAL = "탈것 도감 열기"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "설정을 닫고 탈것 도감을 열어 기본 탈것, 즐겨찾기, 단축키를 관리합니다."

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
