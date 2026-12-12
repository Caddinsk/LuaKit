-- luakit/bench.lua — Lightweight micro-benchmark helper
local M = {}

function M.measure(name, fn, iterations)
  iterations = iterations or 10000
  local t0 = os.clock()
  for _ = 1, iterations do
    fn()
  end
  local elapsed_ms = (os.clock() - t0) * 1000.0
  return {
    name = name,
    iterations = iterations,
    total_ms = elapsed_ms,
    avg_us = (elapsed_ms * 1000.0) / iterations,
  }
end

return M
