# LuaKit

<p>
  <img alt="Lua" src="https://img.shields.io/badge/Lua-5.1%2B%20%2F%20LuaJIT-00D4FF?style=flat-square&logo=lua&logoColor=white" />
  <img alt="Dependencies" src="https://img.shields.io/badge/Dependencies-Zero-2DD4BF?style=flat-square" />
  <img alt="License" src="https://img.shields.io/badge/License-MIT-ffffff?style=flat-square" />
</p>

> 🇧🇷 **Biblioteca leve e modular de utilitários essenciais para Lua 5.1+ / LuaJIT** (ideal para scripts, automação, FiveM, Neovim e Love2D) — com helpers funcionais de tabelas, strings e micro-benchmark.  
> 🇺🇸 **Lightweight, zero-dependency utility library for Lua 5.1+ / LuaJIT** (great for scripting, FiveM, Neovim, and Love2D) featuring table, string, and micro-benchmark modules.

## Uso / Usage

```lua
local lk = require("luakit")

-- Tables
local evens = lk.tbl.filter({ 1, 2, 3, 4, 5, 6 }, function(x) return x % 2 == 0 end)
local merged = lk.tbl.merge({ theme = "dark", cpu = 45 }, { cpu = 60 })

-- Strings
local slug = lk.str.slugify("Hello, Lua World!") -- "hello-lua-world"
local parts = lk.str.split("go,python,php,lua", ",")

-- Micro-benchmark
local stats = lk.bench.measure("slugify", function() lk.str.slugify("Test 123") end, 10000)
print(string.format("%.2f ms total", stats.total_ms))
```

## Testes / Tests
```bash
lua tests/run_tests.lua
```

## Licença / License
MIT — Copyright (c) 2026 Caddinsk.
