-- Recipes for the tracker, read from the WoW Forever 1.60.1 client's own tables (SpellEffect create-item,
-- SpellReagents, ItemSparse; DB2 export at https://wago.tools/db2). makes = items one craft makes.
-- mats: { itemID, quantity, name, isHerb }.
local _, ns = ...
ns.RECIPES = {
	["Flask of Distilled Wisdom"] = { id = 13511, makes = 1, mats = { { 13463, 30, "Dreamfoil", true }, { 13467, 10, "Icecap", true }, { 13468, 1, "Black Lotus", true }, { 8925, 1, "Crystal Vial", false } } },
	["Greater Cleric's Elixir"] = { id = 250333, makes = 1, mats = { { 8836, 3, "Arthas' Tears", true }, { 8831, 1, "Purple Lotus", true }, { 8925, 1, "Crystal Vial", false } } },
	["Greater Mageblood Elixir"] = { id = 250341, makes = 1, mats = { { 8839, 3, "Blindweed", true }, { 8836, 2, "Arthas' Tears", true }, { 8925, 1, "Crystal Vial", false } } },
	["Elixir of the Whale"] = { id = 250348, makes = 1, mats = { { 13463, 3, "Dreamfoil", true }, { 8846, 1, "Gromsblood", true }, { 8925, 1, "Crystal Vial", false } } },
	["Major Mana Potion"] = { id = 13444, makes = 1, mats = { { 13463, 3, "Dreamfoil", true }, { 13467, 2, "Icecap", true }, { 8925, 1, "Crystal Vial", false } } },
	["Major Mender's Potion"] = { id = 250949, makes = 1, mats = { { 13463, 3, "Dreamfoil", true }, { 8838, 1, "Sungrass", true }, { 18256, 1, "Imbued Vial", false } } },
	["Greater Fire Protection Potion"] = { id = 13457, makes = 1, mats = { { 7068, 1, "Elemental Fire", false }, { 13463, 1, "Dreamfoil", true }, { 8925, 1, "Crystal Vial", false } } },
	["Sage's Tea"] = { id = 249870, makes = 1, mats = { { 8766, 1, "Morning Glory Dew", false }, { 13465, 2, "Mountain Silversage", true } } },
	["Lesser Mana Oil"] = { id = 20747, makes = 1, mats = { { 11176, 1, "Dream Dust", false }, { 8831, 1, "Purple Lotus", true }, { 8925, 1, "Crystal Vial", false } } },
	["Elixir of Greater Fortitude"] = { id = 250335, makes = 1, mats = { { 8838, 4, "Sungrass", true }, { 8925, 1, "Crystal Vial", false } } },
	["Greater Mana Potion"] = { id = 6149, makes = 1, mats = { { 3358, 1, "Khadgar's Whisker", true }, { 3821, 1, "Goldthorn", true }, { 3372, 1, "Leaded Vial", false } } },
}
