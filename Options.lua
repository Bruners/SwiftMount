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

    local useAccountDefault = Settings.RegisterAddOnSetting(
        category,
        "SwiftMount_USE_ACCOUNT_DEFAULT",
        "useAccountDefault",
        SwiftMountDB,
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

    local safeFlying = Settings.RegisterAddOnSetting(
        category,
        "SwiftMount_SAFE_FLYING_DISMOUNT",
        "safeFlyingDismount",
        SwiftMountDB,
        Settings.VarType.Boolean,
        L.OPT_SAFE_FLYING_DISMOUNT,
        false
    )
    Settings.CreateCheckbox(category, safeFlying, L.OPT_SAFE_FLYING_DISMOUNT_TT)

    Settings.RegisterAddOnCategory(category)
end
