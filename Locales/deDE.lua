local _, ns = ...
if GetLocale() ~= "deDE" then return end

-- AI-assisted German (deDE) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Reittier rufen / absteigen"

L.SET_DEFAULT = "Als Standard"
L.CLEAR_DEFAULT = "Standard löschen"
L.SET_DEFAULT_TOOLTIP = "Das ausgewählte Reittier als Standardreittier für SwiftMount festlegen."
L.CLEAR_DEFAULT_TOOLTIP = "Dieses Reittier als Standard entfernen und wieder zufällige schnellste Reittiere nutzen."
L.DEFAULT_OVERRIDE_HINT = "Nutze /mount random, um auch mit festgelegtem Standardreittier ein zufälliges schnellstes Reittier zu rufen."
L.PREFER_FAVORITES_SHORT = "Favoriten bevorzugen"
L.FAVORITES_JOURNAL_HINT = "Rechtsklick auf ein Reittier im Reittierführer und „Als Favorit festlegen“ wählen, um deine Favoritenauswahl aufzubauen."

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
L.ERR_OPEN_OPTIONS_COMBAT = "Addon-Optionen können im Kampf nicht geöffnet werden."
L.ERR_OPEN_JOURNAL_COMBAT = "Der Reittierführer kann im Kampf nicht geöffnet werden."
L.OPTIONS_UNAVAILABLE = "Addon-Optionen sind in diesem Client-Zustand nicht verfügbar."
L.OPTIONS_BUTTON = "Optionen"
L.OPTIONS_BUTTON_TT = "SwiftMount-Einstellungen öffnen (im Kampf nicht verfügbar)."
L.MSG_DEFAULT_SET = "Standardreittier auf %s festgelegt."
L.MSG_DEFAULT_CLEARED = "Standardreittier entfernt. Es werden zufällige schnellste Reittiere genutzt."
L.MSG_HELP = "Verwendung: /mount [random|clear|options|help] — Ruft das Standard- oder ein zufälliges schnellstes Reittier oder steigt ab."

L.OPT_PREFER_FASTEST = "Schnellste Reittiere bevorzugen"
L.OPT_PREFER_FASTEST_TT = "Nur aus Reittieren mit der höchsten Geschwindigkeit entsprechend deiner Reitfertigkeit wählen."
L.OPT_PREFER_FAVORITES = "Favorisierte Reittiere bevorzugen"
L.OPT_PREFER_FAVORITES_TT = "Wählt zufällig aus deinen schnellsten nutzbaren Favoriten im Reittierführer (fällt auf alle schnellsten Reittiere zurück, falls keine markiert sind)."
L.OPT_PREFER_RARER = "Seltenere Reittiere bevorzugen"
L.OPT_PREFER_RARER_TT = "Gewichtet seltene Beute-, Schlachtzugs-, Prestige- und Spezialreittiere bei der Zufallsauswahl höher als gewöhnliche Volksreittiere (alle bleiben möglich)."
L.OPT_ACCOUNT_DEFAULT = "Accountweites Standardreittier"
L.OPT_ACCOUNT_DEFAULT_TT = "Das gemeinsame accountweite Standardreittier auf diesem Charakter nutzen. Abwählen, um ein eigenes Standardreittier festzulegen, ohne das accountweite zu überschreiben."
L.OPT_PREFER_AQUATIC = "Wasserreittiere im Wasser bevorzugen"
L.OPT_PREFER_AQUATIC_TT = "Beim Schwimmen an der Oberfläche Wasserreittiere bevorzugen (unter Wasser immer)."
L.OPT_MOBILITY_FALLBACK = "Klassen-Bewegungszauber als Fallback"
L.OPT_MOBILITY_FALLBACK_TT = "Wirkt über deine SwiftMount-Taste automatisch Klassen-Bewegungszauber (Reisegestalt, Wassergestalt, Katzengestalt, Geisterwolf, Aspekt des Geparden, Sprinten oder Blinzeln), wenn das Aufsitzen in Innenräumen, in Bewegung oder im Kampf blockiert ist. Pro Charakter gespeichert."
L.OPT_MOUNT_JOURNAL = "Reittierführer"
L.OPT_OPEN_MOUNT_JOURNAL = "Reittierführer öffnen"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "Einstellungen schließen und den Reittierführer öffnen, um Standardreittier, Favoriten und Tastenbelegung zu verwalten."

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
