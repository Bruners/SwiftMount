local _, ns = ...
if GetLocale() ~= "itIT" then return end

-- AI-assisted Italian (itIT) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Evoca cavalcatura / scendi"

L.SET_DEFAULT = "Predefinita"
L.CLEAR_DEFAULT = "Rimuovi predef."
L.SET_DEFAULT_TOOLTIP = "Imposta la cavalcatura selezionata come predefinita per SwiftMount."
L.CLEAR_DEFAULT_TOOLTIP = "Rimuove questa cavalcatura predefinita e torna alle cavalcature più veloci casuali."
L.DEFAULT_OVERRIDE_HINT = "Usa /mount random per evocare una cavalcatura veloce casuale anche se è impostata una predefinita."
L.PREFER_FAVORITES_SHORT = "Preferisci preferite"
L.FAVORITES_JOURNAL_HINT = "Fai clic destro su qualsiasi cavalcatura nel Registro Cavalcature e scegli Imposta come preferita per creare il tuo gruppo."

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
L.ERR_OPEN_OPTIONS_COMBAT = "Impossibile aprire le opzioni dell'addon in combattimento."
L.ERR_OPEN_JOURNAL_COMBAT = "Impossibile aprire il Registro Cavalcature in combattimento."
L.OPTIONS_UNAVAILABLE = "Le opzioni dell'addon non sono disponibili in questo stato del client."
L.OPTIONS_BUTTON = "Opzioni"
L.OPTIONS_BUTTON_TT = "Apri le impostazioni di SwiftMount (non disponibile in combattimento)."
L.MSG_DEFAULT_SET = "Cavalcatura predefinita impostata su %s."
L.MSG_DEFAULT_CLEARED = "Cavalcatura predefinita rimossa. Uso delle cavalcature più veloci casuali."
L.MSG_HELP = "Uso: /mount [random|clear|options|help] — Evoca la cavalcatura predefinita o la più veloce casuale, o scende."

L.OPT_PREFER_FASTEST = "Preferisci le cavalcature più veloci"
L.OPT_PREFER_FASTEST_TT = "Sceglie solo tra le cavalcature più veloci disponibili in base alla tua abilità in sella."
L.OPT_PREFER_FAVORITES = "Preferisci cavalcature preferite"
L.OPT_PREFER_FAVORITES_TT = "Evoca casualmente tra le tue cavalcature preferite più veloci e utilizzabili nel Registro Cavalcature (altrimenti usa tutte le più veloci)."
L.OPT_PREFER_RARER = "Preferisci cavalcature più rare"
L.OPT_PREFER_RARER_TT = "Assegna un peso maggiore a cavalcature rare, da incursione, di prestigio e speciali rispetto a quelle razziali iniziali nella scelta casuale (tutte restano possibili)."
L.OPT_ACCOUNT_DEFAULT = "Cavalcatura predefinita per account"
L.OPT_ACCOUNT_DEFAULT_TT = "Usa la cavalcatura predefinita condivisa dell'account su questo personaggio. Deseleziona per impostarne una personale senza sovrascrivere quella dell'account."
L.OPT_PREFER_AQUATIC = "Preferisci cavalcature acquatiche in acqua"
L.OPT_PREFER_AQUATIC_TT = "Preferisce cavalcature acquatiche nuotando in superficie (sempre preferite sott'acqua)."
L.OPT_MOBILITY_FALLBACK = "Abilità di mobilità alternativa"
L.OPT_MOBILITY_FALLBACK_TT = "Lancia automaticamente incantesimi di mobilità di classe (Forma di Viaggio, Forma Acquatica, Forma Felina, Lupo Spettrale, Aspetto del Ghepardo, Scatto o Traslazione) tramite il tasto SwiftMount quando non puoi cavalcare al chiuso, in movimento o in combattimento. Salvato per personaggio."
L.OPT_MOUNT_JOURNAL = "Registro Cavalcature"
L.OPT_OPEN_MOUNT_JOURNAL = "Apri Registro Cavalcature"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "Chiude le impostazioni e apre il Registro Cavalcature per gestire la cavalcatura predefinita, le preferite e il tasto."

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
