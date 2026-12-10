-- Shared look for the Herbwise windows (same palette and pieces as Sieve): a dark flat window with a teal
-- accent line, titled cards, and icon chips with a coloured bar on the left.
local _, ns = ...

local S = {}
ns.Style = S

S.C = {
	bg = { 0.06, 0.065, 0.08, 0.97 },
	edge = { 0.22, 0.24, 0.28, 1 },
	card = { 0.105, 0.11, 0.135, 1 },
	chip = { 0.15, 0.16, 0.19, 1 },
	chipOn = { 0.09, 0.2, 0.2, 1 },
	accent = { 0.31, 0.82, 0.77, 1 },
	good = { 0.36, 0.84, 0.45, 1 },
	warn = { 1, 0.78, 0.3, 1 },
	dim = { 0.6, 0.62, 0.66, 1 },
}
local C = S.C

-- Herb item IDs, for icons.
S.HERB_IDS = {
	["Dreamfoil"] = 13463,
	["Icecap"] = 13467,
	["Black Lotus"] = 13468,
	["Arthas' Tears"] = 8836,
	["Purple Lotus"] = 8831,
	["Blindweed"] = 8839,
	["Gromsblood"] = 8846,
	["Sungrass"] = 8838,
	["Mountain Silversage"] = 13465,
	["Khadgar's Whisker"] = 3358,
	["Goldthorn"] = 3821,
	["Golden Sansam"] = 13464,
	["Plaguebloom"] = 13466,
	["Firebloom"] = 4625,
	["Peacebloom"] = 2447,
	["Silverleaf"] = 765,
	["Earthroot"] = 2449,
	["Mageroyal"] = 785,
	["Briarthorn"] = 2450,
	["Stranglekelp"] = 3820,
	["Bruiseweed"] = 2453,
	["Wild Steelbloom"] = 3355,
	["Grave Moss"] = 3369,
	["Kingsblood"] = 3356,
	["Liferoot"] = 3357,
	["Fadeleaf"] = 3818,
	["Wintersbite"] = 3819,
	["Ghost Mushroom"] = 8845,
	["Demonsage"] = 248821,
	["Marefoil"] = 248823,
}

local QUESTION = "Interface\\Icons\\INV_Misc_QuestionMark"
-- Chat links, for shift-click. A recipe links as the profession's own recipe link ([Alchemy: Flask of ...]), which
-- shows its reagents when clicked; anything else as its item link (nil until the client has the item cached).
function S.ChatLinkClick()
	if IsModifiedClick then
		return IsModifiedClick("CHATLINK")
	end
	return IsShiftKeyDown()
end

function S.ItemLink(id)
	local info = C_Item and C_Item.GetItemInfo or GetItemInfo
	local _, link = info(id)
	if not link and C_Item and C_Item.RequestLoadItemDataByID then
		C_Item.RequestLoadItemDataByID(id)
	end
	return link
end

local PROF_SPELL = { Alchemy = 2259, Cooking = 2550, Enchanting = 7411 }
local function SpellName(id)
	if not id then
		return nil
	elseif C_Spell and C_Spell.GetSpellName then
		return C_Spell.GetSpellName(id)
	end
	return GetSpellInfo and (GetSpellInfo(id))
end

function S.RecipeLink(name)
	local recipe = ns.RECIPES and ns.RECIPES[name]
	if not recipe then
		return nil
	elseif recipe.spell then
		local prof = SpellName(PROF_SPELL[recipe.prof]) or recipe.prof
		return ("|cffffd000|Henchant:%d|h[%s: %s]|h|r"):format(recipe.spell, prof, SpellName(recipe.spell) or name)
	end
	return S.ItemLink(recipe.id)
end

