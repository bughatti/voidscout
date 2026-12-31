----------------------------------------------------------------------
-- VoidScout ForeverTooltip (WoW Forever only, TOC [AllowLoadGameType camelot]): the VoidScout lines on a player's
-- tooltip, like retail's (the user, 2026-12-09: "in retail when you hover a player the tooltip showed voidscout, we
-- need to get that working in here along with showing pvp info" -> "its suppose to be like raider, wcl in retail, the
-- data it shows" -> "also the item level the player has").
--
-- Retail's lines come from VoidScoutBundle.lua, which Forever doesn't load (its data is retail content). Forever's:
--   Item level   measured live: VoidScout's inspect of the players you hover (ForeverGear: out of combat, once per
--                player per 10 minutes); appears a moment after you hover, the tooltip redraws when it arrives
--   Raids /      Blizzard's own boss-kill statistics for level-60 characters: the 3 places done most, one row each
--   Dungeons     with the count on the right, from VoidScoutForeverBundle.lua (tools/cmd/forever-bundle)
--   VoidScout    the voidscout.io score from fights players uploaded, its three best strengths and how many fights
--   PvP          Blizzard's PvP rank, honorable kills and battlegrounds played / won
-- A player with none of these gets no lines. Names on Forever have two parts ("Vede Tinkerline"): the bundle is keyed
-- "Name-Surname", as UnitName gives them. A hidden (secret) name, e.g. in a battleground, is skipped.
-- VoidScoutDB.foreverTooltip = false turns it off.
----------------------------------------------------------------------
local _, scoutNS = ...
if scoutNS.scoutOff == true then return end   -- VoidScout Parts.lua: the Scout part (scores, fight recording) is off
if (select(4, GetBuildInfo()) or 0) >= 100000 then return end   -- WoW Forever only

local function secret(v) return issecretvalue and issecretvalue(v) end
local GREY, PURPLE, LABEL = "|cff888888", "|cffa335ee", "|cffaaaaaa"

local function comma(n)
    local s = tostring(math.floor(n))
    while true do
        local t, k = s:gsub("^(%d+)(%d%d%d)", "%1,%2")
        s = t
        if k == 0 then return s end
    end
end

local function scoreColor(score)
    if score >= 80 then return "|cff1eff00" end
    if score >= 50 then return "|cffffffff" end
    return "|cff9e9e9e"
end

local function ilvlOf(key)
    local G = VoidScout and VoidScout.ForeverGear
    if not (G and G.Get) then return nil end
    local ok, ilvl = pcall(G.Get, key)
    if ok and type(ilvl) == "number" and ilvl > 0 then return ilvl end
end

