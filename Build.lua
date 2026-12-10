-- Builds a herb loop in game for any set of herbs in a zone, the same way the hand-made loops in Routes.lua were
-- built offline: spawns grouped into 80-yard areas (Black Lotus its own stop), ordered into a ring, then stops that
-- don't pay for their detour dropped. A spawn counts as passed when a leg of the loop comes within 80 yards of it
-- (50 for Black Lotus, which is never dropped). Work runs in a coroutine a few milliseconds per frame.
local _, ns = ...
local B = {}
ns.Build = B

local REACH = 80 -- yards: a spawn this close to the line between two stops shows on the minimap as you ride past
local LOTUS_REACH = 50
local LOTUS = "Black Lotus"
-- A stop costing more detour than this per herb it adds is dropped. Each loop is built at each of these and the one
-- that gathers fastest kept: loose suits big zones with far-flung clusters, strict small dense ones.
local YD_PER_HERB = { 150, 100, 60 }
local SPEED = 14 -- yards per second, mounted
local MARK_REACH = 30 -- spawns this close to a spot marked hard to reach (/hw mark) are left out,
local MARK_STOP = 50 -- and no stop goes this close to one
local CELL = 80
-- Picked herbs take minutes to grow back, so a lap shorter than this only rides past empty spots: herbs per minute
-- is counted as if the lap took at least this long.
local MIN_LAP = 8 * 60

B.SPEED, B.REACH = SPEED, REACH

-- Zone size in yards: from the client where it can say, else the table in Spawns.lua.
local sizes = {}
function B.ZoneSize(map)
	if sizes[map] then
		return sizes[map][1], sizes[map][2]
	end
	local w, h
	if C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D then
		local ok, _, a = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(0, 0))
		local ok2, _, b = pcall(C_Map.GetWorldPosFromMapPos, map, CreateVector2D(1, 1))
		if ok and ok2 and a and b then
			local ax, ay = a:GetXY()
			local bx, by = b:GetXY()
			w, h = math.abs(ay - by), math.abs(ax - bx)
		end
	end
	local z = ns.SPAWNS[map]
	if not (w and w > 100 and h > 100) and z then
		w, h = z[2], z[3]
	end
	sizes[map] = { w, h }
	return w, h
end

