RegisterNUICallback('phone:sendMessage', function(data, cb)
    ESV.Events.TriggerServer('phone:sendMessage', data.targetId, data.message)
    cb('ok')
end)


