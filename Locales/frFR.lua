local _, ns = ...
if GetLocale() ~= "frFR" then return end

-- AI-assisted French (frFR) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Invoquer une monture / descendre"

L.SET_DEFAULT = "Par défaut"
L.CLEAR_DEFAULT = "Retirer défaut"
L.SET_DEFAULT_TOOLTIP = "Définir la monture sélectionnée comme monture par défaut pour SwiftMount."
L.CLEAR_DEFAULT_TOOLTIP = "Retirer cette monture par défaut et revenir aux montures les plus rapides aléatoires."
L.DEFAULT_OVERRIDE_HINT = "Utilisez /mount random pour invoquer une monture rapide aléatoire même si une monture par défaut est définie."
L.PREFER_FAVORITES_SHORT = "Favoris d'abord"
L.FAVORITES_JOURNAL_HINT = "Faites un clic droit sur une monture dans le codex des montures et choisissez Définir comme favorite pour créer votre sélection."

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
L.ERR_OPEN_OPTIONS_COMBAT = "Impossible d'ouvrir les options de l'addon en combat."
L.ERR_OPEN_JOURNAL_COMBAT = "Impossible d'ouvrir le codex des montures en combat."
L.OPTIONS_UNAVAILABLE = "Les options de l'addon ne sont pas disponibles dans cet état du client."
L.OPTIONS_BUTTON = "Options"
L.OPTIONS_BUTTON_TT = "Ouvrir les paramètres de SwiftMount (indisponible en combat)."
L.MSG_DEFAULT_SET = "Monture par défaut définie sur %s."
L.MSG_DEFAULT_CLEARED = "Monture par défaut retirée. Utilisation des montures les plus rapides aléatoires."
L.MSG_HELP = "Utilisation : /mount [random|clear|options|help] — Invoque la monture par défaut ou la plus rapide aléatoire, ou descend."

L.OPT_PREFER_FASTEST = "Privilégier les montures les plus rapides"
L.OPT_PREFER_FASTEST_TT = "Choisit uniquement parmi les montures les plus rapides selon votre compétence de monte."
L.OPT_PREFER_FAVORITES = "Privilégier les montures favorites"
L.OPT_PREFER_FAVORITES_TT = "Invoque aléatoirement parmi vos montures favorites les plus rapides et utilisables (utilise toutes les montures si aucun favori)."
L.OPT_PREFER_RARER = "Privilégier les montures rares"
L.OPT_PREFER_RARER_TT = "Donne un poids plus élevé aux montures rares, de raid, de prestige et spéciales par rapport aux montures raciales de départ (toutes restent possibles)."
L.OPT_ACCOUNT_DEFAULT = "Monture par défaut du compte"
L.OPT_ACCOUNT_DEFAULT_TT = "Utiliser la monture par défaut partagée du compte sur ce personnage. Décochez pour définir une monture propre à ce personnage sans écraser celle du compte."
L.OPT_PREFER_AQUATIC = "Privilégier les montures aquatiques dans l'eau"
L.OPT_PREFER_AQUATIC_TT = "Privilégie les montures aquatiques en nageant à la surface (toujours privilégiées sous l'eau)."
L.OPT_MOBILITY_FALLBACK = "Sort de mobilité de secours"
L.OPT_MOBILITY_FALLBACK_TT = "Lance automatiquement vos sorts de mobilité de classe (Forme de voyage, Forme aquatique, Forme de félin, Loup fantôme, Aspect du guépard, Sprint ou Transfert) via votre touche SwiftMount lorsque la monture est bloquée en intérieur, en mouvement ou en combat. Sauvegardé par personnage."
L.OPT_MOUNT_JOURNAL = "Codex des montures"
L.OPT_OPEN_MOUNT_JOURNAL = "Ouvrir le codex des montures"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "Ferme les paramètres et ouvre le codex des montures pour gérer votre monture par défaut, vos favoris et votre raccourci."

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
