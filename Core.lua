local addonName, ns = ...
local L = ns.L

local CURRENT_SCHEMA = 1
local RIDING_SKILL_ID = 762
local BINDING_ACTION = "SWIFTMOUNT_SUMMON"
ns.BINDING_ACTION = BINDING_ACTION

-- Mount type IDs from WoW client mount data (Blizzard_MountCollection / MountType).
local FLYING_MOUNT_TYPES = {
    [247] = true, -- Red Flying Cloud / disc
    [248] = true, -- Flying / dual flying-ground
    [402] = true, -- Dragonriding / skyriding
    [407] = true, -- Flying + aquatic
    [424] = true, -- Dragonriding + ground
    [436] = true, -- Dual skyriding/swimming
}

local AQUATIC_MOUNT_TYPES = {
    [231] = true, -- Riding / Sea Turtle (usable on land, slow)
    [232] = true, -- Vashj'ir Seahorse (underwater only)
    [254] = true, -- Subdued Seahorse / underwater only
    [407] = true, -- Flying + aquatic
    [412] = true, -- Ground + aquatic
}

local UNDERWATER_ONLY_TYPES = {
    [232] = true,
    [254] = true,
}

-- Classic riding training spell IDs mapped to { groundSpeed, flySpeed }.
local RIDING_SPELLS = {
    { spellID = 90265, ground = 100, fly = 310 }, -- Master Riding
    { spellID = 34091, ground = 100, fly = 280 }, -- Artisan Riding
    { spellID = 34090, ground = 100, fly = 150 }, -- Expert Riding
    { spellID = 33391, ground = 100, fly = 0 },   -- Journeyman Riding
    { spellID = 33388, ground = 60,  fly = 0 },   -- Apprentice Riding
}

-- Well-known classic class mount spell IDs whose descriptions omit percentage numbers.
local KNOWN_FIXED_GROUND_SPELLS = {
    [13819] = 60,  -- Paladin Warhorse
    [5784]  = 60,  -- Warlock Felsteed
    [23214] = 100, -- Paladin Charger
    [23161] = 100, -- Warlock Dreadsteed
}

local mountProfileCache = {}
ns.lastSummonedMountID = nil

local function IsSecret(value)
    return issecretvalue and issecretvalue(value)
end

function ns.Print(msg)
    if DEFAULT_CHAT_FRAME and DEFAULT_CHAT_FRAME.AddMessage then
        DEFAULT_CHAT_FRAME:AddMessage("|cff33ccff" .. L.ADDON_NAME .. ":|r " .. tostring(msg))
    end
end

local function InitSavedVariables()
    if type(SwiftMountDB) ~= "table" then
        SwiftMountDB = {}
    end
    local acctVer = type(SwiftMountDB.schemaVersion) == "number" and SwiftMountDB.schemaVersion or 0
    if acctVer < 1 then
        if SwiftMountDB.preferFastest == nil then
            SwiftMountDB.preferFastest = true
        end
        if SwiftMountDB.useAccountDefault == nil then
            SwiftMountDB.useAccountDefault = false
        end
        if SwiftMountDB.preferAquaticInWater == nil then
            SwiftMountDB.preferAquaticInWater = true
        end
        if SwiftMountDB.safeFlyingDismount == nil then
            SwiftMountDB.safeFlyingDismount = false
        end
    end
    SwiftMountDB.schemaVersion = CURRENT_SCHEMA

    if type(SwiftMountCharDB) ~= "table" then
        SwiftMountCharDB = {}
    end
    local charVer = type(SwiftMountCharDB.schemaVersion) == "number" and SwiftMountCharDB.schemaVersion or 0
    if charVer < 1 then
        -- defaultMountID intentionally remains nil until the user sets one.
    end
    SwiftMountCharDB.schemaVersion = CURRENT_SCHEMA
end

local function GetDefaultStore()
    if SwiftMountDB and SwiftMountDB.useAccountDefault then
        return SwiftMountDB
    end
    return SwiftMountCharDB
end

function ns.GetDefaultMountID()
    local store = GetDefaultStore()
    if store and type(store.defaultMountID) == "number" then
        return store.defaultMountID
    end
    return nil
end

function ns.SetDefaultMountID(mountID)
    local store = GetDefaultStore()
    if not store or type(mountID) ~= "number" then
        return
    end
    store.defaultMountID = mountID
    local name = C_MountJournal and C_MountJournal.GetMountInfoByID and C_MountJournal.GetMountInfoByID(mountID)
    ns.Print(string.format(L.MSG_DEFAULT_SET, name or tostring(mountID)))
    if ns.RefreshMountJournalUI then
        ns.RefreshMountJournalUI()
    end
end

