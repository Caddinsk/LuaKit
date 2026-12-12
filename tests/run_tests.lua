package.path = "./?.lua;./?/init.lua;" .. package.path

local lk = require("luakit")

-- Table tests
local nums = { 1, 2, 3, 4, 5 }
local doubled = lk.tbl.map(nums, function(x) return x * 2 end)
assert(doubled[1] == 2 and doubled[5] == 10, "map failed")

local evens = lk.tbl.filter(nums, function(x) return x % 2 == 0 end)
assert(#evens == 2 and evens[1] == 2 and evens[2] == 4, "filter failed")

local sum = lk.tbl.reduce(nums, function(a, b) return a + b end, 0)
assert(sum == 15, "reduce failed")

assert(lk.tbl.contains(nums, 3) == true, "contains true failed")
assert(lk.tbl.contains(nums, 9) == false, "contains false failed")

local orig = { a = 1, nested = { x = 10 } }
local copy = lk.tbl.deepcopy(orig)
copy.nested.x = 99
assert(orig.nested.x == 10, "deepcopy failed")

local merged = lk.tbl.merge({ a = 1, cfg = { dark = true, cap = 45 } }, { cfg = { cap = 60 } })
assert(merged.cfg.dark == true and merged.cfg.cap == 60, "merge failed")

-- String tests
assert(lk.str.trim("  hello lua  ") == "hello lua", "trim failed")
assert(lk.str.starts_with("WinCenter", "Win") == true, "starts_with failed")
assert(lk.str.ends_with("WinCenter", "Center") == true, "ends_with failed")

local parts = lk.str.split("go,python,php,lua", ",")
assert(#parts == 4 and parts[1] == "go" and parts[4] == "lua", "split failed")

assert(lk.str.slugify("Hello, Lua World! 2026") == "hello-lua-world-2026", "slugify failed")

-- Bench test
local res = lk.bench.measure("noop", function() local _ = 1 + 1 end, 1000)
assert(res.iterations == 1000 and res.total_ms >= 0, "bench failed")

print("All LuaKit tests passed (v" .. lk.version .. ").")
