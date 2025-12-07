ESV.VehicleMenu = {}

RegisterCommand('vehiclemenu', function()
    local playerPed = PlayerPedId()
    if IsPedInAnyVehicle(playerPed, false) then
        -- Open vehicle menu
    end
end)


