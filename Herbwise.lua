-- Herbwise: herb farming loops for WoW Forever, handed to Shortest Path Forever to walk. /hw and /hr are short for /herbwise.
--   /hr                 the loop for the zone you're in (opens the window where there's none)
--   /hr <zone|herb|item> a zone's loop, the best loop for a herb, or the loops for a crafted item
--   /hr ui, /hr track   the window and the crafting tracker (UI.lua, Tracker.lua)
--   /hr mini            the small tracker that stays up while you farm (Mini.lua)
--   /hr next, /hr stop  skip to the next stop (also a key binding), end the loop
--   /hr resume          pick the last loop back up at the stop you were heading to
local _, ns = ...
local OWNER = "Herbwise"

local function Print(text)
	DEFAULT_CHAT_FRAME:AddMessage("|cff4fd1c5Herbwise|r " .. text)
end

-- Shortest Path Forever walks the loops. Herbwise loads without it (the tracker still works) and says what's missing.
local SPF_URL = "curseforge.com/wow/addons/shortest-path-forever"
ns.SPF_MISSING = "Loops need Shortest Path Forever to walk them. Get it at " .. SPF_URL .. ". The tracker works without it."

function ns.SPF()
	local api = ShortestPathForever and ShortestPathForever.API
	return api and api.NavigateRoute and api or nil
end

local notice = CreateFrame("Frame")
notice:RegisterEvent("PLAYER_LOGIN")
notice:SetScript("OnEvent", function()
	if not ns.SPF() then
		Print(ns.SPF_MISSING)
	end
	-- Loops built in game (Build.lua) that were saved, so /hw resume can pick one back up after a reload.
	if ns.Build then
		ns.Build.Restore()
	end
end)

-- Whether you're in the zone (or a part of it with its own map, like a town).
local function InZone(map)
	local here = C_Map.GetBestMapForUnit("player")
	for _ = 1, 5 do
		if not here or here == 0 then
			return false
		elseif here == map then
			return true
		end
		local info = C_Map.GetMapInfo and C_Map.GetMapInfo(here)
		here = info and info.parentMapID
	end
	return false
end

-- The stop quickest to reach from where you are, by Shortest Path's travel estimate (flights, boats, portals),
-- or nil when it can't say (loading, combat, an old version).
local function FastestStop(api, route)
	if not api.Estimate then
		return nil
	end
	local best, pick
	local began = debugprofilestop()
	for i, s in ipairs(route.stops) do
		local ok, seconds = pcall(api.Estimate, "player", nil, nil, route.map, s[1], s[2])
		if ok and type(seconds) == "number" and (not best or seconds < best) then
			best, pick = seconds, i
		end
		if debugprofilestop() - began > 400 then
			break -- a slow planner shouldn't hang the click; the best so far will do
		end
	end
	return pick
end

