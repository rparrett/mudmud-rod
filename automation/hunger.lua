local food = rod.settings.foodkw
if food and food ~= "" then
    send("eat " .. food .. " " .. rod.get_container_keyword("main"))
end
