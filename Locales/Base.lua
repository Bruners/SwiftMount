local _, ns = ...

local L = {
    ADDON_NAME = "SwiftMount",
    BINDING_SUMMON = "Summon Mount / Dismount",

    -- Mount Journal buttons and tooltips
    SET_DEFAULT = "Set Default",
    CLEAR_DEFAULT = "Clear Default",
    SET_DEFAULT_TOOLTIP = "Set the selected mount as your default mount for SwiftMount.",
    CLEAR_DEFAULT_TOOLTIP = "Remove this mount as your default mount and return to random fastest mounts.",
    DEFAULT_OVERRIDE_HINT = "Use /mount random to summon a random fastest mount even when a Default Mount is set.",
    PREFER_FAVORITES_SHORT = "Prefer Favorites",
    FAVORITES_JOURNAL_HINT = "Right-click any mount in the Mount Journal and select Set Favorite to build your favorite pool.",

    KEYBIND_LABEL = "Mount Key: %s",
    KEYBIND_UNBOUND = "Not Bound",
    KEYBIND_PRESS_KEY = "Press a key... (Esc cancels)",
    KEYBIND_TOOLTIP = "Click to bind a key to SwiftMount.",
    KEYBIND_CLEAR_HINT = "Right-click to clear this keybinding.",
    KEYBIND_COMBAT_LOCKED = "Cannot change keybindings while in combat.",
    KEYBIND_BOUND_MSG = "SwiftMount key bound to %s.",
    KEYBIND_UNBOUND_MSG = "SwiftMount keybinding cleared.",
    KEYBIND_CONFLICT_MSG = "Replaced previous binding for %s.",

    -- Right-click context menu
    MENU_SET_DEFAULT = "Set as Default Mount",
    MENU_CLEAR_DEFAULT = "Clear Default Mount",

    -- Status and error messages
    ERR_IN_COMBAT = "Cannot summon a mount while in combat.",
    ERR_NO_USABLE_MOUNT = "No usable mount found.",
    ERR_OPEN_OPTIONS_COMBAT = "Cannot open addon options while in combat.",
    ERR_OPEN_JOURNAL_COMBAT = "Cannot open the Mount Journal while in combat.",
    OPTIONS_UNAVAILABLE = "Addon options are unavailable in this client state.",
    OPTIONS_BUTTON = "Options",
    OPTIONS_BUTTON_TT = "Open SwiftMount settings (unavailable in combat).",
    MSG_DEFAULT_SET = "Default mount set to %s.",
    MSG_DEFAULT_CLEARED = "Default mount cleared. Using random fastest mounts.",
    MSG_HELP = "Usage: /mount [random|clear|options|help] — Mounts default or random fastest mount, or dismounts.",

    -- Settings panel
    OPT_PREFER_FASTEST = "Prefer fastest mounts",
    OPT_PREFER_FASTEST_TT = "Choose only from mounts tied for your fastest available speed based on your riding training.",
    OPT_PREFER_FAVORITES = "Prefer favorite mounts",
    OPT_PREFER_FAVORITES_TT = "Randomly summon from your fastest usable favorite mounts in the Mount Journal (falls back to all fastest mounts if none are favorited).",
    OPT_PREFER_RARER = "Prefer rarer mounts",
    OPT_PREFER_RARER_TT = "Weight rare drops, raid, prestige, and special mounts higher than starter racial mounts during random selection (all eligible mounts can still appear).",
    OPT_ACCOUNT_DEFAULT = "Account-wide default mount",
    OPT_ACCOUNT_DEFAULT_TT = "Use the shared account-wide Default Mount on this character. Uncheck to set a character-specific default without overwriting the account default.",
    OPT_PREFER_AQUATIC = "Prefer aquatic mounts in water",
    OPT_PREFER_AQUATIC_TT = "Prefer swimming mounts when swimming on the surface (always preferred when submerged).",
    OPT_MOBILITY_FALLBACK = "Class mobility fallback",
    OPT_MOBILITY_FALLBACK_TT = "Automatically cast class mobility spells (Travel Form, Aquatic Form, Cat Form, Ghost Wolf, Aspect of the Cheetah, Sprint, or Blink) via your SwiftMount keybind when mounting is blocked indoors, while moving, or in combat. Saved per character.",
    OPT_MOUNT_JOURNAL = "Mount Journal",
    OPT_OPEN_MOUNT_JOURNAL = "Open Mount Journal",
    OPT_OPEN_MOUNT_JOURNAL_TT = "Close settings and open the Mount Journal to manage your Default Mount, Favorites, and keybind.",
}

setmetatable(L, {
    __index = function(_, key)
        return key
    end,
})

ns.L = L

-- Expose localized binding header and name globals consumed by Blizzard's Keybindings UI.
_G.BINDING_HEADER_SWIFTMOUNT = L.ADDON_NAME
_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
