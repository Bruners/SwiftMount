local _, ns = ...
if GetLocale() ~= "ptBR" then return end

-- AI-assisted Brazilian Portuguese (ptBR) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Evocar montaria / desmontar"

L.SET_DEFAULT = "Definir padrão"
L.CLEAR_DEFAULT = "Limpar padrão"
L.SET_DEFAULT_TOOLTIP = "Define a montaria selecionada como padrão no SwiftMount."
L.CLEAR_DEFAULT_TOOLTIP = "Remove esta montaria como padrão e volta a usar montarias mais rápidas aleatórias."
L.DEFAULT_OVERRIDE_HINT = "Use /mount random para evocar uma montaria rápida aleatória mesmo com uma montaria padrão definida."
L.PREFER_FAVORITES_SHORT = "Preferir favoritas"
L.FAVORITES_JOURNAL_HINT = "Clique com o botão direito em qualquer montaria no Guia de Montarias e selecione Favoritar para montar sua lista."

L.KEYBIND_LABEL = "Atalho: %s"
L.KEYBIND_UNBOUND = "Não vinculado"
L.KEYBIND_PRESS_KEY = "Pressione... (Esc cancela)"
L.KEYBIND_TOOLTIP = "Clique para vincular uma tecla ao SwiftMount."
L.KEYBIND_CLEAR_HINT = "Clique com o botão direito para limpar este atalho."
L.KEYBIND_COMBAT_LOCKED = "Não é possível alterar atalhos em combate."
L.KEYBIND_BOUND_MSG = "Tecla do SwiftMount vinculada a %s."
L.KEYBIND_UNBOUND_MSG = "Atalho do SwiftMount limpo."
L.KEYBIND_CONFLICT_MSG = "Substituiu o atalho anterior de %s."

L.MENU_SET_DEFAULT = "Definir como montaria padrão"
L.MENU_CLEAR_DEFAULT = "Limpar montaria padrão"

L.ERR_IN_COMBAT = "Não é possível evocar uma montaria em combate."
L.ERR_NO_USABLE_MOUNT = "Nenhuma montaria utilizável encontrada."
L.ERR_OPEN_OPTIONS_COMBAT = "Não é possível abrir as opções do addon em combate."
L.ERR_OPEN_JOURNAL_COMBAT = "Não é possível abrir o Guia de Montarias em combate."
L.OPTIONS_UNAVAILABLE = "As opções do addon não estão disponíveis neste estado do cliente."
L.OPTIONS_BUTTON = "Opções"
L.OPTIONS_BUTTON_TT = "Abrir configurações do SwiftMount (indisponível em combate)."
L.MSG_DEFAULT_SET = "Montaria padrão definida para %s."
L.MSG_DEFAULT_CLEARED = "Montaria padrão limpa. Usando montarias mais rápidas aleatórias."
L.MSG_HELP = "Uso: /mount [random|clear|options|help] — Evoca a montaria padrão ou a mais rápida aleatória, ou desmonta."

L.OPT_PREFER_FASTEST = "Preferir montarias mais rápidas"
L.OPT_PREFER_FASTEST_TT = "Escolhe apenas entre as montarias mais rápidas disponíveis conforme sua perícia de montaria."
L.OPT_PREFER_FAVORITES = "Preferir montarias favoritas"
L.OPT_PREFER_FAVORITES_TT = "Evoca aleatoriamente entre suas montarias favoritas mais rápidas e utilizáveis no Guia de Montarias (usa todas se não houver favoritas)."
L.OPT_PREFER_RARER = "Preferir montarias mais raras"
L.OPT_PREFER_RARER_TT = "Dá mais peso a montarias raras, de raide, de prestígio e especiais do que às raciais iniciais na seleção aleatória (todas ainda podem aparecer)."
L.OPT_ACCOUNT_DEFAULT = "Montaria padrão da conta"
L.OPT_ACCOUNT_DEFAULT_TT = "Usar a montaria padrão compartilhada da conta neste personagem. Desmarque para definir uma específica do personagem sem sobrescrever a da conta."
L.OPT_PREFER_AQUATIC = "Preferir montarias aquáticas na água"
L.OPT_PREFER_AQUATIC_TT = "Prefere montarias aquáticas ao nadar na superfície (sempre preferidas submerso)."
L.OPT_MOBILITY_FALLBACK = "Mobilidade de classe alternativa"
L.OPT_MOBILITY_FALLBACK_TT = "Lança automaticamente feitiços de mobilidade de classe (Forma de Viagem, Forma Aquática, Forma de Felino, Lobo Fantasma, Aspecto da Chita, Disparada ou Lampejo) pela sua tecla SwiftMount quando montar estiver bloqueado em ambientes internos, em movimento ou em combate. Salvo por personagem."
L.OPT_MOUNT_JOURNAL = "Guia de Montarias"
L.OPT_OPEN_MOUNT_JOURNAL = "Abrir Guia de Montarias"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "Fecha as configurações e abre o Guia de Montarias para gerenciar sua montaria padrão, favoritas e atalho."

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
