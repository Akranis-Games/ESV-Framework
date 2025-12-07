ESV.VehicleKeys = {}
ESV.VehicleKeys.Owners = {}

ESV.Events.RegisterServer('vehiclekeys:give', function(source, targetId, vehicle)
    local player = ESV.Player.Get(source)
    if player then
        ESV.VehicleKeys.Owners[vehicle] = ESV.VehicleKeys.Owners[vehicle] or {}
        table.insert(ESV.VehicleKeys.Owners[vehicle], targetId)
    end
end)


