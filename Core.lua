local addonName, ns = ...
local L = ns.L

local CURRENT_SCHEMA = 5
local RIDING_SKILL_ID = 762
local BINDING_ACTION = "CLICK SwiftMountActionButton:LeftButton"
local LEGACY_BINDING_ACTION = "SWIFTMOUNT_SUMMON"
ns.BINDING_ACTION = BINDING_ACTION

local AQUATIC_MOUNT_TYPES = {
    [231] = true, -- Riding / Sea Turtle (usable on land, slow)
    [232] = true, -- Vashj'ir Seahorse (underwater only)
    [254] = true, -- Subdued Seahorse / underwater only
    [407] = true, -- Hybrid aquatic
    [412] = true, -- Ground + aquatic
}

local UNDERWATER_ONLY_TYPES = {
    [232] = true,
    [254] = true,
}

-- Riding Turtle shares mountTypeID 453 with 60% ground mounts in Forever; match by spellID.
local TURTLE_MOUNT_SPELLS = {
    [30174] = true, -- Riding Turtle (mountID 125)
}

-- Forever riding training spell IDs mapped to ground speed.
local RIDING_SPELLS = {
    { spellID = 33391, ground = 100 }, -- Journeyman Riding
    { spellID = 33388, ground = 60 },  -- Apprentice Riding
}

-- Verified WoW Forever 1.60.1 mountTypeID speed table (tooltips omit % numbers).
local FOREVER_FIXED_SPEED_TYPES = {
    -- 60% ground mounts
    [284] = 60,  -- Heirloom / chauffeur fallback
    [453] = 60,  -- Riding Kodo / Green Mechanostrider / Riding Turtle / Golden Sabercat
    [455] = 60,  -- Wolf (Apprentice)
    [457] = 60,  -- Striped Nightsaber (Apprentice)
    [459] = 60,  -- Ram (Apprentice)
    [461] = 60,  -- Raptor (Apprentice)
    [463] = 60,  -- Kodo (Apprentice)
    [465] = 60,  -- Mechanostrider (Apprentice)
    [467] = 60,  -- Skeletal Horse (Apprentice)
    [469] = 60,  -- Horse (Apprentice)
    [471] = 60,  -- Summon Warhorse / class 60%
    [474] = 60,  -- Galestrider (Apprentice)

    -- 100% epic ground mounts
    [241] = 100, -- Qiraji Battle Tanks
    [454] = 100, -- Epic / special / raid / drop / pack mounts (e.g. Cerulean Prideclaw, Rivendare, Zulian Tiger)
    [456] = 100, -- Swift Wolf
    [458] = 100, -- Nightsaber / Swift Sabers / Black War Tiger
    [460] = 100, -- Swift Ram
    [462] = 100, -- Swift Raptor
    [464] = 100, -- Great Kodo
    [466] = 100, -- Swift Mechanostrider
    [468] = 100, -- Skeletal Warhorse
    [470] = 100, -- War Steed
    [472] = 100, -- Summon Charger / class 100%
    [473] = 100, -- Swift Galestrider
    [487] = 100, -- Winterspring Frostsaber
    [488] = 100, -- Venomhide Ravasaur
}

-- Scaling mountTypeIDs whose speed matches the player's learned riding skill.
local FOREVER_SCALING_TYPES = {
    [485] = true, -- Veteran Adventurer's Loyal Companion
}

-- Weighted rarity multipliers by Forever mountTypeID (default 1 for starter racial mounts).
local FOREVER_TYPE_RARITY_WEIGHT = {
    [241] = 5, -- Qiraji Battle Tanks
    [453] = 5, -- Special / rare ground mounts
    [454] = 5, -- Rare drops / raid / prestige / pack mounts
    [485] = 5, -- Veteran Adventurer's Loyal Companion
    [487] = 5, -- Winterspring Frostsaber
    [488] = 5, -- Venomhide Ravasaur
    [471] = 2, -- Class 60% mount
    [472] = 2, -- Class 100% mount
}

