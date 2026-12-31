----------------------------------------------------------------------
-- VoidTipLines (shared, one copy in each addon that adds lines to the game's tooltips; sync-libs keeps them equal).
-- Our lines on item / mob / object tooltips stay THIN: the user 12-28, a loot tooltip as wide as the screen because of
-- "Selling: you get 2s 28c after 5% cut · worth listing, +81c over vendor (1s 47c)" on one line: "there's no reason that
-- stuff can't just be underneath each other and it just be thinner ... that goes for everywhere else also".
--   VoidTipLines.Add(tooltip, text, r, g, b)
-- A long line made of parts joined by " · " goes in as one line per part, the rest indented under the first; every line
-- wraps to the tooltip's own width (set by the game's lines) instead of widening it. A colour running across a " · "
-- carries on into the next line.
----------------------------------------------------------------------
local V = 1
if type(VoidTipLines) == "table" and (VoidTipLines.v or 0) >= V then return end

local DOT = "\194\183"   -- the middle dot
local SHORT = 40         -- visible characters a line may have before its parts go one under the other

local function visible(s) return (s:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|T.-|t", "  "):gsub("|A.-|a", "  ")) end
-- the colour still open at the end of s (a |c... after the last |r), or nil
local function openColor(s)
    local open
    for at, code in s:gmatch("()(|c%x%x%x%x%x%x%x%x)") do open = { at, code } end
    local lastR
    for at in s:gmatch("()|r") do lastR = at end
    if open and (not lastR or lastR < open[1]) then return open[2] end
end
local function trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

local T = { v = V }
function T.Split(text)
    if type(text) ~= "string" or #visible(text) <= SHORT or not text:find(DOT, 1, true) then return { text } end
    local lead = text:match("^(%s*)") or ""
    local raw, out, carry = {}, {}, nil
    local start = 1
    while true do
        local i = text:find(DOT, start, true)
        if not i then raw[#raw + 1] = text:sub(start) break end
        raw[#raw + 1] = text:sub(start, i - 1)
        start = i + #DOT
    end
    for k, part in ipairs(raw) do
        -- a colour opened right before the dot belongs to the next part (" |cff888888· 13 listed|r")
        local dangling = part:match("(|c%x%x%x%x%x%x%x%x)%s*$")
        if dangling then part = part:sub(1, #part - #part:match("|c%x%x%x%x%x%x%x%x%s*$")) end
        local text1 = trim(part)
        if carry then text1 = carry .. text1 end
        if text1:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") ~= "" then
            out[#out + 1] = (k == 1 and lead or (lead .. "  ")) .. text1
        end
        carry = dangling or openColor(text1)
    end
    return #out > 0 and out or { text }
end
function T.Add(tt, text, r, g, b)
    if not (tt and tt.AddLine) or type(text) ~= "string" then return end
    for _, line in ipairs(T.Split(text)) do tt:AddLine(line, r, g, b, true) end
end
VoidTipLines = T
