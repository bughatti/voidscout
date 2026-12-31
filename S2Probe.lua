-- VoidScout.S2Probe: one-shot Season 2 data probe (/vs s2).
-- Dumps to a COPYABLE popup (never chat): current M+ season ID, the season's
-- challenge-map table (id/name/timer), and every Encounter Journal instance of
-- the latest tier with BOTH encounter IDs per boss -- journalEncounterID (EJ)
-- and dungeonEncounterID (what ENCOUNTER_START / our fights table uses).
-- Purpose: feed the backend S2 config (season id, Venomous Abyss + new dungeon
-- encounter IDs, M+ timer data) without hand-copying from wowhead.

-- Borders are one screen pixel (tools/cmd/pixelfix, 2026-11-09). WoW snaps each border
-- piece to the pixel grid, and a thin line on a fractional position can snap to 0 px: a side
-- of a box vanishes. VoidPX() asks for one real pixel, and the hook below (installed once, by
-- the first Void addon loaded) turns snapping off on the edges of flat WHITE8X8 borders, like
-- Blizzard's NineSliceUtil.DisableSharpening, so a 1 px line always covers a pixel. It also
-- moves the border 1/8 px up-left: a side sitting exactly on a pixel's middle (a box centred
-- in an odd-width window) covered no pixel and vanished (2026-11-12).
local _, scoutNS = ...
if scoutNS.scoutOff == true then return end   -- VoidScout Parts.lua: the Scout part (scores, fight recording) is off
local function VoidPX()
    local s = UIParent and UIParent:GetEffectiveScale()
    if s and s > 0 and PixelUtil and PixelUtil.GetPixelToUIUnitFactor then return PixelUtil.GetPixelToUIUnitFactor() / s end
    return 1
end
if not _G.__VoidBorderHook2 and hooksecurefunc and NineSliceUtil and NineSliceUtil.ApplyLayout then
    _G.__VoidBorderHook2 = true
    local EDGES = { "TopEdge", "BottomEdge", "LeftEdge", "RightEdge",
                    "TopLeftCorner", "TopRightCorner", "BottomLeftCorner", "BottomRightCorner" }
    hooksecurefunc(NineSliceUtil, "ApplyLayout", function(c)
        local i = type(c) == "table" and c.backdropInfo
        local e = i and i.edgeFile
        if type(e) ~= "string" or not e:lower():find("white8x8", 1, true) or (tonumber(i.edgeSize) or 0) > 3 then return end
        for _, k in ipairs(EDGES) do
            local t = c[k]
            if t and t.SetSnapToPixelGrid then
                t:SetSnapToPixelGrid(false)
                t:SetTexelSnappingBias(0)
            end
        end
        -- the corners hold the box's own points; the edges and the background hang off them
        local sc = c.GetEffectiveScale and c:GetEffectiveScale()
        if not (sc and sc > 0 and PixelUtil and PixelUtil.GetPixelToUIUnitFactor) then return end
        local d = PixelUtil.GetPixelToUIUnitFactor() / sc / 8
        for n = 5, 8 do
            local t = c[EDGES[n]]
            if t and t.GetNumPoints and t:GetNumPoints() == 1 then
                local p, rel, rp, x, y = t:GetPoint(1)
                if rel == c then
                    t:ClearAllPoints()
                    t:SetPoint(p, c, rp, (x or 0) - d, (y or 0) + d)
                end
            end
        end
    end)
end
local _, ns = ...   -- ns.Move (VoidMove.lua)
local VoidScout = _G.VoidScout
local P = {}
if VoidScout then VoidScout.S2Probe = P end

local function safe(fn, ...)
    if not fn then return nil end
    local ok, a, b, c, d, e, f, g, h = pcall(fn, ...)
    if ok then return a, b, c, d, e, f, g, h end
end

