-- luakit/table_ext.lua — Functional & utility table helpers for Lua 5.1+ / LuaJIT
local M = {}

function M.deepcopy(orig, seen)
  if type(orig) ~= "table" then return orig end
  seen = seen or {}
  if seen[orig] then return seen[orig] end
  local copy = {}
  seen[orig] = copy
  for k, v in pairs(orig) do
    copy[M.deepcopy(k, seen)] = M.deepcopy(v, seen)
  end
  return setmetatable(copy, M.deepcopy(getmetatable(orig), seen))
end

function M.map(tbl, fn)
  local out = {}
  for i, v in ipairs(tbl) do
    out[i] = fn(v, i)
  end
  return out
end

function M.filter(tbl, pred)
  local out = {}
  for i, v in ipairs(tbl) do
    if pred(v, i) then
      out[#out + 1] = v
    end
  end
  return out
end

function M.reduce(tbl, fn, init)
  local acc = init
  local start = 1
  if acc == nil then
    acc = tbl[1]
    start = 2
  end
  for i = start, #tbl do
    acc = fn(acc, tbl[i], i)
  end
  return acc
end

function M.keys(tbl)
  local out = {}
  for k in pairs(tbl) do out[#out + 1] = k end
  return out
end

function M.contains(tbl, target)
  for _, v in pairs(tbl) do
    if v == target then return true end
  end
  return false
end

function M.merge(base, override)
  local out = M.deepcopy(base)
  for k, v in pairs(override) do
    if type(v) == "table" and type(out[k]) == "table" then
      out[k] = M.merge(out[k], v)
    else
      out[k] = M.deepcopy(v)
    end
  end
  return out
end

return M