function ns.ClearDefaultMountID()
    local store = GetDefaultStore()
    if not store then
        return
    end
    if store.defaultMountID ~= nil then
        store.defaultMountID = nil
        ns.Print(L.MSG_DEFAULT_CLEARED)
    end
    if ns.RefreshMountJournalUI then
        ns.RefreshMountJournalUI()
    end
end

function ns.InvalidateMountCache()
    for key in pairs(mountProfileCache) do
        mountProfileCache[key] = nil
    end
end

-- Determines the player's highest learned ground and flying speeds from Riding skill rank
-- and known riding training spells, taking the maximum verified signal.
function ns.GetPlayerRidingSpeeds()
    local maxGround = 0
    local maxFly = 0

    if C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID then
        local info = C_SkillInfo.GetSkillLineInfoByID(RIDING_SKILL_ID)
        if info and type(info.rank) == "number" and not IsSecret(info.rank) then
            local rank = info.rank
            if rank >= 375 then
                maxGround, maxFly = 100, 310
            elseif rank >= 300 then
                maxGround, maxFly = 100, 280
            elseif rank >= 225 then
                maxGround, maxFly = 100, 150
            elseif rank >= 150 then
                maxGround = 100
            elseif rank >= 75 then
                maxGround = 60
            end
        end
    end

    if C_SpellBook and C_SpellBook.IsSpellKnown then
        for i = 1, #RIDING_SPELLS do
            local entry = RIDING_SPELLS[i]
            if C_SpellBook.IsSpellKnown(entry.spellID) then
                if entry.ground > maxGround then
                    maxGround = entry.ground
                end
                if entry.fly > maxFly then
                    maxFly = entry.fly
                end
                break
            end
        end
    end

    if maxGround == 0 then
        maxGround = 60
    end
    return maxGround, maxFly
end

local function ExtractSpeedFromText(text)
    if type(text) ~= "string" or IsSecret(text) or text == "" then
        return nil, false
    end

    local lower = string.lower(text)
    local scalesWithRiding = false
    if string.find(lower, "changes depending on", 1, true)
        or string.find(lower, "riding skill", 1, true)
        or string.find(lower, "scales with", 1, true) then
        scalesWithRiding = true
    end

    local bestPct = nil
    for numStr in string.gmatch(text, "(%d+)%s*%%") do
        local pct = tonumber(numStr)
        if pct and pct >= 40 and pct <= 450 then
            if not bestPct or pct > bestPct then
                bestPct = pct
            end
        end
    end

    if not bestPct and not scalesWithRiding then
        if string.find(lower, "extremely fast", 1, true) or string.find(lower, "very fast", 1, true) then
            bestPct = 100
        elseif string.find(lower, "fast", 1, true) or string.find(lower, "rideable", 1, true) then
            bestPct = 60
        end
    end

    return bestPct, scalesWithRiding
end

