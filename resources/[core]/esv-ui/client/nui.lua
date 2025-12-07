ESV.UI = {}

-- Open NUI
function ESV.UI.Open(name, data)
    data = data or {}
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'open',
        name = name,
        data = data
    })
end

-- Close NUI
function ESV.UI.Close(name)
    SetNuiFocus(false, false)
    SendNUIMessage({
        action = 'close',
        name = name
    })
end

-- Update NUI
function ESV.UI.Update(name, data)
    SendNUIMessage({
        action = 'update',
        name = name,
        data = data
    })
end

-- NUI Callback
RegisterNUICallback('callback', function(data, cb)
    if data.action then
        TriggerEvent('esv:ui:callback', data.action, data.data, cb)
    end
end)

-- NUI Close
RegisterNUICallback('close', function(data, cb)
    SetNuiFocus(false, false)
    if data.name then
        TriggerEvent('esv:ui:closed', data.name)
    end
    cb('ok')
end)


