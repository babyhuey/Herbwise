-- Crafting tracker: type how many of each item you want; it totals the materials those crafts still need,
-- counts what you carry (bags, and the bank once you've opened it this session) and shows what's left to gather.
-- Items you've already made count toward the goal, so crafting doesn't make the herb totals jump back up.
-- /hr track (or the button in the main window / a key binding) shows it. Goals are saved per character.
local _, ns = ...
local S = ns.Style
local C = S.C

local W, H = 740, 600
local MAT_ROWS = 17
local tracker

local function DB()
	HerbwiseDB = HerbwiseDB or {}
	HerbwiseDB.targets = HerbwiseDB.targets or {}
	return HerbwiseDB
end

local Have = S.Have

-- What's left to make, and the materials it takes against what you have.
function ns.TrackerTotals()
	local targets, crafts, mats, order = DB().targets, {}, {}, {}
	for name, recipe in pairs(ns.RECIPES) do
		local want = targets[name] or 0
		if want > 0 then
			local n = math.max(0, math.ceil((want - Have(recipe.id)) / recipe.makes))
			crafts[name] = n
			for _, m in ipairs(recipe.mats) do
				local id, qty, matName, isHerb = m[1], m[2], m[3], m[4]
				if not mats[id] then
					mats[id] = { id = id, name = matName, herb = isHerb, need = 0 }
					order[#order + 1] = mats[id]
				end
				mats[id].need = mats[id].need + n * qty
			end
		end
	end
	for _, m in ipairs(order) do
		m.have = Have(m.id)
		m.left = math.max(0, m.need - m.have)
	end
	-- Herbs first, then what's still missing, then by name.
	table.sort(order, function(a, b)
		if a.herb ~= b.herb then
			return a.herb
		end
		if (a.left > 0) ~= (b.left > 0) then
			return a.left > 0
		end
		return a.name < b.name
	end)
	return crafts, order
end

local function SetGoal(name, n)
	n = math.max(0, math.min(9999, n or 0))
	DB().targets[name] = n > 0 and n or nil
end

-- A goal box: a flat number field with - and + on either side. Mouse wheel changes it too (Shift: by 5).
local function GoalBox(parent, name, onChange)
	local holder = CreateFrame("Frame", nil, parent)
	holder:SetSize(92, 22)
	local function Step(delta)
		SetGoal(name, (DB().targets[name] or 0) + delta)
		onChange()
	end
	local minus = S.Button(holder, "-", 22, function()
		Step(IsShiftKeyDown() and -5 or -1)
	end, C.dim)
	minus:SetHeight(22)
	minus:SetPoint("LEFT")
	local plus = S.Button(holder, "+", 22, function()
		Step(IsShiftKeyDown() and 5 or 1)
	end, C.accent)
	plus:SetHeight(22)
	plus:SetPoint("RIGHT")

	local box = CreateFrame("EditBox", nil, holder)
	box:SetPoint("LEFT", minus, "RIGHT", 3, 0)
	box:SetPoint("RIGHT", plus, "LEFT", -3, 0)
	box:SetHeight(22)
	S.Fill(box, C.bg)
	S.Outline(box, C.edge)
	box:SetFontObject("GameFontHighlight")
	box:SetJustifyH("CENTER")
	box:SetAutoFocus(false)
	box:SetNumeric(true)
	box:SetMaxLetters(4)
	box:SetScript("OnTextChanged", function(self, userInput)
		if userInput then
			SetGoal(name, tonumber(self:GetText()))
			onChange()
		end
	end)
	box:SetScript("OnEnterPressed", box.ClearFocus)
	box:SetScript("OnEscapePressed", box.ClearFocus)
	holder:EnableMouseWheel(true)
	holder:SetScript("OnMouseWheel", function(_, delta)
		Step(delta * (IsShiftKeyDown() and 5 or 1))
	end)
	holder.box = box
	return holder
end

local function Build()
	local f = S.Window("HerbwiseTracker", W, H, "Crafting Tracker", "Set how many you want to make; it counts what's left to gather.", 13511)
	f:SetPoint("CENTER", 40, -20)

	local cardH = H - 60 - 58
	local leftW = 350
	local rightW = W - 32 - 10 - leftW

	-- Left: goals.
	local make = S.Card(f, leftW, cardH, "Make", 13444)
	make:SetPoint("TOPLEFT", 16, -60)
	local hGoal = S.Text(make, "GameFontDisableSmall")
	hGoal:SetPoint("TOPRIGHT", -62, -14)
	hGoal:SetText("Goal")
	local hMade = S.Text(make, "GameFontDisableSmall")
	hMade:SetPoint("TOPRIGHT", -12, -14)
	hMade:SetText("Made")

	local names = {}
	for name in pairs(ns.RECIPES) do
		names[#names + 1] = name
	end
	table.sort(names)
	local goalRows = {}
	local ROW_H, ROW_GAP = 34, 5
	for i, name in ipairs(names) do
		local recipe = ns.RECIPES[name]
		local row = S.Chip(make, leftW - 20, ROW_H, name, S.ItemIcon(recipe.id))
		row:SetPoint("TOPLEFT", 10, -(make.top + (i - 1) * (ROW_H + ROW_GAP)))
		row.label:SetPoint("RIGHT", row, "RIGHT", -150, 0)
		row:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetItemByID(recipe.id)
			GameTooltip:AddLine("Click to print what to gather in chat.", unpack(C.accent))
			GameTooltip:Show()
		end)
		row:SetScript("OnLeave", GameTooltip_Hide)
		row:SetScript("OnClick", function()
			S.Click()
			ns.PrintNeeds(name)
		end)
		local goal = GoalBox(row, name, function()
			f.Refresh()
		end)
		goal:SetPoint("RIGHT", -48, 0)
		row.note:ClearAllPoints()
		row.note:SetPoint("RIGHT", -10, 0)
		row.note:SetWidth(34)
		row.note:SetJustifyH("RIGHT")
		goalRows[i] = { name = name, row = row, goal = goal, id = recipe.id }
	end

	-- Right: materials.
	local gather = S.Card(f, rightW, cardH, "Gather", 13463)
	gather:SetPoint("TOPRIGHT", -16, -60)
	local cols = { { "Need", -112 }, { "Have", -62 }, { "Left", -12 } }
	for _, c in ipairs(cols) do
		local t = S.Text(gather, "GameFontDisableSmall")
		t:SetPoint("TOPRIGHT", c[2], -14)
		t:SetText(c[1])
	end
	local MAT_H, MAT_GAP = 22, 3
	local matRows = {}
	for i = 1, MAT_ROWS do
		local b = S.Chip(gather, rightW - 20, MAT_H, "", nil)
		b:SetPoint("TOPLEFT", 10, -(gather.top + (i - 1) * (MAT_H + MAT_GAP)))
		b.label:SetPoint("RIGHT", b, "RIGHT", -150, 0)
		-- Progress fill behind the row.
		b.fill = b:CreateTexture(nil, "BORDER")
		b.fill:SetPoint("TOPLEFT", 3, 0)
		b.fill:SetPoint("BOTTOMLEFT", 3, 0)
		b.need = S.Text(b, "GameFontHighlightSmall")
		b.need:SetPoint("RIGHT", -112, 0)
		b.have = S.Text(b, "GameFontHighlightSmall")
		b.have:SetPoint("RIGHT", -62, 0)
		b.note:SetPoint("RIGHT", -12, 0)
		b:SetScript("OnClick", function(self)
			if self.mat and self.mat.herb and ns.HERBS[self.mat.name] then
				S.Click()
				ns.StartHerb(self.mat.name)
			end
		end)
		b:SetScript("OnEnter", function(self)
			if not self.mat then
				return
			end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetItemByID(self.mat.id)
			if self.mat.herb and ns.HERBS[self.mat.name] then
				GameTooltip:AddLine("Click to start the best loop for it.", unpack(C.accent))
			elseif not self.mat.herb then
				GameTooltip:AddLine("Not a herb: buy it or get it elsewhere.", unpack(C.dim))
			end
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", GameTooltip_Hide)
		matRows[i] = b
	end
	local empty = S.Text(gather, "GameFontDisableSmall")
	empty:SetPoint("TOPLEFT", 14, -gather.top - 4)
	empty:SetPoint("RIGHT", -14, 0)
	empty:SetJustifyH("LEFT")
	empty:SetText("Nothing yet. Set a goal on the left: type a number, use - and +, or scroll the mouse wheel over it.")

	-- Footer.
	local summary = S.Text(f, "GameFontHighlight")
	summary:SetPoint("BOTTOMLEFT", 18, 30)
	local bank = S.Text(f, "GameFontDisableSmall")
	bank:SetPoint("BOTTOMLEFT", 18, 14)
	bank:SetText("Bank counts once you've opened your bank this session. Items you've made count toward the goal.")
	local clear = S.Button(f, "Clear goals", 100, function()
		wipe(DB().targets)
		f.Refresh()
	end, C.dim)
	clear:SetPoint("BOTTOMRIGHT", -16, 16)
	local miniButton = S.Button(f, "Mini tracker", 100, function()
		Herbwise_ToggleMini()
	end, C.accent)
	miniButton:SetPoint("RIGHT", clear, "LEFT", -6, 0)

	function f.Refresh()
		if ns.RefreshMini then
			ns.RefreshMini()
		end
		local targets = DB().targets
		for _, g in ipairs(goalRows) do
			local want = targets[g.name]
			if not g.goal.box:HasFocus() then
				g.goal.box:SetText(want and tostring(want) or "")
			end
			local made = Have(g.id)
			g.row:SetActive(want ~= nil)
			if want and made >= want then
				g.row:SetNote(tostring(made), C.good)
			else
				g.row:SetNote(tostring(made), made > 0 and { 1, 1, 1 } or C.dim)
			end
		end

		local crafts, mats = ns.TrackerTotals()
		local herbsLeft, totalCrafts = 0, 0
		for _, n in pairs(crafts) do
			totalCrafts = totalCrafts + n
		end
		for i, b in ipairs(matRows) do
			local m = mats[i]
			b.mat = m
			if m then
				local done = m.left == 0
				b.icon:SetTexture(S.ItemIcon(m.id))
				b.icon:SetDesaturated(not m.herb)
				b.label:SetText(m.name)
				b.label:SetTextColor(m.herb and 1 or 0.7, m.herb and 1 or 0.7, m.herb and 1 or 0.7)
				b.need:SetText(m.need)
				b.have:SetText(m.have)
				b:SetNote(done and "done" or tostring(m.left), done and C.good or (m.herb and C.warn or C.dim))
				b.bar:SetColorTexture(unpack(done and C.good or (m.herb and C.warn or C.edge)))
				local frac = m.need > 0 and math.min(1, m.have / m.need) or 1
				b.fill:SetWidth(math.max(0.01, (b:GetWidth() - 3) * frac))
				b.fill:SetColorTexture(C.good[1], C.good[2], C.good[3], 0.12)
				b:Show()
				if m.herb then
					herbsLeft = herbsLeft + m.left
				end
			else
				b:Hide()
			end
		end
		empty:SetShown(#mats == 0)
		if next(crafts) == nil then
			summary:SetText("|cff9a9ea8No goals set.|r")
		elseif herbsLeft == 0 then
			summary:SetText(("|cff5cd673All herbs gathered.|r  %d crafts to go."):format(totalCrafts))
		else
			summary:SetText(("|cffffc84d%d herbs|r left to gather  ·  %d crafts to go"):format(herbsLeft, totalCrafts))
		end
	end

	f:RegisterEvent("BAG_UPDATE_DELAYED")
	f:RegisterEvent("BANKFRAME_OPENED")
	f:RegisterEvent("PLAYERBANKSLOTS_CHANGED")
	f:SetScript("OnEvent", function(self)
		if self:IsShown() then
			self.Refresh()
		end
	end)
	f:SetScript("OnShow", f.Refresh)
	return f
end

function Herbwise_ToggleTracker()
	tracker = tracker or Build()
	tracker:SetShown(not tracker:IsShown())
end
