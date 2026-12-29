local function notify(message, nType)
    local payload = {
        description = tostring(message or ''),
        type = nType or 'inform',
    }

    if GetResourceState('vi-hud') == 'started' then
        local ok = pcall(function()
            exports['vi-hud']:Notify(payload)
        end)
        if ok then return end
    end

    lib.notify(payload)
end

exports('Notify', notify)
