RegisterNUICallback('admin:kickPlayer', function(data, cb)
    ESV.Events.TriggerServer('admin:kickPlayer', data.targetId, data.reason)
    cb('ok')
end)

RegisterNUICallback('admin:banPlayer', function(data, cb)
    ESV.Events.TriggerServer('admin:banPlayer', data.targetId, data.reason)
    cb('ok')
end)


