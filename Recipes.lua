-- Default recipes for the tracker (RecipeSync.lua replaces them with what your profession window shows), from the WoW Forever 1.60.1 client's own tables (SpellEffect create-item,
-- SpellReagents with the Dec 2026 hotfix rows, ItemSparse; DB2 export at https://wago.tools/db2). makes = items one craft makes.
-- spell = the recipe (for chat links), prof = its profession. mats: { itemID, quantity, name, isHerb }.
local _, ns = ...
ns.RECIPES = {
	["Flask of Distilled Wisdom"] = { id = 13511, spell = 17636, prof = "Alchemy", makes = 1, mats = { { 13463, 20, "Dreamfoil", true }, { 13467, 6, "Icecap", true }, { 13468, 1, "Black Lotus", true }, { 8925, 1, "Crystal Vial", false } } },
	["Greater Cleric's Elixir"] = { id = 250333, spell = 1250782, prof = "Alchemy", makes = 1, mats = { { 8836, 2, "Arthas' Tears", true }, { 8831, 1, "Purple Lotus", true }, { 8925, 1, "Crystal Vial", false } } },
	["Greater Mageblood Elixir"] = { id = 250341, spell = 1250790, prof = "Alchemy", makes = 1, mats = { { 8839, 2, "Blindweed", true }, { 8836, 1, "Arthas' Tears", true }, { 8925, 1, "Crystal Vial", false } } },
	["Elixir of the Whale"] = { id = 250348, spell = 1250797, prof = "Alchemy", makes = 1, mats = { { 13463, 2, "Dreamfoil", true }, { 8846, 1, "Gromsblood", true }, { 8925, 1, "Crystal Vial", false } } },
	["Major Mana Potion"] = { id = 13444, spell = 17580, prof = "Alchemy", makes = 1, mats = { { 13463, 2, "Dreamfoil", true }, { 13467, 1, "Icecap", true }, { 8925, 1, "Crystal Vial", false } } },
	["Major Mender's Potion"] = { id = 250949, spell = 1251747, prof = "Alchemy", makes = 1, mats = { { 13463, 2, "Dreamfoil", true }, { 8838, 1, "Sungrass", true }, { 8925, 1, "Crystal Vial", false } } },
	["Greater Fire Protection Potion"] = { id = 13457, spell = 17574, prof = "Alchemy", makes = 1, mats = { { 7068, 1, "Elemental Fire", false }, { 13463, 1, "Dreamfoil", true }, { 8925, 1, "Crystal Vial", false } } },
	["Sage's Tea"] = { id = 249870, spell = 1249962, prof = "Cooking", makes = 1, mats = { { 8766, 1, "Morning Glory Dew", false }, { 13465, 2, "Mountain Silversage", true } } },
	["Lesser Mana Oil"] = { id = 20747, spell = 25127, prof = "Enchanting", makes = 1, mats = { { 11176, 1, "Dream Dust", false }, { 8831, 1, "Purple Lotus", true }, { 8925, 1, "Crystal Vial", false } } },
	["Elixir of Greater Fortitude"] = { id = 250335, spell = 1250784, prof = "Alchemy", makes = 1, mats = { { 8838, 3, "Sungrass", true }, { 8925, 1, "Crystal Vial", false } } },
	["Greater Mana Potion"] = { id = 6149, spell = 11448, prof = "Alchemy", makes = 1, mats = { { 3358, 1, "Khadgar's Whisker", true }, { 3821, 1, "Goldthorn", true }, { 3372, 1, "Leaded Vial", false } } },
}
