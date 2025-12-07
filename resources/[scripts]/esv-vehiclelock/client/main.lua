ESV.VehicleLock = {}

RegisterKeyMapping('vehiclelock', 'Fahrzeug sperren', 'keyboard', Config.VehicleLock.lockKey)

RegisterCommand('vehiclelock', function()
    local playerPed = PlayerPedId()
    if IsPedInAnyVehicle(playerPed, false) then
        local vehicle = GetVehiclePedIsIn(playerPed, false)
        ESV.Events.TriggerServer('vehiclelock:toggle', NetworkGetNetworkIdFromEntity(vehicle))
    end
end)

RegisterNetEvent('esv:vehiclelock:state', function(vehicle, locked)
    -- Handle lock state
end)


