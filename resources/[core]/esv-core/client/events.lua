ESV.Events = {}

-- Register Client Event
function ESV.Events.RegisterClient(name, callback)
    RegisterNetEvent('esv:' .. name, function(...)
        callback(...)
    end)
end

-- Trigger Server Event
function ESV.Events.TriggerServer(name, ...)
    TriggerServerEvent('esv:' .. name, ...)
end

-- Trigger Client Event
function ESV.Events.TriggerClient(name, ...)
    TriggerEvent('esv:' .. name, ...)
end


