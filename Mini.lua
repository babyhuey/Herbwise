-- The mini tracker: a small window that stays up while you farm, showing the loop you're on and what's still
-- left to gather for your tracker goals. Counts read "have / need". It remembers whether it's open and where you put it.
-- /hr mini or /hr farm (or the button in the tracker / a key binding) shows or hides it. Drag to move; click it for the
-- full tracker. Buttons along the bottom: the main window, the tracker, skip to the next stop, resume the last loop.
local _, ns = ...
local S = ns.Style
local C = S.C

local W, ROW_H, PAD = 232, 16, 8
local BAR_H = 22
local MAX_ROWS = 14
local mini

local function DB()
	HerbwiseDB = HerbwiseDB or {}
	HerbwiseDB.mini = HerbwiseDB.mini or {}
	return HerbwiseDB.mini
end

local function SavePosition(f)
	local point, _, relPoint, x, y = f:GetPoint()
	local db = DB()
	db.point, db.relPoint, db.x, db.y = point, relPoint, x, y
end

local function Build()
	local f = CreateFrame("Button", "HerbwiseMini", UIParent)
	f:SetSize(W, 60)
	f:SetFrameStrata("MEDIUM")
	f:SetClampedToScreen(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		SavePosition(self)
	end)
	local db = DB()
	if db.point then
		f:SetPoint(db.point, UIParent, db.relPoint or db.point, db.x or 0, db.y or 0)
	else
		f:SetPoint("RIGHT", UIParent, "RIGHT", -60, 120)
	end
	S.Fill(f, { C.bg[1], C.bg[2], C.bg[3], 0.85 })
	S.Outline(f, C.edge)
	local accent = f:CreateTexture(nil, "ARTWORK")
	accent:SetPoint("TOPLEFT", 1, -1)
	accent:SetPoint("TOPRIGHT", -1, -1)
	accent:SetHeight(2)
	accent:SetColorTexture(unpack(C.accent))

	local title = S.Text(f, "GameFontNormalSmall", C.accent)
	title:SetPoint("TOPLEFT", PAD, -PAD)
	title:SetText("Herbwise")
	local crafts = S.Text(f, "GameFontDisableSmall")
	crafts:SetPoint("TOPRIGHT", -PAD, -PAD)

	local loop = S.Text(f, "GameFontHighlightSmall")
	loop:SetPoint("TOPLEFT", PAD, -PAD - 16)
	loop:SetPoint("RIGHT", -PAD, 0)
	loop:SetJustifyH("LEFT")
	loop:SetWordWrap(false)

	local rows = {}
	for i = 1, MAX_ROWS do
		local icon = f:CreateTexture(nil, "ARTWORK")
		icon:SetSize(ROW_H - 2, ROW_H - 2)
		icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		local name = S.Text(f, "GameFontHighlightSmall")
		name:SetJustifyH("LEFT")
		name:SetWordWrap(false)
		local count = S.Text(f, "GameFontHighlightSmall")
		count:SetJustifyH("RIGHT")
		rows[i] = { icon = icon, name = name, count = count }
	end

	-- The button bar.
	local gap = 4
	local bw = (W - 2 * PAD - 3 * gap) / 4
	local function Small(text, color, tip, onClick)
		local b = S.Button(f, text, bw, function()
			onClick()
			f.Refresh()
		end, color)
		b:SetHeight(BAR_H)
		b:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
			GameTooltip:AddLine(tip, 1, 1, 1)
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", GameTooltip_Hide)
		return b
	end
	local window = Small("Window", nil, "Open the Herbwise window", function()
		Herbwise_ToggleWindow()
	end)
	window:SetPoint("BOTTOMLEFT", PAD, PAD)
	local track = Small("Tracker", nil, "Open the crafting tracker", function()
		Herbwise_ToggleTracker()
	end)
	track:SetPoint("LEFT", window, "RIGHT", gap, 0)
	local nextStop = Small("Next", C.accent, "Skip to the next stop", function()
		Herbwise_NextStop()
	end)
	nextStop:SetPoint("LEFT", track, "RIGHT", gap, 0)
	local resume = Small("Resume", C.accent, "Pick the last loop back up where you left off", function()
		ns.Resume()
	end)
	resume:SetPoint("LEFT", nextStop, "RIGHT", gap, 0)

	local function Row(i, top)
		local r = rows[i]
		r.icon:ClearAllPoints()
		r.icon:SetPoint("TOPLEFT", PAD, -top)
		r.count:ClearAllPoints()
		r.count:SetPoint("TOPRIGHT", -PAD, -top - 1)
		r.name:ClearAllPoints()
		r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 5, -1)
		r.name:SetPoint("RIGHT", r.count, "LEFT", -4, 0)
		return r
	end

	function f.Refresh()
		local api = ShortestPathForever and ShortestPathForever.API
		local index = api and api.CurrentStop and api.CurrentStop(ns.OWNER)
		local running = type(index) == "number"
		local saved = HerbwiseDB and HerbwiseDB.resume and ns.ROUTES[HerbwiseDB.resume.key]
		nextStop:SetEnabled(running)
		resume:SetEnabled(not running and saved ~= nil)
		if running then
			local name = ns.current or "Herb loop"
			loop:SetText("|cff4fd1c5>|r " .. (name:match("^(.-):") or name))
		else
			if not ns.SPF() then
				loop:SetText("|cffffc84dLoops need Shortest Path Forever|r")
			elseif saved then
				loop:SetText("|cff9a9ea8Paused: " .. (saved.name:match("^(.-):") or saved.name) .. "|r")
			else
				loop:SetText("|cff9a9ea8No loop running|r")
			end
		end

		local craftsLeft, mats = ns.TrackerTotals()
		local total, shown, herbsLeft = 0, 0, 0
		for _, n in pairs(craftsLeft) do
			total = total + n
		end
		local top = PAD + 34
		for _, r in ipairs(rows) do
			r.icon:Hide()
			r.name:Hide()
			r.count:Hide()
		end
		-- What's still missing first (herbs, then other materials), then herbs you've finished.
		local list = {}
		for _, m in ipairs(mats) do
			if m.left > 0 then
				list[#list + 1] = m
			end
			if m.herb then
				herbsLeft = herbsLeft + m.left
			end
		end
		for _, m in ipairs(mats) do
			if m.left == 0 and m.herb then
				list[#list + 1] = m
			end
		end
		for _, m in ipairs(list) do
			if shown == MAX_ROWS then
				break
			end
			shown = shown + 1
			local r = Row(shown, top + (shown - 1) * ROW_H)
			r.icon:SetTexture(S.ItemIcon(m.id))
			r.icon:SetDesaturated(not m.herb)
			r.name:SetText(m.name)
			local done = m.left == 0
			if done then
				r.name:SetTextColor(C.good[1], C.good[2], C.good[3])
				r.count:SetText(("%d / %d"):format(m.have, m.need))
				r.count:SetTextColor(C.good[1], C.good[2], C.good[3])
			elseif m.herb then
				r.name:SetTextColor(1, 1, 1)
				r.count:SetText(("%d |cff9a9ea8/ %d|r"):format(m.have, m.need))
				r.count:SetTextColor(C.warn[1], C.warn[2], C.warn[3])
			else
				r.name:SetTextColor(0.7, 0.7, 0.7)
				r.count:SetText(("%d / %d"):format(m.have, m.need))
				r.count:SetTextColor(0.7, 0.7, 0.7)
			end
			r.icon:Show()
			r.name:Show()
			r.count:Show()
		end
		if next(craftsLeft) == nil then
			crafts:SetText("no goals")
			shown = 1
			local r = Row(1, top)
			r.name:SetText("|cff9a9ea8Click to set goals|r")
			r.name:Show()
		elseif herbsLeft == 0 then
			crafts:SetText(("|cff5cd673herbs done|r · %d to craft"):format(total))
		else
			crafts:SetText(("%d herbs · %d to craft"):format(herbsLeft, total))
		end
		f:SetHeight(top + math.max(1, shown) * ROW_H + PAD + BAR_H + 4)
	end

	f:SetScript("OnClick", function(_, mouse)
		if mouse == "RightButton" then
			Herbwise_ToggleMini()
		else
			Herbwise_ToggleTracker()
		end
	end)
	f:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:AddLine("Herbwise", 1, 1, 1)
		GameTooltip:AddLine("Click: full tracker. Right-click: hide. Drag to move.", nil, nil, nil, true)
		GameTooltip:AddLine("/hw farm shows it again.", 0.6, 0.6, 0.6)
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", GameTooltip_Hide)

	f:RegisterEvent("BAG_UPDATE_DELAYED")
	f:RegisterEvent("BANKFRAME_OPENED")
	f:SetScript("OnEvent", function(self)
		if self:IsShown() then
			self.Refresh()
		end
	end)
	-- The loop line follows Shortest Path Forever; a light poll keeps it current.
	local elapsed = 0
	f:SetScript("OnUpdate", function(self, dt)
		elapsed = elapsed + dt
		if elapsed > 1 then
			elapsed = 0
			self.Refresh()
		end
	end)
	f:SetScript("OnShow", f.Refresh)
	f:Hide() -- new frames start shown; the toggle and the login restore decide
	return f
end

function ns.RefreshMini()
	if mini and mini:IsShown() then
		mini.Refresh()
	end
end

function Herbwise_ToggleMini()
	mini = mini or Build()
	local show = not mini:IsShown()
	mini:SetShown(show)
	DB().shown = show
end

-- Bring it back after a reload or login if it was open.
local loader = CreateFrame("Frame")
loader:RegisterEvent("PLAYER_LOGIN")
loader:SetScript("OnEvent", function()
	if DB().shown then
		mini = mini or Build()
		mini:Show()
	end
end)