local copyFrame
local function ShowCopy(text)
    if not copyFrame then
        copyFrame = CreateFrame("Frame", "VoidScoutS2Copy", UIParent, "BackdropTemplate")
        copyFrame:SetSize(560, 420); copyFrame:SetPoint("CENTER")
        copyFrame:SetFrameStrata("FULLSCREEN_DIALOG"); copyFrame:SetToplevel(true)
        copyFrame:SetMovable(true); copyFrame:EnableMouse(true); copyFrame:RegisterForDrag("LeftButton")
        copyFrame:SetScript("OnDragStart", copyFrame.StartMoving)
        copyFrame:SetScript("OnDragStop", copyFrame.StopMovingOrSizing)
        ns.Move(copyFrame, { db = function() return VoidScoutDB end, key = "s2copy" })   -- drag + kept after a restart (VoidMove.lua)
        copyFrame:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = VoidPX() })
        copyFrame:SetBackdropColor(0.05, 0.05, 0.08, 0.97)
        copyFrame:SetBackdropBorderColor(0.3, 0.6, 0.9, 0.8)
        local title = copyFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        title:SetPoint("TOP", 0, -8); title:SetText("VoidScout — S2 Probe (Ctrl+C, paste to Claude)")
        local close = CreateFrame("Button", nil, copyFrame, "UIPanelCloseButton"); close:SetPoint("TOPRIGHT", 2, 2)
        local scroll = CreateFrame("ScrollFrame", nil, copyFrame, "UIPanelScrollFrameTemplate")
        scroll:SetPoint("TOPLEFT", 12, -30); scroll:SetPoint("BOTTOMRIGHT", -30, 12)
        local eb = CreateFrame("EditBox", nil, scroll)
        eb:SetMultiLine(true); eb:SetFontObject(ChatFontNormal); eb:SetWidth(500)
        eb:SetAutoFocus(false)
        eb:SetScript("OnEscapePressed", function() copyFrame:Hide() end)
        scroll:SetScrollChild(eb)
        copyFrame.eb = eb
    end
    copyFrame.eb:SetText(text)
    copyFrame:Show()
    copyFrame.eb:SetFocus()
    copyFrame.eb:HighlightText()
end

function P:Run()
    local out = {}
    local function add(fmt, ...) out[#out + 1] = select("#", ...) > 0 and fmt:format(...) or fmt end

    add("== VoidScout S2 probe, %s ==", date("%Y-%m-%d %H:%M"))
    add("build: %s (%s)", (select(1, GetBuildInfo())) or "?", (select(2, GetBuildInfo())) or "?")

    -- M+ season + challenge maps
    add("\n-- MythicPlus --")
    add("currentSeason: %s", tostring(safe(C_MythicPlus.GetCurrentSeason)))
    add("currentUIDisplaySeason: %s", tostring(safe(C_MythicPlus.GetCurrentUIDisplaySeason)))
    local maps = safe(C_ChallengeMode.GetMapTable) or {}
    add("challengeMaps (%d):", #maps)
    for _, mid in ipairs(maps) do
        local name, id, timeLimit = safe(C_ChallengeMode.GetMapUIInfo, mid)
        add("  %d\t%s\ttimer=%ss", id or mid, name or "?", tostring(timeLimit))
    end

    -- Encounter Journal: latest tier, all instances, both encounter IDs
    safe(C_AddOns.LoadAddOn, "Blizzard_EncounterJournal")
    local numTiers = safe(EJ_GetNumTiers) or 0
    safe(EJ_SelectTier, numTiers)
    add("\n-- EncounterJournal tier %d/%d --", numTiers, numTiers)
    for _, isRaid in ipairs({ true, false }) do
        add(isRaid and "\n[RAIDS]" or "\n[DUNGEONS]")
        local i = 1
        while true do
            local instID, instName = safe(EJ_GetInstanceByIndex, i, isRaid)
            if not instID then break end
            add("%s (journalInstance %d):", instName or "?", instID)
            safe(EJ_SelectInstance, instID)
            local b = 1
            while true do
                -- name, desc, journalEncounterID, rootSection, link, journalInstanceID, dungeonEncounterID, instanceID
                local bName, _, jID, _, _, _, dID = safe(EJ_GetEncounterInfoByIndex, b, instID)
                if not bName then break end
                add("  boss %d\t%s\tjournalEnc=%s\tdungeonEnc=%s", b, bName, tostring(jID), tostring(dID))
                b = b + 1
            end
            i = i + 1
        end
    end

    ShowCopy(table.concat(out, "\n"))
end