-- Put a link in the chat box (opening it if it's closed).
function S.Link(link)
	if not link then
		ns.Print("that item isn't loaded yet; shift-click it again in a moment.")
	elseif not ChatEdit_InsertLink(link) then
		ChatFrame_OpenChat(link)
	end
end

-- An item's icon by ID; a texture path is passed through.
function S.ItemIcon(id)
	if type(id) == "string" then
		return id
	end
	return (id and C_Item and C_Item.GetItemIconByID and C_Item.GetItemIconByID(id)) or (id and GetItemIcon and GetItemIcon(id)) or QUESTION
end

-- How many you have: bags, plus the bank once it's been opened this session.
local GetCount = (C_Item and C_Item.GetItemCount) or GetItemCount
function S.Have(id)
	return GetCount(id, true) or 0
end

function S.Fill(region, color, layer)
	local tex = region:CreateTexture(nil, layer or "BACKGROUND")
	tex:SetAllPoints()
	tex:SetColorTexture(unpack(color))
	return tex
end

function S.Outline(frame, color)
	local function Line(a, b, horizontal)
		local t = frame:CreateTexture(nil, "BORDER")
		t:SetColorTexture(unpack(color))
		t:SetPoint(a)
		t:SetPoint(b)
		if horizontal then
			t:SetHeight(1)
		else
			t:SetWidth(1)
		end
	end
	Line("TOPLEFT", "TOPRIGHT", true)
	Line("BOTTOMLEFT", "BOTTOMRIGHT", true)
	Line("TOPLEFT", "BOTTOMLEFT", false)
	Line("TOPRIGHT", "BOTTOMRIGHT", false)
end

function S.Text(parent, template, color)
	local fs = parent:CreateFontString(nil, "OVERLAY", template or "GameFontHighlightSmall")
	if color then
		fs:SetTextColor(color[1], color[2], color[3])
	end
	return fs
end

local function Click()
	PlaySound(SOUNDKIT and SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON or 856)
end
S.Click = Click

-- A window: flat panel, accent line, icon, title and subtitle, close button. Escape closes it.
function S.Window(name, width, height, title, subtitle, iconID)
	local f = CreateFrame("Frame", name, UIParent)
	f:SetSize(width, height)
	f:SetPoint("CENTER")
	f:SetFrameStrata("DIALOG")
	f:SetClampedToScreen(true)
	-- Top-level: clicking a window brings it, and everything in it, in front of the other Herbwise windows, instead
	-- of the two windows' pieces drawing through each other.
	f:SetToplevel(true)
	f:SetMovable(true)
	f:EnableMouse(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f:Hide()
	S.Fill(f, C.bg)
	S.Outline(f, C.edge)
	tinsert(UISpecialFrames, name)
	-- Open in front: f:Open() shows the window and raises it above the others.
	function f.Open()
		f:Show()
		f:Raise()
	end

	local accent = f:CreateTexture(nil, "ARTWORK")
	accent:SetPoint("TOPLEFT", 1, -1)
	accent:SetPoint("TOPRIGHT", -1, -1)
	accent:SetHeight(2)
	accent:SetColorTexture(unpack(C.accent))
	local logo = f:CreateTexture(nil, "ARTWORK")
	logo:SetSize(34, 34)
	logo:SetPoint("TOPLEFT", 16, -14)
	logo:SetTexture(S.ItemIcon(iconID))
	logo:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	local t = S.Text(f, "GameFontNormalLarge", { 1, 1, 1 })
	t:SetPoint("TOPLEFT", logo, "TOPRIGHT", 10, -1)
	t:SetText(title)
	local sub = S.Text(f, "GameFontDisableSmall")
	sub:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -3)
	sub:SetText(subtitle)
	local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", 2, 2)
	return f
end

-- A titled card; card.top is where its contents start.
function S.Card(parent, width, height, title, iconID)
	local card = CreateFrame("Frame", nil, parent)
	card:SetSize(width, height)
	S.Fill(card, C.card)
	S.Outline(card, C.edge)
	local ic = card:CreateTexture(nil, "ARTWORK")
	ic:SetSize(18, 18)
	ic:SetPoint("TOPLEFT", 12, -11)
	ic:SetTexture(S.ItemIcon(iconID))
	ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	local t = S.Text(card, "GameFontNormal", C.accent)
	t:SetPoint("LEFT", ic, "RIGHT", 7, 0)
	t:SetText(title)
	card.title = t
	card.top = 38
	return card
end

-- A chip: icon, label, a note on the right. chip:SetActive(true) tints it and lights the bar.
function S.Chip(parent, width, height, label, icon)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(width, height)
	b.bg = S.Fill(b, C.chip)
	b.bar = b:CreateTexture(nil, "ARTWORK")
	b.bar:SetPoint("TOPLEFT")
	b.bar:SetPoint("BOTTOMLEFT")
	b.bar:SetWidth(3)
	b.bar:SetColorTexture(unpack(C.edge))
	b.icon = b:CreateTexture(nil, "ARTWORK")
	b.icon:SetSize(height - 8, height - 8)
	b.icon:SetPoint("LEFT", 9, 0)
	b.icon:SetTexture(icon)
	b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
	b.note = S.Text(b, "GameFontNormalSmall", C.dim)
	b.note:SetPoint("RIGHT", -8, 0)
	b.label = S.Text(b, "GameFontHighlightSmall")
	b.label:SetPoint("LEFT", b.icon, "RIGHT", 7, 0)
	b.label:SetPoint("RIGHT", b.note, "LEFT", -4, 0)
	b.label:SetJustifyH("LEFT")
	b.label:SetWordWrap(false)
	b.label:SetText(label)
	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.06)
	function b:SetActive(on)
		self.bg:SetColorTexture(unpack(on and C.chipOn or C.chip))
		self.bar:SetColorTexture(unpack(on and C.accent or C.edge))
	end
	function b:SetNote(text, color)
		self.note:SetText(text or "")
		local c = color or C.dim
		self.note:SetTextColor(c[1], c[2], c[3])
	end
	return b
end

-- A flat text button (Next stop, Stop, Tracker...).
function S.Button(parent, text, width, onClick, color)
	local b = CreateFrame("Button", nil, parent)
	b:SetSize(width, 24)
	local bg = S.Fill(b, C.chip)
	S.Outline(b, C.edge)
	local fs = S.Text(b, "GameFontNormalSmall", color or { 1, 1, 1 })
	fs:SetPoint("CENTER")
	fs:SetText(text)
	b.text = fs
	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.08)
	b:SetScript("OnClick", function(self, ...)
		Click()
		onClick(self, ...)
	end)
	hooksecurefunc(b, "SetEnabled", function(self, on)
		fs:SetAlpha(on and 1 or 0.35)
		bg:SetAlpha(on and 1 or 0.5)
	end)
	return b
end

-- A scrolling list inside a card, below its title. Returns the content frame to put chips in.
function S.List(card, rows, rowH, gap)
	local scroll = CreateFrame("ScrollFrame", nil, card, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 10, -card.top)
	scroll:SetPoint("BOTTOMRIGHT", -10, 10)
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(card:GetWidth() - 20, rows * (rowH + gap))
	scroll:SetScrollChild(content)
	-- Only show the scroll bar when the list doesn't fit.
	local bar = scroll.ScrollBar
	local fits = rows * (rowH + gap) <= card:GetHeight() - card.top - 10
	if bar then
		bar:SetShown(not fits)
		bar:ClearAllPoints()
		bar:SetPoint("TOPRIGHT", scroll, "TOPRIGHT", 0, -16)
		bar:SetPoint("BOTTOMRIGHT", scroll, "BOTTOMRIGHT", 0, 16)
	end
	content.width = fits and (card:GetWidth() - 20) or (card:GetWidth() - 40)
	return content
end
