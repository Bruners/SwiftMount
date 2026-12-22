local _, ns = ...
local L = ns.L

local initialized = false
local setDefaultButton = nil
local preferFavoritesCheck = nil
local optionsButton = nil
local keybindButton = nil
local badgeByButton = setmetatable({}, { __mode = "k" })

local function GetCurrentBindingContext()
    if C_KeyBindings and C_KeyBindings.GetBindingContextForAction then
        return C_KeyBindings.GetBindingContextForAction(ns.BINDING_ACTION)
    end
    return nil
end

local function FormatPrimaryKey()
    if not GetBindingKey then
        return L.KEYBIND_UNBOUND
    end
    local ctx = GetCurrentBindingContext()
    local key1 = GetBindingKey(ns.BINDING_ACTION, nil, ctx)
    if key1 and key1 ~= "" then
        if GetBindingText then
            return GetBindingText(key1)
        end
        return key1
    end
    return L.KEYBIND_UNBOUND
end

local function ClearExistingActionBindings(ctx)
    if not (GetBindingKey and SetBinding) then
        return
    end
    local key1, key2 = GetBindingKey(ns.BINDING_ACTION, nil, ctx)
    if key1 then
        SetBinding(key1, nil, ctx)
    end
    if key2 then
        SetBinding(key2, nil, ctx)
    end
end

local function PersistBindings()
    if SaveBindings and GetCurrentBindingSet then
        SaveBindings(GetCurrentBindingSet())
    end
end

local function StopListening(btn)
    if not btn then
        return
    end
    btn.isListening = false
    btn:EnableKeyboard(false)
    if btn.EnableGamePadButton then
        btn:EnableGamePadButton(false)
    end
    btn:EnableMouseWheel(false)
    if btn.SetPropagateKeyboardInput and not (InCombatLockdown and InCombatLockdown()) then
        btn:SetPropagateKeyboardInput(true)
    end
    btn:UnlockHighlight()
    if ns.RefreshKeybindButton then
        ns.RefreshKeybindButton()
    end
end

local function HandleCapturedInput(btn, rawInput)
    if not btn.isListening then
        return
    end
    if InCombatLockdown and InCombatLockdown() then
        StopListening(btn)
        ns.Print(L.KEYBIND_COMBAT_LOCKED)
        return
    end
    if rawInput == "ESCAPE" then
        StopListening(btn)
        return
    end

    local key = GetConvertedKeyOrButton and GetConvertedKeyOrButton(rawInput) or rawInput
    if IsKeyPressIgnoredForBinding and IsKeyPressIgnoredForBinding(key) then
        return
    end

    local chord = CreateKeyChordStringUsingMetaKeyState and CreateKeyChordStringUsingMetaKeyState(key) or key
    if not chord or chord == "" then
        StopListening(btn)
        return
    end

    local ctx = GetCurrentBindingContext()
    local previousAction = GetBindingAction and GetBindingAction(chord, nil, ctx) or ""

    ClearExistingActionBindings(ctx)
    local ok = SetBinding and SetBinding(chord, ns.BINDING_ACTION, ctx)
    StopListening(btn)

    if ok then
        PersistBindings()
        local displayKey = GetBindingText and GetBindingText(chord) or chord
        ns.Print(string.format(L.KEYBIND_BOUND_MSG, displayKey))
        if previousAction ~= "" and previousAction ~= ns.BINDING_ACTION then
            local prevLabel = GetBindingName and GetBindingName(previousAction) or previousAction
            ns.Print(string.format(L.KEYBIND_CONFLICT_MSG, prevLabel))
        end
    end
end

local function FitButtonWidth(btn, minWidth, maxWidth)
    if not btn then
        return
    end
    local textWidth = btn.GetTextWidth and btn:GetTextWidth() or 0
    local desired = math.ceil(textWidth + 28)
    if desired < minWidth then
        desired = minWidth
    elseif desired > maxWidth then
        desired = maxWidth
    end
    btn:SetWidth(desired)
