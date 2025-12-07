ESV.CruiseControl = {}
ESV.CruiseControl.Active = false
ESV.CruiseControl.Speed = 0

RegisterCommand('cruisecontrol', function()
    local playerPed = PlayerPedId()
    if IsPedInAnyVehicle(playerPed, false) then
        ESV.CruiseControl.Active = not ESV.CruiseControl.Active
        if ESV.CruiseControl.Active then
            ESV.CruiseControl.Speed = GetEntitySpeed(GetVehiclePedIsIn(playerPed, false))
        end
    end
end)


