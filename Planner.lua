-- "Build a loop": pick any herbs (or take what your tracker goals still need), and it suggests where to farm them and
-- builds the loop (Build.lua). /hw build opens it; /hw build icecap, gromsblood or /hw build goals fill it in and
-- suggest straight away.
local _, ns = ...
local S = ns.Style
local C = S.C
local B = ns.Build

local W, H = 760, 600
local HERB_H, HERB_GAP = 26, 4
local ROW_H, ROW_GAP = 30, 4
local MAX_ROWS = 14
local planner

local function HerbNames(set)
	local list = {}
	for _, h in ipairs(B.ORDER) do
		if set[h] then
			list[#list + 1] = h
		end
	end
	return list
end

-- What the tracker goals still need gathering: herb -> how many.
local function GoalNeeds()
	local need = {}
	if ns.TrackerTotals then
		local _, mats = ns.TrackerTotals()
		for _, m in ipairs(mats) do
			if m.herb and m.left > 0 then
				need[m.name] = m.left
			end
		end
	end
	return need
end

local function StartEntry(e)
	ns.StartSoon(B.Use(e))
end

local function EntryTooltip(owner, e, step)
	GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
	GameTooltip:AddLine(B.ZoneName(e.map), 1, 1, 1)
	local stops = e.hand and #ns.ROUTES[e.key].stops or #e.stops
	GameTooltip:AddLine(("%s · %d stops · %.0f min a lap"):format(e.hand and "Hand-made loop" or "Built for this pick",
		stops, e.score.lap / 60), unpack(C.dim))
	GameTooltip:AddLine(" ")
	GameTooltip:AddLine("Spots passed each lap:", unpack(C.accent))
	for _, h in ipairs(HerbNames(e.herbs)) do
		GameTooltip:AddDoubleLine(("|T%s:14|t %s"):format(S.ItemIcon(S.HERB_IDS[h]), h),
			("%d of %d"):format(e.score.passed[h] or 0, e.score.total[h] or 0), 1, 1, 1, 1, 1, 1)
	end
	GameTooltip:AddLine("Not every spot has a herb up at once, so expect fewer.", 0.6, 0.62, 0.66, true)
	if step then
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine("No one zone does all your herbs well, so the plan splits them up.", 0.6, 0.62, 0.66, true)
	end
	GameTooltip:AddLine(" ")
	GameTooltip:AddLine("|cffffd100Click|r to start this loop.", 1, 1, 1)
	GameTooltip:Show()
end

local function Build()
	local f = S.Window("HerbwisePlanner", W, H, "Build a loop", "Pick herbs; it finds where to farm them and builds the loop.", 13464)
	f:SetPoint("CENTER", -30, 10)
	local picked, need, busy = {}, nil, false

	local cardH = H - 60 - 58
	local leftW = 340
	local rightW = W - 32 - 10 - leftW

	-- Left: herbs.
	local pick = S.Card(f, leftW, cardH, "Herbs", 13463)
	pick:SetPoint("TOPLEFT", 16, -60)
	local herbChips = {}
	local colW = (leftW - 20 - 6) / 2
	local perCol = math.ceil(#B.ORDER / 2)
	local refreshPicks
	for i, h in ipairs(B.ORDER) do
		local col, row = math.floor((i - 1) / perCol), (i - 1) % perCol
		local chip = S.Chip(pick, colW, HERB_H, h, S.ItemIcon(S.HERB_IDS[h]))
		chip:SetPoint("TOPLEFT", 10 + col * (colW + 6), -(pick.top + row * (HERB_H + HERB_GAP)))
		chip:SetScript("OnClick", function()
			S.Click()
			picked[h] = not picked[h] or nil
			need = nil -- picked by hand now
			refreshPicks()
		end)
		chip:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:AddLine(h, 1, 1, 1)
			local zones = B.ZonesFor(h)
			GameTooltip:AddLine("Spawn spots by zone:", unpack(C.accent))
			for k = 1, math.min(6, #zones) do
				GameTooltip:AddDoubleLine(B.ZoneName(zones[k].map), zones[k].count, 1, 1, 1, 1, 1, 1)
			end
			GameTooltip:Show()
		end)
		chip:SetScript("OnLeave", GameTooltip_Hide)
		herbChips[h] = chip
	end

	-- Right: suggestions.
	local out = S.Card(f, rightW, cardH, "Where to farm", "Interface\\Icons\\INV_Misc_Map_01")
	out:SetPoint("TOPRIGHT", -16, -60)
	local rows, shown = {}, {} -- shown[row] = { entry, step } while the row is in use
	for i = 1, MAX_ROWS do
		local r = S.Chip(out, rightW - 20, ROW_H, "", nil)
		r:SetPoint("TOPLEFT", 10, -(out.top + (i - 1) * (ROW_H + ROW_GAP)))
		r.label:SetPoint("RIGHT", r, "RIGHT", -70, 0)
		r:SetScript("OnClick", function(self)
			if shown[self] then
				S.Click()
				StartEntry(shown[self].entry)
			end
		end)
		r:SetScript("OnEnter", function(self)
			if shown[self] then
				EntryTooltip(self, shown[self].entry, shown[self].step)
			end
		end)
		r:SetScript("OnLeave", GameTooltip_Hide)
		r:Hide()
		rows[i] = r
	end
	local message = S.Text(out, "GameFontDisableSmall")
	message:SetPoint("TOPLEFT", 14, -out.top - 4)
	message:SetPoint("RIGHT", -14, 0)
	message:SetJustifyH("LEFT")

	local function Show(text)
		for _, r in ipairs(rows) do
			r:Hide()
			shown[r] = nil
		end
		message:SetText(text or "")
		message:Show()
	end
	Show("Pick the herbs you want on the left, or take what your tracker goals still need, then Suggest.")

	local function Row(i, e, label, note, step)
		local r = rows[i]
		if not r then
			return
		end
		local top = HerbNames(e.herbs)[1]
		r.icon:SetTexture(S.ItemIcon(S.HERB_IDS[top]))
		r.label:SetText(label)
		r:SetNote(note, C.dim)
		r:SetActive(step ~= nil)
		shown[r] = { entry = e, step = step }
		r:Show()
	end

	local function Label(e)
		return ("%s  |cff9a9ea8%s|r"):format(B.ZoneName(e.map), table.concat(HerbNames(e.herbs), ", "))
	end

	local function ShowResult(res)
		message:Hide()
		local i = 0
		local multi = #res.plan > 1
		for k, e in ipairs(res.plan) do
			i = i + 1
			Row(i, e, (multi and (k .. ". ") or "Best: ") .. Label(e), ("%.0f min"):format(e.score.lap / 60), multi or nil)
		end
		-- Other zones, best first, leaving out ones already in the plan with the same herbs.
		for _, e in ipairs(res.zones) do
			local dup = false
			for _, p in ipairs(res.plan) do
				dup = dup or (p.map == e.map and #HerbNames(p.herbs) == #HerbNames(e.herbs))
			end
			if not dup then
				i = i + 1
				Row(i, e, Label(e), ("%.0f min"):format(e.score.lap / 60))
			end
		end
		if i == 0 then
			Show("None of those herbs grow anywhere Herbwise knows.")
		end
	end

	-- Footer.
	local goals = S.Button(f, "What my goals need", 150, function()
		local n = GoalNeeds()
		if not next(n) then
			ns.Print("your tracker goals don't need any more herbs. Set goals with /hw track.")
			return
		end
		wipe(picked)
		for h in pairs(n) do
			picked[h] = true
		end
		need = n
		refreshPicks()
		f.Suggest()
	end, C.accent)
	goals:SetPoint("BOTTOMLEFT", 16, 14)
	local clear = S.Button(f, "Clear", 70, function()
		wipe(picked)
		need = nil
		refreshPicks()
		Show("Pick the herbs you want on the left, or take what your tracker goals still need, then Suggest.")
	end, C.dim)
	clear:SetPoint("LEFT", goals, "RIGHT", 6, 0)
	local suggest = S.Button(f, "Suggest", 100, function()
		f.Suggest()
	end, C.accent)
	suggest:SetPoint("BOTTOMRIGHT", -16, 14)
	local status = S.Text(f, "GameFontDisableSmall")
	status:SetPoint("LEFT", clear, "RIGHT", 12, 0)
	status:SetPoint("RIGHT", suggest, "LEFT", -12, 0)
	status:SetJustifyH("LEFT")
	status:SetWordWrap(false)

	function refreshPicks()
		local n = 0
		for h, chip in pairs(herbChips) do
			chip:SetActive(picked[h] == true)
			if need and need[h] then
				chip:SetNote(tostring(need[h]), C.warn)
			else
				chip:SetNote("")
			end
			n = n + (picked[h] and 1 or 0)
		end
		suggest:SetEnabled(n > 0 and not busy)
		if not busy then
			status:SetText(n == 0 and "" or (need and "Weighted by how many your goals still need." or ("%d picked"):format(n)))
		end
	end

	function f.Suggest()
		if busy or not next(picked) then
			return
		end
		busy = true
		local set = {}
		for h in pairs(picked) do
			set[h] = true
		end
		Show("Working it out...")
		refreshPicks()
		B.Run(function()
			return B.Suggest(set, need)
		end, function(res)
			busy = false
			status:SetText("Click a row to start that loop. Hover for what it passes.")
			refreshPicks()
			status:SetText("Click a row to start that loop. Hover for what it passes.")
			ShowResult(res)
		end, function(done, total)
			status:SetText(("Checking zones... %d of %d"):format(done, total))
		end)
	end

	function f.Pick(herbs, needs)
		wipe(picked)
		for h in pairs(herbs) do
			picked[h] = true
		end
		need = needs
		refreshPicks()
	end

	refreshPicks()
	return f
end

function Herbwise_TogglePlanner()
	planner = planner or Build()
	if planner:IsShown() then
		planner:Hide()
	else
		planner.Open()
	end
end

-- /hw build [goals | herb, herb...]
function ns.PlannerCommand(rest)
	planner = planner or Build()
	planner.Open()
	rest = (rest or ""):lower()
	if rest == "" then
		return
	end
	if rest == "goals" or rest == "need" then
		local n = GoalNeeds()
		if not next(n) then
			ns.Print("your tracker goals don't need any more herbs.")
			return
		end
		local set = {}
		for h in pairs(n) do
			set[h] = true
		end
		planner.Pick(set, n)
		planner.Suggest()
		return
	end
	local set, unknown = {}, {}
	for word in rest:gmatch("[^,]+") do
		word = word:match("^%s*(.-)%s*$")
		local want, hit = word:gsub("[^%a]", ""), nil
		for _, h in ipairs(B.ORDER) do
			local name = h:lower():gsub("[^%a]", "")
			if name == want then
				hit = h
				break
			elseif not hit and name:find(want, 1, true) then
				hit = h
			end
		end
		if hit then
			set[hit] = true
		elseif word ~= "" then
			unknown[#unknown + 1] = word
		end
	end
	if #unknown > 0 then
		ns.Print("don't know: " .. table.concat(unknown, ", ") .. ".")
	end
	if next(set) then
		planner.Pick(set, nil)
		planner.Suggest()
	end
end
