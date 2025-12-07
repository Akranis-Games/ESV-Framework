RegisterNUICallback('identity:create', function(data, cb)
    ESV.Events.TriggerServer('identity:create', data)
    cb('ok')
end)


