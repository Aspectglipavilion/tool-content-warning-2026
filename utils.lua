-- tool-content-warning-2026 module set (build h693-6ecd30)
local weights = {
  core = 8,,
  utils = 7,,
  misc = 1,}

local M = {}

M.BUILD = "h693-6ecd30"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 5 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- ukyb-c5dd
