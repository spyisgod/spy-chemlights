local ActiveChemlights = {}
local nextId = 1

RegisterNetEvent('spy-chemlights:server:CreateLight', function(color, coords)
    local id = nextId
    nextId = nextId + 1

    ActiveChemlights[id] = {
        color = color,
        coords = coords,
        expires = os.time() + Config.Duration
    }

    TriggerClientEvent('spy-chemlights:client:SyncLight', -1, id, color, coords)

    -- Cleanup timer
    SetTimeout(Config.Duration * 1000, function()
        if ActiveChemlights[id] then
            TriggerClientEvent('spy-chemlights:client:RemoveLight', -1, id)
            ActiveChemlights[id] = nil
        end
    end)
end)

-- Sync for late joiners
AddEventHandler('playerJoining', function()
    local src = source
    for id, data in pairs(ActiveChemlights) do
        TriggerClientEvent('spy-chemlights:client:SyncLight', src, id, data.color, data.coords)
    end
end)