-- Future-proof rarity weights if Forever populates C_MountJournal sourceType values.
local SOURCE_TYPE_RARITY_WEIGHT = {
    [1]  = 5, -- Drop
    [6]  = 5, -- Achievement
    [8]  = 5, -- Promotion
    [9]  = 5, -- Trading Card Game
    [11] = 5, -- Discovery
    [2]  = 3, -- Quest
    [4]  = 3, -- Profession
    [7]  = 3, -- World Event
    [10] = 3, -- Shop
    [12] = 3, -- Trading Post
}

-- Well-known classic/Forever class mount spell IDs whose descriptions omit percentage numbers.
local KNOWN_FIXED_GROUND_SPELLS = {
    [13819]   = 60,  -- Paladin Warhorse (Classic)
    [1279399] = 60,  -- Paladin Warhorse (Forever)
    [5784]    = 60,  -- Warlock Felsteed
    [23214]   = 100, -- Paladin Charger
    [23161]   = 100, -- Warlock Dreadsteed
}

local WipeTable = wipe or function(t)
    for k in pairs(t) do
        t[k] = nil
    end
end

local mountProfileCache = {}
local collectedMounts = {}
local collectedSourceTypes = {}
local collectedMountsDirty = true
local aquaticBest = {}
local groundBest = {}
local groundFallbackBest = {}
local favAquaticBest = {}
local favGroundBest = {}
local favGroundFallbackBest = {}
local randomPool = {}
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
        if SwiftMountDB.preferAquaticInWater == nil then
            SwiftMountDB.preferAquaticInWater = true
        end
    end
    if acctVer < 2 then
        if SwiftMountDB.preferFavorites == nil then
            SwiftMountDB.preferFavorites = true
        end
    end
    if acctVer < 5 then
        if SwiftMountDB.preferRarer == nil then
            SwiftMountDB.preferRarer = true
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
    if charVer < 3 then
        if SwiftMountCharDB.useAccountDefault == nil then
            if type(SwiftMountDB.useAccountDefault) == "boolean" then
                SwiftMountCharDB.useAccountDefault = SwiftMountDB.useAccountDefault
            else
                SwiftMountCharDB.useAccountDefault = false
            end
        end
    end
    if charVer < 4 then
        if SwiftMountCharDB.useMobilityFallback == nil then
            SwiftMountCharDB.useMobilityFallback = true
        end
    end
    SwiftMountCharDB.schemaVersion = CURRENT_SCHEMA

    -- Sanitize corrupted SavedVariables types without overwriting valid false values.
    if type(SwiftMountDB.preferFastest) ~= "boolean" then
        SwiftMountDB.preferFastest = true
    end
    if type(SwiftMountDB.preferFavorites) ~= "boolean" then
        SwiftMountDB.preferFavorites = true
    end
    if type(SwiftMountDB.preferRarer) ~= "boolean" then
        SwiftMountDB.preferRarer = true
    end
    if type(SwiftMountDB.preferAquaticInWater) ~= "boolean" then
        SwiftMountDB.preferAquaticInWater = true
    end
    if SwiftMountDB.defaultMountID ~= nil then
        local id = SwiftMountDB.defaultMountID
        if type(id) ~= "number" or id <= 0 or math.floor(id) ~= id then
            SwiftMountDB.defaultMountID = nil
        end
    end

    if type(SwiftMountCharDB.useAccountDefault) ~= "boolean" then
        SwiftMountCharDB.useAccountDefault = false
    end
    if type(SwiftMountCharDB.useMobilityFallback) ~= "boolean" then
        SwiftMountCharDB.useMobilityFallback = true
    end
    if SwiftMountCharDB.defaultMountID ~= nil then
        local id = SwiftMountCharDB.defaultMountID
        if type(id) ~= "number" or id <= 0 or math.floor(id) ~= id then
            SwiftMountCharDB.defaultMountID = nil
        end
    end