end

local function StartListening(btn)
    if InCombatLockdown and InCombatLockdown() then
        ns.Print(L.KEYBIND_COMBAT_LOCKED)
        return
    end
    btn.isListening = true
    btn:SetText(L.KEYBIND_PRESS_KEY)
    FitButtonWidth(btn, 196, 240)
    btn:LockHighlight()
    btn:EnableKeyboard(true)
    if btn.EnableGamePadButton then
        btn:EnableGamePadButton(true)
    end
    btn:EnableMouseWheel(true)
    if btn.SetPropagateKeyboardInput then
        btn:SetPropagateKeyboardInput(false)
    end
end

function ns.RefreshKeybindButton()
    if not keybindButton then
        return
    end
    if keybindButton.isListening then
        keybindButton:SetText(L.KEYBIND_PRESS_KEY)
    else
        keybindButton:SetText(string.format(L.KEYBIND_LABEL, FormatPrimaryKey()))
    end
    FitButtonWidth(keybindButton, 196, 240)
end

local function UpdateSetDefaultButton()
    if not (setDefaultButton and MountJournal) then
        return
    end
    local selectedID = MountJournal.selectedMountID
    if not selectedID or not (C_MountJournal and C_MountJournal.GetMountInfoByID) then
        setDefaultButton:SetText(L.SET_DEFAULT)
        FitButtonWidth(setDefaultButton, 128, 220)
        setDefaultButton:Disable()
        return
    end

    local _, _, _, _, _, _, _, _, _, shouldHideOnChar, isCollected = C_MountJournal.GetMountInfoByID(selectedID)
    if not isCollected or shouldHideOnChar then
        setDefaultButton:SetText(L.SET_DEFAULT)
        FitButtonWidth(setDefaultButton, 128, 220)
        setDefaultButton:Disable()
        return
    end

    setDefaultButton:Enable()
    if selectedID == ns.GetDefaultMountID() then
        setDefaultButton:SetText(L.CLEAR_DEFAULT)
    else
        setDefaultButton:SetText(L.SET_DEFAULT)
    end
    FitButtonWidth(setDefaultButton, 128, 220)
end

local function UpdateListButtonBadge(button)
    if not button then
        return
    end
    local badge = badgeByButton[button]
    if not badge then
        -- Non-interactive overlay icon stored in a weak table to avoid mutating Blizzard frames.
        badge = button:CreateTexture(nil, "OVERLAY")
        badge:SetSize(16, 16)
        badge:SetPoint("TOPRIGHT", button, "TOPRIGHT", -6, -4)
        if badge.SetAtlas then
            badge:SetAtlas("PetJournal-FavoritesIcon")
        else
            badge:SetTexture("Interface\\COMMON\\FavoritesIcon")
        end
        badge:SetVertexColor(0.35, 0.85, 1.0, 1.0)
        badge:Hide()
        badgeByButton[button] = badge
    end

    local defaultID = ns.GetDefaultMountID()
    badge:SetShown(defaultID ~= nil and button.mountID == defaultID)
end

local function UpdatePreferFavoritesCheck()
    if not preferFavoritesCheck then
        return
    end
    preferFavoritesCheck:SetChecked(SwiftMountDB and SwiftMountDB.preferFavorites == true)
end

function ns.RefreshMountJournalUI()
    UpdateSetDefaultButton()
    UpdatePreferFavoritesCheck()
    ns.RefreshKeybindButton()
    if MountJournal and MountJournal.ScrollBox and MountJournal.ScrollBox.ForEachFrame then
        MountJournal.ScrollBox:ForEachFrame(function(frame)
            UpdateListButtonBadge(frame)
        end)
    end
end

