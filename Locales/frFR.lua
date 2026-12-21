local _, ns = ...
if GetLocale() ~= "frFR" then return end

-- AI-assisted French (frFR) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Invoquer une monture / descendre"

L.SET_DEFAULT = "Par défaut"
L.CLEAR_DEFAULT = "Retirer défaut"
L.SET_DEFAULT_TOOLTIP = "Définir la monture sélectionnée comme monture par défaut pour SwiftMount."
L.CLEAR_DEFAULT_TOOLTIP = "Retirer cette monture par défaut et revenir aux montures les plus rapides aléatoires."
L.DEFAULT_OVERRIDE_HINT = "Maintenez Maj en appuyant sur votre raccourci ou utilisez /mount random pour invoquer une monture rapide aléatoire."
L.DEFAULT_BADGE_TOOLTIP = "Monture par défaut SwiftMount"

L.KEYBIND_LABEL = "Touche : %s"
L.KEYBIND_UNBOUND = "Non lié"
L.KEYBIND_PRESS_KEY = "Appuyez... (Échap annule)"
L.KEYBIND_TOOLTIP = "Cliquez pour assigner une touche à SwiftMount."
L.KEYBIND_CLEAR_HINT = "Clic droit pour effacer ce raccourci."
L.KEYBIND_COMBAT_LOCKED = "Impossible de modifier les raccourcis en combat."
L.KEYBIND_BOUND_MSG = "Touche SwiftMount liée à %s."
L.KEYBIND_UNBOUND_MSG = "Raccourci SwiftMount effacé."
L.KEYBIND_CONFLICT_MSG = "Raccourci précédent remplacé pour %s."

L.MENU_SET_DEFAULT = "Définir comme monture par défaut"
L.MENU_CLEAR_DEFAULT = "Retirer la monture par défaut"

L.ERR_IN_COMBAT = "Impossible d'invoquer une monture en combat."
L.ERR_NO_USABLE_MOUNT = "Aucune monture utilisable trouvée."
L.ERR_FLYING_PROTECTED = "Descente bloquée en vol (Descente sécurisée en vol est activée)."
L.ERR_OPEN_OPTIONS_COMBAT = "Impossible d'ouvrir les options de l'addon en combat."
L.OPTIONS_UNAVAILABLE = "Les options de l'addon ne sont pas disponibles dans cet état du client."
L.MSG_DEFAULT_SET = "Monture par défaut définie sur %s."
L.MSG_DEFAULT_CLEARED = "Monture par défaut retirée. Utilisation des montures les plus rapides aléatoires."
L.MSG_HELP = "Utilisation : /mount [random|clear|options|help] — Invoque la monture par défaut ou la plus rapide aléatoire, ou descend. Maintenez Maj pour aléatoire."

L.OPT_PREFER_FASTEST = "Privilégier les montures les plus rapides"
L.OPT_PREFER_FASTEST_TT = "Choisit uniquement parmi les montures les plus rapides selon votre compétence de monte."
L.OPT_ACCOUNT_DEFAULT = "Monture par défaut du compte"
L.OPT_ACCOUNT_DEFAULT_TT = "Partage votre monture par défaut entre tous vos personnages au lieu de la sauvegarder par personnage."
L.OPT_PREFER_AQUATIC = "Privilégier les montures aquatiques dans l'eau"
L.OPT_PREFER_AQUATIC_TT = "Privilégie les montures aquatiques en nageant à la surface (toujours privilégiées sous l'eau)."
L.OPT_SAFE_FLYING_DISMOUNT = "Descente sécurisée en vol"
L.OPT_SAFE_FLYING_DISMOUNT_TT = "Empêche votre raccourci SwiftMount et /mount de vous faire descendre en vol."

_G.BINDING_NAME_SWIFTMOUNT_SUMMON = L.BINDING_SUMMON
