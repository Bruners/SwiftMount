local _, ns = ...
if GetLocale() ~= "ruRU" then return end

-- AI-assisted Russian (ruRU) overrides (unreviewed); remaining keys fall back to Base.lua (enUS).
local L = ns.L

L.BINDING_SUMMON = "Призвать транспорт / спешиться"

L.SET_DEFAULT = "По умолчанию"
L.CLEAR_DEFAULT = "Сбросить"
L.SET_DEFAULT_TOOLTIP = "Назначить выбранный транспорт транспортом по умолчанию в SwiftMount."
L.CLEAR_DEFAULT_TOOLTIP = "Убрать транспорт по умолчанию и вернуться к случайному выбору самого быстрого транспорта."
L.DEFAULT_OVERRIDE_HINT = "Введите /mount random, чтобы призвать случайный самый быстрый транспорт, даже если задан транспорт по умолчанию."
L.PREFER_FAVORITES_SHORT = "Предпочитать избранное"
L.FAVORITES_JOURNAL_HINT = "Щёлкните ПКМ по любому транспорту в коллекции и выберите «Добавить в избранное», чтобы составить свой список."

L.KEYBIND_LABEL = "Клавиша: %s"
L.KEYBIND_UNBOUND = "Не назначена"
L.KEYBIND_PRESS_KEY = "Нажмите... (Esc — отмена)"
L.KEYBIND_TOOLTIP = "Нажмите, чтобы назначить клавишу для SwiftMount."
L.KEYBIND_CLEAR_HINT = "ПКМ — очистить назначение клавиши."
L.KEYBIND_COMBAT_LOCKED = "Нельзя изменять назначения клавиш в бою."
L.KEYBIND_BOUND_MSG = "Клавиша SwiftMount назначена на %s."
L.KEYBIND_UNBOUND_MSG = "Назначение клавиши SwiftMount сброшено."
L.KEYBIND_CONFLICT_MSG = "Предыдущее назначение для %s заменено."

L.MENU_SET_DEFAULT = "Назначить по умолчанию"
L.MENU_CLEAR_DEFAULT = "Убрать из по умолчанию"

L.ERR_IN_COMBAT = "Нельзя призвать транспорт в бою."
L.ERR_NO_USABLE_MOUNT = "Подходящий транспорт не найден."
L.ERR_OPEN_OPTIONS_COMBAT = "Нельзя открыть настройки аддона в бою."
L.ERR_OPEN_JOURNAL_COMBAT = "Нельзя открыть коллекцию транспорта в бою."
L.OPTIONS_UNAVAILABLE = "Настройки аддона недоступны в текущем состоянии клиента."
L.OPTIONS_BUTTON = "Настройки"
L.OPTIONS_BUTTON_TT = "Открыть настройки SwiftMount (недоступно в бою)."
L.MSG_DEFAULT_SET = "Транспорт по умолчанию: %s."
L.MSG_DEFAULT_CLEARED = "Транспорт по умолчанию сброшен. Используется случайный самый быстрый."
L.MSG_HELP = "Использование: /mount [random|clear|options|help] — Призывает транспорт по умолчанию или самый быстрый случайный, либо спешивает."

L.OPT_PREFER_FASTEST = "Предпочитать самый быстрый транспорт"
L.OPT_PREFER_FASTEST_TT = "Выбирать только среди транспорта с максимальной скоростью для вашего навыка верховой езды."
L.OPT_PREFER_FAVORITES = "Предпочитать избранный транспорт"
L.OPT_PREFER_FAVORITES_TT = "Случайным образом призывает самый быстрый доступный избранный транспорт из коллекции (если избранного нет — из всего транспорта)."
L.OPT_PREFER_RARER = "Предпочитать редкий транспорт"
L.OPT_PREFER_RARER_TT = "Повышает шанс выбора редкой добычи, рейдового, престижного и особого транспорта по сравнению со стартовым расовым (весь транспорт остаётся в списке)."
L.OPT_ACCOUNT_DEFAULT = "Общий транспорт по умолчанию"
L.OPT_ACCOUNT_DEFAULT_TT = "Использовать общий транспорт по умолчанию на этом персонаже. Снимите флажок, чтобы задать отдельный транспорт, не перезаписывая общий."
L.OPT_PREFER_AQUATIC = "Предпочитать водный транспорт в воде"
L.OPT_PREFER_AQUATIC_TT = "Выбирать водный транспорт при плавании на поверхности (под водой — всегда)."
L.OPT_MOBILITY_FALLBACK = "Замена способностями передвижения"
L.OPT_MOBILITY_FALLBACK_TT = "Автоматически применяет классовые способности передвижения (Походный облик, Водный облик, Облик кошки, Призрачный волк, Дух гепарда, Спринт или Скачок) через клавишу SwiftMount в помещениях, в движении или в бою. Сохраняется для каждого персонажа."
L.OPT_MOUNT_JOURNAL = "Коллекция транспорта"
L.OPT_OPEN_MOUNT_JOURNAL = "Открыть коллекцию"
L.OPT_OPEN_MOUNT_JOURNAL_TT = "Закрыть настройки и открыть коллекцию транспорта для управления транспортом по умолчанию, избранным и клавишей."

_G["BINDING_NAME_CLICK SwiftMountActionButton:LeftButton"] = L.BINDING_SUMMON