-- "Strat=4;BRD=3;LBRS=3" -> a header row and one row per place, name left, count right (the user 12-09: "small name
-- then number to the right of the name, all under each other")
local function placeRows(out, header, s)
    if type(s) ~= "string" or s == "" then return end
    local rows = {}
    for name, n in s:gmatch("([^;=]+)=([^;]+)") do rows[#rows + 1] = { "   " .. name, n } end
    if #rows == 0 then return end
    out[#out + 1] = LABEL .. header .. "|r"
    for _, r in ipairs(rows) do out[#out + 1] = r end
end

-- the lines for one player key, or nil. Every fact is a row: label left, value right, details indented under it (the
-- user 12-09: "still way too wide ... stack those also"), so the tooltip stays narrow. A line is a string (a header)
-- or { left, right }.
local function Lines(key)
    local B = VoidScoutForever and VoidScoutForever.players
    local e = B and B[key]
    local out = {}
    local function row(l, r) out[#out + 1] = { l, r } end
    local function sub(l, r) out[#out + 1] = { GREY .. "   " .. l .. "|r", GREY .. r .. "|r" } end
    local ilvl = ilvlOf(key)
    if ilvl then row(LABEL .. "Item level|r", tostring(ilvl)) end
    if e then
        local raids, dungeons = e[11], e[12]
        placeRows(out, "Raids", raids)
        placeRows(out, "Dungeons", dungeons)
        local fights, score = e[5] or 0, e[6] or -1
        if score >= 0 then
            row(LABEL .. "VoidScout score|r", scoreColor(score) .. score .. "|r")
            -- its three best strengths, "Avoidance 100, Teamwork 100, Activity 100"
            if type(e[10]) == "string" then
                for name, v in e[10]:gmatch("(%a+) (%d+)") do sub(name, v) end
            end
            -- how many fights the score stands on (3 or 400); no boss kills (the Dungeons rows show clears) and no
            -- last fight (the user 12-09: "definately dont need last fight")
            sub("Fights", comma(fights))
        end
        local rank, hks, played, won = e[1] or 0, e[2] or 0, e[3] or 0, e[4] or 0
        if rank > 0 then row(LABEL .. "PvP rank|r", tostring(rank)) end
        if hks > 0 then row(LABEL .. "Honorable kills|r", comma(hks)) end
        if played > 0 then
            row(LABEL .. "Battlegrounds|r", comma(played))
            sub("Won", math.floor(won / played * 100 + 0.5) .. "%")
        end
    end
    -- (only the site's / Blizzard's data and the live item level: no fallback to fights recorded on this PC, which
    -- would show a score for a player who opted out of voidscout.io -- Codex Sol 12-09; the score card keeps those)
    if #out == 0 then return nil end
    return out
end

local shownKey, shownUnit   -- the player on the tooltip now (to redraw when their item level arrives)

local function OnUnitTooltip(tt)
    if tt ~= GameTooltip then return end
    shownKey, shownUnit = nil, nil
    if VoidScoutDB and VoidScoutDB.foreverTooltip == false then return end
    local _, unit = tt:GetUnit()
    if not unit or secret(unit) then return end
    local okP, isPlayer = pcall(UnitIsPlayer, unit)
    if not okP or secret(isPlayer) or not isPlayer then return end
    local okN, name, surname = pcall(UnitName, unit)
    if not okN or type(name) ~= "string" or secret(name) or name == "" then return end
    if type(surname) ~= "string" or secret(surname) or surname == "" then return end
    local key = name .. "-" .. surname
    shownKey, shownUnit = key, unit
    local lines = Lines(key)
    if not lines then return end
    VoidTipLines.Add(tt, " ")
    VoidTipLines.Add(tt, PURPLE .. "VoidScout|r")
    -- no wrap: one line per fact (wrapped, "Shaper's Terrace" broke over two lines; the user 12-09)
    for _, l in ipairs(lines) do
        if type(l) == "table" then tt:AddDoubleLine(l[1], l[2], 1, 1, 1, 1, 1, 1) else VoidTipLines.Add(tt, l, 1, 1, 1, false) end
    end
    tt:Show()
end

-- an item level arrived for the player on the tooltip: draw it again (out of combat; the unit must still be them)
local function OnIlvl(key)
    if key ~= shownKey or not shownUnit or InCombatLockdown() then return end
    if not GameTooltip:IsShown() then return end
    local _, unit = GameTooltip:GetUnit()
    if unit ~= shownUnit then return end
    local okN, name, surname = pcall(UnitName, unit)
    if not okN or secret(name) or secret(surname) or (name or "") .. "-" .. (surname or "") ~= key then return end
    GameTooltip:SetUnit(unit)
end

VoidScout = VoidScout or {}
VoidScout.ForeverTooltip = { Lines = Lines, OnIlvl = OnIlvl }

if TooltipDataProcessor and Enum and Enum.TooltipDataType and Enum.TooltipDataType.Unit then
    TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Unit, function(tt) pcall(OnUnitTooltip, tt) end)
elseif GameTooltip and GameTooltip.HookScript then
    GameTooltip:HookScript("OnTooltipSetUnit", function(tt) pcall(OnUnitTooltip, tt) end)
end
-- ForeverGear loads before this file (TOC order)
if VoidScout.ForeverGear and VoidScout.ForeverGear.OnUpdate then
    VoidScout.ForeverGear.OnUpdate(function(key) pcall(OnIlvl, key) end)
end
