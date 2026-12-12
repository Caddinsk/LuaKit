-- luakit/string_ext.lua — Essential string helpers for Lua 5.1+ / LuaJIT
local M = {}

function M.trim(s)
  return (s:gsub("^%s*(.-)%s*$", "%1"))
end

function M.starts_with(s, prefix)
  return s:sub(1, #prefix) == prefix
end

function M.ends_with(s, suffix)
  return suffix == "" or s:sub(-#suffix) == suffix
end

function M.split(s, sep)
  sep = sep or "%s+"
  local out = {}
  local start = 1
  while true do
    local i, j = s:find(sep, start)
    if not i then
      out[#out + 1] = s:sub(start)
      break
    end
    out[#out + 1] = s:sub(start, i - 1)
    start = j + 1
  end
  return out
end

function M.slugify(s)
  local slug = s:lower():gsub("[^%w%s%-]", ""):gsub("[%s_]+", "-"):gsub("%-+", "-")
  return (slug:gsub("^%-+", ""):gsub("%-+$", ""))
end

return M
