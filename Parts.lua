----------------------------------------------------------------------
-- VoidScout parts (the VoidScout grouping, 2026-12-31; the user: "we're going to call this group Void Scout ...
-- looking for group ... the calendar, and ... the pug"). One addon, a checkbox per part, and a part that's off runs
-- nothing: every file of a part stands down on its first statements (scoutNS.<part>Off), before it makes a frame, an
-- event, a timer or a hook (the rule since voidbars#1; proven by tools/cmd/vscout-parts-test).
--
--   scout     scores in the Group Finder, fight recording, the voidscout.io consent (VoidScout's own)
--   lfg       Looking for group: the LFG board (WoW Forever only)                            was VoidLFG
--   calendar  the Void calendar, every event in your own time                                  was VoidCalendar
--   pug       pug raid lockouts and leaders (retail only)                                      was VoidPug
--
-- On / off is saved per character (VoidScoutCharDB.parts); a change takes a /reload. "## LoadSavedVariablesFirst: 1"
-- (VoidScout.toc): the saved data is there before the files run, so the parts are decided here at file load.
-- First time (no choice saved yet): a part is on if this character had that old addon on (Scout: if VoidScout was used);
-- a fresh install starts with every part off and says once where to turn them on (the VoidBags rule, 12-27).
-- An old FULL VoidLFG / VoidCalendar / VoidPug (before its 1.0 stub) still on runs that part; the copy here waits.
-- Saved data moves once from the old names (their 1.0 stubs keep it loadable and load first: OptionalDeps).
----------------------------------------------------------------------
local _, ns = ...

local M = {}
ns.Parts = M
VoidScoutParts = M   -- (the Void hub page and the stubs read it)

local function forever() return (select(4, GetBuildInfo()) or 0) < 100000 end
M.forever = forever()

M.PARTS = {
    { key = "scout", label = "Scout", icon = "Interface\\Icons\\INV_Misc_Spyglass_03",
      desc = "Scores for players and groups in the Group Finder, and your fights recorded (shared with voidscout.io only if you allow it)." },
    -- (WoW Forever only: VoidLFG's retail Watch Finder is parked, the user 12-31: "just disable the watchfinder for now")
    { key = "lfg", label = "Looking for group", old = "VoidLFG", foreverOnly = true, icon = "Interface\\Icons\\INV_Misc_GroupNeedMore",
      desc = "Every LFG chat post and Group Finder listing on one board, with where each player is (WoW Forever)." },
    { key = "calendar", label = "Calendar", old = "VoidCalendar", icon = "Interface\\Icons\\INV_Misc_Note_03",
      desc = "The Void calendar: every event in your own time, with reminders." },
    { key = "pug", label = "Pug raids", old = "VoidPug", retailOnly = true, icon = "Interface\\Icons\\INV_Misc_GroupLooking",
      desc = "Pug raid lockouts, rosters and boss kills, and the leaders worth keeping (retail)." },
}
M.OLD_STUB = { VoidLFG = 1, VoidCalendar = 1, VoidPug = 1 }   -- from this version on the old addon is only a stub
M.partRunning = {}   -- what runs this session (fixed at load: a change needs a reload)
M.partStart = {}     -- each checkbox as it was when this session loaded (pending = moved since)

local function me() return (UnitGUID and UnitGUID("player")) or (UnitName and UnitName("player")) end

local function installed(name)
    if not (C_AddOns and C_AddOns.GetAddOnInfo) then return false end
    local ok, n, _, _, _, reason = pcall(C_AddOns.GetAddOnInfo, name)
    return ok and n ~= nil and reason ~= "MISSING"
end

-- (a character's GUID, as Blizzard's own AddOns list passes: a NAME is ignored on WoW Forever, seen 12-20)
local function addonEnabled(name)
    if not (C_AddOns and C_AddOns.GetAddOnEnableState) then return false end
    local ok, st = pcall(C_AddOns.GetAddOnEnableState, name, me())
    return ok and (tonumber(st) or 0) > 0
end

local function addonVersion(name)
    if not (C_AddOns and C_AddOns.GetAddOnMetadata) then return nil end
    local ok, v = pcall(C_AddOns.GetAddOnMetadata, name, "Version")
    return ok and v and (tonumber(tostring(v):match("^(%d+)")) or 0) or nil
end

local function loaded(name)
    local f = C_AddOns and C_AddOns.IsAddOnLoaded or IsAddOnLoaded
    if not f then return addonEnabled(name) end
    local ok, l = pcall(f, name)
    return ok and l and true or false
end

local function charParts()
    VoidScoutCharDB = type(VoidScoutCharDB) == "table" and VoidScoutCharDB or {}
    if type(VoidScoutCharDB.parts) ~= "table" then VoidScoutCharDB.parts = {} end
    return VoidScoutCharDB.parts
end

-- the old FULL addon (before its stub) is loaded: its part runs there, the copy inside VoidScout waits
local function oldFull(name) return installed(name) and (addonVersion(name) or 0) < M.OLD_STUB[name] and loaded(name) end
M.OLD_RUNNING = { lfg = oldFull("VoidLFG"), calendar = oldFull("VoidCalendar"), pug = oldFull("VoidPug") }

function M:PartByKey(key)
    for _, p in ipairs(M.PARTS) do if p.key == key then return p end end
end

function M:PartState(p)
    if p.retailOnly and M.forever then return { wanted = false, running = false, where = "forever" } end
    if p.foreverOnly and not M.forever then return { wanted = false, running = false, where = "retail" } end
    if M.OLD_RUNNING[p.key] then return { wanted = true, running = true, where = "old" } end
    return { wanted = charParts()[p.key] == true, running = M.partRunning[p.key] and true or false,
             where = "inside", start = M.partStart[p.key] }
end

function M:SetPartWanted(p, on)
    if M.OLD_RUNNING[p.key] or (p.retailOnly and M.forever) or (p.foreverOnly and not M.forever) then return end
    charParts()[p.key] = on and true or false
end

function M:PartChanged(s)
    return s.where == "inside" and s.start ~= nil and s.wanted ~= s.start
end

function M:PartsPending()
    local n = 0
    for _, p in ipairs(M.PARTS) do if M:PartChanged(M:PartState(p)) then n = n + 1 end end
    return n
end

-- VoidScout was used on this account before the grouping (its saved data holds more than the parts table)
local function usedBefore()
    local d = VoidScoutDB
    if type(d) ~= "table" then return false end
    for k in pairs(d) do if k ~= "chars" then return true end end
    return false
end

function M:OnLoadParts()
    local parts = charParts()
    if parts.scout == nil then parts.scout = usedBefore() end
    for key, name in pairs({ lfg = "VoidLFG", calendar = "VoidCalendar", pug = "VoidPug" }) do
        if parts[key] == nil then parts[key] = installed(name) and addonEnabled(name) or false end
    end
    for _, p in ipairs(M.PARTS) do
        local run = parts[p.key] and not M.OLD_RUNNING[p.key] and true or false
        if (p.retailOnly and M.forever) or (p.foreverOnly and not M.forever) then run = false end
        M.partRunning[p.key] = run
        M.partStart[p.key] = parts[p.key] and true or false
    end
    ns.scoutOff = not M.partRunning.scout        -- VoidScout's own files
    ns.lfgOff = not M.partRunning.lfg            -- LFG\*.lua
    ns.LFG = setmetatable({}, { __index = ns })      -- each part's own table, falling back to VoidScout's for the shared files
    ns.calendarOff = not M.partRunning.calendar  -- Calendar\*.lua
    ns.Calendar = setmetatable({}, { __index = ns })
    ns.pugOff = not M.partRunning.pug            -- Pug\*.lua
    ns.Pug = setmetatable({}, { __index = ns })
    ns.allOff = not (M.partRunning.scout or M.partRunning.lfg or M.partRunning.calendar or M.partRunning.pug)
end
M:OnLoadParts()

----------------------------------------------------------------------
-- Saved data handed over once from the old addons' names (the same deep merge as VoidLayer's, Astra 12-30: a fresh
-- table here must not shadow the old data). A part that's off leaves its old data where it is until it's turned on.
----------------------------------------------------------------------
local function isRecord(v)
    if type(v) ~= "table" then return false end
    for k in pairs(v) do if type(k) ~= "number" then return true end end
    return false
end
local function isList(t)
    if type(t) ~= "table" or next(t) == nil then return false end
    for k, v in pairs(t) do
        if type(k) ~= "number" or k < 1 or k % 1 ~= 0 then return false end
        if type(v) == "table" and not isRecord(v) then return false end
    end
    return true
end
-- a record's whole content, nested tables included (Astra 12-31: two records equal only in their plain fields were taken
-- for one and the old one's nested data was lost)
local function recKey(r, depth)
    if type(r) ~= "table" then return type(r) .. ":" .. tostring(r) end   -- (1 and "1" are different values)
    depth = depth or 0
    if depth > 8 then return "table:" .. tostring(r) end   -- (saved data is a tree; a guard all the same)
    local parts = {}
    for k, v in pairs(r) do parts[#parts + 1] = type(k) .. ":" .. tostring(k) .. "=" .. recKey(v, depth + 1) end
    table.sort(parts)
    return "{" .. table.concat(parts, "|") .. "}"
end
local function mergeInto(new, old)
    if isList(new) and isList(old) then
        local have = {}
        for _, r in pairs(new) do have[recKey(r)] = true end
        for _, r in pairs(old) do   -- (pairs: nothing skipped even past a hole)
            local k = recKey(r)
            if not have[k] then new[#new + 1] = r; have[k] = true end
        end
        return
    end
    for k, v in pairs(old) do
        local cur = new[k]
        if cur == nil then
            new[k] = v
        elseif type(cur) == "table" and type(v) == "table" then
            mergeInto(cur, v)
        end
    end
end
M.mergeInto = mergeInto   -- (tests)

local function takeOver(oldName, newName, flag)
    local old = rawget(_G, oldName)
    if type(old) ~= "table" or old.movedToScout then return false end
    local new = rawget(_G, newName)
    if type(new) ~= "table" or next(new) == nil then
        rawset(_G, newName, old)                       -- the table itself: nothing copied
        new = old
    else
        mergeInto(new, old)
    end
    new[flag] = time and time() or true
    rawset(_G, oldName, { movedToScout = time and time() or true })
    return true
end
if not ns.lfgOff then
    local a = takeOver("VoidLFGDB", "VoidScoutLFGDB", "fromVoidLFG")
    local c = takeOver("VoidLFGCharDB", "VoidScoutLFGCharDB", "fromVoidLFG")
    M.lfgHandedOver = a or c
end
if not ns.calendarOff then
    local a = takeOver("VoidCalendarDB", "VoidScoutCalendarDB", "fromVoidCalendar")
    local l = takeOver("VoidCalendarLog", "VoidScoutCalendarLog", "fromVoidCalendar")
    local c = takeOver("VoidCalendarCharDB", "VoidScoutCalendarCharDB", "fromVoidCalendar")
    M.calendarHandedOver = a or l or c
end
if not ns.pugOff then
    local a = takeOver("VoidPugDB", "VoidScoutPugDB", "fromVoidPug")
    local c = takeOver("VoidPugCharDB", "VoidScoutPugCharDB", "fromVoidPug")
    M.pugHandedOver = a or c
end

----------------------------------------------------------------------
-- The parts on a CLICK, everywhere (retail too: the Void hub window is WoW Forever only there). One small checkbox
-- menu, opened from the Void minimap panel (VoidScout's "Parts..." line) and VoidScout's own minimap button menu.
----------------------------------------------------------------------
function M:MenuGenerator(_, root)
    root:CreateTitle("VoidScout: parts")
    for _, p in ipairs(M.PARTS) do
        local st = M:PartState(p)
        if st.where == "forever" then
            root:CreateTitle("|cff8c8c9e" .. p.label .. ": retail only|r")
        elseif st.where == "retail" then
            root:CreateTitle("|cff8c8c9e" .. p.label .. ": WoW Forever only|r")
        elseif st.where == "old" then
            root:CreateTitle("|cffffd100" .. p.label .. ": your old " .. (p.old or "") .. " runs it|r")
        else
            root:CreateCheckbox(p.label, function() return M:PartState(p).wanted end, function()
                M:SetPartWanted(p, not M:PartState(p).wanted)
                return MenuResponse and MenuResponse.Refresh
            end)
        end
    end
    root:CreateTitle("|cff8c8c9eA part that's off runs nothing. A change takes a reload.|r")
    -- always there, greyed until a box moved: an open menu refreshes its rows but can't add one (seen live 12-30)
    local rl = root:CreateButton("Reload now (applies a change)", function() ReloadUI() end)
    if rl and rl.SetEnabled then rl:SetEnabled(function() return M:PartsPending() > 0 end) end
end
function M:OpenMenu(owner)
    if MenuUtil and MenuUtil.CreateContextMenu then
        MenuUtil.CreateContextMenu(owner or UIParent, function(o, root) M:MenuGenerator(o, root) end)
    end
end

-- open a part: its own minimap button's click (hidden in the Void panel), else its own opener
local function clickBtn(name, button)
    local b = rawget(_G, name)
    local f = b and b.GetScript and b:GetScript("OnClick")
    if f then f(b, button or "LeftButton") return true end
end
local OPEN = {
    scout = function() return clickBtn("VoidScoutMinimapBtn") end,
    lfg = function() if rawget(_G, "VoidLFGF_Toggle") then VoidLFGF_Toggle() return true end end,   -- the LFG board
    calendar = function() return clickBtn("VoidCalendarMinimapBtn") end,
    pug = function() return clickBtn("VoidPugMinimapBtn") end,
}
M.OPEN = OPEN

-- the Void minimap panel: VoidScout's lines (its parts that run, plus Parts...). Each part line names the old addon it
-- replaces, so that one's own entry isn't listed again.
local function panelLines()
    local out = { { label = "Parts...", onClick = function() M:OpenMenu() end } }
    for _, p in ipairs(M.PARTS) do
        if M.partRunning[p.key] then
            out[#out + 1] = { label = p.label, addon = p.old, onClick = function() OPEN[p.key]() end }
        end
    end
    return out
end
do
    local lf = CreateFrame("Frame")
    lf:RegisterEvent("PLAYER_LOGIN")
    lf:SetScript("OnEvent", function(self)
        self:UnregisterAllEvents()
        VoidHubLaunchers = VoidHubLaunchers or {}
        -- the board's own launcher is a line under VoidScout now; an old full VoidLFG keeps its own (Astra 12-31)
        if M.partRunning.lfg then VoidHubLaunchers.VoidLFG = nil end
        local l = VoidHubLaunchers.VoidScout
        if type(l) ~= "table" then
            l = { icon = "Interface\\Icons\\INV_Misc_Spyglass_03", onClick = function()
                if not (M.partRunning.scout and OPEN.scout()) then M:OpenMenu() end
            end }
            VoidHubLaunchers.VoidScout = l
        end
        l.parts = panelLines
        -- the row's name: the parts that run here
        local names = {}
        for _, p in ipairs(M.PARTS) do if M.partRunning[p.key] then names[#names + 1] = p.label:lower() end end
        if names[1] == "scout" then names[1] = "Scout" end
        local label = #names == 0 and "VoidScout (parts off)" or #names == 1 and names[1]
            or table.concat(names, ", ", 1, #names - 1) .. " & " .. names[#names]
        l.label = label:sub(1, 1):upper() .. label:sub(2)
    end)
end

-- A fresh install starts with every part off: say once per character where to turn them on
if ns.allOff and not VoidScoutCharDB.partsNoticed then
    local f = CreateFrame("Frame")
    f:RegisterEvent("PLAYER_LOGIN")
    f:SetScript("OnEvent", function(self)
        self:UnregisterAllEvents()
        C_Timer.After(6, function()
            VoidScoutCharDB.partsNoticed = time and time() or true
            print("|cff00c7ffVoidScout|r: every part is off on this character. Turn on Scout, "
                .. (M.forever and "Looking for group or the Calendar" or "the Calendar or Pug raids")
                .. ": Void minimap button, VoidScout, Parts..., then reload.")
        end)
    end)
end