local function ReadSpellDescriptionText(spellID)
    if type(spellID) ~= "number" then
        return ""
    end

    if C_Spell and C_Spell.GetSpellDescription then
        local desc = C_Spell.GetSpellDescription(spellID)
        if type(desc) == "string" and not IsSecret(desc) and desc ~= "" then
            return desc
        end
    end

    if C_TooltipInfo and C_TooltipInfo.GetSpellByID then
        local data = C_TooltipInfo.GetSpellByID(spellID)
        if data and type(data.lines) == "table" and (not canaccesstable or canaccesstable(data.lines)) then
            local parts = {}
            for i = 1, #data.lines do
                local line = data.lines[i]
                if line and type(line.leftText) == "string" and not IsSecret(line.leftText) then
                    parts[#parts + 1] = line.leftText
                end
            end
            return table.concat(parts, "\n")
        end
    end

    return ""
end

function ns.GetMountProfile(mountID, spellID)
    local cached = mountProfileCache[mountID]
    if cached then
        return cached
    end

    local mountTypeID = nil
    if C_MountJournal and C_MountJournal.GetMountInfoExtraByID then
        local _, _, _, _, mTypeID = C_MountJournal.GetMountInfoExtraByID(mountID)
        mountTypeID = mTypeID
    end

    local isFlying = mountTypeID ~= nil and FLYING_MOUNT_TYPES[mountTypeID] == true
    local isAquatic = mountTypeID ~= nil and AQUATIC_MOUNT_TYPES[mountTypeID] == true
    local isUnderwaterOnly = mountTypeID ~= nil and UNDERWATER_ONLY_TYPES[mountTypeID] == true
    local isTurtle = mountTypeID == 231

    local fixedSpeed = KNOWN_FIXED_GROUND_SPELLS[spellID]
    local scalesWithRiding = false

    if not fixedSpeed then
        local desc = ReadSpellDescriptionText(spellID)
        local parsedSpeed, parsedScales = ExtractSpeedFromText(desc)
        scalesWithRiding = parsedScales
        if parsedSpeed and not parsedScales then
            fixedSpeed = parsedSpeed
        end
    end

    if not fixedSpeed and not scalesWithRiding then
        if mountTypeID == 241 then
            fixedSpeed = 100
        elseif mountTypeID == 284 then
            fixedSpeed = 60
        elseif isFlying then
            -- Modern/Forever flying mounts without an explicit cap scale with riding skill.
            scalesWithRiding = true
        else
            -- Unknown ground mount: treat as scaling cautiously rather than discarding it.
            scalesWithRiding = true
        end
    end

    local profile = {
        mountTypeID = mountTypeID,
        isFlying = isFlying,
        isAquatic = isAquatic,
        isUnderwaterOnly = isUnderwaterOnly,
        isTurtle = isTurtle,
        fixedSpeed = fixedSpeed,
        scalesWithRiding = scalesWithRiding,
    }
    mountProfileCache[mountID] = profile
    return profile
end

local function GetEffectiveSpeeds(profile, maxGround, maxFly)
    local groundSpeed
    local flySpeed = 0

    if profile.isTurtle then
        -- Deprioritize slow turtles on dry land unless no other mount is usable.
        groundSpeed = 10
    elseif profile.scalesWithRiding then
        groundSpeed = maxGround
    elseif profile.fixedSpeed then
        groundSpeed = math.min(profile.fixedSpeed, maxGround > 0 and maxGround or profile.fixedSpeed)
    else
        groundSpeed = maxGround
    end

    if profile.isFlying then
        if profile.scalesWithRiding then
            flySpeed = maxFly
        elseif profile.fixedSpeed then
            flySpeed = math.min(profile.fixedSpeed, maxFly > 0 and maxFly or profile.fixedSpeed)
        else
            flySpeed = maxFly
        end
    end

    return groundSpeed, flySpeed
end

local function FilterFastest(bucket)
    if #bucket <= 1 or not (SwiftMountDB and SwiftMountDB.preferFastest) then
        return bucket
    end
    local bestSpeed = -1
    for i = 1, #bucket do
        if bucket[i].score > bestSpeed then
            bestSpeed = bucket[i].score
        end
    end
    local fastest = {}
    for i = 1, #bucket do
        if bucket[i].score == bestSpeed then
            fastest[#fastest + 1] = bucket[i]
        end
    end
    return fastest
end

local function PickRandomAvoidingRepeat(candidates)
    if #candidates == 0 then
        return nil
    end
    if #candidates == 1 then
        return candidates[1].mountID
    end

    local pool = {}
    for i = 1, #candidates do
        if candidates[i].mountID ~= ns.lastSummonedMountID then
            pool[#pool + 1] = candidates[i].mountID
        end
    end
    if #pool == 0 then
        return candidates[math.random(1, #candidates)].mountID
    end
    return pool[math.random(1, #pool)]
end

local function TrySummonDefaultMount()
    local defaultID = ns.GetDefaultMountID()
    if not defaultID or not (C_MountJournal and C_MountJournal.GetMountInfoByID) then
        return false
    end

    local name, _, _, _, _, _, _, _, _, shouldHideOnChar, isCollected = C_MountJournal.GetMountInfoByID(defaultID)
    if not name or not isCollected or shouldHideOnChar then
        return false
    end

    if C_MountJournal.GetMountUsabilityByID then
        local isUsable = C_MountJournal.GetMountUsabilityByID(defaultID, true)
        if not isUsable then
            return false
        end
    end

    ns.lastSummonedMountID = defaultID
    C_MountJournal.SummonByID(defaultID)
    return true
end

function ns.SummonMount(forceRandom)
    if IsMounted and IsMounted() then
        if SwiftMountDB and SwiftMountDB.safeFlyingDismount and IsFlying and IsFlying() then
            ns.Print(L.ERR_FLYING_PROTECTED)
            return
        end
        if Dismount then
            Dismount()
        end
        return
    end

    if InCombatLockdown and InCombatLockdown() then
        ns.Print(L.ERR_IN_COMBAT)
        return
    end

    if not (C_MountJournal and C_MountJournal.GetMountIDs and C_MountJournal.SummonByID) then
        ns.Print(L.ERR_NO_USABLE_MOUNT)
        return
    end

    local wantRandom = forceRandom or (IsShiftKeyDown and IsShiftKeyDown())
    if not wantRandom then
        if TrySummonDefaultMount() then
            return
        end
    end

    local maxGround, maxFly = ns.GetPlayerRidingSpeeds()
    local mountIDs = C_MountJournal.GetMountIDs()
    local aquatic = {}
    local flying = {}
    local ground = {}
    local groundFallback = {}

    for i = 1, #mountIDs do
        local mountID = mountIDs[i]
        local name, spellID, _, _, _, _, _, _, _, shouldHideOnChar, isCollected = C_MountJournal.GetMountInfoByID(mountID)
        if name and isCollected and not shouldHideOnChar then
            local isUsable = true
            if C_MountJournal.GetMountUsabilityByID then
                isUsable = C_MountJournal.GetMountUsabilityByID(mountID, true)
            end
            if isUsable then
                local profile = ns.GetMountProfile(mountID, spellID)
                local groundSpeed, flySpeed = GetEffectiveSpeeds(profile, maxGround, maxFly)

                if profile.isAquatic then
                    aquatic[#aquatic + 1] = { mountID = mountID, score = profile.isTurtle and 60 or 100 }
                end
                if profile.isFlying and maxFly > 0 then
                    flying[#flying + 1] = { mountID = mountID, score = flySpeed }
                end
                if not profile.isUnderwaterOnly then
                    if profile.isTurtle then
                        groundFallback[#groundFallback + 1] = { mountID = mountID, score = groundSpeed }
                    else
                        ground[#ground + 1] = { mountID = mountID, score = groundSpeed }
                    end
                end
            end
        end
    end

    local inWater = (IsSubmerged and IsSubmerged())
        or (SwiftMountDB and SwiftMountDB.preferAquaticInWater and IsSwimming and IsSwimming())
    local canFlyHere = IsFlyableArea and IsFlyableArea() and maxFly > 0

    local activeBucket
    if inWater and #aquatic > 0 then
        activeBucket = aquatic
    elseif canFlyHere and #flying > 0 then
        activeBucket = flying
    elseif #ground > 0 then
        activeBucket = ground
    elseif #groundFallback > 0 then
        activeBucket = groundFallback
    elseif #flying > 0 then
        activeBucket = flying
    elseif #aquatic > 0 then
        activeBucket = aquatic
    else
        ns.Print(L.ERR_NO_USABLE_MOUNT)
        return
    end

    local candidates = FilterFastest(activeBucket)
    local chosenID = PickRandomAvoidingRepeat(candidates)
    if not chosenID then
        ns.Print(L.ERR_NO_USABLE_MOUNT)
        return
    end

    ns.lastSummonedMountID = chosenID
    C_MountJournal.SummonByID(chosenID)
end

-- Global entry point invoked by Bindings.xml.
function SwiftMount_Summon()
    ns.SummonMount(false)
end

local function TrimLower(msg)
    if type(msg) ~= "string" then
        return ""
    end
    local trimmed = string.gsub(msg, "^%s+", "")
    trimmed = string.gsub(trimmed, "%s+$", "")
    return string.lower(trimmed)
end

SLASH_SWIFTMOUNT1 = "/mount"
SlashCmdList.SWIFTMOUNT = function(msg)
    local cmd = TrimLower(msg)
    if cmd == "" then
        ns.SummonMount(false)
    elseif cmd == "random" or cmd == "r" then
        ns.SummonMount(true)
    elseif cmd == "clear" then
        ns.ClearDefaultMountID()
    elseif cmd == "options" or cmd == "config" then
        if InCombatLockdown and InCombatLockdown() then
            ns.Print(L.ERR_OPEN_OPTIONS_COMBAT)
            return
        end
        if ns.settingsCategory and Settings and Settings.OpenToCategory then
            Settings.OpenToCategory(ns.settingsCategory:GetID())
        else
            ns.Print(L.OPTIONS_UNAVAILABLE)
        end
    else
        ns.Print(L.MSG_HELP)
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("SKILL_LINES_CHANGED")
eventFrame:RegisterEvent("SPELLS_CHANGED")
eventFrame:RegisterEvent("COMPANION_LEARNED")
eventFrame:RegisterEvent("COMPANION_UNLEARNED")
eventFrame:RegisterEvent("NEW_MOUNT_ADDED")
eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 == addonName then
            InitSavedVariables()
            if ns.RegisterOptions then
                ns.RegisterOptions()
            end
            if ns.TryHookMountJournal then
                ns.TryHookMountJournal()
            end
        elseif arg1 == "Blizzard_Collections" then
            if ns.TryHookMountJournal then
                ns.TryHookMountJournal()
            end
        end
    elseif event == "SKILL_LINES_CHANGED"
        or event == "SPELLS_CHANGED"
        or event == "COMPANION_LEARNED"
        or event == "COMPANION_UNLEARNED"
        or event == "NEW_MOUNT_ADDED" then
        ns.InvalidateMountCache()
    end
end)
