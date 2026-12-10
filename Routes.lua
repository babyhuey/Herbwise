-- Herbwise loops. Spawn points come from QuestieDB's WoW Forever database (GPL-3.0,
-- https://github.com/Questie/QuestieDB). Stops are areas, not single herbs: every spawn on a loop lies within
-- about 80 yards of the straight line between two stops, so it shows on the minimap as you pass. Areas that add only
-- one or two herbs, or cost too much detour per herb, are left out: 60 yards where that still passes most spawns, 150
-- in sparser loops (Tanaris, the Dreamfoil, Mender's and Silversage item loops). Black Lotus is never left out: each
-- one is a stop of its own and the route passes within 50 yards of it.
-- herbs = how many spawn points of each herb the loop passes. item = true marks a loop made for one crafted item.
local _, ns = ...
ns.ROUTES = {
	tanaris = {
		name = "Tanaris: Firebloom & Purple Lotus",
		map = 1446,
		herbs = { ["Firebloom"] = 120, ["Purple Lotus"] = 44 },
		stops = {
			{ 0.4976, 0.3357, "Herb area" }, -- 1
			{ 0.4149, 0.2617, "Herb area" }, -- 2
			{ 0.3890, 0.2057, "Herb area" }, -- 3
			{ 0.4200, 0.3622, "Herb area" }, -- 4
			{ 0.3999, 0.3926, "Herb area" }, -- 5
			{ 0.4489, 0.4292, "Herb area" }, -- 6
			{ 0.4437, 0.4746, "Herb area" }, -- 7
			{ 0.4102, 0.5317, "Herb area" }, -- 8
			{ 0.3141, 0.5824, "Herb area" }, -- 9
			{ 0.3725, 0.7338, "Herb area" }, -- 10
			{ 0.4682, 0.7391, "Herb area" }, -- 11
			{ 0.4702, 0.6585, "Herb area" }, -- 12
			{ 0.5587, 0.5879, "Herb area" }, -- 13
			{ 0.6081, 0.6046, "Herb area" }, -- 14
			{ 0.5986, 0.5091, "Herb area" }, -- 15
			{ 0.6318, 0.5078, "Herb area" }, -- 16
			{ 0.6512, 0.5217, "Herb area" }, -- 17
			{ 0.7163, 0.4743, "Herb area" }, -- 18
			{ 0.7050, 0.4285, "Herb area" }, -- 19
			{ 0.6661, 0.4091, "Herb area" }, -- 20
			{ 0.6278, 0.4365, "Herb area" }, -- 21
			{ 0.6327, 0.3502, "Herb area" }, -- 22
			{ 0.6577, 0.3450, "Herb area" }, -- 23
			{ 0.6573, 0.2011, "Herb area" }, -- 24
			{ 0.6169, 0.2983, "Herb area" }, -- 25
			{ 0.5651, 0.3270, "Herb area" }, -- 26
			{ 0.5273, 0.4546, "Herb area" }, -- 27
			{ 0.4978, 0.4433, "Herb area" }, -- 28
			{ 0.4711, 0.3609, "Herb area" }, -- 29
		},
	},
	hinterlands = {
		name = "The Hinterlands: Purple Lotus, Sungrass & Golden Sansam",
		map = 1425,
		herbs = { ["Sungrass"] = 117, ["Purple Lotus"] = 47, ["Golden Sansam"] = 32 },
		stops = {
			{ 0.2797, 0.6532, "Herb area" }, -- 1
			{ 0.3278, 0.5797, "Herb area" }, -- 2
			{ 0.4574, 0.6817, "Herb area" }, -- 3
			{ 0.6791, 0.6700, "Herb area" }, -- 4
			{ 0.7548, 0.5472, "Herb area" }, -- 5
			{ 0.7143, 0.4856, "Herb area" }, -- 6
			{ 0.6456, 0.4969, "Herb area" }, -- 7
			{ 0.5335, 0.4235, "Herb area" }, -- 8
			{ 0.5243, 0.5003, "Herb area" }, -- 9
			{ 0.4613, 0.5558, "Herb area" }, -- 10
			{ 0.3790, 0.5521, "Herb area" }, -- 11
			{ 0.4008, 0.4566, "Herb area" }, -- 12
			{ 0.2849, 0.5394, "Herb area" }, -- 13
		},
	},
	felwood = {
		name = "Felwood: Sungrass to Plaguebloom",
		map = 1448,
		herbs = { ["Gromsblood"] = 73, ["Plaguebloom"] = 72, ["Dreamfoil"] = 70, ["Golden Sansam"] = 35, ["Arthas' Tears"] = 33, ["Sungrass"] = 19, ["Mountain Silversage"] = 6 },
		stops = {
			{ 0.5502, 0.2134, "Herb area" }, -- 1
			{ 0.4930, 0.3529, "Herb area" }, -- 2
			{ 0.4132, 0.5813, "Herb area" }, -- 3
			{ 0.4848, 0.7950, "Herb area" }, -- 4
			{ 0.5666, 0.8492, "Herb area" }, -- 5
			{ 0.5663, 0.9070, "Herb area" }, -- 6
			{ 0.4829, 0.9063, "Herb area" }, -- 7
			{ 0.4471, 0.8508, "Herb area" }, -- 8
			{ 0.4504, 0.8245, "Herb area" }, -- 9
			{ 0.4240, 0.8170, "Herb area" }, -- 10
			{ 0.3923, 0.8484, "Herb area" }, -- 11
			{ 0.4239, 0.7494, "Herb area" }, -- 12
			{ 0.3757, 0.6874, "Herb area" }, -- 13
			{ 0.4038, 0.6898, "Herb area" }, -- 14
			{ 0.3798, 0.6026, "Herb area" }, -- 15
			{ 0.3773, 0.4262, "Herb area" }, -- 16
			{ 0.4006, 0.3636, "Herb area" }, -- 17
			{ 0.4328, 0.4251, "Herb area" }, -- 18
			{ 0.4540, 0.3600, "Herb area" }, -- 19
			{ 0.4022, 0.3053, "Herb area" }, -- 20
			{ 0.4283, 0.1529, "Herb area" }, -- 21
			{ 0.4678, 0.1697, "Herb area" }, -- 22
			{ 0.4532, 0.2145, "Herb area" }, -- 23
			{ 0.4872, 0.2479, "Herb area" }, -- 24
			{ 0.4975, 0.1738, "Herb area" }, -- 25
			{ 0.5375, 0.1153, "Herb area" }, -- 26
			{ 0.5631, 0.1018, "Herb area" }, -- 27
			{ 0.5479, 0.1642, "Herb area" }, -- 28
		},
	},
	hyjal = {
		-- Mount Hyjal exists only on WoW Forever.
		name = "Mount Hyjal: Demonsage, Marefoil, Dreamfoil, Silversage & Black Lotus",
		map = 2482,
		herbs = { ["Demonsage"] = 74, ["Marefoil"] = 30, ["Dreamfoil"] = 13, ["Mountain Silversage"] = 12, ["Black Lotus"] = 3 },
		stops = {
			{ 0.4420, 0.6722, "Herb area" }, -- 1
			{ 0.4800, 0.6900, "Herb area" }, -- 2
			{ 0.4166, 0.7331, "Herb area" }, -- 3
			{ 0.4500, 0.8758, "Herb area" }, -- 4
			{ 0.6360, 0.7040, "Herb area" }, -- 5
			{ 0.5300, 0.5690, "Herb area" }, -- 6
			{ 0.5423, 0.4745, "Herb area" }, -- 7
			{ 0.6298, 0.2773, "Herb area" }, -- 8
			{ 0.2233, 0.4689, "Herb area" }, -- 9
			{ 0.2360, 0.5340, "Herb area" }, -- 10
		},
	},
	winterspring = {
		name = "Winterspring: Icecap, Black Lotus & Mountain Silversage",
		map = 1452,
		herbs = { ["Icecap"] = 188, ["Mountain Silversage"] = 105, ["Black Lotus"] = 31 },
		stops = {
			{ 0.6740, 0.4140, "Herb area" }, -- 1
			{ 0.6741, 0.3854, "Herb area" }, -- 2
			{ 0.6986, 0.3639, "Herb area" }, -- 3
			{ 0.6060, 0.2990, "Herb area" }, -- 4
			{ 0.6340, 0.2110, "Herb area" }, -- 5
			{ 0.6300, 0.1770, "Herb area" }, -- 6
			{ 0.5710, 0.1628, "Herb area" }, -- 7
			{ 0.5480, 0.1060, "Herb area" }, -- 8
			{ 0.4936, 0.0734, "Herb area" }, -- 9
			{ 0.4923, 0.1840, "Herb area" }, -- 10
			{ 0.5280, 0.2760, "Herb area" }, -- 11
			{ 0.5443, 0.3039, "Herb area" }, -- 12
			{ 0.5185, 0.3789, "Herb area" }, -- 13
			{ 0.5230, 0.4030, "Herb area" }, -- 14
			{ 0.5044, 0.4178, "Herb area" }, -- 15
			{ 0.4750, 0.3550, "Herb area" }, -- 16
			{ 0.4362, 0.3759, "Herb area" }, -- 17
			{ 0.3070, 0.3550, "Herb area" }, -- 18
			{ 0.2939, 0.4684, "Herb area" }, -- 19
			{ 0.3240, 0.4440, "Herb area" }, -- 20
			{ 0.3846, 0.4438, "Herb area" }, -- 21
			{ 0.4139, 0.4540, "Herb area" }, -- 22
			{ 0.5185, 0.4679, "Herb area" }, -- 23
			{ 0.5431, 0.4441, "Herb area" }, -- 24
			{ 0.5815, 0.4266, "Herb area" }, -- 25
			{ 0.6016, 0.4775, "Herb area" }, -- 26
			{ 0.5760, 0.4950, "Herb area" }, -- 27
			{ 0.5550, 0.5240, "Herb area" }, -- 28
			{ 0.5880, 0.5300, "Herb area" }, -- 29
			{ 0.6009, 0.5488, "Herb area" }, -- 30
			{ 0.5910, 0.6010, "Herb area" }, -- 31
			{ 0.6073, 0.6582, "Herb area" }, -- 32
			{ 0.5780, 0.6930, "Herb area" }, -- 33
			{ 0.5940, 0.7420, "Herb area" }, -- 34
			{ 0.6100, 0.7109, "Herb area" }, -- 35
			{ 0.6400, 0.7380, "Herb area" }, -- 36
			{ 0.6440, 0.6930, "Herb area" }, -- 37
			{ 0.6510, 0.6430, "Herb area" }, -- 38
			{ 0.6810, 0.5300, "Herb area" }, -- 39
			{ 0.6474, 0.5021, "Herb area" }, -- 40
			{ 0.6719, 0.4577, "Herb area" }, -- 41
		},
	},
	eplaguelands = {
		name = "Eastern Plaguelands: Dreamfoil, Black Lotus, Arthas' Tears, Sungrass & Silversage",
		map = 1423,
		herbs = { ["Dreamfoil"] = 96, ["Sungrass"] = 46, ["Arthas' Tears"] = 37, ["Black Lotus"] = 25, ["Mountain Silversage"] = 22 },
		stops = {
			{ 0.7744, 0.7078, "Herb area" }, -- 1
			{ 0.7213, 0.7231, "Herb area" }, -- 2
			{ 0.5831, 0.6945, "Herb area" }, -- 3
			{ 0.5207, 0.5709, "Herb area" }, -- 4
			{ 0.4609, 0.4755, "Herb area" }, -- 5
			{ 0.4432, 0.5907, "Herb area" }, -- 6
			{ 0.3983, 0.6554, "Herb area" }, -- 7
			{ 0.4205, 0.7128, "Herb area" }, -- 8
			{ 0.3184, 0.7537, "Herb area" }, -- 9
			{ 0.2319, 0.7285, "Herb area" }, -- 10
			{ 0.2528, 0.6769, "Herb area" }, -- 11
			{ 0.2418, 0.6006, "Herb area" }, -- 12
			{ 0.3305, 0.5687, "Herb area" }, -- 13
			{ 0.3679, 0.5990, "Herb area" }, -- 14
			{ 0.3879, 0.5514, "Herb area" }, -- 15
			{ 0.3659, 0.4178, "Herb area" }, -- 16
			{ 0.3245, 0.4286, "Herb area" }, -- 17
			{ 0.2847, 0.3227, "Herb area" }, -- 18
			{ 0.1320, 0.2657, "Herb area" }, -- 19
			{ 0.2624, 0.2376, "Herb area" }, -- 20
			{ 0.3414, 0.1348, "Herb area" }, -- 21
			{ 0.3335, 0.2693, "Herb area" }, -- 22
			{ 0.3751, 0.3025, "Herb area" }, -- 23
			{ 0.3992, 0.2702, "Herb area" }, -- 24
			{ 0.3929, 0.2305, "Herb area" }, -- 25
			{ 0.5738, 0.1585, "Herb area" }, -- 26
			{ 0.6206, 0.2395, "Herb area" }, -- 27
			{ 0.6354, 0.3119, "Herb area" }, -- 28
			{ 0.5796, 0.2903, "Herb area" }, -- 29
			{ 0.5332, 0.3865, "Herb area" }, -- 30
			{ 0.5909, 0.3809, "Herb area" }, -- 31
			{ 0.6126, 0.4137, "Herb area" }, -- 32
			{ 0.6727, 0.4106, "Herb area" }, -- 33
			{ 0.7564, 0.3800, "Herb area" }, -- 34
			{ 0.6952, 0.4823, "Herb area" }, -- 35
			{ 0.7033, 0.6015, "Herb area" }, -- 36
		},
	},
	azshara = {
		name = "Azshara: Dreamfoil, Purple Lotus, Sungrass & Mountain Silversage",
		map = 1447,
		herbs = { ["Dreamfoil"] = 138, ["Purple Lotus"] = 128, ["Sungrass"] = 98, ["Mountain Silversage"] = 57 },
		stops = {
			{ 0.2203, 0.7847, "Herb area" }, -- 1
			{ 0.2694, 0.5979, "Herb area" }, -- 2
			{ 0.3145, 0.5639, "Herb area" }, -- 3
			{ 0.3652, 0.6896, "Herb area" }, -- 4
			{ 0.4076, 0.7560, "Herb area" }, -- 5
			{ 0.3013, 0.8119, "Herb area" }, -- 6
			{ 0.4159, 0.8432, "Herb area" }, -- 7
			{ 0.5186, 0.7785, "Herb area" }, -- 8
			{ 0.4841, 0.8666, "Herb area" }, -- 9
			{ 0.5340, 0.9068, "Herb area" }, -- 10
			{ 0.5513, 0.8398, "Herb area" }, -- 11
			{ 0.6334, 0.8747, "Herb area" }, -- 12
			{ 0.5017, 0.6974, "Herb area" }, -- 13
			{ 0.4771, 0.7373, "Herb area" }, -- 14
			{ 0.4192, 0.7210, "Herb area" }, -- 15
			{ 0.4415, 0.6706, "Herb area" }, -- 16
			{ 0.3619, 0.6333, "Herb area" }, -- 17
			{ 0.3390, 0.5046, "Herb area" }, -- 18
			{ 0.3928, 0.5281, "Herb area" }, -- 19
			{ 0.3522, 0.4794, "Herb area" }, -- 20
			{ 0.3855, 0.4448, "Herb area" }, -- 21
			{ 0.4200, 0.4573, "Herb area" }, -- 22
			{ 0.4281, 0.3994, "Herb area" }, -- 23
			{ 0.4786, 0.3167, "Herb area" }, -- 24
			{ 0.5080, 0.2847, "Herb area" }, -- 25
			{ 0.5946, 0.3044, "Herb area" }, -- 26
			{ 0.7362, 0.3036, "Herb area" }, -- 27
			{ 0.6685, 0.1800, "Herb area" }, -- 28
			{ 0.5509, 0.1795, "Herb area" }, -- 29
			{ 0.4047, 0.2975, "Herb area" }, -- 30
			{ 0.3899, 0.3724, "Herb area" }, -- 31
			{ 0.2938, 0.4934, "Herb area" }, -- 32
			{ 0.2613, 0.5448, "Herb area" }, -- 33
			{ 0.1603, 0.5094, "Herb area" }, -- 34
			{ 0.2303, 0.5610, "Herb area" }, -- 35
			{ 0.2378, 0.6518, "Herb area" }, -- 36
			{ 0.1812, 0.6089, "Herb area" }, -- 37
			{ 0.1917, 0.6383, "Herb area" }, -- 38
		},
	},
	wplaguelands = {
		name = "Western Plaguelands: Arthas' Tears, Dreamfoil, Sungrass & Silversage",
		map = 1422,
		herbs = { ["Arthas' Tears"] = 68, ["Dreamfoil"] = 46, ["Sungrass"] = 19, ["Mountain Silversage"] = 12 },
		stops = {
			{ 0.6645, 0.6114, "Herb area" }, -- 1
			{ 0.6290, 0.4924, "Herb area" }, -- 2
			{ 0.6616, 0.4616, "Herb area" }, -- 3
			{ 0.4606, 0.1280, "Herb area" }, -- 4
			{ 0.4135, 0.1851, "Herb area" }, -- 5
			{ 0.4629, 0.4549, "Herb area" }, -- 6
			{ 0.5363, 0.5250, "Herb area" }, -- 7
			{ 0.5881, 0.5054, "Herb area" }, -- 8
			{ 0.6035, 0.6135, "Herb area" }, -- 9
			{ 0.5083, 0.6327, "Herb area" }, -- 10
			{ 0.3971, 0.5340, "Herb area" }, -- 11
			{ 0.3134, 0.6113, "Herb area" }, -- 12
			{ 0.4043, 0.6386, "Herb area" }, -- 13
			{ 0.4434, 0.7341, "Herb area" }, -- 14
		},
	},
	swamp = {
		name = "Swamp of Sorrows: Blindweed",
		map = 1435,
		herbs = { ["Blindweed"] = 165 },
		stops = {
			{ 0.3152, 0.4919, "Herb area" }, -- 1
			{ 0.1391, 0.6632, "Herb area" }, -- 2
			{ 0.1151, 0.3663, "Herb area" }, -- 3
			{ 0.3009, 0.4271, "Herb area" }, -- 4
			{ 0.3497, 0.3526, "Herb area" }, -- 5
			{ 0.4962, 0.3748, "Herb area" }, -- 6
			{ 0.6658, 0.1976, "Herb area" }, -- 7
			{ 0.7826, 0.1806, "Herb area" }, -- 8
			{ 0.7822, 0.3631, "Herb area" }, -- 9
			{ 0.8685, 0.3304, "Herb area" }, -- 10
			{ 0.7852, 0.5311, "Herb area" }, -- 11
			{ 0.8619, 0.5187, "Herb area" }, -- 12
			{ 0.8061, 0.6940, "Herb area" }, -- 13
		},
	},
	ungoro = {
		name = "Un'Goro Crater: Dreamfoil, Silversage, Sungrass & Blindweed",
		map = 1449,
		herbs = { ["Dreamfoil"] = 94, ["Mountain Silversage"] = 71, ["Sungrass"] = 26, ["Blindweed"] = 21 },
		stops = {
			{ 0.6209, 0.1464, "Herb area" }, -- 1
			{ 0.5263, 0.2405, "Herb area" }, -- 2
			{ 0.5608, 0.3049, "Herb area" }, -- 3
			{ 0.4752, 0.3334, "Herb area" }, -- 4
			{ 0.4808, 0.2622, "Herb area" }, -- 5
			{ 0.4811, 0.1869, "Herb area" }, -- 6
			{ 0.3741, 0.1741, "Herb area" }, -- 7
			{ 0.3590, 0.2997, "Herb area" }, -- 8
			{ 0.3463, 0.3549, "Herb area" }, -- 9
			{ 0.2631, 0.3265, "Herb area" }, -- 10
			{ 0.2102, 0.4028, "Herb area" }, -- 11
			{ 0.2790, 0.4655, "Herb area" }, -- 12
			{ 0.2209, 0.6662, "Herb area" }, -- 13
			{ 0.3115, 0.6695, "Herb area" }, -- 14
			{ 0.3039, 0.7623, "Herb area" }, -- 15
			{ 0.3685, 0.8284, "Herb area" }, -- 16
			{ 0.3840, 0.7244, "Herb area" }, -- 17
			{ 0.3553, 0.5432, "Herb area" }, -- 18
			{ 0.5261, 0.4475, "Herb area" }, -- 19
			{ 0.5347, 0.5588, "Herb area" }, -- 20
			{ 0.5439, 0.6654, "Herb area" }, -- 21
			{ 0.5717, 0.8953, "Herb area" }, -- 22
			{ 0.6825, 0.7992, "Herb area" }, -- 23
			{ 0.6474, 0.7076, "Herb area" }, -- 24
			{ 0.7225, 0.7128, "Herb area" }, -- 25
			{ 0.7555, 0.6685, "Herb area" }, -- 26
			{ 0.6531, 0.4944, "Herb area" }, -- 27
			{ 0.7426, 0.3853, "Herb area" }, -- 28
			{ 0.6978, 0.3180, "Herb area" }, -- 29
		},
	},
	az_dreamfoil = {
		name = "Azshara: Dreamfoil only",
		map = 1447,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Dreamfoil"] = 138 },
		stops = {
			{ 0.2007, 0.7355, "Herb area" }, -- 1
			{ 0.3644, 0.8386, "Herb area" }, -- 2
			{ 0.3983, 0.7328, "Herb area" }, -- 3
			{ 0.4551, 0.7986, "Herb area" }, -- 4
			{ 0.4771, 0.7373, "Herb area" }, -- 5
			{ 0.5729, 0.8379, "Herb area" }, -- 6
			{ 0.5652, 0.7767, "Herb area" }, -- 7
			{ 0.6973, 0.3120, "Herb area" }, -- 8
			{ 0.8292, 0.1812, "Herb area" }, -- 9
			{ 0.6823, 0.2246, "Herb area" }, -- 10
			{ 0.6372, 0.1580, "Herb area" }, -- 11
			{ 0.5671, 0.1687, "Herb area" }, -- 12
			{ 0.5328, 0.3108, "Herb area" }, -- 13
			{ 0.4417, 0.2743, "Herb area" }, -- 14
			{ 0.4360, 0.3545, "Herb area" }, -- 15
			{ 0.2938, 0.4934, "Herb area" }, -- 16
			{ 0.2741, 0.5503, "Herb area" }, -- 17
			{ 0.1761, 0.5183, "Herb area" }, -- 18
			{ 0.2177, 0.5815, "Herb area" }, -- 19
		},
	},
	az_lotus = {
		name = "Azshara: Purple Lotus only",
		map = 1447,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Purple Lotus"] = 128 },
		stops = {
			{ 0.2761, 0.4969, "Herb area" }, -- 1
			{ 0.3324, 0.5992, "Herb area" }, -- 2
			{ 0.3557, 0.6326, "Herb area" }, -- 3
			{ 0.3013, 0.8119, "Herb area" }, -- 4
			{ 0.4068, 0.6489, "Herb area" }, -- 5
			{ 0.3672, 0.5565, "Herb area" }, -- 6
			{ 0.3928, 0.5281, "Herb area" }, -- 7
			{ 0.4200, 0.4573, "Herb area" }, -- 8
			{ 0.3885, 0.4441, "Herb area" }, -- 9
			{ 0.3688, 0.4791, "Herb area" }, -- 10
			{ 0.3435, 0.5300, "Herb area" }, -- 11
		},
	},
	az_mender = {
		name = "Azshara: Dreamfoil & Sungrass",
		map = 1447,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Dreamfoil"] = 138, ["Sungrass"] = 98 },
		stops = {
			{ 0.3644, 0.8386, "Herb area" }, -- 1
			{ 0.3968, 0.7258, "Herb area" }, -- 2
			{ 0.4624, 0.7973, "Herb area" }, -- 3
			{ 0.5340, 0.9068, "Herb area" }, -- 4
			{ 0.5729, 0.8379, "Herb area" }, -- 5
			{ 0.7026, 0.9132, "Herb area" }, -- 6
			{ 0.7070, 0.8499, "Herb area" }, -- 7
			{ 0.5186, 0.7785, "Herb area" }, -- 8
			{ 0.4771, 0.7373, "Herb area" }, -- 9
			{ 0.5482, 0.2769, "Herb area" }, -- 10
			{ 0.5646, 0.2284, "Herb area" }, -- 11
			{ 0.6823, 0.2246, "Herb area" }, -- 12
			{ 0.6973, 0.3120, "Herb area" }, -- 13
			{ 0.8292, 0.1812, "Herb area" }, -- 14
			{ 0.6372, 0.1580, "Herb area" }, -- 15
			{ 0.5190, 0.1992, "Herb area" }, -- 16
			{ 0.5080, 0.2847, "Herb area" }, -- 17
			{ 0.4344, 0.2234, "Herb area" }, -- 18
			{ 0.4360, 0.3545, "Herb area" }, -- 19
			{ 0.2938, 0.4934, "Herb area" }, -- 20
			{ 0.2351, 0.4913, "Herb area" }, -- 21
			{ 0.2913, 0.5859, "Herb area" }, -- 22
			{ 0.1603, 0.5094, "Herb area" }, -- 23
			{ 0.1917, 0.6383, "Herb area" }, -- 24
		},
	},
	ws_icecap = {
		name = "Winterspring: Icecap & Black Lotus",
		map = 1452,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Icecap"] = 188, ["Black Lotus"] = 31 },
		stops = {
			{ 0.6740, 0.4140, "Herb area" }, -- 1
			{ 0.6830, 0.3660, "Herb area" }, -- 2
			{ 0.6060, 0.2990, "Herb area" }, -- 3
			{ 0.6340, 0.2110, "Herb area" }, -- 4
			{ 0.6300, 0.1770, "Herb area" }, -- 5
			{ 0.4936, 0.0734, "Herb area" }, -- 6
			{ 0.5280, 0.2760, "Herb area" }, -- 7
			{ 0.4731, 0.3608, "Herb area" }, -- 8
			{ 0.4362, 0.3759, "Herb area" }, -- 9
			{ 0.4060, 0.3610, "Herb area" }, -- 10
			{ 0.3070, 0.3550, "Herb area" }, -- 11
			{ 0.2905, 0.4017, "Herb area" }, -- 12
			{ 0.3240, 0.4440, "Herb area" }, -- 13
			{ 0.3600, 0.4190, "Herb area" }, -- 14
			{ 0.4020, 0.4420, "Herb area" }, -- 15
			{ 0.5044, 0.4178, "Herb area" }, -- 16
			{ 0.5230, 0.4030, "Herb area" }, -- 17
			{ 0.5691, 0.4051, "Herb area" }, -- 18
			{ 0.5560, 0.4460, "Herb area" }, -- 19
			{ 0.5760, 0.4950, "Herb area" }, -- 20
			{ 0.5550, 0.5240, "Herb area" }, -- 21
			{ 0.5699, 0.5322, "Herb area" }, -- 22
			{ 0.5880, 0.5300, "Herb area" }, -- 23
			{ 0.6009, 0.5488, "Herb area" }, -- 24
			{ 0.5910, 0.6010, "Herb area" }, -- 25
			{ 0.6054, 0.6230, "Herb area" }, -- 26
			{ 0.6282, 0.6185, "Herb area" }, -- 27
			{ 0.6073, 0.6582, "Herb area" }, -- 28
			{ 0.5780, 0.6930, "Herb area" }, -- 29
			{ 0.5940, 0.7420, "Herb area" }, -- 30
			{ 0.6100, 0.7109, "Herb area" }, -- 31
			{ 0.6400, 0.7380, "Herb area" }, -- 32
			{ 0.6483, 0.7238, "Herb area" }, -- 33
			{ 0.6440, 0.6930, "Herb area" }, -- 34
			{ 0.6510, 0.6430, "Herb area" }, -- 35
			{ 0.6620, 0.6080, "Herb area" }, -- 36
			{ 0.6810, 0.5300, "Herb area" }, -- 37
			{ 0.6503, 0.4799, "Herb area" }, -- 38
		},
	},
	hint_sungrass = {
		name = "The Hinterlands: Sungrass only",
		map = 1425,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Sungrass"] = 117 },
		stops = {
			{ 0.2938, 0.6470, "Herb area" }, -- 1
			{ 0.3652, 0.5890, "Herb area" }, -- 2
			{ 0.4338, 0.6692, "Herb area" }, -- 3
			{ 0.5809, 0.5220, "Herb area" }, -- 4
			{ 0.7200, 0.6462, "Herb area" }, -- 5
			{ 0.7559, 0.5111, "Herb area" }, -- 6
			{ 0.5335, 0.4235, "Herb area" }, -- 7
			{ 0.5382, 0.4724, "Herb area" }, -- 8
			{ 0.4613, 0.5558, "Herb area" }, -- 9
			{ 0.4119, 0.4694, "Herb area" }, -- 10
			{ 0.3436, 0.4685, "Herb area" }, -- 11
			{ 0.3668, 0.5190, "Herb area" }, -- 12
			{ 0.2849, 0.5394, "Herb area" }, -- 13
		},
	},
	ws_silversage = {
		name = "Winterspring: Mountain Silversage only",
		map = 1452,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Mountain Silversage"] = 105 },
		stops = {
			{ 0.6359, 0.2479, "Herb area" }, -- 1
			{ 0.6986, 0.3639, "Herb area" }, -- 2
			{ 0.6186, 0.5307, "Herb area" }, -- 3
			{ 0.5185, 0.4679, "Herb area" }, -- 4
			{ 0.4462, 0.4617, "Herb area" }, -- 5
			{ 0.2939, 0.4684, "Herb area" }, -- 6
			{ 0.3106, 0.3554, "Herb area" }, -- 7
			{ 0.3982, 0.3491, "Herb area" }, -- 8
			{ 0.4923, 0.1840, "Herb area" }, -- 9
			{ 0.5247, 0.2685, "Herb area" }, -- 10
			{ 0.5605, 0.2547, "Herb area" }, -- 11
			{ 0.5656, 0.3274, "Herb area" }, -- 12
		},
	},
	wpl_tears = {
		name = "Western Plaguelands: Arthas' Tears only",
		map = 1422,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Arthas' Tears"] = 68 },
		stops = {
			{ 0.5185, 0.7888, "Herb area" }, -- 1
			{ 0.4688, 0.6669, "Herb area" }, -- 2
			{ 0.4743, 0.6031, "Herb area" }, -- 3
			{ 0.6035, 0.6135, "Herb area" }, -- 4
			{ 0.6064, 0.5497, "Herb area" }, -- 5
			{ 0.3527, 0.5437, "Herb area" }, -- 6
			{ 0.3134, 0.6113, "Herb area" }, -- 7
			{ 0.4043, 0.6386, "Herb area" }, -- 8
			{ 0.4434, 0.7341, "Herb area" }, -- 9
		},
	},
	fel_whale = {
		name = "Felwood: Dreamfoil & Gromsblood",
		map = 1448,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Dreamfoil"] = 70, ["Gromsblood"] = 73 },
		stops = {
			{ 0.6492, 0.2155, "Herb area" }, -- 1
			{ 0.5504, 0.1555, "Herb area" }, -- 2
			{ 0.5587, 0.0894, "Herb area" }, -- 3
			{ 0.4678, 0.1697, "Herb area" }, -- 4
			{ 0.4852, 0.2157, "Herb area" }, -- 5
			{ 0.3947, 0.3172, "Herb area" }, -- 6
			{ 0.3876, 0.4913, "Herb area" }, -- 7
			{ 0.3798, 0.6026, "Herb area" }, -- 8
			{ 0.3956, 0.8024, "Herb area" }, -- 9
			{ 0.4227, 0.8129, "Herb area" }, -- 10
			{ 0.4100, 0.6778, "Herb area" }, -- 11
			{ 0.4323, 0.6500, "Herb area" }, -- 12
			{ 0.4039, 0.5966, "Herb area" }, -- 13
			{ 0.4740, 0.3940, "Herb area" }, -- 14
			{ 0.5243, 0.2651, "Herb area" }, -- 15
			{ 0.5679, 0.2238, "Herb area" }, -- 16
		},
	},
	swamp_gmp = {
		name = "Swamp of Sorrows: Khadgar's Whisker & Goldthorn",
		map = 1435,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Khadgar's Whisker"] = 62, ["Goldthorn"] = 98 },
		stops = {
			{ 0.6637, 0.7718, "Herb area" }, -- 1
			{ 0.6813, 0.9844, "Herb area" }, -- 2
			{ 0.7594, 0.8909, "Herb area" }, -- 3
			{ 0.7194, 0.7809, "Herb area" }, -- 4
			{ 0.8445, 0.7365, "Herb area" }, -- 5
			{ 0.8279, 0.4500, "Herb area" }, -- 6
			{ 0.7813, 0.4938, "Herb area" }, -- 7
			{ 0.6595, 0.1310, "Herb area" }, -- 8
			{ 0.4177, 0.2846, "Herb area" }, -- 9
			{ 0.1001, 0.2842, "Herb area" }, -- 10
			{ 0.1380, 0.4530, "Herb area" }, -- 11
			{ 0.1034, 0.6148, "Herb area" }, -- 12
			{ 0.2704, 0.6528, "Herb area" }, -- 13
			{ 0.2010, 0.4567, "Herb area" }, -- 14
			{ 0.2168, 0.3876, "Herb area" }, -- 15
			{ 0.2734, 0.4468, "Herb area" }, -- 16
		},
	},
	epl_flask = {
		name = "Eastern Plaguelands: Dreamfoil & Black Lotus",
		map = 1423,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Dreamfoil"] = 96, ["Black Lotus"] = 25 },
		stops = {
			{ 0.7744, 0.7078, "Herb area" }, -- 1
			{ 0.7213, 0.7231, "Herb area" }, -- 2
			{ 0.6912, 0.5477, "Herb area" }, -- 3
			{ 0.6394, 0.6180, "Herb area" }, -- 4
			{ 0.6334, 0.7033, "Herb area" }, -- 5
			{ 0.5831, 0.6945, "Herb area" }, -- 6
			{ 0.5207, 0.5709, "Herb area" }, -- 7
			{ 0.4367, 0.5605, "Herb area" }, -- 8
			{ 0.3184, 0.7537, "Herb area" }, -- 9
			{ 0.2319, 0.7285, "Herb area" }, -- 10
			{ 0.2449, 0.5706, "Herb area" }, -- 11
			{ 0.2803, 0.6328, "Herb area" }, -- 12
			{ 0.4579, 0.4529, "Herb area" }, -- 13
			{ 0.3245, 0.4286, "Herb area" }, -- 14
			{ 0.2443, 0.3139, "Herb area" }, -- 15
			{ 0.1320, 0.2657, "Herb area" }, -- 16
			{ 0.3416, 0.1882, "Herb area" }, -- 17
			{ 0.3335, 0.2693, "Herb area" }, -- 18
			{ 0.4007, 0.3089, "Herb area" }, -- 19
			{ 0.3929, 0.2305, "Herb area" }, -- 20
			{ 0.5738, 0.1585, "Herb area" }, -- 21
			{ 0.6206, 0.2395, "Herb area" }, -- 22
			{ 0.5847, 0.3469, "Herb area" }, -- 23
			{ 0.6126, 0.4137, "Herb area" }, -- 24
			{ 0.6680, 0.4475, "Herb area" }, -- 25
			{ 0.6727, 0.4106, "Herb area" }, -- 26
			{ 0.7564, 0.3800, "Herb area" }, -- 27
		},
	},
	bs_flask = {
		-- Map size measured from its two flight masters (Morgan's Vigil, Flame Crest), rounded up.
		name = "Burning Steppes: Dreamfoil & Black Lotus",
		map = 1428,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Dreamfoil"] = 58, ["Black Lotus"] = 34 },
		stops = {
			{ 0.9210, 0.5320, "Herb area" }, -- 1
			{ 0.8510, 0.5200, "Herb area" }, -- 2
			{ 0.7640, 0.4750, "Herb area" }, -- 3
			{ 0.6314, 0.5132, "Herb area" }, -- 4
			{ 0.6370, 0.6080, "Herb area" }, -- 5
			{ 0.5630, 0.5370, "Herb area" }, -- 6
			{ 0.5740, 0.6150, "Herb area" }, -- 7
			{ 0.5430, 0.6340, "Herb area" }, -- 8
			{ 0.5100, 0.6190, "Herb area" }, -- 9
			{ 0.4333, 0.5291, "Herb area" }, -- 10
			{ 0.3540, 0.4910, "Herb area" }, -- 11
			{ 0.3140, 0.6170, "Herb area" }, -- 12
			{ 0.2880, 0.6260, "Herb area" }, -- 13
			{ 0.3190, 0.6940, "Herb area" }, -- 14
			{ 0.2379, 0.6945, "Herb area" }, -- 15
			{ 0.2510, 0.6250, "Herb area" }, -- 16
			{ 0.2640, 0.5920, "Herb area" }, -- 17
			{ 0.2090, 0.4660, "Herb area" }, -- 18
			{ 0.1880, 0.4870, "Herb area" }, -- 19
			{ 0.1320, 0.3080, "Herb area" }, -- 20
			{ 0.1510, 0.3030, "Herb area" }, -- 21
			{ 0.4310, 0.3450, "Herb area" }, -- 22
			{ 0.4260, 0.3760, "Herb area" }, -- 23
			{ 0.4753, 0.4204, "Herb area" }, -- 24
			{ 0.5515, 0.2914, "Herb area" }, -- 25
			{ 0.5692, 0.4123, "Herb area" }, -- 26
			{ 0.6320, 0.3690, "Herb area" }, -- 27
			{ 0.6650, 0.4000, "Herb area" }, -- 28
			{ 0.8250, 0.3420, "Herb area" }, -- 29
		},
	},
}
