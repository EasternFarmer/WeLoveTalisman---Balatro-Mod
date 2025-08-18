WLT = {}

---@diagnostic disable-next-line:undefined-global
WLT.config = SMODS.current_mod.config

---@diagnostic disable: duplicate-set-field, undefined-global
local love_update_ref = love.update
function love.update( dt )
  if WLT.config.override_error then
    local success, ret = pcall(love_update_ref, dt)
    if not success and ret and ret:match("attempt to compare table with number") then
      error("Talisman's Fault at file "..ret:gsub(": attempt to compare table with number", ""))
    end
    return ret
  end
  return love_update_ref(dt)
end

SMODS.current_mod.config_tab = function()
    return {
        n = G.UIT.ROOT,
        config = { r = 0.1, minw = 8, align = "tm", padding = 0.2, colour = G.C.BLACK },
        nodes = {
            {
                n = G.UIT.R,
                config = { padding = 0.2 },
                nodes = {
                    {
                        n = G.UIT.C,
                        config = { align = "cm" },
                        nodes = {
                            {
                                n = G.UIT.R,
                                config = { align = "cm", padding = 0.01 },
                                nodes = {
                                    create_toggle({
                                        label = "Override Error Message",
                                        ref_table = WLT.config,
                                        ref_value = 'override_error'
                                    })
                                }
                            }
                        }
                    },
                }
            },
        }
    }
end