local function ExtractMountIDFromMenuOwner(ownerRegion)
    if not ownerRegion then
        return nil
    end
    if type(ownerRegion.mountID) == "number" then
        return ownerRegion.mountID
    end
    local parent = ownerRegion.GetParent and ownerRegion:GetParent()
    if parent and type(parent.mountID) == "number" then
        return parent.mountID
    end
    return nil
end

local function RegisterContextMenu()
    if not (Menu and Menu.ModifyMenu) then
        return
    end
    Menu.ModifyMenu("MENU_MOUNT_COLLECTION_MOUNT", function(ownerRegion, rootDescription)
        local mountID = ExtractMountIDFromMenuOwner(ownerRegion)
        if not mountID or not (C_MountJournal and C_MountJournal.GetMountInfoByID) then
            return
        end
        local _, _, _, _, _, _, _, _, _, shouldHideOnChar, isCollected = C_MountJournal.GetMountInfoByID(mountID)
        if not isCollected or shouldHideOnChar then
            return
        end

        if rootDescription.CreateDivider then
            rootDescription:CreateDivider()
        end
        if mountID == ns.GetDefaultMountID() then
            rootDescription:CreateButton(L.MENU_CLEAR_DEFAULT, function()
                ns.ClearDefaultMountID()
            end)
        else
            rootDescription:CreateButton(L.MENU_SET_DEFAULT, function()
                ns.SetDefaultMountID(mountID)
            end)
        end
    end)
end

