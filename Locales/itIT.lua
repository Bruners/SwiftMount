local _, ns = ...
if GetLocale() ~= "itIT" then return end

-- AI-assisted Italian (itIT) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Evoca cavalcatura / scendi"

L.SET_DEFAULT = "Predefinita"
L.CLEAR_DEFAULT = "Rimuovi predef."
L.SET_DEFAULT_TOOLTIP = "Imposta la cavalcatura selezionata come predefinita per SwiftMount."
L.CLEAR_DEFAULT_TOOLTIP = "Rimuove questa cavalcatura predefinita e torna alle cavalcature più veloci casuali."
L.DEFAULT_OVERRIDE_HINT = "Tieni premuto Maiusc con il tasto assegnato o usa /mount random per evocare una cavalcatura veloce casuale."
L.DEFAULT_BADGE_TOOLTIP = "Cavalcatura predefinita di SwiftMount"

L.KEYBIND_LABEL = "Tasto: %s"
L.KEYBIND_UNBOUND = "Non assegnato"
L.KEYBIND_PRESS_KEY = "Premi un tasto... (Esc annulla)"
L.KEYBIND_TOOLTIP = "Clicca per assegnare un tasto a SwiftMount."
L.KEYBIND_CLEAR_HINT = "Clic destro per rimuovere questa assegnazione."
L.KEYBIND_COMBAT_LOCKED = "Impossibile cambiare i tasti in combattimento."
L.KEYBIND_BOUND_MSG = "Tasto di SwiftMount assegnato a %s."
L.KEYBIND_UNBOUND_MSG = "Assegnazione tasto di SwiftMount rimossa."
L.KEYBIND_CONFLICT_MSG = "Assegnazione precedente sostituita per %s."

L.MENU_SET_DEFAULT = "Imposta come predefinita"
L.MENU_CLEAR_DEFAULT = "Rimuovi cavalcatura predefinita"

L.ERR_IN_COMBAT = "Impossibile evocare una cavalcatura in combattimento."
L.ERR_NO_USABLE_MOUNT = "Nessuna cavalcatura utilizzabile trovata."
L.ERR_FLYING_PROTECTED = "Discesa bloccata in volo (Discesa sicura in volo è attiva)."
L.ERR_OPEN_OPTIONS_COMBAT = "Impossibile aprire le opzioni dell'addon in combattimento."
L.OPTIONS_UNAVAILABLE = "Le opzioni dell'addon non sono disponibili in questo stato del client."
L.MSG_DEFAULT_SET = "Cavalcatura predefinita impostata su %s."
L.MSG_DEFAULT_CLEARED = "Cavalcatura predefinita rimossa. Uso delle cavalcature più veloci casuali."
L.MSG_HELP = "Uso: /mount [random|clear|options|help] — Evoca la cavalcatura predefinita o la più veloce casuale, o scende. Tieni Maiusc per casuale."

L.OPT_PREFER_FASTEST = "Preferisci le cavalcature più veloci"
L.OPT_PREFER_FASTEST_TT = "Sceglie solo tra le cavalcature più veloci disponibili in base alla tua abilità in sella."
L.OPT_ACCOUNT_DEFAULT = "Cavalcatura predefinita per account"
L.OPT_ACCOUNT_DEFAULT_TT = "Condivide la cavalcatura predefinita tra tutti i personaggi invece di salvarla per personaggio."
L.OPT_PREFER_AQUATIC = "Preferisci cavalcature acquatiche in acqua"
L.OPT_PREFER_AQUATIC_TT = "Preferisce cavalcature acquatiche nuotando in superficie (sempre preferite sott'acqua)."
L.OPT_SAFE_FLYING_DISMOUNT = "Discesa sicura in volo"
L.OPT_SAFE_FLYING_DISMOUNT_TT = "Impedisce al tasto di SwiftMount e a /mount di farti scendere mentre sei in aria."

_G.BINDING_NAME_SWIFTMOUNT_SUMMON = L.BINDING_SUMMON
