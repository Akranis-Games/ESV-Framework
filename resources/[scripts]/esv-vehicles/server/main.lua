ESV.Vehicles = {}
ESV.Vehicles.Spawned = {}

-- Spawn Vehicle
function ESV.Vehicles.Spawn(source, model, coords, heading, props)
    local vehicle = CreateVehicle(model, coords.x, coords.y, coords.z, heading, true, false)
    
    if props then
        ESX.Game.SetVehicleProperties(vehicle, props)
    end
    
    local netId = NetworkGetNetworkIdFromEntity(vehicle)
    ESV.Vehicles.Spawned[netId] = {
        vehicle = vehicle,
        owner = source,
        model = model,
        props = props
    }
    
    return vehicle, netId
end

-- Delete Vehicle
function ESV.Vehicles.Delete(vehicle)
    if DoesEntityExist(vehicle) then
        DeleteEntity(vehicle)
    end
end

-- Get Vehicle Owner
function ESV.Vehicles.GetOwner(vehicle)
    local netId = NetworkGetNetworkIdFromEntity(vehicle)
    if ESV.Vehicles.Spawned[netId] then
        return ESV.Vehicles.Spawned[netId].owner
    end
    return nil
end

-- Exports
exports('Spawn', ESV.Vehicles.Spawn)
exports('Delete', ESV.Vehicles.Delete)
exports('GetOwner', ESV.Vehicles.GetOwner)


