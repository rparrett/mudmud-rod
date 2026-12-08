local drink = rod.settings.drinkkw
if not drink or drink == "" then
    return
end

local water_sources = {
    ["A mystical spring flows majestically from a glowing circle of blue."] = "mystical",
    ["A spring emanates from the wall here to quench your thirst."] = "spring",
    ["Stone fountains containing crystal clear water surround the Duke's statue."] = "fountain",
    ["A pool of clear drinking water collects here, its source magical."] = "water-pool",
}

local main = rod.get_container_keyword("main")
send("get " .. drink .. " " .. main)
send("drink " .. drink)

-- During a room display, the last completed snapshot may be for a different room.
local objects = rod._room_tracking and rod._room_objects_working or rod.room.other
for _, object in ipairs(objects) do
    local source = water_sources[object]
    if source then
        send("fill " .. drink .. " " .. source)
        break
    end
end

send("put " .. drink .. " " .. main)