-- Find Herbs on while a loop runs, since it's easy to forget (and dying turns it off). Not over Find Minerals, which
-- you (or a herb/ore rotation like ForeverGather's) picked on purpose, and not in combat, dead or mid-cast, when the
-- client won't switch. /hw tracking off stops it. Returns true when it turned Find Herbs on.
local FIND_HERBS, FIND_MINERALS = 2383, 2580
local function EnsureHerbTracking()
	if (HerbwiseDB and HerbwiseDB.autoTrack == false) or not (C_Minimap and C_Minimap.GetTrackingInfo and C_Minimap.SetTracking) then
		return false
	end
	if InCombatLockdown() or (UnitIsDeadOrGhost and UnitIsDeadOrGhost("player"))
		or (UnitCastingInfo and UnitCastingInfo("player")) or (UnitChannelInfo and UnitChannelInfo("player")) then
		return false
	end
	local ok, count = pcall(C_Minimap.GetNumTrackingTypes)
	local herbs
	for i = 1, ok and count or 0 do
		local okInfo, info = pcall(C_Minimap.GetTrackingInfo, i)
		if okInfo and type(info) == "table" then
			if info.spellID == FIND_HERBS then
				if info.active then
					return false
				end
				herbs = i
			elseif info.spellID == FIND_MINERALS and info.active then
				return false
			end
		end
	end
	if herbs and pcall(C_Minimap.SetTracking, herbs, true) then
		Print("turned on Find Herbs.")
		return true
	end
	return false
end
ns.EnsureHerbTracking = EnsureHerbTracking

-- startAt: the stop to begin at (resuming); otherwise the one nearest you.
local function Start(key, startAt)
	local route = ns.ROUTES[key]
	if not route then
		local names = {}
		for k, r in pairs(ns.ROUTES) do
			if not r.item then
				names[#names + 1] = k
			end
		end
		table.sort(names)
		Print("unknown route. Try: " .. table.concat(names, ", "))
		return
	end
	local api = ns.SPF()
	if not api then
		Print(ns.SPF_MISSING)
		return
	end
	-- Begin at the stop nearest the player, keeping the loop's order. From outside the zone, the stop that's quickest
	-- to get to instead: Shortest Path's estimate counts flights, so that's the one by the flight point you'd land at.
	local first = 1
	local pos = not startAt and C_Map.GetPlayerMapPosition(route.map, "player")
	local far = not startAt and not InZone(route.map) and FastestStop(api, route)
	if startAt and route.stops[startAt] then
		first = startAt
	elseif far then
		first = far
	elseif pos then
		local px, py = pos:GetXY()
		local best
		for i, s in ipairs(route.stops) do
			local d = (s[1] - px) ^ 2 + ((s[2] - py) * 0.667) ^ 2
			if not best or d < best then
				best, first = d, i
			end
		end
	end
	local stops, n = {}, #route.stops
	for k = 0, n - 1 do
		local i = (first - 1 + k) % n + 1
		local s = route.stops[i]
		stops[#stops + 1] = { map = route.map, x = s[1], y = s[2], title = ("%d. %s"):format(i, s[3]) }
	end
	-- Normal travel, not "walking": walking turns off flights, boats and teleports for the whole journey, including
	-- getting to the zone. Stops are only a few hundred yards apart, so legs inside the loop are walked anyway.
	local ok = api.NavigateRoute(OWNER, stops, { loop = true, tourLine = true })
	if ok then
		ns.current, ns.currentKey = route.name, key
		ns.run = { key = key, first = first, n = n }
		ns.SaveProgress(first)
		Print(("%s: %d stops, starting at stop %d. /hw stop to end."):format(route.name, n, first))
		EnsureHerbTracking()
	else
		Print("Shortest Path Forever refused the route (in combat, still loading, or its Journey feature is off).")
	end
end

-- Where you are on the loop, so /hw resume can pick it back up after Shortest Path is sent somewhere else (a
-- shift-click on the map replaces the loop). Kept in HerbwiseDB.resume, so it survives a reload or relog.
function ns.SaveProgress(stop)
	HerbwiseDB = HerbwiseDB or {}
	if ns.run then
		HerbwiseDB.resume = { key = ns.run.key, stop = stop }
	end
end

-- How fast you really gather, for the buy-or-craft comparison in the tracker: herbs you loot while a loop runs, over
-- the time spent in that loop's zone on loops with that herb (flights there don't count). HerbwiseDB.farm keeps
-- { secs = { herb = seconds }, got = { herb = count } }.
local function Farm()
	HerbwiseDB = HerbwiseDB or {}
	HerbwiseDB.farm = HerbwiseDB.farm or { secs = {}, got = {} }
	return HerbwiseDB.farm
end

local function OnLoop()
	local api = ns.SPF()
	local route = ns.run and ns.ROUTES[ns.run.key]
	return route and api and api.CurrentStop and type(api.CurrentStop(OWNER)) == "number" and InZone(route.map) and route
end

-- Herbs gathered per hour on your loops, or nil until there's enough to go on (10 minutes and 5 herbs).
function ns.FarmRate(herb)
	local f = Farm()
	local secs, got = f.secs[herb] or 0, f.got[herb] or 0
	if secs < 600 or got < 5 then
		return nil
	end
	return got / secs * 3600
end

local function LootPattern(fmt)
	if not fmt then
		return nil
	end
	local p = fmt:gsub("([%^%$%(%)%.%[%]%*%+%-%?])", "%%%1"):gsub("%%s", "(.+)"):gsub("%%d", "(%%d+)")
	return "^" .. p .. "$"
end
local LOOT_MULTI, LOOT_ONE = LootPattern(LOOT_ITEM_SELF_MULTIPLE), LootPattern(LOOT_ITEM_SELF)
local herbById
local looter = CreateFrame("Frame")
looter:RegisterEvent("CHAT_MSG_LOOT")
looter:SetScript("OnEvent", function(_, _, msg)
	if type(msg) ~= "string" or not OnLoop() then
		return
	end
	local link, n
	if LOOT_MULTI then
		link, n = msg:match(LOOT_MULTI)
	end
	if not link then
		link = LOOT_ONE and msg:match(LOOT_ONE)
	end
	local id = link and tonumber(link:match("item:(%d+)"))
	if not herbById then
		herbById = {}
		for name, itemID in pairs(ns.Style and ns.Style.HERB_IDS or {}) do
			herbById[itemID] = name
		end
	end
	local herb = id and herbById[id]
	if herb then
		local f = Farm()
		f.got[herb] = (f.got[herb] or 0) + (tonumber(n) or 1)
	end
end)

local tracker = CreateFrame("Frame")
local since, trackCheck = 0, 0
tracker:SetScript("OnUpdate", function(_, dt)
	since = since + dt
	if since < 1 or not ns.run then
		return
	end
	trackCheck = trackCheck + since
	local route = OnLoop()
	if route then
		local f = Farm()
		for herb in pairs(route.herbs or {}) do
			f.secs[herb] = (f.secs[herb] or 0) + since
		end
	end
	since = 0
	local api = ns.SPF()
	local index = api and api.CurrentStop and api.CurrentStop(OWNER)
	if type(index) == "number" then
		-- CurrentStop counts along the rotated list Start handed over; map it back to the loop's own numbering.
		local run = ns.run
		ns.SaveProgress((run.first - 1 + index - 1) % run.n + 1)
		if trackCheck >= 5 then
			trackCheck = 0
			EnsureHerbTracking()
		end
	end
end)

function ns.Resume()
	local saved = HerbwiseDB and HerbwiseDB.resume
	local api = ns.SPF()
	if api and api.CurrentStop and type(api.CurrentStop(OWNER)) == "number" then
		Print("a loop is already running.")
	elseif not (saved and ns.ROUTES[saved.key]) then
		Print("nothing to resume yet. Start a loop with /hw.")
	else
		Start(saved.key, saved.stop)
	end
end

-- Herb -> the loops that have it, most spawns first, built from each loop's herbs table in Routes.lua.
local HERBS = {}
for key, route in pairs(ns.ROUTES) do
	for herb in pairs(not route.item and route.herbs or {}) do
		HERBS[herb] = HERBS[herb] or {}
		table.insert(HERBS[herb], key)
	end
end

-- Crafted item -> its farming loops (the bulk herb's first), from Mastercraft's Forever recipes.
local ITEMS = {
	["Flask of Distilled Wisdom"] = { loops = { "ws_icecap", "epl_flask", "bs_flask" }, need = "30 Dreamfoil, 10 Icecap, 1 Black Lotus" },
	["Greater Cleric's Elixir"] = { loops = { "wpl_tears", "az_lotus" }, need = "3 Arthas' Tears, 1 Purple Lotus" },
	["Greater Mageblood Elixir"] = { loops = { "swamp", "wpl_tears" }, need = "3 Blindweed, 2 Arthas' Tears" },
	["Elixir of the Whale"] = { loops = { "fel_whale" }, need = "3 Dreamfoil, 1 Gromsblood" },
	["Major Mana Potion"] = { loops = { "az_dreamfoil", "ws_icecap" }, need = "3 Dreamfoil, 2 Icecap" },
	["Major Mender's Potion"] = { loops = { "az_mender" }, need = "3 Dreamfoil, 1 Sungrass, 1 Imbued Vial" },
	["Greater Fire Protection Potion"] = { loops = { "az_dreamfoil" }, need = "1 Dreamfoil, 1 Elemental Fire (not a herb)" },
	["Sage's Tea"] = { loops = { "ws_silversage" }, need = "2 Mountain Silversage, 1 Morning Glory Dew (not a herb)" },
	["Lesser Mana Oil"] = { loops = { "az_lotus" }, need = "1 Purple Lotus, 1 Dream Dust (not a herb)" },
	["Elixir of Greater Fortitude"] = { loops = { "hint_sungrass", "az_mender" }, need = "4 Sungrass, 1 Crystal Vial" },
	["Greater Mana Potion"] = { loops = { "swamp_gmp" }, need = "1 Khadgar's Whisker, 1 Goldthorn" },
}
for herb, keys in pairs(HERBS) do
	table.sort(keys, function(a, b)
		return ns.ROUTES[a].herbs[herb] > ns.ROUTES[b].herbs[herb]
	end)
end

local function Squash(text)
	return (text:lower():gsub("[^%a]", ""))
end

-- A name from list, or a unique part of one ("lotus" is both Purple and Black, so it lists them).
-- Returns the name, false when it's ambiguous (already explained), or nil when nothing matches.
local function FindName(msg, list)
	local want, found = Squash(msg), {}
	if want == "" then
		return nil
	end
	for name in pairs(list) do
		if Squash(name) == want then
			return name
		end
		if Squash(name):find(want, 1, true) then
			found[#found + 1] = name
		end
	end
	if #found == 1 then
		return found[1]
	elseif #found > 1 then
		table.sort(found)
		Print(('"%s" could be: %s.'):format(msg, table.concat(found, ", ")))
		return false
	end
	return nil
end

-- The loop for a herb: the one for the zone you're in if it has the herb, otherwise the one with the most.
local function StartHerb(herb)
	local keys = HERBS[herb]
	local here = C_Map.GetBestMapForUnit("player")
	local pick = keys[1]
	for _, key in ipairs(keys) do
		if ns.ROUTES[key] and ns.ROUTES[key].map == here then
			pick = key
		end
	end
	if #keys > 1 then
		local others = {}
		for _, key in ipairs(keys) do
			if key ~= pick then
				others[#others + 1] = key
			end
		end
		Print(("%s is also on: %s (/hw <zone>)."):format(herb, table.concat(others, ", ")))
	end
	Start(pick)
end

-- The loop for a crafted item: the one for the zone you're in if it's one of them, otherwise the bulk herb's.
local function ItemPick(name)
	local item = ITEMS[name]
	local here = C_Map.GetBestMapForUnit("player")
	local pick = item.loops[1]
	for _, key in ipairs(item.loops) do
		if ns.ROUTES[key] and ns.ROUTES[key].map == here then
			pick = key
		end
	end
	return pick
end

-- What to gather for a crafted item, in chat: herbs only (vials and the like you buy). With a tracker goal set: the
-- totals still left after what you've made and what you carry. Without one: what a craft takes, what you have and
-- how many crafts that covers.
local function PrintNeeds(name)
	local recipe = ns.RECIPES and ns.RECIPES[name]
	if not recipe then
		if ITEMS[name] then
			Print(("%s: %s."):format(name, ITEMS[name].need))
		end
		return
	end
	local Bags = ns.Style and ns.Style.Have or function() return 0 end
	-- What's free for this item: your bags less what done items have set aside (see Tracker.lua).
	local held, short = {}, {}
	if ns.SetAside then
		held, short = ns.SetAside()
	end
	local function Have(id)
		return math.max(0, Bags(id) - (held[id] or 0))
	end
	local want = HerbwiseDB and HerbwiseDB.targets and HerbwiseDB.targets[name]
	local herbs, ready = {}, false
	if ns.IsDone and ns.IsDone(name) then
		if short[name] then
			Print(("%s: marked done, but short %s."):format(name, table.concat(short[name], ", ")))
		else
			Print(("%s: done, mats set aside. Right-click it in /hw track to undo."):format(name))
		end
		return
	end
	if want and want > 0 then
		local made = Bags(recipe.id)
		local crafts = math.max(0, math.ceil((want - made) / recipe.makes))
		if crafts == 0 then
			Print(("%s: goal of %d reached (%d made). Nothing to gather."):format(name, want, made))
			return
		end
		local missing = false
		for _, m in ipairs(recipe.mats) do
			local need, have = crafts * m[2], Have(m[1])
			local left = math.max(0, need - have)
			if m[4] then
				missing = missing or left > 0
				herbs[#herbs + 1] = left == 0 and ("%s done (%d/%d)"):format(m[3], have, need) or ("%d %s (have %d/%d)"):format(left, m[3], have, need)
			end
		end
		Print(("%s: %d more to make (goal %d)."):format(name, crafts, want))
		ready = not missing
	else
		local enough
		for _, m in ipairs(recipe.mats) do
			if m[4] then
				local have = Have(m[1])
				enough = math.min(enough or math.huge, math.floor(have / m[2]))
				herbs[#herbs + 1] = ("%d %s per craft (have %d)"):format(m[2], m[3], have)
			end
		end
		Print(("%s: herbs for %d now. Set a goal in /hw track to see totals."):format(name, (enough or 0) * recipe.makes))
	end
	if #herbs > 0 then
		Print("  Gather: " .. table.concat(herbs, ", ") .. ".")
	end
	if ready then
		Print("  All its herbs are in. Right-click it in /hw track to mark it done and set them aside.")
	end
end

local function StartItem(name, pick)
	local item = ITEMS[name]
	pick = pick or ItemPick(name)
	PrintNeeds(name)
	for _, key in ipairs(item.loops) do
		if key ~= pick then
			Print(("also farm %s: /hw %s"):format(ns.ROUTES[key].name, key))
		end
	end
	Start(pick)
end

-- Move on to the next stop without reaching this one: skip the legs left to the current stop.
-- Shortest Path Forever refuses route changes in combat, so a skip asked for then waits for the fight to end.
local waiter = CreateFrame("Frame")
waiter:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_REGEN_ENABLED")
	Herbwise_NextStop()
end)

function Herbwise_NextStop()
	if InCombatLockdown() then
		if not waiter:IsEventRegistered("PLAYER_REGEN_ENABLED") then
			waiter:RegisterEvent("PLAYER_REGEN_ENABLED")
			Print("in combat: skipping to the next stop when the fight ends.")
		end
		return
	end
	local api = ns.SPF()
	if not api then
		Print(ns.SPF_MISSING)
		return
	end
	local stop = api.CurrentStop and api.CurrentStop(OWNER)
	if type(stop) ~= "number" then
		Print("no herb loop running. /hw starts one.")
		return
	end
	-- SPF accepts the skip right away but moves CurrentStop only once it has planned the next leg,
	-- so success is SkipLeg saying yes, not the stop number changing here.
	local skipped = false
	for _ = 1, 5 do
		if not api.SkipLeg(OWNER) then
			break
		end
		skipped = true
		if api.CurrentStop(OWNER) ~= stop then
			break
		end
	end
	if not skipped then
		Print("couldn't skip that stop.")
	end
end

-- Start a loop now, or when the fight ends: Shortest Path Forever won't take a new route in combat.
local startWaiter = CreateFrame("Frame")
startWaiter:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_REGEN_ENABLED")
	if self.key then
		Start(self.key)
		self.key = nil
	end
end)
function ns.StartSoon(key)
	if InCombatLockdown() then
		startWaiter.key = key
		startWaiter:RegisterEvent("PLAYER_REGEN_ENABLED")
		Print("in combat: starting the loop when the fight ends.")
	else
		Start(key)
	end
end

BINDING_HEADER_HERBWISE = "Herbwise"
BINDING_NAME_HERBWISE_NEXT = "Skip to the next herb stop"
BINDING_NAME_HERBWISE_WINDOW = "Show or hide the Herbwise window"
BINDING_NAME_HERBWISE_TRACKER = "Show or hide the crafting tracker"
BINDING_NAME_HERBWISE_MINI = "Show or hide the mini tracker"
BINDING_NAME_HERBWISE_RESUME = "Resume the last herb loop"
BINDING_NAME_HERBWISE_PLANNER = "Show or hide Build a loop"

-- For UI.lua.
ns.OWNER, ns.Print, ns.Start, ns.StartHerb, ns.StartItem, ns.ItemPick = OWNER, Print, Start, StartHerb, StartItem, ItemPick
ns.PrintNeeds = PrintNeeds
ns.HERBS, ns.ITEMS = HERBS, ITEMS

SLASH_HERBWISE1 = "/herbwise"
SLASH_HERBWISE2 = "/hw"
SLASH_HERBWISE3 = "/hr"
SlashCmdList.HERBWISE = function(msg)
	msg = (msg or ""):lower():match("^%s*(.-)%s*$")
	if msg == "next" or msg == "skip" then
		Herbwise_NextStop()
	elseif msg == "mini" or msg == "farm" then
		Herbwise_ToggleMini()
	elseif msg == "resume" or msg == "continue" or msg == "back" then
		ns.Resume()
	elseif msg == "mark" or msg == "marks" or msg == "unmark" then
		-- Note a spot a loop sends you to that's hard to reach (a herb up a cliff, say), so the loops can be
		-- rebuilt without it. Saved in HerbwiseDB.marks; "/hw marks" lists them, "/hw unmark" removes the last.
		HerbwiseDB = HerbwiseDB or {}
		HerbwiseDB.marks = HerbwiseDB.marks or {}
		local marks = HerbwiseDB.marks
		if msg == "marks" then
			Print(#marks == 0 and "no marked spots." or ("%d marked spots:"):format(#marks))
			for i, m in ipairs(marks) do
				Print(("%d. %s %.1f, %.1f"):format(i, m.zone or "?", m.x * 100, m.y * 100))
			end
			return
		elseif msg == "unmark" then
			local m = table.remove(marks)
			Print(m and ("removed the mark at %s %.1f, %.1f."):format(m.zone or "?", m.x * 100, m.y * 100) or "no marked spots.")
			return
		end
		local map = C_Map.GetBestMapForUnit("player")
		local pos = map and C_Map.GetPlayerMapPosition(map, "player")
		if not pos then
			Print("can't read your position here.")
			return
		end
		local x, y = pos:GetXY()
		local info = C_Map.GetMapInfo(map)
		local zone = info and info.name or tostring(map)
		marks[#marks + 1] = { map = map, x = x, y = y, zone = zone, at = time() }
		Print(("marked %s %.1f, %.1f as hard to reach (%d marked). /hw marks lists them, /hw unmark removes the last."):format(zone, x * 100, y * 100, #marks))
	elseif msg == "tracking" or msg:match("^tracking ") then
		HerbwiseDB = HerbwiseDB or {}
		local arg = msg:match("^tracking%s+(%a+)")
		if arg == "on" or arg == "off" then
			HerbwiseDB.autoTrack = arg == "on"
		elseif not arg then
			HerbwiseDB.autoTrack = HerbwiseDB.autoTrack == false
		end
		Print(HerbwiseDB.autoTrack == false and "won't touch tracking." or "turns on Find Herbs while a loop runs.")
		if HerbwiseDB.autoTrack ~= false and ns.run then
			EnsureHerbTracking()
		end
	elseif msg == "build" or msg == "plan" or msg:match("^build ") then
		ns.PlannerCommand(msg:match("^%a+%s*(.*)$"))
	elseif msg == "track" or msg == "tracker" or msg == "need" then
		Herbwise_ToggleTracker()
	elseif msg == "ui" or msg == "menu" or msg == "show" then
		Herbwise_ToggleWindow()
	elseif msg == "stop" then
		local api = ShortestPathForever and ShortestPathForever.API
		if api and api.Cancel then
			api.Cancel(OWNER)
		end
		ns.current, ns.currentKey = nil, nil
		Print("route ended.")
	else
		if msg == "" then
			-- No name given: the route for the zone you're in.
			local here = C_Map.GetBestMapForUnit("player")
			for key, route in pairs(ns.ROUTES) do
				if route.map == here and not route.item then
					msg = key
				end
			end
		end
		if msg == "" then
			-- No loop for this zone: open the window instead.
			Herbwise_ToggleWindow()
		elseif ns.ROUTES[msg] then
			Start(msg)
		else
			local item = FindName(msg, ITEMS)
			local herb = item == nil and FindName(msg, HERBS)
			if item then
				StartItem(item)
			elseif herb then
				StartHerb(herb)
			elseif item == nil and herb == nil then
				-- A herb no ready-made loop has (Kingsblood, say): build one.
				local known
				for _, h in ipairs(ns.Build and ns.Build.ORDER or {}) do
					known = known or h:lower():gsub("[^%a]", "") == msg:gsub("[^%a]", "")
				end
				if known then
					ns.PlannerCommand(msg)
				else
					Start(msg)
				end
			end
		end
	end
end
