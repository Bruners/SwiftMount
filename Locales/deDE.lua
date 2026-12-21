local _, ns = ...
if GetLocale() ~= "deDE" then return end

-- AI-assisted German (deDE) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Reittier rufen / absteigen"

L.SET_DEFAULT = "Als Standard"
L.CLEAR_DEFAULT = "Standard löschen"
L.SET_DEFAULT_TOOLTIP = "Das ausgewählte Reittier als Standardreittier für SwiftMount festlegen."
L.CLEAR_DEFAULT_TOOLTIP = "Dieses Reittier als Standard entfernen und wieder zufällige schnellste Reittiere nutzen."
L.DEFAULT_OVERRIDE_HINT = "Umschalt beim Tastendruck halten oder /mount random nutzen, um ein zufälliges schnellstes Reittier zu rufen."
L.DEFAULT_BADGE_TOOLTIP = "SwiftMount-Standardreittier"

L.KEYBIND_LABEL = "Reittier-Taste: %s"
L.KEYBIND_UNBOUND = "Nicht belegt"
L.KEYBIND_PRESS_KEY = "Taste drücken... (Esc: Abbruch)"
L.KEYBIND_TOOLTIP = "Klicken, um eine Taste für SwiftMount zuzuweisen."
L.KEYBIND_CLEAR_HINT = "Rechtsklick, um diese Tastenbelegung zu löschen."
L.KEYBIND_COMBAT_LOCKED = "Tastenbelegungen können im Kampf nicht geändert werden."
L.KEYBIND_BOUND_MSG = "SwiftMount-Taste auf %s gelegt."
L.KEYBIND_UNBOUND_MSG = "SwiftMount-Tastenbelegung gelöscht."
L.KEYBIND_CONFLICT_MSG = "Vorherige Belegung für %s ersetzt."

L.MENU_SET_DEFAULT = "Als Standardreittier festlegen"
L.MENU_CLEAR_DEFAULT = "Standardreittier entfernen"

L.ERR_IN_COMBAT = "Im Kampf kann kein Reittier gerufen werden."
L.ERR_NO_USABLE_MOUNT = "Kein nutzbares Reittier gefunden."
L.ERR_FLYING_PROTECTED = "Absteigen im Flug blockiert (Sicheres Absteigen im Flug ist aktiv)."
L.ERR_OPEN_OPTIONS_COMBAT = "Addon-Optionen können im Kampf nicht geöffnet werden."
L.OPTIONS_UNAVAILABLE = "Addon-Optionen sind in diesem Client-Zustand nicht verfügbar."
L.MSG_DEFAULT_SET = "Standardreittier auf %s festgelegt."
L.MSG_DEFAULT_CLEARED = "Standardreittier entfernt. Es werden zufällige schnellste Reittiere genutzt."
L.MSG_HELP = "Verwendung: /mount [random|clear|options|help] — Ruft das Standard- oder ein zufälliges schnellstes Reittier oder steigt ab. Umschalt halten für zufällig."

L.OPT_PREFER_FASTEST = "Schnellste Reittiere bevorzugen"
L.OPT_PREFER_FASTEST_TT = "Nur aus Reittieren mit der höchsten Geschwindigkeit entsprechend deiner Reitfertigkeit wählen."
L.OPT_ACCOUNT_DEFAULT = "Accountweites Standardreittier"
L.OPT_ACCOUNT_DEFAULT_TT = "Das Standardreittier für alle Charaktere teilen statt pro Charakter zu speichern."
L.OPT_PREFER_AQUATIC = "Wasserreittiere im Wasser bevorzugen"
L.OPT_PREFER_AQUATIC_TT = "Beim Schwimmen an der Oberfläche Wasserreittiere bevorzugen (unter Wasser immer)."
L.OPT_SAFE_FLYING_DISMOUNT = "Sicheres Absteigen im Flug"
L.OPT_SAFE_FLYING_DISMOUNT_TT = "Verhindert das Absteigen in der Luft über die SwiftMount-Taste und /mount."

_G.BINDING_NAME_SWIFTMOUNT_SUMMON = L.BINDING_SUMMON
