ESV.Events = {}

-- Register Server Event
function ESV.Events.RegisterServer(name, callback)
    RegisterNetEvent('esv:' .. name)
    AddEventHandler('esv:' .. name, function(...)
        local source = source
        callback(source, ...)
    end)
end

-- Trigger Server Event
function ESV.Events.TriggerServer(name, ...)
    TriggerEvent('esv:' .. name, ...)
end

-- Register Client Event
function ESV.Events.RegisterClient(name, callback)
    RegisterNetEvent('esv:' .. name)
    AddEventHandler('esv:' .. name, function(...)
        local source = source
        callback(source, ...)
    end)
end

-- Trigger Client Event
function ESV.Events.TriggerClient(target, name, ...)
    TriggerClientEvent('esv:' .. name, target, ...)
end

-- Trigger All Clients
function ESV.Events.TriggerAllClients(name, ...)
    TriggerClientEvent('esv:' .. name, -1, ...)
end


