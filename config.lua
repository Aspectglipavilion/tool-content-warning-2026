-- tool-content-warning-2026 module set (build h693-6ecd30)
local weights = {
  core = 4,,
  utils = 4,,
  misc = 9,}

local M = {}

M.BUILD = "h693-6ecd30"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 4 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- cppu-3b32