end

local function GetDefaultStore()
    if SwiftMountCharDB and SwiftMountCharDB.useAccountDefault then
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

function ns.InvalidateCollectedMounts()
    collectedMountsDirty = true
end

local function EnsureCollectedMounts()
    if not collectedMountsDirty then
        return collectedMounts
    end
    WipeTable(collectedMounts)
    WipeTable(collectedSourceTypes)
    if C_MountJournal and C_MountJournal.GetMountIDs and C_MountJournal.GetMountInfoByID then
        local mountIDs = C_MountJournal.GetMountIDs()
        for i = 1, #mountIDs do
            local mountID = mountIDs[i]
            local name, spellID, _, _, _, sourceType, isFavorite, _, _, shouldHideOnChar, isCollected = C_MountJournal.GetMountInfoByID(mountID)
            if name and isCollected and not shouldHideOnChar then
                collectedMounts[#collectedMounts + 1] = {
                    mountID = mountID,
                    spellID = spellID,
                    sourceType = sourceType,
                    isFavorite = isFavorite == true,
                }
                collectedSourceTypes[mountID] = sourceType
            end
        end
    end
    collectedMountsDirty = false
    return collectedMounts
end

-- Determines the player's highest learned ground speed from Riding skill rank
-- and known riding training spells, taking the maximum verified signal.
function ns.GetPlayerRidingSpeeds()
    local maxGround = 0

    if C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID then
        local info = C_SkillInfo.GetSkillLineInfoByID(RIDING_SKILL_ID)
        if info and type(info.rank) == "number" and not IsSecret(info.rank) then
            local rank = info.rank
            if rank >= 150 then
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
                break
            end
        end
    end

    if maxGround == 0 then
        maxGround = 60
    end
    return maxGround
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
        elseif string.find(lower, "fast", 1, true) then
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

    local isTurtle = (mountTypeID == 231) or (TURTLE_MOUNT_SPELLS[spellID] == true)
    local isAquatic = (mountTypeID ~= nil and AQUATIC_MOUNT_TYPES[mountTypeID] == true) or isTurtle
    local isUnderwaterOnly = mountTypeID ~= nil and UNDERWATER_ONLY_TYPES[mountTypeID] == true

    local fixedSpeed = mountTypeID and FOREVER_FIXED_SPEED_TYPES[mountTypeID] or nil
    local scalesWithRiding = mountTypeID ~= nil and FOREVER_SCALING_TYPES[mountTypeID] == true

    if not fixedSpeed and not scalesWithRiding then
        fixedSpeed = KNOWN_FIXED_GROUND_SPELLS[spellID]
    end

    if not fixedSpeed and not scalesWithRiding then
        local desc = ReadSpellDescriptionText(spellID)
        local parsedSpeed, parsedScales = ExtractSpeedFromText(desc)
        scalesWithRiding = parsedScales
        if parsedSpeed and not parsedScales then
            fixedSpeed = parsedSpeed
        end
    end

    if not fixedSpeed and not scalesWithRiding then
        -- Unknown ground mount: treat as scaling cautiously rather than discarding it.
        scalesWithRiding = true
    end

    local typeWeight = (mountTypeID and FOREVER_TYPE_RARITY_WEIGHT[mountTypeID]) or 1
    local srcType = collectedSourceTypes[mountID]
    local sourceWeight = (srcType and SOURCE_TYPE_RARITY_WEIGHT[srcType]) or 1
    local rarityWeight = math.max(typeWeight, sourceWeight)

    local profile = {
        mountTypeID = mountTypeID,
        isAquatic = isAquatic,
        isUnderwaterOnly = isUnderwaterOnly,
        isTurtle = isTurtle,
        fixedSpeed = fixedSpeed,
        scalesWithRiding = scalesWithRiding,
        rarityWeight = rarityWeight,
    }
    mountProfileCache[mountID] = profile
    return profile
end