local function CreateMountJournalButtons()
    if not MountJournal then
        return
    end

    -- "Set Default" / "Clear Default" button beside MountJournal.MountButton
    setDefaultButton = CreateFrame("Button", "SwiftMountSetDefaultButton", MountJournal, "MagicButtonTemplate")
    setDefaultButton:SetSize(128, 22)
    if MountJournal.MountButton then
        setDefaultButton:SetPoint("LEFT", MountJournal.MountButton, "RIGHT", 6, 0)
    else
        setDefaultButton:SetPoint("BOTTOMLEFT", MountJournal, "BOTTOMLEFT", 166, 0)
    end
    setDefaultButton:SetText(L.SET_DEFAULT)
    setDefaultButton:SetScript("OnClick", function()
        local selectedID = MountJournal.selectedMountID
        if not selectedID then
            return
        end
        if selectedID == ns.GetDefaultMountID() then
            ns.ClearDefaultMountID()
        else
            ns.SetDefaultMountID(selectedID)
        end
    end)
    setDefaultButton:SetScript("OnEnter", function(self)
        if not GameTooltip then
            return
        end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        local selectedID = MountJournal.selectedMountID
        if selectedID and selectedID == ns.GetDefaultMountID() then
            GameTooltip:SetText(L.CLEAR_DEFAULT, 1, 1, 1)
            GameTooltip:AddLine(L.CLEAR_DEFAULT_TOOLTIP, nil, nil, nil, true)
        else
            GameTooltip:SetText(L.SET_DEFAULT, 1, 1, 1)
            GameTooltip:AddLine(L.SET_DEFAULT_TOOLTIP, nil, nil, nil, true)
        end
        GameTooltip:AddLine(L.DEFAULT_OVERRIDE_HINT, 0.75, 0.85, 1.0, true)
        GameTooltip:Show()
    end)
    setDefaultButton:SetScript("OnLeave", function()
        if GameTooltip then
            GameTooltip:Hide()
        end
    end)

    -- "Prefer Favorites" checkbox beside Set Default (reuses Blizzard's native Mount Journal favorites)
    preferFavoritesCheck = CreateFrame("CheckButton", "SwiftMountPreferFavoritesCheckButton", MountJournal, "UICheckButtonTemplate")
    preferFavoritesCheck:SetSize(24, 24)
    preferFavoritesCheck:SetPoint("LEFT", setDefaultButton, "RIGHT", 10, 0)
    local favLabel = preferFavoritesCheck.Text or preferFavoritesCheck.text
    if not favLabel then
        favLabel = preferFavoritesCheck:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        favLabel:SetPoint("LEFT", preferFavoritesCheck, "RIGHT", 2, 0)
        preferFavoritesCheck.Text = favLabel
    end
    if favLabel.SetFontObject then
        favLabel:SetFontObject("GameFontNormalSmall")
    end
    favLabel:SetText(L.PREFER_FAVORITES_SHORT)
    local favLabelWidth = favLabel.GetStringWidth and favLabel:GetStringWidth() or 80
    preferFavoritesCheck:SetHitRectInsets(0, -(math.ceil(favLabelWidth + 6)), 0, 0)
    preferFavoritesCheck:SetScript("OnClick", function(self)
        local checked = self:GetChecked() == true
        if PlaySound and SOUNDKIT then
            PlaySound(checked and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_OFF)
        end
        if ns.preferFavoritesSetting and ns.preferFavoritesSetting.SetValue then
            ns.preferFavoritesSetting:SetValue(checked)
        elseif SwiftMountDB then
            SwiftMountDB.preferFavorites = checked
        end
    end)
    preferFavoritesCheck:SetScript("OnEnter", function(self)
        if not GameTooltip then
            return
        end
        GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
        GameTooltip:SetText(L.OPT_PREFER_FAVORITES, 1, 1, 1)
        GameTooltip:AddLine(L.OPT_PREFER_FAVORITES_TT, nil, nil, nil, true)
        GameTooltip:AddLine(L.FAVORITES_JOURNAL_HINT, 0.75, 0.85, 1.0, true)
        GameTooltip:Show()
    end)
    preferFavoritesCheck:SetScript("OnLeave", function()
        if GameTooltip then
            GameTooltip:Hide()
        end
    end)

    -- "Options" button in the right side of MountJournal's bottom bar
    optionsButton = CreateFrame("Button", "SwiftMountOptionsButton", MountJournal, "MagicButtonTemplate")
    optionsButton:SetSize(96, 22)
    optionsButton:SetPoint("TOP", setDefaultButton, "TOP", 0, 0)
    optionsButton:SetPoint("RIGHT", MountJournal, "RIGHT", -6, 0)
    optionsButton:SetText(L.OPTIONS_BUTTON)
    FitButtonWidth(optionsButton, 96, 150)
    optionsButton:SetScript("OnClick", function()
        if ns.OpenOptions then
            ns.OpenOptions()
        end
    end)
    optionsButton:SetScript("OnEnter", function(self)
        if not GameTooltip then
            return
        end
        GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
        GameTooltip:SetText(L.ADDON_NAME .. " — " .. L.OPTIONS_BUTTON, 1, 1, 1)
        GameTooltip:AddLine(L.OPTIONS_BUTTON_TT, nil, nil, nil, true)
        GameTooltip:Show()
    end)
    optionsButton:SetScript("OnLeave", function()
        if GameTooltip then
            GameTooltip:Hide()
        end
    end)

    -- Keybind capture button in MountJournal's empty TOPRIGHT header strip
    keybindButton = CreateFrame("Button", "SwiftMountKeybindButton", MountJournal, "UIPanelButtonTemplate")
    keybindButton:SetSize(196, 24)
    keybindButton:SetPoint("TOPRIGHT", MountJournal, "TOPRIGHT", -10, -29)
    keybindButton:RegisterForClicks("AnyUp")
    keybindButton.isListening = false
    keybindButton:EnableKeyboard(false)
    if keybindButton.EnableGamePadButton then
        keybindButton:EnableGamePadButton(false)
    end
    keybindButton:EnableMouseWheel(false)
    if keybindButton.SetPropagateKeyboardInput and not (InCombatLockdown and InCombatLockdown()) then
        keybindButton:SetPropagateKeyboardInput(true)
    end

    keybindButton:SetScript("OnClick", function(self, buttonName)
        if self.isListening then
            if buttonName == "RightButton" then
                StopListening(self)
            elseif buttonName ~= "LeftButton" then
                HandleCapturedInput(self, buttonName)
            end
            return
        end

        if buttonName == "LeftButton" then
            StartListening(self)
        elseif buttonName == "RightButton" then
            if InCombatLockdown and InCombatLockdown() then
                ns.Print(L.KEYBIND_COMBAT_LOCKED)
                return
            end
            ClearExistingActionBindings(GetCurrentBindingContext())
            PersistBindings()
            ns.RefreshKeybindButton()
            ns.Print(L.KEYBIND_UNBOUND_MSG)
        end
    end)
    keybindButton:SetScript("OnKeyDown", function(self, key)
        if self.isListening then
            HandleCapturedInput(self, key)
        end
    end)
    keybindButton:SetScript("OnGamePadButtonDown", function(self, button)
        if self.isListening then
            HandleCapturedInput(self, button)
        end
    end)
    keybindButton:SetScript("OnMouseWheel", function(self, delta)
        if self.isListening then
            HandleCapturedInput(self, delta > 0 and "MOUSEWHEELUP" or "MOUSEWHEELDOWN")
        end
    end)
    keybindButton:SetScript("OnHide", function(self)
        if self.isListening then
            StopListening(self)
        end
    end)
    keybindButton:SetScript("OnEnter", function(self)
        if not GameTooltip then
            return
        end
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
        GameTooltip:SetText(string.format(L.KEYBIND_LABEL, FormatPrimaryKey()), 1, 1, 1)
        GameTooltip:AddLine(L.KEYBIND_TOOLTIP, nil, nil, nil, true)
        GameTooltip:AddLine(L.KEYBIND_CLEAR_HINT, 0.8, 0.8, 0.8, true)
        GameTooltip:AddLine(L.DEFAULT_OVERRIDE_HINT, 0.75, 0.85, 1.0, true)
        GameTooltip:Show()
    end)
    keybindButton:SetScript("OnLeave", function()
        if GameTooltip then
            GameTooltip:Hide()
        end
    end)

    keybindButton:RegisterEvent("UPDATE_BINDINGS")
    keybindButton:RegisterEvent("PLAYER_REGEN_DISABLED")
    keybindButton:SetScript("OnEvent", function(self, event)
        if event == "UPDATE_BINDINGS" then
            if MountJournal and MountJournal:IsShown() then
                ns.RefreshKeybindButton()
            end
        elseif event == "PLAYER_REGEN_DISABLED" and self.isListening then
            StopListening(self)
            ns.Print(L.KEYBIND_COMBAT_LOCKED)
        end
    end)

    if SmartNavigation_MarkFrameFocusable then
        SmartNavigation_MarkFrameFocusable(setDefaultButton)
        SmartNavigation_MarkFrameFocusable(preferFavoritesCheck)
        SmartNavigation_MarkFrameFocusable(optionsButton)
        SmartNavigation_MarkFrameFocusable(keybindButton)
    end

    UpdatePreferFavoritesCheck()
    ns.RefreshKeybindButton()
end

function ns.TryHookMountJournal()
    if initialized then
        return true
    end
    local isLoaded = C_AddOns and C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("Blizzard_Collections")
    if not isLoaded or not MountJournal then
        return false
    end

    initialized = true
    RegisterContextMenu()
    CreateMountJournalButtons()

    if type(MountJournal_InitMountButton) == "function" then
        hooksecurefunc("MountJournal_InitMountButton", function(button)
            UpdateListButtonBadge(button)
        end)
    end
    if type(MountJournal_UpdateMountDisplay) == "function" then
        hooksecurefunc("MountJournal_UpdateMountDisplay", function()
            UpdateSetDefaultButton()
        end)
    end
    if MountJournal.HookScript then
        MountJournal:HookScript("OnShow", function()
            ns.RefreshMountJournalUI()
        end)
    end

    ns.RefreshMountJournalUI()
    return true
end
