-- Keeps the tracker's recipes (Recipes.lua) in step with the game. Blizzard changes reagent counts in hotfixes, so
-- whenever you open a profession window, every tracked recipe it shows is read back from the window itself and
-- replaces the built-in numbers. What it reads is saved per character (HerbwiseDB.recipes) and applied at login, so
-- the fix sticks after a reload. A recipe whose reagents the client hasn't cached yet is skipped, never half-saved.
local ADDON, ns = ...

local function Print(text)
	DEFAULT_CHAT_FRAME:AddMessage("|cff4fd1c5Herbwise|r " .. text)
end

local function ItemID(link)
	return link and tonumber(link:match("item:(%d+)"))
end

-- Herb or not: what the built-in recipes said for this item, else the item's own class (Trade Goods 7 / Herb 9).
local herbIDs = {}
for _, r in pairs(ns.RECIPES) do
	for _, m in ipairs(r.mats) do
		if m[4] then
			herbIDs[m[1]] = true
		end
	end
end
local function IsHerb(id)
	if herbIDs[id] then
		return true
	end
	local _, _, _, _, _, classID, subClassID = GetItemInfoInstant(id)
	return classID == 7 and subClassID == 9
end

local function Same(a, b)
	if #a ~= #b then
		return false
	end
	for i = 1, #a do
		if a[i][1] ~= b[i][1] or a[i][2] ~= b[i][2] then
			return false
		end
	end
	return true
end

local function Describe(mats)
	local out = {}
	for _, m in ipairs(mats) do
		out[#out + 1] = m[2] .. " " .. m[3]
	end
	return table.concat(out, ", ")
end

-- Puts read mats into the live recipe table (in place: other files hold references to it). True when it changed.
local function Apply(name, makes, mats)
	local r = ns.RECIPES[name]
	if not r or (Same(r.mats, mats) and r.makes == makes) then
		return false
	end
	r.mats, r.makes = mats, makes
	return true
end

-- One profession window's worth: info(i) -> name, kind; reagent(i, j) -> name, count, link; numMade(i) optional.
local function Scan(count, info, numReagents, reagent, numMade)
	HerbwiseDB = HerbwiseDB or {}
	HerbwiseDB.recipes = HerbwiseDB.recipes or {}
	local changed = {}
	for i = 1, count do
		local name, kind = info(i)
		if name and ns.RECIPES[name] and kind ~= "header" and kind ~= "subheader" then
			local mats, complete = {}, true
			for j = 1, numReagents(i) or 0 do
				local rName, qty, link = reagent(i, j)
				local id = ItemID(link)
				if not id or not qty or qty <= 0 then
					complete = false
					break
				end
				mats[#mats + 1] = { id, qty, rName or ns.RECIPES[name].mats[j] and ns.RECIPES[name].mats[j][3] or ("item " .. id), IsHerb(id) }
			end
			if complete and #mats > 0 then
				local makes = math.max(1, numMade and numMade(i) or ns.RECIPES[name].makes or 1)
				HerbwiseDB.recipes[name] = { makes = makes, mats = mats, at = time() }
				if Apply(name, makes, mats) then
					changed[#changed + 1] = name
				end
			end
		end
	end
	if #changed > 0 then
		table.sort(changed)
		for _, name in ipairs(changed) do
			Print(("%s reagents updated from your profession window: %s."):format(name, Describe(ns.RECIPES[name].mats)))
		end
		if ns.RefreshMini then
			ns.RefreshMini()
		end
	end
end

local function ScanTrade()
	-- Someone else's profession opened from a chat link shows the same recipes; skip it to be safe.
	if IsTradeSkillLinked and IsTradeSkillLinked() then
		return
	end
	if not GetNumTradeSkills then
		return
	end
	Scan(GetNumTradeSkills(),
		function(i)
			local name, kind = GetTradeSkillInfo(i)
			return name, kind
		end,
		GetTradeSkillNumReagents,
		function(i, j)
			local rName, _, qty = GetTradeSkillReagentInfo(i, j)
			return rName, qty, GetTradeSkillReagentItemLink(i, j)
		end,
		GetTradeSkillNumMade)
end

-- Classic Enchanting (Lesser Mana Oil) uses the separate "craft" window.
local function ScanCraft()
	if not GetNumCrafts then
		return
	end
	Scan(GetNumCrafts(),
		function(i)
			local name, _, kind = GetCraftInfo(i)
			return name, kind
		end,
		GetCraftNumReagents,
		function(i, j)
			local rName, _, qty = GetCraftReagentInfo(i, j)
			return rName, qty, GetCraftReagentItemLink(i, j)
		end,
		nil)
end

local f = CreateFrame("Frame")
-- Event names differ between clients (Forever has TRADE_SKILL_LIST_UPDATE, not TRADE_SKILL_UPDATE), and registering
-- one the client doesn't know is an error, so each is tried on its own and the unknown ones skipped.
for _, event in ipairs({ "ADDON_LOADED", "TRADE_SKILL_SHOW", "TRADE_SKILL_LIST_UPDATE", "TRADE_SKILL_UPDATE", "CRAFT_SHOW", "CRAFT_UPDATE" }) do
	pcall(f.RegisterEvent, f, event)
end
local pending = {}
f:SetScript("OnEvent", function(self, event, arg)
	if event == "ADDON_LOADED" then
		if arg ~= ADDON then
			return
		end
		-- Saved reads from earlier sessions win over the built-in numbers.
		local saved = HerbwiseDB and HerbwiseDB.recipes
		for name, s in pairs(saved or {}) do
			if type(s) == "table" and type(s.mats) == "table" and #s.mats > 0 then
				Apply(name, s.makes or 1, s.mats)
			end
		end
		return
	end
	-- The window fires several updates while it fills in; read once it settles.
	local craft = event == "CRAFT_SHOW" or event == "CRAFT_UPDATE"
	if pending[craft] then
		return
	end
	pending[craft] = true
	C_Timer.After(0.5, function()
		pending[craft] = nil
		pcall(craft and ScanCraft or ScanTrade)
	end)
end)
