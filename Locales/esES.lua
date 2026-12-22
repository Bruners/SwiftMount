local _, ns = ...
if GetLocale() ~= "esES" then return end

-- AI-assisted Spanish (esES) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Invocar montura / desmontar"

L.SET_DEFAULT = "Predeterminar"
L.CLEAR_DEFAULT = "Quitar predet."
L.SET_DEFAULT_TOOLTIP = "Establece la montura seleccionada como predeterminada para SwiftMount."
L.CLEAR_DEFAULT_TOOLTIP = "Quita esta montura como predeterminada y vuelve a las monturas más rápidas aleatorias."
L.DEFAULT_OVERRIDE_HINT = "Usa /mount random para invocar una montura rápida aleatoria aunque tengas una montura predeterminada."
L.PREFER_FAVORITES_SHORT = "Preferir favoritas"
L.FAVORITES_JOURNAL_HINT = "Haz clic derecho en cualquier montura en la Guía de monturas y selecciona Fijar como favorita para crear tu lista."

L.KEYBIND_LABEL = "Tecla: %s"
L.KEYBIND_UNBOUND = "Sin asignar"
L.KEYBIND_PRESS_KEY = "Pulsa una tecla... (Esc cancela)"
L.KEYBIND_TOOLTIP = "Haz clic para asignar una tecla a SwiftMount."
L.KEYBIND_CLEAR_HINT = "Clic derecho para borrar este atajo."
L.KEYBIND_COMBAT_LOCKED = "No se pueden cambiar los atajos en combate."
L.KEYBIND_BOUND_MSG = "Tecla de SwiftMount asignada a %s."
L.KEYBIND_UNBOUND_MSG = "Atajo de SwiftMount borrado."
L.KEYBIND_CONFLICT_MSG = "Se ha reemplazado el atajo anterior de %s."

L.MENU_SET_DEFAULT = "Fijar como montura predeterminada"
L.MENU_CLEAR_DEFAULT = "Quitar montura predeterminada"

L.ERR_IN_COMBAT = "No puedes invocar una montura en combate."
L.ERR_NO_USABLE_MOUNT = "No se ha encontrado ninguna montura utilizable."
L.ERR_OPEN_OPTIONS_COMBAT = "No se pueden abrir las opciones del addon en combate."
L.ERR_OPEN_JOURNAL_COMBAT = "No se puede abrir la Guía de monturas en combate."
L.OPTIONS_UNAVAILABLE = "Las opciones del addon no están disponibles en este estado del cliente."
L.OPTIONS_BUTTON = "Opciones"
L.OPTIONS_BUTTON_TT = "Abrir la configuración de SwiftMount (no disponible en combate)."
L.MSG_DEFAULT_SET = "Montura predeterminada establecida en %s."
L.MSG_DEFAULT_CLEARED = "Montura predeterminada eliminada. Usando monturas más rápidas aleatorias."
L.MSG_HELP = "Uso: /mount [random|clear|options|help] — Invoca la montura predeterminada o la más rápida aleatoria, o desmonta."

L.OPT_PREFER_FASTEST = "Preferir monturas más rápidas"
L.OPT_PREFER_FASTEST_TT = "Elige solo entre las monturas de mayor velocidad disponible según tu habilidad de equitación."
L.OPT_PREFER_FAVORITES = "Preferir monturas favoritas"
L.OPT_PREFER_FAVORITES_TT = "Invoca al azar entre tus monturas favoritas más rápidas y utilizables en la Guía de monturas (usa todas si no hay favoritas)."
L.OPT_PREFER_RARER = "Preferir monturas más raras"
L.OPT_PREFER_RARER_TT = "Da más peso a las monturas de botín raro, banda, prestigio y especiales que a las raciales iniciales en la selección aleatoria (todas pueden aparecer)."
L.OPT_ACCOUNT_DEFAULT = "Montura predeterminada para la cuenta"
L.OPT_ACCOUNT_DEFAULT_TT = "Usa la montura predeterminada compartida de la cuenta en este personaje. Desactívalo para definir una propia sin sobrescribir la de la cuenta."
L.OPT_PREFER_AQUATIC = "Preferir monturas acuáticas en el agua"
L.OPT_PREFER_AQUATIC_TT = "Prefiere monturas acuáticas al nadar en la superficie (siempre se prefieren sumergido)."
L.OPT_MOBILITY_FALLBACK = "Movilidad de clase alternativa"
L.OPT_MOBILITY_FALLBACK_TT = "Lanza automáticamente hechizos de movilidad de clase (Forma de viaje, Forma acuática, Forma felina, Lobo fantasmal, Aspecto del guepardo, Sprint o Traslación) con tu tecla de SwiftMount cuando no puedas montar en interiores, en movimiento o en combate. Se guarda por personaje."
L.OPT_MOUNT_JOURNAL = "Guía de monturas"
L.OPT_OPEN_MOUNT_JOURNAL = "Abrir Guía de monturas"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "Cierra la configuración y abre la Guía de monturas para gestionar tu montura predeterminada, favoritas y tecla."

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
