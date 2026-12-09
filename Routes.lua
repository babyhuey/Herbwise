-- Herbwise loops. Spawn points come from QuestieDB's WoW Forever database (GPL-3.0,
-- https://github.com/Questie/QuestieDB). Stops are areas, not single herbs: every spawn on a loop lies within
-- about 80 yards of the straight line between two stops, so it shows on the minimap as you pass.
-- herbs = how many spawn points of each herb the loop passes. item = true marks a loop made for one crafted item.
local _, ns = ...
ns.ROUTES = {
	tanaris = {
		name = "Tanaris: Firebloom & Purple Lotus",
		map = 1446,
		herbs = { ["Firebloom"] = 120, ["Purple Lotus"] = 44 },
		stops = {
			{ 0.4976, 0.3357, "Herb area" }, -- 1
			{ 0.4486, 0.2996, "Herb area" }, -- 2
			{ 0.4682, 0.2707, "Herb area" }, -- 3
			{ 0.3890, 0.2057, "Herb area" }, -- 4
			{ 0.3857, 0.2481, "Herb area" }, -- 5
			{ 0.4149, 0.2617, "Herb area" }, -- 6
			{ 0.4150, 0.3119, "Herb area" }, -- 7
			{ 0.3763, 0.3722, "Herb area" }, -- 8
			{ 0.3999, 0.3926, "Herb area" }, -- 9
			{ 0.3141, 0.5824, "Herb area" }, -- 10
			{ 0.3381, 0.6172, "Herb area" }, -- 11
			{ 0.3380, 0.6680, "Herb area" }, -- 12
			{ 0.2978, 0.7482, "Herb area" }, -- 13
			{ 0.3796, 0.8015, "Herb area" }, -- 14
			{ 0.3725, 0.7338, "Herb area" }, -- 15
			{ 0.4016, 0.7284, "Herb area" }, -- 16
			{ 0.4006, 0.7676, "Herb area" }, -- 17
			{ 0.4835, 0.7623, "Herb area" }, -- 18
			{ 0.4682, 0.7391, "Herb area" }, -- 19
			{ 0.4702, 0.6585, "Herb area" }, -- 20
			{ 0.4552, 0.6111, "Herb area" }, -- 21
			{ 0.4042, 0.6120, "Herb area" }, -- 22
			{ 0.4103, 0.6685, "Herb area" }, -- 23
			{ 0.3529, 0.6463, "Herb area" }, -- 24
			{ 0.3625, 0.5591, "Herb area" }, -- 25
			{ 0.4102, 0.5317, "Herb area" }, -- 26
			{ 0.4200, 0.3622, "Herb area" }, -- 27
			{ 0.4390, 0.3450, "Herb area" }, -- 28
			{ 0.4410, 0.3650, "Herb area" }, -- 29
			{ 0.4711, 0.3609, "Herb area" }, -- 30
			{ 0.4978, 0.4433, "Herb area" }, -- 31
			{ 0.4489, 0.4292, "Herb area" }, -- 32
			{ 0.4437, 0.4746, "Herb area" }, -- 33
			{ 0.4634, 0.5098, "Herb area" }, -- 34
			{ 0.4960, 0.5000, "Herb area" }, -- 35
			{ 0.5077, 0.6057, "Herb area" }, -- 36
			{ 0.5587, 0.5879, "Herb area" }, -- 37
			{ 0.6081, 0.6046, "Herb area" }, -- 38
			{ 0.6383, 0.5824, "Herb area" }, -- 39
			{ 0.5986, 0.5091, "Herb area" }, -- 40
			{ 0.5350, 0.5160, "Herb area" }, -- 41
			{ 0.5393, 0.4752, "Herb area" }, -- 42
			{ 0.5273, 0.4546, "Herb area" }, -- 43
			{ 0.5551, 0.4430, "Herb area" }, -- 44
			{ 0.5169, 0.3783, "Herb area" }, -- 45
			{ 0.5651, 0.3270, "Herb area" }, -- 46
			{ 0.6081, 0.3704, "Herb area" }, -- 47
			{ 0.5993, 0.4366, "Herb area" }, -- 48
			{ 0.6318, 0.5078, "Herb area" }, -- 49
			{ 0.6512, 0.5217, "Herb area" }, -- 50
			{ 0.7000, 0.5340, "Herb area" }, -- 51
			{ 0.7163, 0.4743, "Herb area" }, -- 52
			{ 0.7050, 0.4285, "Herb area" }, -- 53
			{ 0.6661, 0.4091, "Herb area" }, -- 54
			{ 0.6278, 0.4365, "Herb area" }, -- 55
			{ 0.6327, 0.3502, "Herb area" }, -- 56
			{ 0.6577, 0.3450, "Herb area" }, -- 57
			{ 0.6169, 0.2983, "Herb area" }, -- 58
			{ 0.6561, 0.2916, "Herb area" }, -- 59
			{ 0.6573, 0.2011, "Herb area" }, -- 60
		},
	},
	hinterlands = {
		name = "The Hinterlands: Purple Lotus, Sungrass & Golden Sansam",
		map = 1425,
		herbs = { ["Sungrass"] = 117, ["Purple Lotus"] = 47, ["Golden Sansam"] = 32 },
		stops = {
			{ 0.2395, 0.5925, "Herb area" }, -- 1
			{ 0.3291, 0.7413, "Herb area" }, -- 2
			{ 0.3621, 0.7328, "Herb area" }, -- 3
			{ 0.3132, 0.6343, "Herb area" }, -- 4
			{ 0.3278, 0.5797, "Herb area" }, -- 5
			{ 0.4574, 0.6817, "Herb area" }, -- 6
			{ 0.5066, 0.6586, "Herb area" }, -- 7
			{ 0.5679, 0.7285, "Herb area" }, -- 8
			{ 0.6051, 0.8190, "Herb area" }, -- 9
			{ 0.6471, 0.8290, "Herb area" }, -- 10
			{ 0.6813, 0.7682, "Herb area" }, -- 11
			{ 0.6629, 0.7163, "Herb area" }, -- 12
			{ 0.6220, 0.7335, "Herb area" }, -- 13
			{ 0.6346, 0.6651, "Herb area" }, -- 14
			{ 0.6791, 0.6700, "Herb area" }, -- 15
			{ 0.7200, 0.6462, "Herb area" }, -- 16
			{ 0.6580, 0.5386, "Herb area" }, -- 17
			{ 0.7548, 0.5472, "Herb area" }, -- 18
			{ 0.7143, 0.4856, "Herb area" }, -- 19
			{ 0.6456, 0.4969, "Herb area" }, -- 20
			{ 0.6242, 0.4495, "Herb area" }, -- 21
			{ 0.6112, 0.5483, "Herb area" }, -- 22
			{ 0.5764, 0.4426, "Herb area" }, -- 23
			{ 0.6491, 0.3357, "Herb area" }, -- 24
			{ 0.6621, 0.1933, "Herb area" }, -- 25
			{ 0.5335, 0.4235, "Herb area" }, -- 26
			{ 0.5243, 0.5003, "Herb area" }, -- 27
			{ 0.4963, 0.4724, "Herb area" }, -- 28
			{ 0.5156, 0.4053, "Herb area" }, -- 29
			{ 0.4481, 0.4276, "Herb area" }, -- 30
			{ 0.4613, 0.5558, "Herb area" }, -- 31
			{ 0.4969, 0.5434, "Herb area" }, -- 32
			{ 0.5353, 0.5544, "Herb area" }, -- 33
			{ 0.4945, 0.6299, "Herb area" }, -- 34
			{ 0.3790, 0.5521, "Herb area" }, -- 35
			{ 0.3668, 0.5190, "Herb area" }, -- 36
			{ 0.4088, 0.4991, "Herb area" }, -- 37
			{ 0.4008, 0.4566, "Herb area" }, -- 38
			{ 0.2849, 0.5394, "Herb area" }, -- 39
		},
	},
	felwood = {
		name = "Felwood: Sungrass to Plaguebloom",
		map = 1448,
		herbs = { ["Gromsblood"] = 73, ["Plaguebloom"] = 72, ["Dreamfoil"] = 70, ["Golden Sansam"] = 35, ["Arthas' Tears"] = 33, ["Sungrass"] = 19, ["Mountain Silversage"] = 6 },
		stops = {
			{ 0.5679, 0.2805, "Herb area" }, -- 1
			{ 0.5679, 0.2238, "Herb area" }, -- 2
			{ 0.5502, 0.2134, "Herb area" }, -- 3
			{ 0.4450, 0.4485, "Herb area" }, -- 4
			{ 0.4215, 0.4940, "Herb area" }, -- 5
			{ 0.4132, 0.5813, "Herb area" }, -- 6
			{ 0.4017, 0.5968, "Herb area" }, -- 7
			{ 0.4725, 0.7294, "Herb area" }, -- 8
			{ 0.4478, 0.7675, "Herb area" }, -- 9
			{ 0.4848, 0.7950, "Herb area" }, -- 10
			{ 0.4859, 0.8652, "Herb area" }, -- 11
			{ 0.5046, 0.8742, "Herb area" }, -- 12
			{ 0.5377, 0.8221, "Herb area" }, -- 13
			{ 0.5666, 0.8492, "Herb area" }, -- 14
			{ 0.5443, 0.8750, "Herb area" }, -- 15
			{ 0.5663, 0.9070, "Herb area" }, -- 16
			{ 0.4829, 0.9063, "Herb area" }, -- 17
			{ 0.4471, 0.8508, "Herb area" }, -- 18
			{ 0.4504, 0.8245, "Herb area" }, -- 19
			{ 0.4240, 0.8170, "Herb area" }, -- 20
			{ 0.4274, 0.8620, "Herb area" }, -- 21
			{ 0.3923, 0.8484, "Herb area" }, -- 22
			{ 0.4239, 0.7494, "Herb area" }, -- 23
			{ 0.3918, 0.7315, "Herb area" }, -- 24
			{ 0.3757, 0.6874, "Herb area" }, -- 25
			{ 0.4038, 0.6898, "Herb area" }, -- 26
			{ 0.3798, 0.6026, "Herb area" }, -- 27
			{ 0.3869, 0.5781, "Herb area" }, -- 28
			{ 0.3773, 0.4262, "Herb area" }, -- 29
			{ 0.4006, 0.3636, "Herb area" }, -- 30
			{ 0.4030, 0.4304, "Herb area" }, -- 31
			{ 0.4328, 0.4251, "Herb area" }, -- 32
			{ 0.4540, 0.3600, "Herb area" }, -- 33
			{ 0.4022, 0.3053, "Herb area" }, -- 34
			{ 0.4106, 0.2300, "Herb area" }, -- 35
			{ 0.4299, 0.2181, "Herb area" }, -- 36
			{ 0.4217, 0.1874, "Herb area" }, -- 37
			{ 0.4283, 0.1529, "Herb area" }, -- 38
			{ 0.4610, 0.1420, "Herb area" }, -- 39
			{ 0.4678, 0.1697, "Herb area" }, -- 40
			{ 0.4532, 0.2145, "Herb area" }, -- 41
			{ 0.4855, 0.2878, "Herb area" }, -- 42
			{ 0.4893, 0.2074, "Herb area" }, -- 43
			{ 0.5076, 0.2129, "Herb area" }, -- 44
			{ 0.5319, 0.1546, "Herb area" }, -- 45
			{ 0.4975, 0.1738, "Herb area" }, -- 46
			{ 0.4918, 0.1517, "Herb area" }, -- 47
			{ 0.5154, 0.1248, "Herb area" }, -- 48
			{ 0.5631, 0.1018, "Herb area" }, -- 49
			{ 0.5479, 0.1642, "Herb area" }, -- 50
			{ 0.5800, 0.1810, "Herb area" }, -- 51
			{ 0.6024, 0.0776, "Herb area" }, -- 52
			{ 0.6383, 0.0654, "Herb area" }, -- 53
			{ 0.6217, 0.1467, "Herb area" }, -- 54
			{ 0.6512, 0.1189, "Herb area" }, -- 55
			{ 0.6492, 0.2155, "Herb area" }, -- 56
			{ 0.6243, 0.1959, "Herb area" }, -- 57
		},
	},
	hyjal = {
		-- Mount Hyjal exists only on WoW Forever.
		name = "Mount Hyjal: Demonsage, Marefoil, Dreamfoil, Silversage & Black Lotus",
		map = 2482,
		herbs = { ["Demonsage"] = 74, ["Marefoil"] = 30, ["Dreamfoil"] = 13, ["Mountain Silversage"] = 12, ["Black Lotus"] = 3 },
		stops = {
			{ 0.5015, 0.8002, "Herb area" }, -- 1
			{ 0.4420, 0.6722, "Herb area" }, -- 2
			{ 0.6360, 0.7040, "Herb area" }, -- 3
			{ 0.7110, 0.8400, "Herb area" }, -- 4
			{ 0.8510, 0.7200, "Herb area" }, -- 5
			{ 0.8270, 0.4030, "Herb area" }, -- 6
			{ 0.6298, 0.2773, "Herb area" }, -- 7
			{ 0.5796, 0.2810, "Herb area" }, -- 8
			{ 0.5195, 0.2967, "Herb area" }, -- 9
			{ 0.5586, 0.4035, "Herb area" }, -- 10
			{ 0.6144, 0.3291, "Herb area" }, -- 11
			{ 0.6499, 0.3681, "Herb area" }, -- 12
			{ 0.6404, 0.4111, "Herb area" }, -- 13
			{ 0.5510, 0.5760, "Herb area" }, -- 14
			{ 0.5423, 0.4745, "Herb area" }, -- 15
			{ 0.2208, 0.4510, "Herb area" }, -- 16
			{ 0.2566, 0.5164, "Herb area" }, -- 17
			{ 0.2359, 0.5469, "Herb area" }, -- 18
			{ 0.2070, 0.7280, "Herb area" }, -- 19
			{ 0.2410, 0.7630, "Herb area" }, -- 20
			{ 0.3730, 0.7070, "Herb area" }, -- 21
			{ 0.4166, 0.7331, "Herb area" }, -- 22
			{ 0.4487, 0.7961, "Herb area" }, -- 23
			{ 0.4033, 0.8015, "Herb area" }, -- 24
			{ 0.4500, 0.8758, "Herb area" }, -- 25
			{ 0.4753, 0.8882, "Herb area" }, -- 26
			{ 0.4733, 0.8412, "Herb area" }, -- 27
			{ 0.5940, 0.8570, "Herb area" }, -- 28
		},
	},
	winterspring = {
		name = "Winterspring: Icecap, Black Lotus & Mountain Silversage",
		map = 1452,
		herbs = { ["Icecap"] = 188, ["Mountain Silversage"] = 105, ["Black Lotus"] = 31 },
		stops = {
			{ 0.6417, 0.3842, "Herb area" }, -- 1
			{ 0.6769, 0.4054, "Herb area" }, -- 2
			{ 0.6741, 0.3854, "Herb area" }, -- 3
			{ 0.6986, 0.3639, "Herb area" }, -- 4
			{ 0.6722, 0.2050, "Herb area" }, -- 5
			{ 0.6498, 0.2882, "Herb area" }, -- 6
			{ 0.6584, 0.3067, "Herb area" }, -- 7
			{ 0.6359, 0.3216, "Herb area" }, -- 8
			{ 0.5605, 0.2547, "Herb area" }, -- 9
			{ 0.6359, 0.2479, "Herb area" }, -- 10
			{ 0.6464, 0.2231, "Herb area" }, -- 11
			{ 0.6300, 0.1770, "Herb area" }, -- 12
			{ 0.5710, 0.1628, "Herb area" }, -- 13
			{ 0.5856, 0.1295, "Herb area" }, -- 14
			{ 0.5494, 0.1302, "Herb area" }, -- 15
			{ 0.5480, 0.1060, "Herb area" }, -- 16
			{ 0.4940, 0.0940, "Herb area" }, -- 17
			{ 0.4936, 0.0734, "Herb area" }, -- 18
			{ 0.4772, 0.0805, "Herb area" }, -- 19
			{ 0.4923, 0.1840, "Herb area" }, -- 20
			{ 0.5345, 0.1870, "Herb area" }, -- 21
			{ 0.5112, 0.2168, "Herb area" }, -- 22
			{ 0.5247, 0.2685, "Herb area" }, -- 23
			{ 0.4750, 0.3550, "Herb area" }, -- 24
			{ 0.4247, 0.3492, "Herb area" }, -- 25
			{ 0.3768, 0.3610, "Herb area" }, -- 26
			{ 0.3106, 0.3554, "Herb area" }, -- 27
			{ 0.2905, 0.4017, "Herb area" }, -- 28
			{ 0.2939, 0.4684, "Herb area" }, -- 29
			{ 0.3112, 0.4782, "Herb area" }, -- 30
			{ 0.3167, 0.4518, "Herb area" }, -- 31
			{ 0.3585, 0.4510, "Herb area" }, -- 32
			{ 0.3600, 0.4190, "Herb area" }, -- 33
			{ 0.4362, 0.3759, "Herb area" }, -- 34
			{ 0.4467, 0.3824, "Herb area" }, -- 35
			{ 0.4110, 0.4341, "Herb area" }, -- 36
			{ 0.3846, 0.4438, "Herb area" }, -- 37
			{ 0.4462, 0.4617, "Herb area" }, -- 38
			{ 0.4496, 0.4311, "Herb area" }, -- 39
			{ 0.4629, 0.4615, "Herb area" }, -- 40
			{ 0.4810, 0.4328, "Herb area" }, -- 41
			{ 0.5616, 0.5168, "Herb area" }, -- 42
			{ 0.5595, 0.5465, "Herb area" }, -- 43
			{ 0.5810, 0.5311, "Herb area" }, -- 44
			{ 0.6009, 0.5488, "Herb area" }, -- 45
			{ 0.5913, 0.6125, "Herb area" }, -- 46
			{ 0.6282, 0.6185, "Herb area" }, -- 47
			{ 0.6377, 0.6662, "Herb area" }, -- 48
			{ 0.6312, 0.7036, "Herb area" }, -- 49
			{ 0.6073, 0.6582, "Herb area" }, -- 50
			{ 0.5780, 0.6930, "Herb area" }, -- 51
			{ 0.5999, 0.7277, "Herb area" }, -- 52
			{ 0.6483, 0.7238, "Herb area" }, -- 53
			{ 0.6703, 0.6711, "Herb area" }, -- 54
			{ 0.6510, 0.6430, "Herb area" }, -- 55
			{ 0.6620, 0.6080, "Herb area" }, -- 56
			{ 0.6175, 0.5853, "Herb area" }, -- 57
			{ 0.6810, 0.5300, "Herb area" }, -- 58
			{ 0.6719, 0.4577, "Herb area" }, -- 59
			{ 0.6474, 0.5021, "Herb area" }, -- 60
			{ 0.6186, 0.5307, "Herb area" }, -- 61
			{ 0.6206, 0.4735, "Herb area" }, -- 62
			{ 0.6016, 0.4775, "Herb area" }, -- 63
			{ 0.5624, 0.4841, "Herb area" }, -- 64
			{ 0.5044, 0.4178, "Herb area" }, -- 65
			{ 0.5185, 0.3789, "Herb area" }, -- 66
			{ 0.5371, 0.4203, "Herb area" }, -- 67
			{ 0.5609, 0.4359, "Herb area" }, -- 68
			{ 0.5815, 0.4266, "Herb area" }, -- 69
			{ 0.5443, 0.3039, "Herb area" }, -- 70
		},
	},
	eplaguelands = {
		name = "Eastern Plaguelands: Dreamfoil, Black Lotus, Arthas' Tears, Sungrass & Silversage",
		map = 1423,
		herbs = { ["Dreamfoil"] = 96, ["Sungrass"] = 46, ["Arthas' Tears"] = 37, ["Black Lotus"] = 25, ["Mountain Silversage"] = 22 },
		stops = {
			{ 0.7472, 0.7284, "Herb area" }, -- 1
			{ 0.7191, 0.6740, "Herb area" }, -- 2
			{ 0.6873, 0.7262, "Herb area" }, -- 3
			{ 0.5831, 0.6945, "Herb area" }, -- 4
			{ 0.6461, 0.5807, "Herb area" }, -- 5
			{ 0.5870, 0.5589, "Herb area" }, -- 6
			{ 0.5429, 0.6555, "Herb area" }, -- 7
			{ 0.5207, 0.5709, "Herb area" }, -- 8
			{ 0.5062, 0.6899, "Herb area" }, -- 9
			{ 0.4843, 0.6602, "Herb area" }, -- 10
			{ 0.4304, 0.6692, "Herb area" }, -- 11
			{ 0.4205, 0.7128, "Herb area" }, -- 12
			{ 0.3983, 0.6554, "Herb area" }, -- 13
			{ 0.3832, 0.7166, "Herb area" }, -- 14
			{ 0.3184, 0.7537, "Herb area" }, -- 15
			{ 0.2528, 0.6769, "Herb area" }, -- 16
			{ 0.2156, 0.7648, "Herb area" }, -- 17
			{ 0.1097, 0.5443, "Herb area" }, -- 18
			{ 0.1845, 0.5046, "Herb area" }, -- 19
			{ 0.2584, 0.5963, "Herb area" }, -- 20
			{ 0.3084, 0.6374, "Herb area" }, -- 21
			{ 0.2623, 0.5211, "Herb area" }, -- 22
			{ 0.3245, 0.4286, "Herb area" }, -- 23
			{ 0.2847, 0.3227, "Herb area" }, -- 24
			{ 0.2387, 0.3563, "Herb area" }, -- 25
			{ 0.2443, 0.3139, "Herb area" }, -- 26
			{ 0.1701, 0.2690, "Herb area" }, -- 27
			{ 0.1455, 0.2601, "Herb area" }, -- 28
			{ 0.2002, 0.1355, "Herb area" }, -- 29
			{ 0.2238, 0.2296, "Herb area" }, -- 30
			{ 0.2624, 0.2376, "Herb area" }, -- 31
			{ 0.3414, 0.1348, "Herb area" }, -- 32
			{ 0.3335, 0.2693, "Herb area" }, -- 33
			{ 0.3992, 0.2702, "Herb area" }, -- 34
			{ 0.4284, 0.1924, "Herb area" }, -- 35
			{ 0.5315, 0.2259, "Herb area" }, -- 36
			{ 0.5520, 0.1685, "Herb area" }, -- 37
			{ 0.6206, 0.2395, "Herb area" }, -- 38
			{ 0.6046, 0.2874, "Herb area" }, -- 39
			{ 0.6354, 0.3119, "Herb area" }, -- 40
			{ 0.6518, 0.2750, "Herb area" }, -- 41
			{ 0.7564, 0.3800, "Herb area" }, -- 42
			{ 0.6126, 0.4137, "Herb area" }, -- 43
			{ 0.5847, 0.3469, "Herb area" }, -- 44
			{ 0.5796, 0.2903, "Herb area" }, -- 45
			{ 0.5199, 0.2714, "Herb area" }, -- 46
			{ 0.5332, 0.3865, "Herb area" }, -- 47
			{ 0.4400, 0.3641, "Herb area" }, -- 48
			{ 0.4295, 0.3146, "Herb area" }, -- 49
			{ 0.3751, 0.3025, "Herb area" }, -- 50
			{ 0.3650, 0.4178, "Herb area" }, -- 51
			{ 0.3879, 0.5514, "Herb area" }, -- 52
			{ 0.3305, 0.5687, "Herb area" }, -- 53
			{ 0.3433, 0.6073, "Herb area" }, -- 54
			{ 0.4432, 0.5907, "Herb area" }, -- 55
			{ 0.4609, 0.4755, "Herb area" }, -- 56
			{ 0.5429, 0.5193, "Herb area" }, -- 57
			{ 0.6108, 0.4648, "Herb area" }, -- 58
			{ 0.6952, 0.4823, "Herb area" }, -- 59
			{ 0.7230, 0.5498, "Herb area" }, -- 60
			{ 0.6912, 0.5477, "Herb area" }, -- 61
			{ 0.6853, 0.6329, "Herb area" }, -- 62
		},
	},
	azshara = {
		name = "Azshara: Dreamfoil, Purple Lotus, Sungrass & Mountain Silversage",
		map = 1447,
		herbs = { ["Dreamfoil"] = 138, ["Purple Lotus"] = 128, ["Sungrass"] = 98, ["Mountain Silversage"] = 57 },
		stops = {
			{ 0.1260, 0.7912, "Herb area" }, -- 1
			{ 0.2203, 0.7847, "Herb area" }, -- 2
			{ 0.3084, 0.6173, "Herb area" }, -- 3
			{ 0.2694, 0.5979, "Herb area" }, -- 4
			{ 0.3145, 0.5639, "Herb area" }, -- 5
			{ 0.3323, 0.6383, "Herb area" }, -- 6
			{ 0.4076, 0.7560, "Herb area" }, -- 7
			{ 0.3013, 0.8119, "Herb area" }, -- 8
			{ 0.3644, 0.8386, "Herb area" }, -- 9
			{ 0.4159, 0.8432, "Herb area" }, -- 10
			{ 0.4624, 0.7973, "Herb area" }, -- 11
			{ 0.5186, 0.7785, "Herb area" }, -- 12
			{ 0.5388, 0.8089, "Herb area" }, -- 13
			{ 0.5068, 0.8119, "Herb area" }, -- 14
			{ 0.4841, 0.8666, "Herb area" }, -- 15
			{ 0.5340, 0.9068, "Herb area" }, -- 16
			{ 0.5513, 0.8398, "Herb area" }, -- 17
			{ 0.7026, 0.9132, "Herb area" }, -- 18
			{ 0.7070, 0.8499, "Herb area" }, -- 19
			{ 0.5833, 0.7877, "Herb area" }, -- 20
			{ 0.5017, 0.6974, "Herb area" }, -- 21
			{ 0.4771, 0.7373, "Herb area" }, -- 22
			{ 0.4192, 0.7210, "Herb area" }, -- 23
			{ 0.4537, 0.6879, "Herb area" }, -- 24
			{ 0.4415, 0.6706, "Herb area" }, -- 25
			{ 0.3619, 0.6333, "Herb area" }, -- 26
			{ 0.3709, 0.5579, "Herb area" }, -- 27
			{ 0.3548, 0.5619, "Herb area" }, -- 28
			{ 0.3435, 0.5300, "Herb area" }, -- 29
			{ 0.3043, 0.5380, "Herb area" }, -- 30
			{ 0.3390, 0.5046, "Herb area" }, -- 31
			{ 0.3928, 0.5281, "Herb area" }, -- 32
			{ 0.3522, 0.4794, "Herb area" }, -- 33
			{ 0.3690, 0.4090, "Herb area" }, -- 34
			{ 0.3855, 0.4448, "Herb area" }, -- 35
			{ 0.4200, 0.4573, "Herb area" }, -- 36
			{ 0.4281, 0.3994, "Herb area" }, -- 37
			{ 0.4786, 0.3167, "Herb area" }, -- 38
			{ 0.5080, 0.2847, "Herb area" }, -- 39
			{ 0.5328, 0.3108, "Herb area" }, -- 40
			{ 0.5526, 0.2741, "Herb area" }, -- 41
			{ 0.5946, 0.3044, "Herb area" }, -- 42
			{ 0.6159, 0.2511, "Herb area" }, -- 43
			{ 0.6671, 0.2919, "Herb area" }, -- 44
			{ 0.7362, 0.3036, "Herb area" }, -- 45
			{ 0.7348, 0.3453, "Herb area" }, -- 46
			{ 0.7908, 0.3714, "Herb area" }, -- 47
			{ 0.8292, 0.1812, "Herb area" }, -- 48
			{ 0.7563, 0.1774, "Herb area" }, -- 49
			{ 0.7931, 0.2350, "Herb area" }, -- 50
			{ 0.7303, 0.2754, "Herb area" }, -- 51
			{ 0.6735, 0.2679, "Herb area" }, -- 52
			{ 0.6943, 0.2364, "Herb area" }, -- 53
			{ 0.6620, 0.2290, "Herb area" }, -- 54
			{ 0.6732, 0.1539, "Herb area" }, -- 55
			{ 0.5871, 0.1823, "Herb area" }, -- 56
			{ 0.5646, 0.2284, "Herb area" }, -- 57
			{ 0.5723, 0.1925, "Herb area" }, -- 58
			{ 0.5509, 0.1795, "Herb area" }, -- 59
			{ 0.4605, 0.3020, "Herb area" }, -- 60
			{ 0.4417, 0.2743, "Herb area" }, -- 61
			{ 0.4638, 0.2469, "Herb area" }, -- 62
			{ 0.4240, 0.1826, "Herb area" }, -- 63
			{ 0.3899, 0.3724, "Herb area" }, -- 64
			{ 0.3550, 0.3629, "Herb area" }, -- 65
			{ 0.2938, 0.4934, "Herb area" }, -- 66
			{ 0.2613, 0.5448, "Herb area" }, -- 67
			{ 0.2351, 0.4913, "Herb area" }, -- 68
			{ 0.1603, 0.5094, "Herb area" }, -- 69
			{ 0.1832, 0.5522, "Herb area" }, -- 70
			{ 0.2303, 0.5610, "Herb area" }, -- 71
			{ 0.2378, 0.6518, "Herb area" }, -- 72
			{ 0.1812, 0.6089, "Herb area" }, -- 73
			{ 0.1917, 0.6383, "Herb area" }, -- 74
			{ 0.1649, 0.6939, "Herb area" }, -- 75
			{ 0.2007, 0.7355, "Herb area" }, -- 76
			{ 0.1372, 0.7525, "Herb area" }, -- 77
		},
	},
	wplaguelands = {
		name = "Western Plaguelands: Arthas' Tears, Dreamfoil, Sungrass & Silversage",
		map = 1422,
		herbs = { ["Arthas' Tears"] = 68, ["Dreamfoil"] = 46, ["Sungrass"] = 19, ["Mountain Silversage"] = 12 },
		stops = {
			{ 0.5185, 0.7888, "Herb area" }, -- 1
			{ 0.6645, 0.6114, "Herb area" }, -- 2
			{ 0.6664, 0.5180, "Herb area" }, -- 3
			{ 0.6290, 0.4924, "Herb area" }, -- 4
			{ 0.6616, 0.4616, "Herb area" }, -- 5
			{ 0.6698, 0.3981, "Herb area" }, -- 6
			{ 0.5534, 0.3222, "Herb area" }, -- 7
			{ 0.5517, 0.2930, "Herb area" }, -- 8
			{ 0.4606, 0.1280, "Herb area" }, -- 9
			{ 0.4392, 0.1208, "Herb area" }, -- 10
			{ 0.4135, 0.1851, "Herb area" }, -- 11
			{ 0.4423, 0.2051, "Herb area" }, -- 12
			{ 0.4535, 0.1704, "Herb area" }, -- 13
			{ 0.4869, 0.2155, "Herb area" }, -- 14
			{ 0.4483, 0.3609, "Herb area" }, -- 15
			{ 0.4629, 0.4549, "Herb area" }, -- 16
			{ 0.4963, 0.3294, "Herb area" }, -- 17
			{ 0.5363, 0.5250, "Herb area" }, -- 18
			{ 0.5881, 0.5054, "Herb area" }, -- 19
			{ 0.6035, 0.6135, "Herb area" }, -- 20
			{ 0.4929, 0.6940, "Herb area" }, -- 21
			{ 0.4688, 0.6669, "Herb area" }, -- 22
			{ 0.5083, 0.6327, "Herb area" }, -- 23
			{ 0.4410, 0.5981, "Herb area" }, -- 24
			{ 0.4704, 0.5754, "Herb area" }, -- 25
			{ 0.4412, 0.5039, "Herb area" }, -- 26
			{ 0.4185, 0.5280, "Herb area" }, -- 27
			{ 0.3111, 0.5587, "Herb area" }, -- 28
			{ 0.3134, 0.6113, "Herb area" }, -- 29
			{ 0.3476, 0.5802, "Herb area" }, -- 30
			{ 0.3406, 0.6271, "Herb area" }, -- 31
			{ 0.4043, 0.6386, "Herb area" }, -- 32
			{ 0.3942, 0.6950, "Herb area" }, -- 33
			{ 0.4434, 0.7341, "Herb area" }, -- 34
		},
	},
	swamp = {
		name = "Swamp of Sorrows: Blindweed",
		map = 1435,
		herbs = { ["Blindweed"] = 165 },
		stops = {
			{ 0.4033, 0.4665, "Herb area" }, -- 1
			{ 0.1618, 0.5697, "Herb area" }, -- 2
			{ 0.1391, 0.6632, "Herb area" }, -- 3
			{ 0.1151, 0.3663, "Herb area" }, -- 4
			{ 0.3009, 0.4271, "Herb area" }, -- 5
			{ 0.3497, 0.3526, "Herb area" }, -- 6
			{ 0.4962, 0.3748, "Herb area" }, -- 7
			{ 0.5515, 0.4043, "Herb area" }, -- 8
			{ 0.5635, 0.3157, "Herb area" }, -- 9
			{ 0.6361, 0.2852, "Herb area" }, -- 10
			{ 0.7015, 0.3264, "Herb area" }, -- 11
			{ 0.6658, 0.1976, "Herb area" }, -- 12
			{ 0.7656, 0.1021, "Herb area" }, -- 13
			{ 0.7961, 0.2493, "Herb area" }, -- 14
			{ 0.7822, 0.3631, "Herb area" }, -- 15
			{ 0.8685, 0.3304, "Herb area" }, -- 16
			{ 0.7852, 0.5311, "Herb area" }, -- 17
			{ 0.8619, 0.5187, "Herb area" }, -- 18
			{ 0.8179, 0.6104, "Herb area" }, -- 19
			{ 0.8550, 0.6828, "Herb area" }, -- 20
			{ 0.8061, 0.6940, "Herb area" }, -- 21
			{ 0.7861, 0.8306, "Herb area" }, -- 22
			{ 0.6130, 0.5769, "Herb area" }, -- 23
		},
	},
	ungoro = {
		name = "Un'Goro Crater: Dreamfoil, Silversage, Sungrass & Blindweed",
		map = 1449,
		herbs = { ["Dreamfoil"] = 94, ["Mountain Silversage"] = 71, ["Sungrass"] = 26, ["Blindweed"] = 21 },
		stops = {
			{ 0.5052, 0.1181, "Herb area" }, -- 1
			{ 0.5693, 0.0804, "Herb area" }, -- 2
			{ 0.5739, 0.1818, "Herb area" }, -- 3
			{ 0.6209, 0.1464, "Herb area" }, -- 4
			{ 0.5608, 0.3049, "Herb area" }, -- 5
			{ 0.5713, 0.3724, "Herb area" }, -- 6
			{ 0.6020, 0.3220, "Herb area" }, -- 7
			{ 0.6306, 0.3257, "Herb area" }, -- 8
			{ 0.6617, 0.2089, "Herb area" }, -- 9
			{ 0.6944, 0.1947, "Herb area" }, -- 10
			{ 0.6978, 0.3180, "Herb area" }, -- 11
			{ 0.7553, 0.3319, "Herb area" }, -- 12
			{ 0.7885, 0.4129, "Herb area" }, -- 13
			{ 0.7426, 0.3853, "Herb area" }, -- 14
			{ 0.6531, 0.4944, "Herb area" }, -- 15
			{ 0.6925, 0.5499, "Herb area" }, -- 16
			{ 0.8063, 0.6009, "Herb area" }, -- 17
			{ 0.7225, 0.7128, "Herb area" }, -- 18
			{ 0.6474, 0.7076, "Herb area" }, -- 19
			{ 0.6106, 0.5486, "Herb area" }, -- 20
			{ 0.5604, 0.6127, "Herb area" }, -- 21
			{ 0.5347, 0.5588, "Herb area" }, -- 22
			{ 0.5261, 0.4475, "Herb area" }, -- 23
			{ 0.4757, 0.5358, "Herb area" }, -- 24
			{ 0.4652, 0.4546, "Herb area" }, -- 25
			{ 0.3553, 0.5432, "Herb area" }, -- 26
			{ 0.4077, 0.6374, "Herb area" }, -- 27
			{ 0.3550, 0.6508, "Herb area" }, -- 28
			{ 0.3840, 0.7244, "Herb area" }, -- 29
			{ 0.4995, 0.6423, "Herb area" }, -- 30
			{ 0.5439, 0.6654, "Herb area" }, -- 31
			{ 0.6825, 0.7992, "Herb area" }, -- 32
			{ 0.5717, 0.8953, "Herb area" }, -- 33
			{ 0.5789, 0.8166, "Herb area" }, -- 34
			{ 0.4812, 0.6986, "Herb area" }, -- 35
			{ 0.4636, 0.7972, "Herb area" }, -- 36
			{ 0.4998, 0.8750, "Herb area" }, -- 37
			{ 0.4474, 0.8769, "Herb area" }, -- 38
			{ 0.4406, 0.9099, "Herb area" }, -- 39
			{ 0.3039, 0.7623, "Herb area" }, -- 40
			{ 0.3115, 0.6695, "Herb area" }, -- 41
			{ 0.2209, 0.6662, "Herb area" }, -- 42
			{ 0.2790, 0.4655, "Herb area" }, -- 43
			{ 0.2279, 0.4976, "Herb area" }, -- 44
			{ 0.2102, 0.4028, "Herb area" }, -- 45
			{ 0.2631, 0.3265, "Herb area" }, -- 46
			{ 0.3201, 0.4501, "Herb area" }, -- 47
			{ 0.3590, 0.2997, "Herb area" }, -- 48
			{ 0.4120, 0.4027, "Herb area" }, -- 49
			{ 0.4752, 0.3334, "Herb area" }, -- 50
			{ 0.4808, 0.2622, "Herb area" }, -- 51
			{ 0.5137, 0.2882, "Herb area" }, -- 52
			{ 0.5263, 0.2405, "Herb area" }, -- 53
			{ 0.5103, 0.1956, "Herb area" }, -- 54
			{ 0.3741, 0.1741, "Herb area" }, -- 55
		},
	},
	az_dreamfoil = {
		name = "Azshara: Dreamfoil only",
		map = 1447,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Dreamfoil"] = 138 },
		stops = {
			{ 0.1359, 0.8116, "Herb area" }, -- 1
			{ 0.2130, 0.8038, "Herb area" }, -- 2
			{ 0.2007, 0.7355, "Herb area" }, -- 3
			{ 0.2741, 0.5503, "Herb area" }, -- 4
			{ 0.3650, 0.6673, "Herb area" }, -- 5
			{ 0.2895, 0.8023, "Herb area" }, -- 6
			{ 0.3644, 0.8386, "Herb area" }, -- 7
			{ 0.3881, 0.7646, "Herb area" }, -- 8
			{ 0.4076, 0.7560, "Herb area" }, -- 9
			{ 0.3983, 0.7328, "Herb area" }, -- 10
			{ 0.4771, 0.7373, "Herb area" }, -- 11
			{ 0.4551, 0.7986, "Herb area" }, -- 12
			{ 0.4758, 0.8448, "Herb area" }, -- 13
			{ 0.5541, 0.7411, "Herb area" }, -- 14
			{ 0.5652, 0.7767, "Herb area" }, -- 15
			{ 0.5388, 0.8089, "Herb area" }, -- 16
			{ 0.5644, 0.8691, "Herb area" }, -- 17
			{ 0.5729, 0.8379, "Herb area" }, -- 18
			{ 0.6354, 0.8829, "Herb area" }, -- 19
			{ 0.5833, 0.7877, "Herb area" }, -- 20
			{ 0.7233, 0.3332, "Herb area" }, -- 21
			{ 0.8127, 0.2542, "Herb area" }, -- 22
			{ 0.8292, 0.1812, "Herb area" }, -- 23
			{ 0.7760, 0.2300, "Herb area" }, -- 24
			{ 0.7563, 0.1774, "Herb area" }, -- 25
			{ 0.6973, 0.3120, "Herb area" }, -- 26
			{ 0.6735, 0.2679, "Herb area" }, -- 27
			{ 0.6620, 0.2290, "Herb area" }, -- 28
			{ 0.6823, 0.2246, "Herb area" }, -- 29
			{ 0.6372, 0.1580, "Herb area" }, -- 30
			{ 0.5671, 0.1687, "Herb area" }, -- 31
			{ 0.5328, 0.3108, "Herb area" }, -- 32
			{ 0.4417, 0.2743, "Herb area" }, -- 33
			{ 0.4240, 0.1826, "Herb area" }, -- 34
			{ 0.4047, 0.2975, "Herb area" }, -- 35
			{ 0.4360, 0.3545, "Herb area" }, -- 36
			{ 0.3690, 0.4090, "Herb area" }, -- 37
			{ 0.2938, 0.4934, "Herb area" }, -- 38
			{ 0.1761, 0.5183, "Herb area" }, -- 39
			{ 0.2177, 0.5815, "Herb area" }, -- 40
			{ 0.1628, 0.7089, "Herb area" }, -- 41
		},
	},
	az_lotus = {
		name = "Azshara: Purple Lotus only",
		map = 1447,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Purple Lotus"] = 128 },
		stops = {
			{ 0.1649, 0.6939, "Herb area" }, -- 1
			{ 0.2001, 0.6604, "Herb area" }, -- 2
			{ 0.1976, 0.6177, "Herb area" }, -- 3
			{ 0.2378, 0.6518, "Herb area" }, -- 4
			{ 0.2374, 0.5819, "Herb area" }, -- 5
			{ 0.2761, 0.4969, "Herb area" }, -- 6
			{ 0.3043, 0.5380, "Herb area" }, -- 7
			{ 0.3145, 0.5639, "Herb area" }, -- 8
			{ 0.2794, 0.6088, "Herb area" }, -- 9
			{ 0.3324, 0.5992, "Herb area" }, -- 10
			{ 0.3557, 0.6326, "Herb area" }, -- 11
			{ 0.3672, 0.5565, "Herb area" }, -- 12
			{ 0.3435, 0.5300, "Herb area" }, -- 13
			{ 0.3522, 0.4794, "Herb area" }, -- 14
			{ 0.3688, 0.4791, "Herb area" }, -- 15
			{ 0.3928, 0.5281, "Herb area" }, -- 16
			{ 0.3885, 0.4441, "Herb area" }, -- 17
			{ 0.4200, 0.4573, "Herb area" }, -- 18
			{ 0.4281, 0.3994, "Herb area" }, -- 19
			{ 0.5526, 0.2741, "Herb area" }, -- 20
			{ 0.5877, 0.3090, "Herb area" }, -- 21
			{ 0.6751, 0.1972, "Herb area" }, -- 22
			{ 0.8085, 0.3479, "Herb area" }, -- 23
			{ 0.7908, 0.3714, "Herb area" }, -- 24
			{ 0.7348, 0.3453, "Herb area" }, -- 25
			{ 0.4415, 0.6706, "Herb area" }, -- 26
			{ 0.4068, 0.6489, "Herb area" }, -- 27
			{ 0.3688, 0.7120, "Herb area" }, -- 28
			{ 0.3481, 0.7818, "Herb area" }, -- 29
			{ 0.3913, 0.8547, "Herb area" }, -- 30
			{ 0.3013, 0.8119, "Herb area" }, -- 31
		},
	},
	az_mender = {
		name = "Azshara: Dreamfoil & Sungrass",
		map = 1447,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Dreamfoil"] = 138, ["Sungrass"] = 98 },
		stops = {
			{ 0.1260, 0.7912, "Herb area" }, -- 1
			{ 0.1611, 0.7869, "Herb area" }, -- 2
			{ 0.2007, 0.7355, "Herb area" }, -- 3
			{ 0.2203, 0.7847, "Herb area" }, -- 4
			{ 0.3644, 0.8386, "Herb area" }, -- 5
			{ 0.3520, 0.6292, "Herb area" }, -- 6
			{ 0.4192, 0.7210, "Herb area" }, -- 7
			{ 0.3968, 0.7258, "Herb area" }, -- 8
			{ 0.3881, 0.7646, "Herb area" }, -- 9
			{ 0.4624, 0.7973, "Herb area" }, -- 10
			{ 0.4758, 0.8448, "Herb area" }, -- 11
			{ 0.5340, 0.9068, "Herb area" }, -- 12
			{ 0.5729, 0.8379, "Herb area" }, -- 13
			{ 0.7026, 0.9132, "Herb area" }, -- 14
			{ 0.7070, 0.8499, "Herb area" }, -- 15
			{ 0.5833, 0.7877, "Herb area" }, -- 16
			{ 0.5541, 0.7411, "Herb area" }, -- 17
			{ 0.5186, 0.7785, "Herb area" }, -- 18
			{ 0.5388, 0.8089, "Herb area" }, -- 19
			{ 0.4896, 0.8125, "Herb area" }, -- 20
			{ 0.4771, 0.7373, "Herb area" }, -- 21
			{ 0.5017, 0.6974, "Herb area" }, -- 22
			{ 0.5482, 0.2769, "Herb area" }, -- 23
			{ 0.5912, 0.2840, "Herb area" }, -- 24
			{ 0.5646, 0.2284, "Herb area" }, -- 25
			{ 0.6823, 0.2246, "Herb area" }, -- 26
			{ 0.6735, 0.2679, "Herb area" }, -- 27
			{ 0.6973, 0.3120, "Herb area" }, -- 28
			{ 0.7427, 0.3294, "Herb area" }, -- 29
			{ 0.7303, 0.2754, "Herb area" }, -- 30
			{ 0.7931, 0.2350, "Herb area" }, -- 31
			{ 0.8127, 0.2542, "Herb area" }, -- 32
			{ 0.8292, 0.1812, "Herb area" }, -- 33
			{ 0.6732, 0.1539, "Herb area" }, -- 34
			{ 0.6685, 0.1800, "Herb area" }, -- 35
			{ 0.6372, 0.1580, "Herb area" }, -- 36
			{ 0.5190, 0.1992, "Herb area" }, -- 37
			{ 0.5080, 0.2847, "Herb area" }, -- 38
			{ 0.4240, 0.1826, "Herb area" }, -- 39
			{ 0.4605, 0.3020, "Herb area" }, -- 40
			{ 0.4360, 0.3545, "Herb area" }, -- 41
			{ 0.4047, 0.2975, "Herb area" }, -- 42
			{ 0.3899, 0.3724, "Herb area" }, -- 43
			{ 0.2938, 0.4934, "Herb area" }, -- 44
			{ 0.2351, 0.4913, "Herb area" }, -- 45
			{ 0.2913, 0.5859, "Herb area" }, -- 46
			{ 0.2694, 0.5979, "Herb area" }, -- 47
			{ 0.2177, 0.5815, "Herb area" }, -- 48
			{ 0.1761, 0.5183, "Herb area" }, -- 49
			{ 0.1603, 0.5094, "Herb area" }, -- 50
			{ 0.1917, 0.6383, "Herb area" }, -- 51
			{ 0.1747, 0.7187, "Herb area" }, -- 52
		},
	},
	ws_icecap = {
		name = "Winterspring: Icecap & Black Lotus",
		map = 1452,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Icecap"] = 188, ["Black Lotus"] = 31 },
		stops = {
			{ 0.6060, 0.2990, "Herb area" }, -- 1
			{ 0.6167, 0.2364, "Herb area" }, -- 2
			{ 0.5801, 0.2482, "Herb area" }, -- 3
			{ 0.5817, 0.3497, "Herb area" }, -- 4
			{ 0.6474, 0.5021, "Herb area" }, -- 5
			{ 0.6810, 0.5300, "Herb area" }, -- 6
			{ 0.6645, 0.5467, "Herb area" }, -- 7
			{ 0.6703, 0.6711, "Herb area" }, -- 8
			{ 0.6483, 0.7238, "Herb area" }, -- 9
			{ 0.5999, 0.7277, "Herb area" }, -- 10
			{ 0.5780, 0.6930, "Herb area" }, -- 11
			{ 0.6073, 0.6582, "Herb area" }, -- 12
			{ 0.6312, 0.7036, "Herb area" }, -- 13
			{ 0.6510, 0.6430, "Herb area" }, -- 14
			{ 0.5913, 0.6125, "Herb area" }, -- 15
			{ 0.5991, 0.5815, "Herb area" }, -- 16
			{ 0.6334, 0.5744, "Herb area" }, -- 17
			{ 0.5616, 0.5168, "Herb area" }, -- 18
			{ 0.5760, 0.4950, "Herb area" }, -- 19
			{ 0.5624, 0.4841, "Herb area" }, -- 20
			{ 0.5511, 0.4440, "Herb area" }, -- 21
			{ 0.5691, 0.4051, "Herb area" }, -- 22
			{ 0.3846, 0.4438, "Herb area" }, -- 23
			{ 0.3600, 0.4190, "Herb area" }, -- 24
			{ 0.3434, 0.4486, "Herb area" }, -- 25
			{ 0.3244, 0.4392, "Herb area" }, -- 26
			{ 0.3112, 0.4782, "Herb area" }, -- 27
			{ 0.2905, 0.4017, "Herb area" }, -- 28
			{ 0.3070, 0.3540, "Herb area" }, -- 29
			{ 0.3580, 0.3650, "Herb area" }, -- 30
			{ 0.4305, 0.3398, "Herb area" }, -- 31
			{ 0.4362, 0.3759, "Herb area" }, -- 32
			{ 0.4731, 0.3608, "Herb area" }, -- 33
			{ 0.5120, 0.3861, "Herb area" }, -- 34
			{ 0.5603, 0.3357, "Herb area" }, -- 35
			{ 0.5112, 0.2168, "Herb area" }, -- 36
			{ 0.5345, 0.1870, "Herb area" }, -- 37
			{ 0.4936, 0.0734, "Herb area" }, -- 38
			{ 0.5480, 0.1060, "Herb area" }, -- 39
			{ 0.5494, 0.1302, "Herb area" }, -- 40
			{ 0.5856, 0.1295, "Herb area" }, -- 41
			{ 0.5951, 0.1769, "Herb area" }, -- 42
			{ 0.6300, 0.1770, "Herb area" }, -- 43
			{ 0.6340, 0.2110, "Herb area" }, -- 44
			{ 0.6722, 0.2050, "Herb area" }, -- 45
			{ 0.6831, 0.2727, "Herb area" }, -- 46
			{ 0.6559, 0.2654, "Herb area" }, -- 47
			{ 0.6498, 0.2882, "Herb area" }, -- 48
			{ 0.6830, 0.3660, "Herb area" }, -- 49
			{ 0.6740, 0.4140, "Herb area" }, -- 50
		},
	},
	ws_silversage = {
		name = "Winterspring: Mountain Silversage only",
		map = 1452,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Mountain Silversage"] = 105 },
		stops = {
			{ 0.6359, 0.2479, "Herb area" }, -- 1
			{ 0.6290, 0.1987, "Herb area" }, -- 2
			{ 0.6464, 0.2231, "Herb area" }, -- 3
			{ 0.6695, 0.2070, "Herb area" }, -- 4
			{ 0.6986, 0.3639, "Herb area" }, -- 5
			{ 0.6787, 0.3932, "Herb area" }, -- 6
			{ 0.6719, 0.4577, "Herb area" }, -- 7
			{ 0.6891, 0.5112, "Herb area" }, -- 8
			{ 0.6517, 0.6416, "Herb area" }, -- 9
			{ 0.6624, 0.6973, "Herb area" }, -- 10
			{ 0.6099, 0.6528, "Herb area" }, -- 11
			{ 0.5684, 0.6966, "Herb area" }, -- 12
			{ 0.5865, 0.5948, "Herb area" }, -- 13
			{ 0.5595, 0.5465, "Herb area" }, -- 14
			{ 0.4462, 0.4617, "Herb area" }, -- 15
			{ 0.4139, 0.4540, "Herb area" }, -- 16
			{ 0.2939, 0.4684, "Herb area" }, -- 17
			{ 0.3106, 0.3554, "Herb area" }, -- 18
			{ 0.3982, 0.3491, "Herb area" }, -- 19
			{ 0.4772, 0.0805, "Herb area" }, -- 20
			{ 0.5700, 0.1263, "Herb area" }, -- 21
			{ 0.5710, 0.1628, "Herb area" }, -- 22
			{ 0.4923, 0.1840, "Herb area" }, -- 23
			{ 0.5247, 0.2685, "Herb area" }, -- 24
			{ 0.5605, 0.2547, "Herb area" }, -- 25
			{ 0.5656, 0.3274, "Herb area" }, -- 26
			{ 0.5185, 0.3789, "Herb area" }, -- 27
			{ 0.4788, 0.3483, "Herb area" }, -- 28
			{ 0.4247, 0.3492, "Herb area" }, -- 29
			{ 0.4496, 0.4311, "Herb area" }, -- 30
			{ 0.5185, 0.4679, "Herb area" }, -- 31
			{ 0.5409, 0.4514, "Herb area" }, -- 32
			{ 0.6186, 0.5307, "Herb area" }, -- 33
			{ 0.6206, 0.4735, "Herb area" }, -- 34
			{ 0.6016, 0.4775, "Herb area" }, -- 35
			{ 0.5815, 0.4266, "Herb area" }, -- 36
		},
	},
	wpl_tears = {
		name = "Western Plaguelands: Arthas' Tears only",
		map = 1422,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Arthas' Tears"] = 68 },
		stops = {
			{ 0.5185, 0.7888, "Herb area" }, -- 1
			{ 0.5189, 0.6921, "Herb area" }, -- 2
			{ 0.4688, 0.6669, "Herb area" }, -- 3
			{ 0.4743, 0.6031, "Herb area" }, -- 4
			{ 0.6035, 0.6135, "Herb area" }, -- 5
			{ 0.6568, 0.5716, "Herb area" }, -- 6
			{ 0.6290, 0.4924, "Herb area" }, -- 7
			{ 0.6064, 0.5497, "Herb area" }, -- 8
			{ 0.5326, 0.4428, "Herb area" }, -- 9
			{ 0.5377, 0.2319, "Herb area" }, -- 10
			{ 0.4606, 0.1280, "Herb area" }, -- 11
			{ 0.4963, 0.3294, "Herb area" }, -- 12
			{ 0.4483, 0.3609, "Herb area" }, -- 13
			{ 0.4630, 0.4210, "Herb area" }, -- 14
			{ 0.4412, 0.5039, "Herb area" }, -- 15
			{ 0.3111, 0.5587, "Herb area" }, -- 16
			{ 0.3134, 0.6113, "Herb area" }, -- 17
			{ 0.4043, 0.6386, "Herb area" }, -- 18
			{ 0.3942, 0.6950, "Herb area" }, -- 19
			{ 0.4434, 0.7341, "Herb area" }, -- 20
		},
	},
	fel_whale = {
		name = "Felwood: Dreamfoil & Gromsblood",
		map = 1448,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Dreamfoil"] = 70, ["Gromsblood"] = 73 },
		stops = {
			{ 0.6492, 0.2155, "Herb area" }, -- 1
			{ 0.6512, 0.1189, "Herb area" }, -- 2
			{ 0.6250, 0.1166, "Herb area" }, -- 3
			{ 0.6217, 0.1467, "Herb area" }, -- 4
			{ 0.5746, 0.1523, "Herb area" }, -- 5
			{ 0.5800, 0.1810, "Herb area" }, -- 6
			{ 0.5076, 0.2129, "Herb area" }, -- 7
			{ 0.4973, 0.1745, "Herb area" }, -- 8
			{ 0.5504, 0.1555, "Herb area" }, -- 9
			{ 0.5587, 0.0894, "Herb area" }, -- 10
			{ 0.4678, 0.1697, "Herb area" }, -- 11
			{ 0.4852, 0.2157, "Herb area" }, -- 12
			{ 0.4688, 0.2408, "Herb area" }, -- 13
			{ 0.4330, 0.1603, "Herb area" }, -- 14
			{ 0.3947, 0.3172, "Herb area" }, -- 15
			{ 0.3683, 0.6925, "Herb area" }, -- 16
			{ 0.4239, 0.7494, "Herb area" }, -- 17
			{ 0.3956, 0.8024, "Herb area" }, -- 18
			{ 0.4504, 0.8245, "Herb area" }, -- 19
			{ 0.4478, 0.8647, "Herb area" }, -- 20
			{ 0.4829, 0.9063, "Herb area" }, -- 21
			{ 0.5142, 0.8726, "Herb area" }, -- 22
			{ 0.5663, 0.9070, "Herb area" }, -- 23
			{ 0.5573, 0.8441, "Herb area" }, -- 24
			{ 0.4478, 0.7675, "Herb area" }, -- 25
			{ 0.4725, 0.7294, "Herb area" }, -- 26
			{ 0.4100, 0.6778, "Herb area" }, -- 27
			{ 0.4323, 0.6500, "Herb area" }, -- 28
			{ 0.4039, 0.5966, "Herb area" }, -- 29
			{ 0.3989, 0.4489, "Herb area" }, -- 30
			{ 0.4436, 0.4652, "Herb area" }, -- 31
			{ 0.4740, 0.3940, "Herb area" }, -- 32
			{ 0.4540, 0.3600, "Herb area" }, -- 33
			{ 0.5165, 0.2978, "Herb area" }, -- 34
			{ 0.5243, 0.2651, "Herb area" }, -- 35
			{ 0.5679, 0.2238, "Herb area" }, -- 36
		},
	},
	swamp_gmp = {
		name = "Swamp of Sorrows: Khadgar's Whisker & Goldthorn",
		map = 1435,
		item = true, -- made for one crafted item: /hr <item>, not zone or herb lookups
		herbs = { ["Khadgar's Whisker"] = 62, ["Goldthorn"] = 98 },
		stops = {
			{ 0.5528, 0.5331, "Herb area" }, -- 1
			{ 0.5597, 0.6498, "Herb area" }, -- 2
			{ 0.7155, 0.7025, "Herb area" }, -- 3
			{ 0.6637, 0.7718, "Herb area" }, -- 4
			{ 0.6813, 0.9844, "Herb area" }, -- 5
			{ 0.7594, 0.8909, "Herb area" }, -- 6
			{ 0.7194, 0.7809, "Herb area" }, -- 7
			{ 0.8445, 0.7365, "Herb area" }, -- 8
			{ 0.8279, 0.4500, "Herb area" }, -- 9
			{ 0.7813, 0.4938, "Herb area" }, -- 10
			{ 0.7359, 0.3933, "Herb area" }, -- 11
			{ 0.8326, 0.1951, "Herb area" }, -- 12
			{ 0.7056, 0.0875, "Herb area" }, -- 13
			{ 0.5777, 0.2329, "Herb area" }, -- 14
			{ 0.6270, 0.4108, "Herb area" }, -- 15
			{ 0.5658, 0.4531, "Herb area" }, -- 16
			{ 0.5387, 0.2713, "Herb area" }, -- 17
			{ 0.3833, 0.2950, "Herb area" }, -- 18
			{ 0.3766, 0.3923, "Herb area" }, -- 19
			{ 0.2420, 0.2887, "Herb area" }, -- 20
			{ 0.1001, 0.2842, "Herb area" }, -- 21
			{ 0.1380, 0.4530, "Herb area" }, -- 22
			{ 0.1034, 0.6148, "Herb area" }, -- 23
			{ 0.2704, 0.6528, "Herb area" }, -- 24
			{ 0.2010, 0.4567, "Herb area" }, -- 25
			{ 0.2168, 0.3876, "Herb area" }, -- 26
			{ 0.2734, 0.4468, "Herb area" }, -- 27
		},
	},
}
