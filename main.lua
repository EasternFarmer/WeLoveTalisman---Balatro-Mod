WLT = {} -- i have no idea why i added this but it's staying

local calculate_joker_ref = Card.calculate_joker
---@diagnostic disable-next-line: duplicate-set-field
function Card:calculate_joker(context)
  local success, ret = pcall(calculate_joker_ref, self, context)
  if not success and ret and ret:match("attempt to compare table with number") then
    error("Talisman's Fault at file "..ret:gsub(": attempt to compare table with number", ""))
  end
  return ret
end

local calculate_dollar_ref = Card.calculate_dollar_bonus
---@diagnostic disable-next-line: duplicate-set-field
function Card:calculate_dollar_bonus()
  local success, ret = pcall(calculate_dollar_ref, self)
  if not success and ret and ret:match("attempt to compare table with number") then
    error("Talisman's Fault at file "..ret:gsub(": attempt to compare table with number", ""))
  end
  return ret
end

local calculate_edition_ref = Card.calculate_edition
---@diagnostic disable-next-line: duplicate-set-field
function Card:calculate_edition(context)
  local success, ret = pcall(calculate_edition_ref, self, context)
  if not success and ret and ret:match("attempt to compare table with number") then
    error("Talisman's Fault at file "..ret:gsub(": attempt to compare table with number", ""))
  end
  return ret
end

local calculate_enhancement_ref = Card.calculate_enhancement
---@diagnostic disable-next-line: duplicate-set-field
function Card:calculate_enhancement(context)
  local success, ret = pcall(calculate_enhancement_ref, self, context)
  if not success and ret and ret:match("attempt to compare table with number") then
    error("Talisman's Fault at file "..ret:gsub(": attempt to compare table with number", ""))
  end
  return ret
end

local calculate_seal_ref = Card.calculate_seal
---@diagnostic disable-next-line: duplicate-set-field
function Card:calculate_seal(context)
  local success, ret = pcall(calculate_seal_ref, self, context)
  if not success and ret and ret:match("attempt to compare table with number") then
    error("Talisman's Fault at file "..ret:gsub(": attempt to compare table with number", ""))
  end
  return ret
end

local calculate_seal_ref = Card.calculate_sticker
---@diagnostic disable-next-line: duplicate-set-field
function Card:calculate_sticker(context, key)
  local success, ret = pcall(calculate_seal_ref, self, context, key)
  if not success and ret and ret:match("attempt to compare table with number") then
    error("Talisman's Fault at file "..ret:gsub(": attempt to compare table with number", ""))
  end
  return ret
end