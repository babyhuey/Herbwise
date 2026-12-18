-- Mouse over a herb in the world and its tooltip gets a line with the herb's TSM price (Tracker.lua's ns.Price: the
-- auction market value, else the lowest buyout). Nothing shows without TradeSkillMaster or without data for the herb.
-- World objects' tooltips have no unit, item or spell behind them, just the node's name on the first line, and that
-- name is the herb's item name (Style.lua's HERB_IDS).
local _, ns = ...

local added -- the tooltip already has our line (OnShow can fire again before it's cleared)

local function IsWorldObject(tt)
	if tt:GetOwner() ~= UIParent then
		return false
	end
	if tt.GetUnit and tt:GetUnit() then
		return false
	end
	if tt.GetItem and tt:GetItem() then
		return false
	end
	if tt.GetSpell and tt:GetSpell() then
		return false
	end
	return true
end

local function AddPrice(tt)
	if added or not (ns.Price and ns.Money and ns.Style) then
		return
	end
	if not IsWorldObject(tt) then
		return
	end
	local first = _G[tt:GetName() .. "TextLeft1"]
	local name = first and first:GetText()
	local id = name and ns.Style.HERB_IDS[name]
	if not id then
		return
	end
	local price = ns.Price(id)
	if not price then
		return
	end
	added = true
	tt:AddDoubleLine("TSM price", ns.Money(price), 0.31, 0.82, 0.77, 1, 1, 1)
	tt:Show() -- resize to fit the new line
end

GameTooltip:HookScript("OnShow", AddPrice)
GameTooltip:HookScript("OnHide", function()
	added = nil
end)
if GameTooltip:HasScript("OnTooltipCleared") then
	GameTooltip:HookScript("OnTooltipCleared", function()
		added = nil
	end)
end
