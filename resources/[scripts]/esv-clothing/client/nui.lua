RegisterNUICallback('clothing:save', function(data, cb)
    ESV.Events.TriggerServer('clothing:saveOutfit', data.outfit)
    cb('ok')
end)

RegisterNUICallback('clothing:apply', function(data, cb)
    TriggerEvent('esv:clothing:apply', data.outfit)
    cb('ok')
end)


