local _, ns = ...
local L = ns.L

local registered = false

function ns.RegisterOptions()
    if registered then
        return
    end
    if not (Settings
        and Settings.RegisterVerticalLayoutCategory
        and Settings.RegisterAddOnSetting
        and Settings.CreateCheckbox
        and Settings.RegisterAddOnCategory) then
        return
    end

    registered = true
    local category = Settings.RegisterVerticalLayoutCategory(L.ADDON_NAME)
    ns.settingsCategory = category

    local preferFastest = Settings.RegisterAddOnSetting(
        category,
        "SwiftMount_PREFER_FASTEST",
        "preferFastest",
        SwiftMountDB,
        Settings.VarType.Boolean,
        L.OPT_PREFER_FASTEST,
        true
    )
    Settings.CreateCheckbox(category, preferFastest, L.OPT_PREFER_FASTEST_TT)

    local preferFavorites = Settings.RegisterAddOnSetting(
        category,
        "SwiftMount_PREFER_FAVORITES",
        "preferFavorites",
        SwiftMountDB,
        Settings.VarType.Boolean,
        L.OPT_PREFER_FAVORITES,
        true
    )
    ns.preferFavoritesSetting = preferFavorites
    preferFavorites:SetValueChangedCallback(function()
        if ns.RefreshMountJournalUI then
            ns.RefreshMountJournalUI()
        end
    end)
    Settings.CreateCheckbox(category, preferFavorites, L.OPT_PREFER_FAVORITES_TT)

    local preferRarer = Settings.RegisterAddOnSetting(
        category,
        "SwiftMount_PREFER_RARER",
        "preferRarer",
        SwiftMountDB,
        Settings.VarType.Boolean,
        L.OPT_PREFER_RARER,
        true
    )
    Settings.CreateCheckbox(category, preferRarer, L.OPT_PREFER_RARER_TT)

    local useAccountDefault = Settings.RegisterAddOnSetting(
        category,
        "SwiftMount_USE_ACCOUNT_DEFAULT",
        "useAccountDefault",
        SwiftMountCharDB,
        Settings.VarType.Boolean,
        L.OPT_ACCOUNT_DEFAULT,
        false
    )
    useAccountDefault:SetValueChangedCallback(function()
        if ns.RefreshMountJournalUI then
            ns.RefreshMountJournalUI()
        end
    end)
    Settings.CreateCheckbox(category, useAccountDefault, L.OPT_ACCOUNT_DEFAULT_TT)

    local preferAquatic = Settings.RegisterAddOnSetting(
        category,
        "SwiftMount_PREFER_AQUATIC",
        "preferAquaticInWater",
        SwiftMountDB,
        Settings.VarType.Boolean,
        L.OPT_PREFER_AQUATIC,
        true
    )
    Settings.CreateCheckbox(category, preferAquatic, L.OPT_PREFER_AQUATIC_TT)

    local mobilityFallback = Settings.RegisterAddOnSetting(
        category,
        "SwiftMount_USE_MOBILITY_FALLBACK",
        "useMobilityFallback",
        SwiftMountCharDB,
        Settings.VarType.Boolean,
        L.OPT_MOBILITY_FALLBACK,
        false
    )
    mobilityFallback:SetValueChangedCallback(function()
        if ns.RefreshCombatFallbackMacro then
            ns.RefreshCombatFallbackMacro()
        end
    end)
    Settings.CreateCheckbox(category, mobilityFallback, L.OPT_MOBILITY_FALLBACK_TT)

    if CreateSettingsButtonInitializer and Settings.RegisterInitializer then
        local openJournalInitializer = CreateSettingsButtonInitializer(
            L.OPT_MOUNT_JOURNAL,
            L.OPT_OPEN_MOUNT_JOURNAL,
            ns.OpenMountJournal,
            L.OPT_OPEN_MOUNT_JOURNAL_TT,
            true
        )
        Settings.RegisterInitializer(category, openJournalInitializer)
    end

    Settings.RegisterAddOnCategory(category)
end

function ns.OpenMountJournal()
    if InCombatLockdown and InCombatLockdown() then
        ns.Print(L.ERR_OPEN_JOURNAL_COMBAT)
        return
    end
    if SettingsPanel and SettingsPanel:IsShown() and HideUIPanel then
        HideUIPanel(SettingsPanel)
    end
    local tabIndex = COLLECTIONS_JOURNAL_TAB_INDEX_MOUNTS or 1
    if CollectionsJournal and CollectionsJournal:IsShown() and CollectionsJournal_SetTab then
        CollectionsJournal_SetTab(CollectionsJournal, tabIndex)
    elseif ToggleCollectionsJournal then
        ToggleCollectionsJournal(tabIndex)
    end
end

function ns.OpenOptions()
    if InCombatLockdown and InCombatLockdown() then
        ns.Print(L.ERR_OPEN_OPTIONS_COMBAT)
        return
    end
    if ns.settingsCategory and Settings and Settings.OpenToCategory then
        Settings.OpenToCategory(ns.settingsCategory:GetID())
    else
        ns.Print(L.OPTIONS_UNAVAILABLE)
    end
end
