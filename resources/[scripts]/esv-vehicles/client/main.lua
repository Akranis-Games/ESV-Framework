ESV.Vehicles = {}

-- Spawn Vehicle (Client)
function ESV.Vehicles.Spawn(model, coords, heading, props)
    ESV.Events.TriggerServer('vehicles:spawn', model, coords, heading, props)
end

-- Delete Vehicle (Client)
function ESV.Vehicles.Delete(vehicle)
    ESV.Events.TriggerServer('vehicles:delete', NetworkGetNetworkIdFromEntity(vehicle))
end

-- Exports
exports('Spawn', ESV.Vehicles.Spawn)
exports('Delete', ESV.Vehicles.Delete)


