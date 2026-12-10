-- Crafting tracker: type how many of each item you want; it totals the materials those crafts still need,
-- counts what you carry (bags, and the bank once you've opened it this session) and shows what's left to gather.
-- Items you've already made count toward the goal, so crafting doesn't make the herb totals jump back up.
-- /hr track (or the button in the main window / a key binding) shows it. Goals are saved per character.
local _, ns = ...
local S = ns.Style
local C = S.C

local W, H = 910, 600
local MAT_ROWS = 17
local tracker

local function DB()
	HerbwiseDB = HerbwiseDB or {}
	HerbwiseDB.targets = HerbwiseDB.targets or {}
	HerbwiseDB.done = HerbwiseDB.done or {}
	return HerbwiseDB
end

local Have = S.Have

-- Prices from TradeSkillMaster, when it's loaded: the vendor price for things a vendor sells (vials), else the
-- auction market value, else the lowest buyout. nil without TSM or without data for the item.
local PRICE = "first(vendorbuy, dbmarket, dbminbuyout)"
local priceSource
function ns.Price(id)
	local api = TSM_API
	if not (api and api.GetCustomPriceValue) then
		return nil
	end
	if not priceSource then
		local ok, valid = pcall(api.IsCustomPriceValid, PRICE)
		priceSource = ok and valid and PRICE or "dbmarket"
	end
	local ok, value = pcall(api.GetCustomPriceValue, priceSource, "i:" .. id)
	return ok and type(value) == "number" and value > 0 and value or nil
end

-- Buy or craft, at TSM prices, for one of an item: buy = its own price; mats = what the materials for one cost
-- (herbs and other split out; nil if any has no price); craft = mats < buy. With your measured gathering rate
-- (ns.FarmRate) also minutes = farming time for one's herbs and perHour = gold an hour that farming saves over buying
-- (the buy price less the bought mats, over that time).
function ns.Compare(name)
	local recipe = ns.RECIPES[name]
	if not recipe then
		return nil
	end
	local r = { buy = ns.Price(recipe.id), herbs = 0, other = 0, missing = {} }
	local minutes = 0
	for _, m in ipairs(recipe.mats) do
		local per = m[2] / recipe.makes
		local each = ns.Price(m[1])
		if each then
			if m[4] then
				r.herbs = r.herbs + per * each
			else
				r.other = r.other + per * each
			end
		else
			r.missing[#r.missing + 1] = m[3]
		end
		if m[4] then
			local rate = ns.FarmRate and ns.FarmRate(m[3])
			minutes = minutes and rate and minutes + per / rate * 60 or nil
		end
	end
	if #r.missing == 0 then
		r.mats = r.herbs + r.other
	end
	if r.buy and r.mats then
		r.craft = r.mats < r.buy
		r.diff = math.abs(r.buy - r.mats)
	end
	r.minutes = minutes and minutes > 0 and minutes or nil
	if r.minutes and r.buy then
		r.perHour = (r.buy - r.other) / (r.minutes / 60)
	end
	return r
end

local function CompareLines(tt, name)
	local r = ns.Compare(name)
	if not r then
		return
	end
	tt:AddLine(" ")
	if not TSM_API then
		tt:AddLine("Install TradeSkillMaster to compare buying with crafting.", unpack(C.dim))
		return
	end
	tt:AddLine("Buy or craft (TSM prices, each):", unpack(C.accent))
	tt:AddDoubleLine("Buy one", r.buy and ns.Money(r.buy) or "no price", 1, 1, 1, 1, 1, 1)
	if r.mats then
		tt:AddDoubleLine("Buy the mats", ns.Money(r.mats), 1, 1, 1, 1, 1, 1)
		if r.other > 0 then
			tt:AddDoubleLine("   herbs / the rest", ("%s / %s"):format(ns.Money(r.herbs), ns.Money(r.other)), 0.7, 0.7, 0.7, 0.7, 0.7, 0.7)
		end
	else
		tt:AddDoubleLine("Buy the mats", "no price for " .. table.concat(r.missing, ", "), 1, 1, 1, 0.6, 0.62, 0.66)
	end
	if r.diff then
		if r.craft then
			tt:AddLine(("Crafting is %s cheaper each."):format(ns.Money(r.diff)), unpack(C.good))
		else
			tt:AddLine(("Buying it is %s cheaper each than its mats."):format(ns.Money(r.diff)), unpack(C.warn))
		end
	end
	tt:AddLine(" ")
	if r.minutes and r.perHour then
		tt:AddLine("Farming the herbs yourself:", unpack(C.accent))
		tt:AddDoubleLine("Time for one", ("about %.0f min"):format(math.max(1, r.minutes)), 1, 1, 1, 1, 1, 1)
		tt:AddDoubleLine("Crafting saves, vs buying", ns.Money(math.max(0, r.perHour)) .. " an hour", 1, 1, 1, 1, 1, 1)
		if r.mats then
			local sell = r.herbs / (r.minutes / 60)
			tt:AddDoubleLine("Selling the herbs instead", ns.Money(sell) .. " an hour", 1, 1, 1, 1, 1, 1)
			if sell > r.perHour then
				tt:AddLine("The herbs are worth more than the potion: sell them and buy potions.", unpack(C.warn))
			end
		end
		tt:AddLine("From how fast you've gathered on your loops. Herbs on different loops are added up.", 0.6, 0.62, 0.66, true)
	else
		tt:AddLine("Ride its loops a while (10 minutes or so) and this shows how long farming one takes and what that time is worth.", 0.6, 0.62, 0.66, true)
	end
end

-- Money, short: 1234g, 12g 34s, 12g, 56s, 7c.
function ns.Money(copper)
	copper = math.floor(copper + 0.5)
	local g, sv, c = math.floor(copper / 10000), math.floor(copper % 10000 / 100), copper % 100
	if g >= 100 or (g > 0 and sv == 0) then
		return ("%d|cffffd100g|r"):format(g)
	elseif g > 0 then
		return ("%d|cffffd100g|r %d|cffc7c7cfs|r"):format(g, sv)
	elseif sv > 0 then
		return ("%d|cffc7c7cfs|r"):format(sv)
	end
	return ("%d|cffeda55fc|r"):format(c)
end

local function Sorted(list)
	local names = {}
	for name in pairs(list) do
		names[#names + 1] = name
	end
	table.sort(names)
	return names
end

local function CraftsLeft(name)
	local recipe, want = ns.RECIPES[name], DB().targets[name] or 0
	return want > 0 and math.max(0, math.ceil((want - Have(recipe.id)) / recipe.makes)) or 0
end

-- Items marked done ("set aside") claim their materials out of your bags first, so herbs two items share aren't
-- counted twice: the rest only see what's left over. Returns item ID -> count set aside, and done item -> the
-- herbs it's short of (you've used or sold some since), e.g. { "2 Black Lotus" }.
function ns.SetAside()
	local db, held, short, taken = DB(), {}, {}, {}
	for _, name in ipairs(Sorted(db.done)) do
		local recipe, n = ns.RECIPES[name], ns.RECIPES[name] and CraftsLeft(name) or 0
		if n == 0 then
			db.done[name] = nil -- made them all, or the goal's gone
		else
			for _, m in ipairs(recipe.mats) do
				local id, need = m[1], n * m[2]
				local take = math.min(need, math.max(0, Have(id) - (held[id] or 0)))
				held[id] = (held[id] or 0) + take
				taken[name] = taken[name] or {}
				taken[name][id] = take
				if take < need and m[4] then
					short[name] = short[name] or {}
					table.insert(short[name], ("%d %s"):format(need - take, m[3]))
				end
			end
		end
	end
	return held, short, taken
end

-- Items whose herbs you now have, without marking them: name -> "ready". Vials and other bought mats don't count.
-- What done items set aside is off limits, and the rest is handed out down the list in order, so two items sharing
-- a herb don't both show ready off the same stack.
function ns.ReadyItems()
	local held = ns.SetAside()
	local free, ready = {}, {}
	local function Free(id)
		free[id] = free[id] or math.max(0, Have(id) - (held[id] or 0))
		return free[id]
	end
	for _, name in ipairs(Sorted(DB().targets)) do
		local recipe, n = ns.RECIPES[name], ns.RECIPES[name] and CraftsLeft(name) or 0
		if n > 0 and not DB().done[name] then
			local herbs = true
			for _, m in ipairs(recipe.mats) do
				herbs = herbs and (not m[4] or Free(m[1]) >= n * m[2])
			end
			if herbs then
				ready[name] = "ready"
				for _, m in ipairs(recipe.mats) do
					if m[4] then
						free[m[1]] = Free(m[1]) - n * m[2]
					end
				end
			end
		end
	end
	return ready
end

-- Say so in chat when an item's herbs come in while you farm (the tracker needn't be open).
local watch = CreateFrame("Frame")
local lastReady -- what was ready last time, to announce only what's new
watch:RegisterEvent("PLAYER_ENTERING_WORLD")
watch:RegisterEvent("BAG_UPDATE_DELAYED")
watch:SetScript("OnEvent", function(self, event)
	if not ns.RECIPES then
		return
	end
	local now = ns.ReadyItems()
	if event == "BAG_UPDATE_DELAYED" and lastReady then
		for name in pairs(now) do
			if not lastReady[name] then
				ns.Print(("|cff5cd673%s: all herbs in!|r Right-click it in /hw track to mark it done."):format(name))
			end
		end
	end
	lastReady = now
end)

-- Tooltip lines for an item's herbs: what's left of the goal needs (or one craft, with no goal) against what you have
-- free for it. A done item counts what it set aside. With all, the other mats too (vials and the like), dimmed.
function ns.AddMatLines(tt, name, all)
	local recipe = ns.RECIPES[name]
	if not recipe then
		return
	end
	local n = CraftsLeft(name)
	local held, _, taken = ns.SetAside()
	local what = all and "Mats" or "Herbs"
	tt:AddLine(n > 0 and ("%s for %d more:"):format(what, n) or ("%s per craft:"):format(what), unpack(C.accent))
	for _, m in ipairs(recipe.mats) do
		if m[4] or all then
			local need = math.max(n, 1) * m[2]
			local have = taken[name] and taken[name][m[1]] or math.max(0, Have(m[1]) - (held[m[1]] or 0))
			local c = have >= need and C.good or (m[4] and C.warn or C.dim)
			local shade = m[4] and 1 or 0.7
			tt:AddDoubleLine(("|T%s:14|t %s"):format(S.ItemIcon(m[1]), m[3]),
				("%d / %d"):format(math.min(have, need), need), shade, shade, shade, c[1], c[2], c[3])
		end
	end
end

function ns.IsDone(name)
	return DB().done[name] and CraftsLeft(name) > 0 or false
end

function ns.ToggleDone(name)
	local db = DB()
	if db.done[name] then
		db.done[name] = nil
		ns.Print(("%s is back on the gather list."):format(name))
	elseif CraftsLeft(name) == 0 then
		ns.Print(("%s: set a goal first."):format(name))
	else
		db.done[name] = true
		local _, short = ns.SetAside()
		if short[name] then
			ns.Print(("%s marked done, but you're short %s."):format(name, table.concat(short[name], ", ")))
		else
			ns.Print(("%s marked done: its mats are set aside and it's off the gather list."):format(name))
		end
	end
end

-- What's left to make, and the materials it takes against what you have (less what done items set aside).
-- Done items still count in crafts (you've yet to make them) but not in the materials.
function ns.TrackerTotals()
	local targets, crafts, mats, order = DB().targets, {}, {}, {}
	local held = ns.SetAside()
	for name, recipe in pairs(ns.RECIPES) do
		local want = targets[name] or 0
		if want > 0 then
			local n = CraftsLeft(name)
			crafts[name] = n
			for _, m in ipairs(DB().done[name] and {} or recipe.mats) do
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
		m.have = math.max(0, Have(m.id) - (held[m.id] or 0))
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
	local leftW = 440
	local rightW = W - 32 - 10 - leftW

	-- Left: goals.
	local make = S.Card(f, leftW, cardH, "Make", 13444)
	make:SetPoint("TOPLEFT", 16, -60)
	local hGoal = S.Text(make, "GameFontDisableSmall")
	hGoal:SetPoint("TOPRIGHT", -148, -14)
	hGoal:SetText("Goal")
	local hMade = S.Text(make, "GameFontDisableSmall")
	hMade:SetPoint("TOPRIGHT", -98, -14)
	hMade:SetText("Made")
	local hCheap = S.Text(make, "GameFontDisableSmall")
	hCheap:SetPoint("TOPRIGHT", -12, -14)
	hCheap:SetText("Cheaper")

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
		row.label:SetPoint("RIGHT", row, "RIGHT", -240, 0)
		row:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetItemByID(recipe.id)
			GameTooltip:AddLine(" ")
			ns.AddMatLines(GameTooltip, name)
			CompareLines(GameTooltip, name)
			GameTooltip:AddLine(" ")
			local state = ns.ReadyItems()[name]
			if state then
				GameTooltip:AddLine("You have all the herbs.", unpack(C.good))
			end
			if ns.IsDone(name) then
				local _, short = ns.SetAside()
				GameTooltip:AddLine("Done: its mats are set aside.", unpack(C.good))
				if short[name] then
					GameTooltip:AddLine("Short " .. table.concat(short[name], ", ") .. ".", unpack(C.warn))
				end
			end
			GameTooltip:AddLine("|cffffd100Click|r: print what to gather in chat. |cffffd100Shift-click|r: link the recipe.", 1, 1, 1, true)
			GameTooltip:AddLine("|cffffd100Right-click|r: mark done once you've gathered its mats. They're set aside, so items sharing a herb don't count them twice.", 1, 1, 1, true)
			GameTooltip:Show()
		end)
		row:SetScript("OnLeave", GameTooltip_Hide)
		row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
		row:SetScript("OnClick", function(self, mouse)
			if S.ChatLinkClick() then
				S.Link(S.RecipeLink(name))
				return
			end
			S.Click()
			if mouse == "RightButton" then
				ns.ToggleDone(name)
				f.Refresh()
				self:GetScript("OnEnter")(self)
			else
				ns.PrintNeeds(name)
			end
		end)
		local goal = GoalBox(row, name, function()
			f.Refresh()
		end)
		goal:SetPoint("RIGHT", -134, 0)
		row.note:ClearAllPoints()
		row.note:SetPoint("RIGHT", -96, 0)
		row.cheap = S.Text(row, "GameFontHighlightSmall")
		row.cheap:SetPoint("RIGHT", -10, 0)
		row.cheap:SetWidth(80)
		row.cheap:SetJustifyH("RIGHT")
		row.note:SetWidth(34)
		row.note:SetJustifyH("RIGHT")
		goalRows[i] = { name = name, row = row, goal = goal, id = recipe.id }
	end

	-- Right: materials.
	local gather = S.Card(f, rightW, cardH, "Gather", 13463)
	gather:SetPoint("TOPRIGHT", -16, -60)
	local cols = { { "Need", -172 }, { "Have", -127 }, { "Left", -82 }, { "Cost", -12 } }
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
		b.label:SetPoint("RIGHT", b, "RIGHT", -210, 0)
		-- Progress fill behind the row.
		b.fill = b:CreateTexture(nil, "BORDER")
		b.fill:SetPoint("TOPLEFT", 3, 0)
		b.fill:SetPoint("BOTTOMLEFT", 3, 0)
		b.need = S.Text(b, "GameFontHighlightSmall")
		b.need:SetPoint("RIGHT", -172, 0)
		b.have = S.Text(b, "GameFontHighlightSmall")
		b.have:SetPoint("RIGHT", -127, 0)
		b.note:ClearAllPoints()
		b.note:SetPoint("RIGHT", -82, 0)
		b.cost = S.Text(b, "GameFontHighlightSmall")
		b.cost:SetPoint("RIGHT", -12, 0)
		b:SetScript("OnClick", function(self)
			if self.mat and S.ChatLinkClick() then
				S.Link(S.ItemLink(self.mat.id))
			elseif self.mat and self.mat.herb and ns.HERBS[self.mat.name] then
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
			local each = ns.Price(self.mat.id)
			if each then
				GameTooltip:AddLine(" ")
				GameTooltip:AddDoubleLine("TSM price each", ns.Money(each), 1, 1, 1, 1, 1, 1)
				if self.mat.left > 0 then
					GameTooltip:AddDoubleLine(("To buy the %d left"):format(self.mat.left), ns.Money(each * self.mat.left), 1, 1, 1, 1, 1, 1)
				end
			elseif not TSM_API then
				GameTooltip:AddLine("Install TradeSkillMaster to see what it costs.", unpack(C.dim))
			end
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
	bank:SetText("Bank counts once you've opened your bank. Right-click an item to mark it done once its mats are in.")
	local clear = S.Button(f, "Clear goals", 100, function()
		wipe(DB().targets)
		wipe(DB().done)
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
		local _, short = ns.SetAside()
		local ready = ns.ReadyItems()
		lastReady = ready -- seen here, so no chat line for it
		for _, g in ipairs(goalRows) do
			local want = targets[g.name]
			if not g.goal.box:HasFocus() then
				g.goal.box:SetText(want and tostring(want) or "")
			end
			local made = Have(g.id)
			local done = ns.IsDone(g.name)
			local tag = done and "|cff5cd673Done|r  "
				or ready[g.name] and "|cff5cd673Ready|r  " or ""
			g.row:SetActive(want ~= nil)
			g.row.label:SetText(tag .. g.name)
			g.row.label:SetAlpha(done and 0.7 or 1)
			if done then
				g.row.bar:SetColorTexture(unpack(short[g.name] and C.warn or C.good))
			elseif ready[g.name] then
				g.row.bar:SetColorTexture(unpack(C.good))
			end
			local cmp = ns.Compare(g.name)
			if cmp and cmp.diff then
				g.row.cheap:SetText(cmp.craft and ("|cff5cd673Craft|r " .. ns.Money(cmp.diff)) or ("|cffffc84dBuy|r " .. ns.Money(cmp.diff)))
			else
				g.row.cheap:SetText(TSM_API and "|cff9a9ea8-|r" or "")
			end
			if want and made >= want then
				g.row:SetNote(tostring(made), C.good)
			else
				g.row:SetNote(tostring(made), made > 0 and { 1, 1, 1 } or C.dim)
			end
		end

		local crafts, mats = ns.TrackerTotals()
		local herbsLeft, totalCrafts, cost, priced = 0, 0, 0, false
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
				local each = ns.Price(m.id)
				if done then
					b.cost:SetText("")
				elseif each then
					b.cost:SetText(ns.Money(each * m.left))
					cost, priced = cost + each * m.left, true
				else
					b.cost:SetText("|cff9a9ea8-|r")
				end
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
		local buy = priced and ("  ·  %s to buy what's left"):format(ns.Money(cost)) or ""
		if next(crafts) == nil then
			summary:SetText("|cff9a9ea8No goals set.|r")
		elseif herbsLeft == 0 then
			summary:SetText(("|cff5cd673All herbs gathered.|r  %d crafts to go%s"):format(totalCrafts, buy))
		else
			summary:SetText(("|cffffc84d%d herbs|r left to gather  ·  %d crafts to go%s"):format(herbsLeft, totalCrafts, buy))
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
	if tracker:IsShown() then
		tracker:Hide()
	else
		tracker.Open()
	end
end
