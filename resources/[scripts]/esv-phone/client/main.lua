ESV.Phone = {}

local phoneOpen = false

-- Open Phone
function ESV.Phone.Open()
    if not phoneOpen then
        phoneOpen = true
        ESV.Events.TriggerServer('phone:getData')
        ESV.UI.Open('phone', {})
    end
end

-- Close Phone
function ESV.Phone.Close()
    if phoneOpen then
        phoneOpen = false
        ESV.UI.Close('phone')
    end
end

-- Register Key
RegisterCommand('phone', function()
    if phoneOpen then
        ESV.Phone.Close()
    else
        ESV.Phone.Open()
    end
end)

RegisterKeyMapping('phone', 'Handy öffnen', 'keyboard', Config.Phone.openKey)

RegisterNetEvent('esv:phone:data', function(data)
    ESV.UI.Update('phone', data)
end)