-- Herb -> zones it grows in (uiMapIDs), most spawns first.
function B.ZonesFor(herb)
	local list = {}
	for map, z in pairs(ns.SPAWNS) do
		local packed = z[4][herb]
		if packed then
			list[#list + 1] = { map = map, count = #packed / 8 }
		end
	end
	table.sort(list, function(a, b)
		return a.count > b.count
	end)
	return list
end

-- Every herb in the data.
function B.AllHerbs()
	local seen, list = {}, {}
	for _, z in pairs(ns.SPAWNS) do
		for herb in pairs(z[4]) do
			if not seen[herb] then
				seen[herb] = true
				list[#list + 1] = herb
			end
		end
	end
	table.sort(list)
	return list
end

local now = debugprofilestop or function()
	return os.clock() * 1000
end

-- Yield to the next frame when this slice has run long enough. Outside a coroutine (tests) it never yields.
local sliceStart, BUDGET = 0, 3
local function Pause()
	if now() - sliceStart > BUDGET and coroutine.running() then
		coroutine.yield()
		sliceStart = now()
	end
end

local function Dist(ax, ay, bx, by)
	local dx, dy = ax - bx, ay - by
	return math.sqrt(dx * dx + dy * dy)
end

-- Distance from point p to the segment a-b.
local function SegDist(px, py, ax, ay, bx, by)
	local dx, dy = bx - ax, by - ay
	local L = dx * dx + dy * dy
	local t = 0
	if L > 0 then
		t = ((px - ax) * dx + (py - ay) * dy) / L
		t = t < 0 and 0 or (t > 1 and 1 or t)
	end
	return Dist(px, py, ax + t * dx, ay + t * dy)
end

-- Parts of a zone whose spawns can't be reached from the rest (map fractions).
local EXCLUDE = {
	[1446] = function(_, y) -- Tanaris: the far south, past the cliffs
		return y > 0.85
	end,
}

-- The spawns for these herbs in the zone, in yards, less those by a marked spot.
local function Spawns(map, herbs, W, H)
	local z = ns.SPAWNS[map]
	local S = { x = {}, y = {}, w = {}, r = {}, herb = {}, n = 0 }
	local marks = {}
	S.marks = marks
	local skip = EXCLUDE[map]
	for _, m in ipairs(HerbwiseDB and HerbwiseDB.marks or {}) do
		if m.map == map then
			marks[#marks + 1] = { m.x * W, m.y * H }
		end
	end
	for herb in pairs(herbs) do
		local packed = z and z[4][herb]
		for i = 1, packed and #packed or 0, 8 do
			local fx, fy = tonumber(packed:sub(i, i + 3)) / 10000, tonumber(packed:sub(i + 4, i + 7)) / 10000
			local x, y = fx * W, fy * H
			local near = skip and skip(fx, fy) or false
			for _, m in ipairs(marks) do
				near = near or Dist(x, y, m[1], m[2]) <= MARK_REACH
			end
			if not near then
				local n = S.n + 1
				S.n, S.x[n], S.y[n], S.herb[n] = n, x, y, herb
				S.w[n] = herb == LOTUS and 10 or 1
				S.r[n] = herb == LOTUS and LOTUS_REACH or REACH
			end
		end
	end
	-- A grid over the spawns, so legs only look at spawns nearby.
	S.grid = {}
	for i = 1, S.n do
		local k = math.floor(S.x[i] / CELL) * 4096 + math.floor(S.y[i] / CELL)
		local c = S.grid[k]
		if not c then
			c = {}
			S.grid[k] = c
		end
		c[#c + 1] = i
	end
	return S
end

-- Spawns a leg from (ax, ay) to (bx, by) passes, as a list of indexes.
local function LegCover(S, ax, ay, bx, by)
	local out = {}
	local x0 = math.floor((math.min(ax, bx) - REACH) / CELL)
	local x1 = math.floor((math.max(ax, bx) + REACH) / CELL)
	local y0 = math.floor((math.min(ay, by) - REACH) / CELL)
	local y1 = math.floor((math.max(ay, by) + REACH) / CELL)
	for cx = x0, x1 do
		for cy = y0, y1 do
			local c = S.grid[cx * 4096 + cy]
			if c then
				for _, i in ipairs(c) do
					if SegDist(S.x[i], S.y[i], ax, ay, bx, by) <= S.r[i] then
						out[#out + 1] = i
					end
				end
			end
		end
	end
	return out
end

-- Areas to stop at: each Black Lotus spawn, then 80-yard groups of the rest, the fullest first.
local function Centers(S)
	local cx, cy = {}, {}
	local taken = {}
	for i = 1, S.n do
		if S.herb[i] == LOTUS then
			cx[#cx + 1], cy[#cy + 1] = S.x[i], S.y[i]
			taken[i] = true
		end
	end
	for i = 1, S.n do
		if not taken[i] then
			for k = 1, #cx do
				if Dist(S.x[i], S.y[i], cx[k], cy[k]) <= REACH then
					taken[i] = true
					break
				end
			end
		end
	end
	-- Neighbours within REACH, from the grid.
	local nb, count = {}, {}
	for i = 1, S.n do
		if not taken[i] then
			local list = {}
			local gx, gy = math.floor(S.x[i] / CELL), math.floor(S.y[i] / CELL)
			for ddx = -1, 1 do
				for ddy = -1, 1 do
					local c = S.grid[(gx + ddx) * 4096 + gy + ddy]
					for _, j in ipairs(c or {}) do
						if not taken[j] and Dist(S.x[i], S.y[i], S.x[j], S.y[j]) <= REACH then
							list[#list + 1] = j
						end
					end
				end
			end
			nb[i], count[i] = list, #list
		end
		Pause()
	end
	-- No stop by a spot marked hard to reach; its herbs can still be passed from a stop further off.
	local banned = {}
	for i = 1, S.n do
		for _, m in ipairs(S.marks) do
			if Dist(S.x[i], S.y[i], m[1], m[2]) <= MARK_STOP then
				banned[i] = true
			end
		end
	end
	while true do
		local best
		for i = 1, S.n do
			if not taken[i] and not banned[i] and (not best or count[i] > count[best]) then
				best = i
			end
		end
		if not best then
			break
		end
		cx[#cx + 1], cy[#cy + 1] = S.x[best], S.y[best]
		for _, j in ipairs(nb[best]) do
			if not taken[j] then
				taken[j] = true
				for _, k in ipairs(nb[j]) do
					count[k] = count[k] - 1
				end
			end
		end
		Pause()
	end
	return cx, cy
end

local function TourLength(t)
	local L, n = 0, #t
	for i = 1, n do
		local a, b = t[i], t[i % n + 1]
		L = L + Dist(a[1], a[2], b[1], b[2])
	end
	return L
end

-- Order stops into a short ring: nearest neighbour, then 2-opt and or-opt (move a run of 1-3 stops) until neither
-- finds anything shorter.
local function Order(t)
	local n = #t
	if n < 4 then
		return t
	end
	local tour, used = { t[1] }, { [1] = true }
	for _ = 2, n do
		local last, best, bd = tour[#tour], nil, nil
		for j = 1, n do
			if not used[j] then
				local d = Dist(last[1], last[2], t[j][1], t[j][2])
				if not bd or d < bd then
					best, bd = j, d
				end
			end
		end
		used[best] = true
		tour[#tour + 1] = t[best]
	end
	local function D(a, b)
		return Dist(a[1], a[2], b[1], b[2])
	end
	local improved = true
	while improved do
		improved = false
		-- 2-opt
		for i = 1, n - 2 do
			for j = i + 2, n do
				local a, b, c, d = tour[i], tour[i + 1], tour[j], tour[j % n + 1]
				if a ~= d and D(a, c) + D(b, d) < D(a, b) + D(c, d) - 1e-6 then
					local lo, hi = i + 1, j
					while lo < hi do
						tour[lo], tour[hi] = tour[hi], tour[lo]
						lo, hi = lo + 1, hi - 1
					end
					improved = true
				end
			end
			Pause()
		end
		-- or-opt: lift a run of 1-3 stops and put it (either way round) where it's cheapest
		for seg = 1, 3 do
			local i = 1
			while i <= n and n > seg + 2 do
				local p, f, l, q = tour[(i - 2) % n + 1], tour[i], tour[(i + seg - 2) % n + 1], tour[(i + seg - 1) % n + 1]
				local gain = D(p, f) + D(l, q) - D(p, q)
				-- the ring without the run, starting after it
				local rest = {}
				for k = 0, n - seg - 1 do
					rest[#rest + 1] = tour[(i + seg - 1 + k) % n + 1]
				end
				local bestCost, bestAt, bestRev
				for k = 1, #rest - 1 do
					local a, b = rest[k], rest[k + 1]
					local fwd = D(a, f) + D(l, b) - D(a, b)
					local rev = D(a, l) + D(f, b) - D(a, b)
					local cost, r = fwd, false
					if rev < fwd then
						cost, r = rev, true
					end
					if not bestCost or cost < bestCost then
						bestCost, bestAt, bestRev = cost, k, r
					end
				end
				if bestCost and bestCost < gain - 1e-6 then
					local run = {}
					for k = 0, seg - 1 do
						run[#run + 1] = tour[(i - 1 + k) % n + 1]
					end
					if bestRev then
						local rr = {}
						for k = #run, 1, -1 do
							rr[#rr + 1] = run[k]
						end
						run = rr
					end
					local new = {}
					for k = 1, bestAt do
						new[#new + 1] = rest[k]
					end
					for _, s in ipairs(run) do
						new[#new + 1] = s
					end
					for k = bestAt + 1, #rest do
						new[#new + 1] = rest[k]
					end
					tour = new
					improved = true
				end
				i = i + 1
			end
			Pause()
		end
	end
	return tour
end

-- Per-spawn count of legs passing it, for the ring as it stands.
local function CoverAll(S, tour)
	local cnt = {}
	for i = 1, S.n do
		cnt[i] = 0
	end
	local legs = {}
	local n = #tour
	for i = 1, n do
		local a, b = tour[i], tour[i % n + 1]
		local c = LegCover(S, a[1], a[2], b[1], b[2])
		legs[i] = c
		for _, s in ipairs(c) do
			cnt[s] = cnt[s] + 1
		end
	end
	return cnt, legs
end

-- What dropping stop i loses: spawns only its two legs passed that the shortcut past it doesn't. Returns weight lost,
-- whether a Black Lotus is lost, yards saved.
local function DropCost(S, tour, cnt, legs, i)
	local n = #tour
	local ip, iq = (i - 2) % n + 1, i % n + 1
	local p, s, q = tour[ip], tour[i], tour[iq]
	local here = {}
	for _, x in ipairs(legs[ip]) do
		here[x] = (here[x] or 0) + 1
	end
	for _, x in ipairs(legs[i]) do
		here[x] = (here[x] or 0) + 1
	end
	local lost, lotus = 0, false
	for x, k in pairs(here) do
		if cnt[x] - k == 0 then
			if SegDist(S.x[x], S.y[x], p[1], p[2], q[1], q[2]) > S.r[x] then
				lost = lost + S.w[x]
				lotus = lotus or S.herb[x] == LOTUS
			end
		end
	end
	local saved = Dist(p[1], p[2], s[1], s[2]) + Dist(s[1], s[2], q[1], q[2]) - Dist(p[1], p[2], q[1], q[2])
	return lost, lotus, saved
end

local function Remove(S, tour, cnt, legs, i)
	local n = #tour
	local ip = (i - 2) % n + 1
	for _, x in ipairs(legs[ip]) do
		cnt[x] = cnt[x] - 1
	end
	for _, x in ipairs(legs[i]) do
		cnt[x] = cnt[x] - 1
	end
	local p, q = tour[ip], tour[i % n + 1]
	local c = LegCover(S, p[1], p[2], q[1], q[2])
	for _, x in ipairs(c) do
		cnt[x] = cnt[x] + 1
	end
	legs[ip] = c
	table.remove(tour, i)
	table.remove(legs, i)
end

-- Drop stops whose herbs don't pay for the detour, worst first, never losing a Black Lotus; then any stop that
-- loses nothing at all.
local function Prune(S, tour, ydPerHerb)
	local cnt, legs = CoverAll(S, tour)
	while #tour > 3 do
		local worst, wi
		for i = 1, #tour do
			local lost, lotus, saved = DropCost(S, tour, cnt, legs, i)
			if saved > 1 and not lotus then
				local score = saved / math.max(lost, 0.001)
				if (lost <= 2 or score > ydPerHerb) and (not worst or score > worst) then
					worst, wi = score, i
				end
			end
			Pause()
		end
		if not wi then
			break
		end
		Remove(S, tour, cnt, legs, wi)
	end
	local changed = true
	while changed and #tour > 3 do
		changed = false
		for i = 1, #tour do
			local lost = DropCost(S, tour, cnt, legs, i)
			if lost == 0 then
				Remove(S, tour, cnt, legs, i)
				changed = true
				break
			end
		end
		Pause()
	end
	return tour
end

-- Put back any Black Lotus a reordering left behind, as a stop at the cheapest place in the ring.
local function KeepLotus(S, tour)
	for _ = 1, S.n do
		local cnt = CoverAll(S, tour)
		local miss
		for i = 1, S.n do
			if S.herb[i] == LOTUS and cnt[i] == 0 then
				miss = i
				break
			end
		end
		if not miss then
			return tour
		end
		local s, n, best, bi = { S.x[miss], S.y[miss] }, #tour, nil, nil
		for i = 1, n do
			local a, b = tour[i], tour[i % n + 1]
			local c = Dist(a[1], a[2], s[1], s[2]) + Dist(s[1], s[2], b[1], b[2]) - Dist(a[1], a[2], b[1], b[2])
			if not best or c < best then
				best, bi = c, i
			end
		end
		table.insert(tour, bi + 1, s)
	end
	return tour
end

-- How the ring does: spawns passed per herb, of how many, and the lap in seconds.
function B.Score(S, tour)
	local cnt = CoverAll(S, tour)
	local passed, total = {}, {}
	for i = 1, S.n do
		local h = S.herb[i]
		total[h] = (total[h] or 0) + 1
		if cnt[i] > 0 then
			passed[h] = (passed[h] or 0) + 1
		end
	end
	local all = 0
	for _, k in pairs(passed) do
		all = all + k
	end
	local lap = TourLength(tour) / SPEED
	return { passed = passed, total = total, lap = lap, perMin = all / (math.max(lap, MIN_LAP) / 60), herbs = all }
end

-- Build the loop: herbs is a set { [name] = true }. Returns stops as map fractions { {x, y}, ... } and its score,
-- or nil when the zone has none of those herbs.
function B.Loop(map, herbs)
	local W, H = B.ZoneSize(map)
	if not W then
		return nil
	end
	local S = Spawns(map, herbs, W, H)
	if S.n == 0 then
		return nil
	end
	local cx, cy = Centers(S)
	local t = {}
	for i = 1, #cx do
		t[i] = { cx[i], cy[i] }
	end
	local ring = Order(t)
	local tour, score = ring, nil
	if #ring > 3 then
		for _, yd in ipairs(YD_PER_HERB) do
			local copy = {}
			for i, p in ipairs(ring) do
				copy[i] = p
			end
			local try = KeepLotus(S, Order(Prune(S, copy, yd)))
			local sc = B.Score(S, try)
			if not score or sc.perMin > score.perMin then
				tour, score = try, sc
			end
		end
	end
	score = score or B.Score(S, tour)
	local stops = {}
	for i, p in ipairs(tour) do
		stops[i] = { p[1] / W, p[2] / H }
	end
	return stops, score
end

-- Score a ready-made loop (a hand-tuned one from Routes.lua) the same way, for the selected herbs.
function B.ScoreStops(map, herbs, stops)
	local W, H = B.ZoneSize(map)
	local S = Spawns(map, herbs, W, H)
	local tour = {}
	for i, s in ipairs(stops) do
		tour[i] = { s[1] * W, s[2] * H }
	end
	return B.Score(S, tour)
end

-- Suggestions ---------------------------------------------------------------------------------------------------

B.DATA_VERSION = 1 -- bump when Spawns.lua or the builder changes, so cached loops are rebuilt
local MIN_SPAWNS = 10 -- a zone needs this many of the picked herbs to be worth a loop

-- Herbs by skill, for the picker.
B.ORDER = { "Peacebloom", "Silverleaf", "Earthroot", "Mageroyal", "Briarthorn", "Stranglekelp", "Bruiseweed",
	"Wild Steelbloom", "Grave Moss", "Kingsblood", "Liferoot", "Fadeleaf", "Goldthorn", "Khadgar's Whisker",
	"Wintersbite", "Firebloom", "Purple Lotus", "Arthas' Tears", "Sungrass", "Blindweed", "Ghost Mushroom",
	"Gromsblood", "Golden Sansam", "Dreamfoil", "Mountain Silversage", "Plaguebloom", "Icecap", "Black Lotus",
	"Demonsage", "Marefoil" }

local function SortedHerbs(set)
	local list = {}
	for h in pairs(set) do
		list[#list + 1] = h
	end
	table.sort(list)
	return list
end

local function MarkCount(map)
	local n = 0
	for _, m in ipairs(HerbwiseDB and HerbwiseDB.marks or {}) do
		if m.map == map then
			n = n + 1
		end
	end
	return n
end

function B.Key(map, herbs)
	return ("b:%d:%s"):format(map, table.concat(SortedHerbs(herbs), "+"))
end

function B.ZoneName(map)
	local z = ns.SPAWNS[map]
	return z and z[1] or tostring(map)
end

-- Per-herb rate of a scored loop: spawns of that herb passed per minute (lap counted as at least MIN_LAP).
local function Rate(score, herb)
	return (score.passed[herb] or 0) / (math.max(score.lap, MIN_LAP) / 60)
end
B.Rate = Rate

-- The best loop in one zone for these herbs: built fresh, or a hand-made loop on that map if it does as well for
-- them (a near tie goes to the hand-made one; it's been ridden). Returns { map, herbs, score, value, and stops for a
-- built loop or key for a hand-made one (hand = true) }.
local function BestIn(map, herbs, weight)
	local function Value(score)
		local v = 0
		for h in pairs(herbs) do
			v = v + (weight and weight[h] or 1) * Rate(score, h)
		end
		return v
	end
	local best
	local stops, score = B.Loop(map, herbs)
	if stops then
		best = { map = map, herbs = herbs, score = score, stops = stops, value = Value(score) }
	end
	local hand
	for key, r in pairs(ns.ROUTES) do
		if r.map == map and not r.built then
			local sc = B.ScoreStops(map, herbs, r.stops)
			local v = Value(sc)
			if not hand or v > hand.value then
				hand = { map = map, herbs = herbs, score = sc, key = key, hand = true, value = v }
			end
		end
	end
	if hand and (not best or hand.value >= best.value * 0.98) then
		best = hand
	end
	return best
end

-- Zones for a pick of herbs, best first, and a plan for when no one zone has them all.
--   herbs: set of herb names. need: optional herb -> how many still wanted (from the tracker), which weights the
--   herbs so a zone with what you need most ranks first.
-- Returns { zones = { entry, ... }, plan = { entry, ... } }. Yields between zones: call it through B.Run.
function B.Suggest(herbs, need)
	local weight
	if need then
		local total = 0
		for h in pairs(herbs) do
			total = total + (need[h] or 0)
		end
		if total > 0 then
			weight = {}
			for h in pairs(herbs) do
				weight[h] = math.max(0.05, (need[h] or 0) / total)
			end
		end
	end
	-- Zones with enough of the picked herbs, the most first.
	local cands = {}
	for map, z in pairs(ns.SPAWNS) do
		local sub, n = {}, 0
		for h in pairs(herbs) do
			local packed = z[4][h]
			local k = packed and #packed / 8 or 0
			if k >= 3 then
				sub[h], n = true, n + k
			end
		end
		if n >= MIN_SPAWNS then
			cands[#cands + 1] = { map = map, herbs = sub, n = n }
		end
	end
	table.sort(cands, function(a, b)
		return a.n > b.n
	end)
	local zones = {}
	for i, c in ipairs(cands) do
		local e = BestIn(c.map, c.herbs, weight)
		if e then
			zones[#zones + 1] = e
		end
		if coroutine.running() then
			coroutine.yield(i, #cands) -- progress, and a fresh slice per zone
		end
	end
	table.sort(zones, function(a, b)
		return a.value > b.value
	end)
	-- A plan: the zone that does most for what's left, then the same for the herbs it doesn't do well, and so on.
	-- A zone "does" a herb when it gathers it at least 40% as fast as the best zone for that herb: an extra zone costs
	-- a flight, so a zone you are riding anyway takes a herb it does fairly well.
	local bestRate = {}
	for _, e in ipairs(zones) do
		for h in pairs(e.herbs) do
			bestRate[h] = math.max(bestRate[h] or 0, Rate(e.score, h))
		end
	end
	local left, plan = {}, {}
	for h in pairs(herbs) do
		if (bestRate[h] or 0) > 0 then
			left[h] = true
		end
	end
	while next(left) do
		local pick, pv
		for _, e in ipairs(zones) do
			local v = 0
			for h in pairs(left) do
				if e.herbs[h] then
					v = v + (weight and weight[h] or 1) * Rate(e.score, h) / bestRate[h]
				end
			end
			if v > 0 and (not pv or v > pv) then
				pick, pv = e, v
			end
		end
		if not pick then
			break
		end
		local does, top, topv = {}, nil, -1
		for h in pairs(left) do
			local r = pick.herbs[h] and Rate(pick.score, h) or 0
			if r >= 0.4 * bestRate[h] then
				does[h] = true
			end
			if r > topv then
				top, topv = h, r
			end
		end
		if not next(does) then
			does[top] = true
		end
		for h in pairs(does) do
			left[h] = nil
		end
		-- A tighter loop for just the herbs this step is for, unless that's what the zone's loop is already for.
		local same = true
		for h in pairs(pick.herbs) do
			same = same and does[h] == true
		end
		plan[#plan + 1] = same and pick or BestIn(pick.map, does, weight) or pick
		if coroutine.running() then
			coroutine.yield(#cands, #cands)
		end
	end
	return { zones = zones, plan = plan }
end

-- Run fn in a coroutine a few milliseconds per frame. onProgress gets what fn yields; onDone gets what it returns.
local runner
function B.Run(fn, onDone, onProgress)
	runner = runner or CreateFrame("Frame")
	local co = coroutine.create(fn)
	runner:SetScript("OnUpdate", function(self)
		sliceStart = now()
		local ok, a, b = coroutine.resume(co)
		if not ok then
			self:SetScript("OnUpdate", nil)
			ns.Print("couldn't work out loops: " .. tostring(a))
		elseif coroutine.status(co) == "dead" then
			self:SetScript("OnUpdate", nil)
			onDone(a)
		elseif onProgress and a then
			onProgress(a, b)
		end
	end)
end

-- Built loops are registered as ordinary routes, so start, skip, /hw resume and the mini tracker work unchanged.
-- They're kept in HerbwiseDB.built (the newest 20), so a loop you're on survives a reload.
local function Register(key, map, herbs, stops, passed)
	local list = SortedHerbs(herbs)
	local route = { name = ("%s: %s"):format(B.ZoneName(map), table.concat(list, ", ")), map = map, item = true,
		built = true, herbs = {}, stops = {} }
	for _, h in ipairs(list) do
		route.herbs[h] = passed and passed[h] or 0
	end
	for i, s in ipairs(stops) do
		route.stops[i] = { s[1], s[2], "Herb area" }
	end
	ns.ROUTES[key] = route
	return route
end

-- The route key to start for a suggestion: a hand-made loop's own, or a built loop registered (and cached) now.
function B.Use(e)
	if e.hand then
		return e.key
	end
	local key = B.Key(e.map, e.herbs)
	Register(key, e.map, e.herbs, e.stops, e.score.passed)
	HerbwiseDB = HerbwiseDB or {}
	HerbwiseDB.built = HerbwiseDB.built or {}
	local packed = {}
	for _, s in ipairs(e.stops) do
		packed[#packed + 1] = ("%04d%04d"):format(math.floor(s[1] * 10000 + 0.5), math.floor(s[2] * 10000 + 0.5))
	end
	HerbwiseDB.built[key] = { v = B.DATA_VERSION, marks = MarkCount(e.map), map = e.map, herbs = SortedHerbs(e.herbs),
		stops = table.concat(packed), passed = e.score.passed, t = time and time() or 0 }
	local keys = {}
	for k in pairs(HerbwiseDB.built) do
		keys[#keys + 1] = k
	end
	table.sort(keys, function(a, b)
		return (HerbwiseDB.built[a].t or 0) > (HerbwiseDB.built[b].t or 0)
	end)
	for i = 21, #keys do
		HerbwiseDB.built[keys[i]] = nil
	end
	return key
end

-- Put cached loops back at login. One from older data, or from before a new cliff mark in its zone, is dropped.
function B.Restore()
	local built = HerbwiseDB and HerbwiseDB.built
	for key, c in pairs(built or {}) do
		if c.v ~= B.DATA_VERSION or c.marks ~= MarkCount(c.map) or not ns.SPAWNS[c.map] then
			built[key] = nil
		else
			local herbs, stops = {}, {}
			for _, h in ipairs(c.herbs) do
				herbs[h] = true
			end
			for i = 1, #c.stops, 8 do
				stops[#stops + 1] = { tonumber(c.stops:sub(i, i + 3)) / 10000, tonumber(c.stops:sub(i + 4, i + 7)) / 10000 }
			end
			Register(key, c.map, herbs, stops, c.passed)
		end
	end
end
