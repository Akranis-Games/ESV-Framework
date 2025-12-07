ESV.VehicleLock = {}
ESV.VehicleLock.Locked = {}

ESV.Events.RegisterServer('vehiclelock:toggle', function(source, vehicle)
    local owner = ESV.Vehicles.GetOwner(vehicle)
    if owner == source then
        ESV.VehicleLock.Locked[vehicle] = not ESV.VehicleLock.Locked[vehicle]
        ESV.Events.TriggerClient(source, 'vehiclelock:state', vehicle, ESV.VehicleLock.Locked[vehicle])
    end
end)


