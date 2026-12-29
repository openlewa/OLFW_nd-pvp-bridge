local NDCore = require '@ND_Core.init'

local function getPlayer(src)
    src = tonumber(src)
    if not src then return nil end
    return NDCore.getPlayer(src)
end

local function notify(src, message, nType)
    src = tonumber(src)
    if not src then return end

    local payload = {
        description = tostring(message or ''),
        type = nType or 'inform',
    }

    local player = getPlayer(src)
    if player and player.notify then
        player.notify(payload)
        return
    end

    TriggerClientEvent('ox_lib:notify', src, payload)
end

local function getCharId(src)
    local player = getPlayer(src)
    if not player or not player.id then return nil end
    return tostring(player.id)
end

exports('GetPlayer', getPlayer)
exports('Notify', notify)
exports('GetCharId', getCharId)
