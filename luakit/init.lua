-- luakit/init.lua — Unified entry point for LuaKit
return {
  version = "1.0.0",
  tbl = require("luakit.table_ext"),
  str = require("luakit.string_ext"),
  bench = require("luakit.bench"),
}
