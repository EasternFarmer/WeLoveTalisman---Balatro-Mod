WLT = {} -- i have no idea why i added this but it's staying

---@diagnostic disable: duplicate-set-field, undefined-global
local love_update_ref = love.update
function love.update( dt )
  local success, ret = pcall(love_update_ref, dt)
  if not success and ret and ret:match("attempt to compare table with number") then
    error("Talisman's Fault at file "..ret:gsub(": attempt to compare table with number", ""))
  end
  return ret
end