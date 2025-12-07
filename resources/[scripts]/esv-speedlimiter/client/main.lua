ESV.SpeedLimiter = {}

CreateThread(function()
    while true do
        Wait(0)
        local playerPed = PlayerPedId()
        if IsPedInAnyVehicle(playerPed, false) then
            local vehicle = GetVehiclePedIsIn(playerPed, false)
            local speed = GetEntitySpeed(vehicle) * 3.6
            if speed > Config.SpeedLimiter.maxSpeed then
                SetEntityMaxSpeed(vehicle, Config.SpeedLimiter.maxSpeed / 3.6)
            end
        end
    end
end)


