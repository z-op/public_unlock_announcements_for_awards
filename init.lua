local modname = core.get_current_modname()
local modpath = core.get_modpath(modname)
local S = core.get_translator(modname)

local original_unlock = awards.unlock
local message_color = minetest.settings:get("public_unlock_announcements_for_awards.message_color") or "#FF00FF"
local achievedtxt = S("achieved")

function awards.unlock(name, award)
    local data  = awards.player(name)
    local awdef = awards.registered_awards[award]
    if not awdef or data.unlocked[award] then
        return
    end
    local unlocked_count = 0
    for _ in pairs(data.unlocked) do
        unlocked_count = unlocked_count + 1
    end
    local achievement = awdef.title or award
    achievement = core.colorize(message_color, achievement)
    core.chat_send_all(name.. " " .. achievedtxt .. " '" .. achievement .. "'")
    original_unlock(name, award)
end

