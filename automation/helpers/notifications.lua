---Post a plain text notification prefixed with the current profile name.
---Does nothing when `rod.settings.ntfyurl` is unset.
---@param message string
function rod.notify(message)
    local url = rod.settings.ntfyurl
    if type(url) ~= "string" or url == "" then
        return
    end

    local profile = connection.info().profile
    http.request({
        url = url,
        method = "POST",
        headers = {
            ["Content-Type"] = "text/plain; charset=utf-8",
        },
        body = "[" .. profile .. "] " .. message,
        timeout = 10,
        max_response_bytes = 65536,
    }, function(response, request_error)
        if request_error then
            rod.echoln({
                { text = "Notification failed: ", foreground = ansi.bright_yellow },
                request_error.message,
            })
        elseif response.status < 200 or response.status >= 300 then
            rod.echoln({
                { text = "Notification failed: ", foreground = ansi.bright_yellow },
                "HTTP ",
                tostring(response.status),
                ".",
            })
        end
    end)
end