local function GetEffectiveGroundSpeed(profile, maxGround)
    if profile.isTurtle then
        -- Deprioritize slow turtles on dry land unless no other mount is usable.
        return 10
    elseif profile.scalesWithRiding then
        return maxGround
    elseif profile.fixedSpeed then
        return math.min(profile.fixedSpeed, maxGround > 0 and maxGround or profile.fixedSpeed)
    end
    return maxGround
end

local function AddCandidate(bucket, bestScore, mountID, score, preferFastest)
    if not preferFastest then
        bucket[#bucket + 1] = mountID
        return bestScore
    end
    if score > bestScore then
        WipeTable(bucket)
        bucket[1] = mountID
        return score
    elseif score == bestScore then
        bucket[#bucket + 1] = mountID
    end
    return bestScore
end

local function PickRandomAvoidingRepeat(candidates)
    local count = #candidates
    if count == 0 then
        return nil
    end
    if count == 1 then
        return candidates[1]
    end

    WipeTable(randomPool)
    local lastID = ns.lastSummonedMountID
    for i = 1, count do
        local mountID = candidates[i]
        if mountID ~= lastID then
            randomPool[#randomPool + 1] = mountID
        end
    end
    local poolCount = #randomPool
    if poolCount == 0 then
        return candidates[math.random(1, count)]
    end

    if SwiftMountDB and SwiftMountDB.preferRarer then
        local totalWeight = 0
        for i = 1, poolCount do
            local profile = mountProfileCache[randomPool[i]]
            local weight = (profile and profile.rarityWeight) or 1
            totalWeight = totalWeight + weight
        end
        if totalWeight > 0 then
            local roll = math.random(1, totalWeight)
            local acc = 0
            for i = 1, poolCount do
                local mountID = randomPool[i]
                local profile = mountProfileCache[mountID]
                local weight = (profile and profile.rarityWeight) or 1
                acc = acc + weight
                if roll <= acc then
                    return mountID
                end
            end
        end
    end

    return randomPool[math.random(1, poolCount)]
end

local function IsDefaultMountAquatic()
    local defaultID = ns.GetDefaultMountID()
    if not defaultID or not (C_MountJournal and C_MountJournal.GetMountInfoByID) then
        return false
    end
    local name, spellID, _, _, _, _, _, _, _, shouldHideOnChar, isCollected = C_MountJournal.GetMountInfoByID(defaultID)
    if not name or not isCollected or shouldHideOnChar then
        return false
    end
    local profile = ns.GetMountProfile(defaultID, spellID)
    return profile.isAquatic == true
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

-- Class mobility spell ID tables (highest rank first for multi-rank spells).
local MOBILITY_SPELLS = {
    DRUID_AQUATIC = { 1066 },
    DRUID_TRAVEL  = { 783 },
    DRUID_CAT     = { 768 },
    SHAMAN_WOLF   = { 2645 },
    HUNTER_CHEETAH = { 5118 },
    ROGUE_SPRINT  = { 11305, 8696, 2983 },
    MAGE_BLINK    = { 1953 },
}

local function GetKnownSpellName(spellIDs)
    if not (C_SpellBook and C_SpellBook.IsSpellKnown) then
        return nil
    end
    for i = 1, #spellIDs do
        local spellID = spellIDs[i]
        if C_SpellBook.IsSpellKnown(spellID) then
            local name = nil
            if C_Spell and C_Spell.GetSpellName then
                name = C_Spell.GetSpellName(spellID)
            elseif C_Spell and C_Spell.GetSpellInfo then
                local info = C_Spell.GetSpellInfo(spellID)
                if info then
                    name = info.name
                end
            end
            if type(name) == "string" and not IsSecret(name) and name ~= "" and not string.find(name, "[\r\n;]") then
                return name
            end
        end
    end
    return nil
end

local function GetPlayerClassTag()
    if not UnitClass then
        return nil
    end
    local _, classTag = UnitClass("player")
    if type(classTag) == "string" and not IsSecret(classTag) then
        return classTag
    end
    return nil
end

local function IsPlayerMoving()
    if IsFalling and IsFalling() then
        return true
    end
    if GetUnitSpeed then
        local speed = GetUnitSpeed("player")
        if type(speed) == "number" and not IsSecret(speed) and speed > 0 then
            return true
        end
    end
    return false
end

local function GetOutOfCombatMobilitySpell(isIndoors, inWater)
    local classTag = GetPlayerClassTag()
    if not classTag then
        return nil
    end

    if classTag == "DRUID" then
        if inWater then
            local aquatic = GetKnownSpellName(MOBILITY_SPELLS.DRUID_AQUATIC)
            if aquatic then
                return aquatic
            end
        end
        if not isIndoors then
            local travel = GetKnownSpellName(MOBILITY_SPELLS.DRUID_TRAVEL)
            if travel then
                return travel
            end
        end
        return GetKnownSpellName(MOBILITY_SPELLS.DRUID_CAT)
    elseif classTag == "SHAMAN" then
        if not isIndoors then
            return GetKnownSpellName(MOBILITY_SPELLS.SHAMAN_WOLF)
        end
    elseif classTag == "HUNTER" then
        return GetKnownSpellName(MOBILITY_SPELLS.HUNTER_CHEETAH)
    elseif classTag == "ROGUE" then
        return GetKnownSpellName(MOBILITY_SPELLS.ROGUE_SPRINT)
    elseif classTag == "MAGE" then
        return GetKnownSpellName(MOBILITY_SPELLS.MAGE_BLINK)
    end
    return nil
end

local function BuildCombatMobilityMacro()
    local lines = { "/dismount [mounted]" }
    if SwiftMountCharDB and SwiftMountCharDB.useMobilityFallback then
        local classTag = GetPlayerClassTag()
        if classTag == "DRUID" then
            local clauses = {}
            local aquatic = GetKnownSpellName(MOBILITY_SPELLS.DRUID_AQUATIC)
            local travel = GetKnownSpellName(MOBILITY_SPELLS.DRUID_TRAVEL)
            local cat = GetKnownSpellName(MOBILITY_SPELLS.DRUID_CAT)
            if aquatic then
                clauses[#clauses + 1] = "[swimming] " .. aquatic
            end
            if travel then
                clauses[#clauses + 1] = "[outdoors] " .. travel
            end
            if cat then
                clauses[#clauses + 1] = cat
            end
            if #clauses > 0 then
                lines[#lines + 1] = "/cast " .. table.concat(clauses, "; ")
            end
        elseif classTag == "SHAMAN" then
            local wolf = GetKnownSpellName(MOBILITY_SPELLS.SHAMAN_WOLF)
            if wolf then
                lines[#lines + 1] = "/cast [outdoors] " .. wolf
            end
        elseif classTag == "HUNTER" then
            local cheetah = GetKnownSpellName(MOBILITY_SPELLS.HUNTER_CHEETAH)
            if cheetah then
                lines[#lines + 1] = "/cast " .. cheetah
            end
        elseif classTag == "ROGUE" then
            local sprint = GetKnownSpellName(MOBILITY_SPELLS.ROGUE_SPRINT)
            if sprint then
                lines[#lines + 1] = "/cast " .. sprint
            end
        elseif classTag == "MAGE" then
            local blink = GetKnownSpellName(MOBILITY_SPELLS.MAGE_BLINK)
            if blink then
                lines[#lines + 1] = "/cast " .. blink
            end
        end
    end
    return table.concat(lines, "\n")
end

local function IsActiveClickPhase(down)
    local useOnKeyDown = false
    if C_CVar and C_CVar.GetCVarBool then
        useOnKeyDown = C_CVar.GetCVarBool("ActionButtonUseKeyDown") == true
    elseif GetCVarBool then
        useOnKeyDown = GetCVarBool("ActionButtonUseKeyDown") == true
    end
    local isDown = down == true
    return (isDown and useOnKeyDown) or (not isDown and not useOnKeyDown)
end

local lastCombatMacro = nil
local actionButton = CreateFrame("Button", "SwiftMountActionButton", nil, "SecureActionButtonTemplate")
actionButton:RegisterForClicks("AnyDown", "AnyUp")

function ns.RefreshCombatFallbackMacro()
    if InCombatLockdown and InCombatLockdown() then
        return
    end
    local macro = BuildCombatMobilityMacro()
    if macro == lastCombatMacro and actionButton:GetAttribute("type") == "macro" then
        return
    end
    actionButton:SetAttribute("type", "macro")
    actionButton:SetAttribute("macrotext", macro)
    lastCombatMacro = macro
end

local function MigrateLegacyBinding()
    if (InCombatLockdown and InCombatLockdown()) or not (GetBindingKey and SetBinding) then
        return
    end
    local ctx = C_KeyBindings and C_KeyBindings.GetBindingContextForAction and C_KeyBindings.GetBindingContextForAction(BINDING_ACTION) or nil
    local existing1 = GetBindingKey(BINDING_ACTION, nil, ctx)
    if existing1 and existing1 ~= "" then
        return
    end
    local legacyCtx = C_KeyBindings and C_KeyBindings.GetBindingContextForAction and C_KeyBindings.GetBindingContextForAction(LEGACY_BINDING_ACTION) or nil
    local old1, old2 = GetBindingKey(LEGACY_BINDING_ACTION, nil, legacyCtx)
    if not old1 and not old2 then
        return
    end
    if old1 then
        SetBinding(old1, BINDING_ACTION, ctx)
    end
    if old2 then
        SetBinding(old2, BINDING_ACTION, ctx)
    end
    if SaveBindings and GetCurrentBindingSet then
        SaveBindings(GetCurrentBindingSet())
    end
    if ns.RefreshKeybindButton then
        ns.RefreshKeybindButton()
    end
end

function ns.SummonMount(forceRandom, suppressNoMountError)
    if UnitOnTaxi and UnitOnTaxi("player") then
        return false
    end

    if IsMounted and IsMounted() then
        if Dismount then
            Dismount()
        end
        return true
    end

    if InCombatLockdown and InCombatLockdown() then
        if not suppressNoMountError then
            ns.Print(L.ERR_IN_COMBAT)
        end
        return false
    end

    if not (C_MountJournal and C_MountJournal.GetMountIDs and C_MountJournal.SummonByID) then
        if not suppressNoMountError then
            ns.Print(L.ERR_NO_USABLE_MOUNT)
        end
        return false
    end

    local wantRandom = forceRandom == true
    local inWater = (IsSubmerged and IsSubmerged())
        or (SwiftMountDB and SwiftMountDB.preferAquaticInWater and IsSwimming and IsSwimming())

    if not wantRandom and not inWater then
        if TrySummonDefaultMount() then
            return true
        end
    end

    local preferFastest = SwiftMountDB and SwiftMountDB.preferFastest == true
    local preferFavorites = SwiftMountDB and SwiftMountDB.preferFavorites == true
    local maxGround = ns.GetPlayerRidingSpeeds()
    local owned = EnsureCollectedMounts()
    local checkUsability = C_MountJournal.GetMountUsabilityByID

    WipeTable(aquaticBest)
    WipeTable(groundBest)
    WipeTable(groundFallbackBest)
    WipeTable(favAquaticBest)
    WipeTable(favGroundBest)
    WipeTable(favGroundFallbackBest)
    local bestAquaticScore = -1
    local bestGroundScore = -1
    local bestFallbackScore = -1
    local bestFavAquaticScore = -1
    local bestFavGroundScore = -1
    local bestFavFallbackScore = -1

    for i = 1, #owned do
        local entry = owned[i]
        local mountID = entry.mountID
        local isUsable = true
        if checkUsability then
            isUsable = checkUsability(mountID, true)
        end
        if isUsable then
            local profile = ns.GetMountProfile(mountID, entry.spellID)
            local groundSpeed = GetEffectiveGroundSpeed(profile, maxGround)
            local isFav = preferFavorites and entry.isFavorite

            if profile.isAquatic then
                local aquaticScore = profile.isTurtle and 60 or 100
                bestAquaticScore = AddCandidate(aquaticBest, bestAquaticScore, mountID, aquaticScore, preferFastest)
                if isFav then
                    bestFavAquaticScore = AddCandidate(favAquaticBest, bestFavAquaticScore, mountID, aquaticScore, preferFastest)
                end
            end
            if not profile.isUnderwaterOnly then
                if profile.isTurtle then
                    bestFallbackScore = AddCandidate(groundFallbackBest, bestFallbackScore, mountID, groundSpeed, preferFastest)
                    if isFav then
                        bestFavFallbackScore = AddCandidate(favGroundFallbackBest, bestFavFallbackScore, mountID, groundSpeed, preferFastest)
                    end
                else
                    bestGroundScore = AddCandidate(groundBest, bestGroundScore, mountID, groundSpeed, preferFastest)
                    if isFav then
                        bestFavGroundScore = AddCandidate(favGroundBest, bestFavGroundScore, mountID, groundSpeed, preferFastest)
                    end
                end
            end
        end
    end

    local activeBucket
    if inWater and #aquaticBest > 0 then
        if not wantRandom and IsDefaultMountAquatic() and TrySummonDefaultMount() then
            return true
        end
        if preferFavorites and #favAquaticBest > 0 then
            activeBucket = favAquaticBest
        else
            activeBucket = aquaticBest
        end
    else
        if not wantRandom and TrySummonDefaultMount() then
            return true
        end
        if preferFavorites and #favGroundBest > 0 then
            activeBucket = favGroundBest
        elseif #groundBest > 0 then
            activeBucket = groundBest
        elseif preferFavorites and #favGroundFallbackBest > 0 then
            activeBucket = favGroundFallbackBest
        elseif #groundFallbackBest > 0 then
            activeBucket = groundFallbackBest
        elseif preferFavorites and #favAquaticBest > 0 then
            activeBucket = favAquaticBest
        elseif #aquaticBest > 0 then
            activeBucket = aquaticBest
        else
            if not suppressNoMountError then
                ns.Print(L.ERR_NO_USABLE_MOUNT)
            end
            return false
        end
    end

    local chosenID = PickRandomAvoidingRepeat(activeBucket)
    if not chosenID then
        if not suppressNoMountError then
            ns.Print(L.ERR_NO_USABLE_MOUNT)
        end
        return false
    end

    ns.lastSummonedMountID = chosenID
    C_MountJournal.SummonByID(chosenID)
    return true
end

actionButton:SetScript("PreClick", function(self, _, down)
    if not IsActiveClickPhase(down) then
        return
    end
    if UnitOnTaxi and UnitOnTaxi("player") then
        if not (InCombatLockdown and InCombatLockdown()) then
            lastCombatMacro = nil
            self:SetAttribute("type", nil)
            self:SetAttribute("macrotext", nil)
        end
        return
    end
    if InCombatLockdown and InCombatLockdown() then
        if not (IsMounted and IsMounted()) and not (SwiftMountCharDB and SwiftMountCharDB.useMobilityFallback) then
            ns.Print(L.ERR_IN_COMBAT)
        end
        return
    end

    lastCombatMacro = nil

    if IsMounted and IsMounted() then
        self:SetAttribute("type", nil)
        self:SetAttribute("macrotext", nil)
        if Dismount then
            Dismount()
        end
        return
    end

    local useFallback = SwiftMountCharDB and SwiftMountCharDB.useMobilityFallback == true
    local isIndoors = IsIndoors and IsIndoors() == true
    local isMoving = IsPlayerMoving()
    local inWater = (IsSubmerged and IsSubmerged())
        or (SwiftMountDB and SwiftMountDB.preferAquaticInWater and IsSwimming and IsSwimming())

    if useFallback and (isIndoors or isMoving) then
        local spellName = GetOutOfCombatMobilitySpell(isIndoors, inWater)
        if spellName then
            self:SetAttribute("type", "macro")
            self:SetAttribute("macrotext", "/cast " .. spellName)
            return
        end
        if isIndoors then
            self:SetAttribute("type", nil)
            self:SetAttribute("macrotext", nil)
            ns.Print(L.ERR_NO_USABLE_MOUNT)
            return
        end
    end

    local summoned = ns.SummonMount(false, useFallback)
    if summoned then
        self:SetAttribute("type", nil)
        self:SetAttribute("macrotext", nil)
        return
    end

    if useFallback then
        local spellName = GetOutOfCombatMobilitySpell(isIndoors, inWater)
        if spellName then
            self:SetAttribute("type", "macro")
            self:SetAttribute("macrotext", "/cast " .. spellName)
            return
        end
    end

    self:SetAttribute("type", nil)
    self:SetAttribute("macrotext", nil)
    if useFallback then
        ns.Print(L.ERR_NO_USABLE_MOUNT)
    end
end)

actionButton:SetScript("PostClick", function()
    if not (InCombatLockdown and InCombatLockdown()) then
        ns.RefreshCombatFallbackMacro()
    end
end)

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
SLASH_SWIFTMOUNT2 = "/swiftmount"
SlashCmdList.SWIFTMOUNT = function(msg)
    local cmd = TrimLower(msg)
    if cmd == "" then
        ns.SummonMount(false)
    elseif cmd == "random" or cmd == "r" then
        ns.SummonMount(true)
    elseif cmd == "clear" then
        ns.ClearDefaultMountID()
    elseif cmd == "options" or cmd == "config" then
        if ns.OpenOptions then
            ns.OpenOptions()
        else
            ns.Print(L.OPTIONS_UNAVAILABLE)
        end
    else
        ns.Print(L.MSG_HELP)
    end
end

local addonLoaded = false
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("SPELLS_CHANGED")
eventFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
eventFrame:RegisterEvent("COMPANION_LEARNED")
eventFrame:RegisterEvent("COMPANION_UNLEARNED")
eventFrame:RegisterEvent("NEW_MOUNT_ADDED")
eventFrame:RegisterEvent("MOUNT_JOURNAL_SEARCH_UPDATED")
eventFrame:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" then
        local hooked = false
        if arg1 == addonName then
            addonLoaded = true
            InitSavedVariables()
            ns.RefreshCombatFallbackMacro()
            if ns.RegisterOptions then
                ns.RegisterOptions()
            end
            if ns.TryHookMountJournal then
                hooked = ns.TryHookMountJournal()
            end
        elseif arg1 == "Blizzard_Collections" then
            if ns.TryHookMountJournal then
                hooked = ns.TryHookMountJournal()
            end
        end
        if addonLoaded and hooked then
            self:UnregisterEvent("ADDON_LOADED")
        end
    elseif event == "PLAYER_LOGIN" then
        self:UnregisterEvent("PLAYER_LOGIN")
        MigrateLegacyBinding()
        ns.RefreshCombatFallbackMacro()
    elseif event == "SPELLS_CHANGED" or event == "PLAYER_REGEN_ENABLED" then
        ns.RefreshCombatFallbackMacro()
    elseif event == "COMPANION_LEARNED"
        or event == "COMPANION_UNLEARNED"
        or event == "NEW_MOUNT_ADDED"
        or event == "MOUNT_JOURNAL_SEARCH_UPDATED" then
        ns.InvalidateCollectedMounts()
    end
end)

if hooksecurefunc and C_MountJournal and type(C_MountJournal.SetIsFavorite) == "function" then
    hooksecurefunc(C_MountJournal, "SetIsFavorite", function()
        ns.InvalidateCollectedMounts()
    end)
end
