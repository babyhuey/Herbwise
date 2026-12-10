-- The Herbwise window: pick a crafted item, a herb or a zone and its loop starts in Shortest Path Forever.
-- /hr ui (or a key binding) shows it; Escape closes it.
local _, ns = ...
local S = ns.Style
local C = S.C

local W, H = 780, 640
local CHIP_H, GAP = 26, 4
local window

local function ZoneLabel(route)
	return (route.name:match("^(.-):") or route.name)
end

local function Sorted(list, label)
	local keys = {}
	for k in pairs(list) do
		keys[#keys + 1] = k
	end
	table.sort(keys, function(a, b)
		return label(a) < label(b)
	end)
	return keys
end

local function Tooltip(owner, title, lines)
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	GameTooltip:AddLine(title, 1, 1, 1)
	for _, line in ipairs(lines) do
		GameTooltip:AddLine(line, nil, nil, nil, true)
	end
	GameTooltip:Show()
end

local function Build()
	local f = S.Window("HerbwiseFrame", W, H, "Herbwise", "Pick what you're farming and Shortest Path Forever walks the loop.", 13463)
	local chips = {}

	-- Status strip: what's running, skip and stop.
	local strip = CreateFrame("Frame", nil, f)
	strip:SetPoint("TOPLEFT", 16, -60)
	strip:SetPoint("TOPRIGHT", -16, -60)
	strip:SetHeight(36)
	S.Fill(strip, C.card)
	S.Outline(strip, C.edge)
	local dot = strip:CreateTexture(nil, "ARTWORK")
	dot:SetSize(8, 8)
	dot:SetPoint("LEFT", 12, 0)
	local status = S.Text(strip, "GameFontHighlight")
	status:SetPoint("LEFT", dot, "RIGHT", 8, 0)
	status:SetPoint("RIGHT", -230, 0)
	status:SetJustifyH("LEFT")
	status:SetWordWrap(false)
	local stop = S.Button(strip, "Stop route", 100, function()
		SlashCmdList.HERBWISE("stop")
		f.Refresh()
	end)
	stop:SetPoint("RIGHT", -6, 0)
	-- Next stop while a loop runs; Resume when it doesn't and there's one to pick back up.
	local nextStop
	nextStop = S.Button(strip, "Next stop", 100, function()
		if nextStop.resume then
			ns.Resume()
			f.Refresh()
		else
			Herbwise_NextStop()
		end
	end, C.accent)
	nextStop:SetPoint("RIGHT", stop, "LEFT", -6, 0)

	-- Three cards.
	local cardW = (W - 32 - 2 * 10) / 3
	local cardH = H - 106 - 50
	local function Column(index, title, iconID, entries)
		local card = S.Card(f, cardW, cardH, title, iconID)
		card:SetPoint("TOPLEFT", 16 + (index - 1) * (cardW + 10), -106)
		local list = S.List(card, #entries, CHIP_H, GAP)
		for i, e in ipairs(entries) do
			local chip = S.Chip(list, list.width, CHIP_H, e.label, e.icon)
			chip:SetPoint("TOPLEFT", 0, -(i - 1) * (CHIP_H + GAP))
			chip:RegisterForClicks("LeftButtonUp", "RightButtonUp")
			chip:SetScript("OnClick", function(self, mouse)
				if e.link and S.ChatLinkClick() then
					S.Link(e.link())
					return
				end
				S.Click()
				e.onClick(mouse)
				f.Refresh()
			end)
			chip:SetScript("OnEnter", function(self)
				Tooltip(self, e.label, e.tooltip())
				if e.mats then
					GameTooltip:AddLine(" ")
					ns.AddMatLines(GameTooltip, e.mats, true)
					GameTooltip:Show()
				end
			end)
			chip:SetScript("OnLeave", GameTooltip_Hide)
			chip.refresh = e.refresh
			chips[#chips + 1] = chip
		end
	end

	-- Crafted items.
	local items = {}
	for _, name in ipairs(Sorted(ns.ITEMS, tostring)) do
		local item = ns.ITEMS[name]
		local recipe = ns.RECIPES and ns.RECIPES[name]
		items[#items + 1] = {
			label = name,
			icon = S.ItemIcon(recipe and recipe.id),
			mats = recipe and name,
			link = function()
				return S.RecipeLink(name)
			end,
			onClick = function(mouse)
				local pick = ns.ItemPick(name)
				if mouse == "RightButton" and #item.loops > 1 then
					-- Step through the item's loops: the one after the loop running now, else the one after the default.
					local from = pick
					for _, key in ipairs(item.loops) do
						if key == ns.currentKey then
							from = key
						end
					end
					for i, key in ipairs(item.loops) do
						if key == from then
							pick = item.loops[i % #item.loops + 1]
							break
						end
					end
				end
				ns.StartItem(name, pick)
			end,
			tooltip = function()
				local lines = recipe and {} or { "Needs " .. item.need .. "." } -- with a recipe, the herbs are listed below
				for _, key in ipairs(item.loops) do
					local r = ns.ROUTES[key]
					lines[#lines + 1] = ("|cff4fd1c5%s|r  %d stops"):format(r.name, #r.stops)
				end
				if #item.loops > 1 then
					lines[#lines + 1] = "|cffffd100Left-click|r the loop for your zone, or the first one. |cffffd100Right-click|r steps through the others."
				end
				return lines
			end,
			refresh = function(chip, current, targets)
				local active = false
				for _, key in ipairs(item.loops) do
					active = active or key == current
				end
				chip:SetActive(active)
				local goal = targets[name]
				if goal and recipe then
					local made = S.Have(recipe.id)
					chip:SetNote(("%d/%d"):format(math.min(made, goal), goal), made >= goal and C.good or C.warn)
				else
					chip:SetNote(#item.loops > 1 and "2 zones" or "")
				end
			end,
		}
	end
	Column(1, "Crafted items", 13511, items)

	-- Herbs.
	local herbs = {}
	for _, herb in ipairs(Sorted(ns.HERBS, tostring)) do
		herbs[#herbs + 1] = {
			label = herb,
			icon = S.ItemIcon(S.HERB_IDS[herb]),
			link = function()
				return S.ItemLink(S.HERB_IDS[herb])
			end,
			onClick = function()
				ns.StartHerb(herb)
			end,
			tooltip = function()
				local lines = { "Loops with it (spawns). Click starts the one for your zone, or the top one:" }
				for _, key in ipairs(ns.HERBS[herb]) do
					lines[#lines + 1] = ("|cff4fd1c5%s|r  %d"):format(ZoneLabel(ns.ROUTES[key]), ns.ROUTES[key].herbs[herb])
				end
				return lines
			end,
			refresh = function(chip, current, _, left)
				local route = current and ns.ROUTES[current]
				chip:SetActive(route and route.herbs and route.herbs[herb] and true or false)
				if left[herb] then
					local m = left[herb]
				chip:SetNote(("%d/%d"):format(m.have, m.need), m.left == 0 and C.good or C.warn)
				else
					chip:SetNote(ZoneLabel(ns.ROUTES[ns.HERBS[herb][1]]))
				end
			end,
		}
	end
	Column(2, "Herbs", 13463, herbs)

	-- Zone loops (the full ones; the per-item ones live under Crafted items).
	local zoneLoops = {}
	for key, route in pairs(ns.ROUTES) do
		if not route.item then
			zoneLoops[key] = route
		end
	end
	local zones = {}
	for _, key in ipairs(Sorted(zoneLoops, function(k)
		return ZoneLabel(ns.ROUTES[k])
	end)) do
		local route = ns.ROUTES[key]
		-- The zone's most plentiful herb as its icon.
		local top, most = nil, -1
		for herb, n in pairs(route.herbs or {}) do
			if n > most then
				top, most = herb, n
			end
		end
		zones[#zones + 1] = {
			label = ZoneLabel(route),
			icon = S.ItemIcon(S.HERB_IDS[top]),
			onClick = function()
				ns.Start(key)
			end,
			tooltip = function()
				local names = {}
				for herb in pairs(route.herbs or {}) do
					names[#names + 1] = herb
				end
				table.sort(names, function(a, b)
					return route.herbs[a] > route.herbs[b]
				end)
				local lines = { ("%d stops. Herbs (spawns):"):format(#route.stops) }
				for _, herb in ipairs(names) do
					lines[#lines + 1] = ("|cff4fd1c5%s|r  %d"):format(herb, route.herbs[herb])
				end
				lines[#lines + 1] = "|cff808080/hw " .. key .. "|r"
				return lines
			end,
			refresh = function(chip, current)
				chip:SetActive(current == key)
				chip:SetNote(#route.stops .. " stops")
			end,
		}
	end
	Column(3, "Zones", "Interface\\Icons\\INV_Misc_Map_01", zones)

	-- Footer: the tracker.
	local track = S.Button(f, "Crafting tracker", 130, function()
		Herbwise_ToggleTracker()
	end, C.accent)
	track:SetPoint("BOTTOMLEFT", 16, 14)
	local plan = S.Button(f, "Build a loop", 110, function()
		Herbwise_TogglePlanner()
	end, C.accent)
	plan:SetPoint("LEFT", track, "RIGHT", 6, 0)
	local left = S.Text(f, "GameFontHighlightSmall")
	left:SetPoint("LEFT", plan, "RIGHT", 10, 0)
	left:SetPoint("RIGHT", -150, 0)
	left:SetJustifyH("LEFT")
	left:SetWordWrap(false)
	local hint = S.Text(f, "GameFontDisableSmall")
	hint:SetPoint("BOTTOMRIGHT", -18, 20)
	hint:SetText("/hw build  ·  /hw track  ·  /hw resume")

	function f.Refresh()
		local api = ShortestPathForever and ShortestPathForever.API
		local index = api and api.CurrentStop and api.CurrentStop(ns.OWNER)
		local running = type(index) == "number"
		if not running then
			ns.current, ns.currentKey = nil, nil
		end
		dot:SetColorTexture(unpack(running and C.accent or C.edge))
		if running then
			status:SetText("|cff4fd1c5" .. (ns.current or "Herb loop") .. "|r")
		elseif not ns.SPF() then
			status:SetText("|cffffc84dInstall Shortest Path Forever to walk loops.|r |cff9a9ea8The tracker works without it.|r")
		else
			status:SetText("|cff9a9ea8No route running. Pick an item, herb or zone below.|r")
		end
		local saved = HerbwiseDB and HerbwiseDB.resume
		nextStop.resume = not running and saved and ns.ROUTES[saved.key] and true or false
		nextStop.text:SetText(nextStop.resume and "Resume" or "Next stop")
		nextStop:SetEnabled(running or nextStop.resume)
		stop:SetEnabled(running)

		local crafts, mats = ns.TrackerTotals()
		local herbLeft, parts = {}, {}
		for _, m in ipairs(mats) do
			if m.herb then
				herbLeft[m.name] = m
				if m.left > 0 then
					parts[#parts + 1] = ("%s %d/%d"):format(m.name, m.have, m.need)
				end
			end
		end
		if next(crafts) == nil then
			left:SetText("|cff9a9ea8Set goals to see what's left to gather.|r")
		elseif #parts == 0 then
			left:SetText("|cff5cd673All herbs gathered.|r")
		else
			left:SetText("Still gathering: " .. table.concat(parts, ", "))
		end

		local targets = HerbwiseDB and HerbwiseDB.targets or {}
		for _, chip in ipairs(chips) do
			chip.refresh(chip, running and ns.currentKey or nil, targets, herbLeft)
		end
	end

	local elapsed = 0
	f:SetScript("OnUpdate", function(_, dt)
		elapsed = elapsed + dt
		if elapsed > 0.5 then
			elapsed = 0
			f.Refresh()
		end
	end)
	f:SetScript("OnShow", f.Refresh)
	return f
end

function Herbwise_ToggleWindow()
	window = window or Build()
	if window:IsShown() then
		window:Hide()
	else
		window.Open()
	end
end
