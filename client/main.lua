local ActiveChemlights = {}

---@param color string
---@param coords vector3
RegisterNetEvent('spy-chemlights:client:SyncLight', function(id, color, coords)
    if not Config.Colors[color] then return end
    
    local colorData = Config.Colors[color]
    local obj = CreateObject(colorData.object, coords.x, coords.y, coords.z, false, false, false)
    PlaceObjectOnGroundProperly(obj)
    FreezeEntityPosition(obj, true)

    ActiveChemlights[id] = {
        object = obj,
        color = colorData,
        coords = coords
    }
end)

RegisterNetEvent('spy-chemlights:client:RemoveLight', function(id)
    if ActiveChemlights[id] then
        if DoesEntityExist(ActiveChemlights[id].object) then
            DeleteObject(ActiveChemlights[id].object)
        end
        ActiveChemlights[id] = nil
    end
end)

CreateThread(function()
    while true do
        local wait = 1000
        local playerCoords = GetEntityCoords(PlayerPedId())
        
        for id, data in pairs(ActiveChemlights) do
            local dist = #(playerCoords - data.coords)
            if dist < 20.0 then
                wait = 0
                DrawLightWithRange(data.coords.x, data.coords.y, data.coords.z + 0.1, data.color.r, data.color.g, data.color.b, Config.LightRange, Config.LightIntensity)
            end
        end
        
        Wait(wait)
    end
end)

-- Throw Animation & Event
local function ThrowChemlight(color)
    local ped = PlayerPedId()
    lib.playAnim(ped, 'anim@mp_snowball', 'throw_snowball_base', 8.0, 8.0, 1000, 48, 0, false, false, false)
    Wait(500)
    local coords = GetEntityCoords(ped) + GetEntityForwardVector(ped) * 1.5
    TriggerServerEvent('spy-chemlights:server:CreateLight', color, coords)
end

if Config.UseKeybind then
    lib.addKeybind({
        name = 'throw_chemlight',
        description = 'Throw a Green Chemlight',
        category = 'Utility',
        defaultKey = Config.Keybind,
        onPressed = function()
            ThrowChemlight('green')
        end
    })
end

-- Export for other scripts
exports('ThrowChemlight', ThrowChemlight)
