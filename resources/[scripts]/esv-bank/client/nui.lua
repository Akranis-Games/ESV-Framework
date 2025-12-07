RegisterNUICallback('bank:deposit', function(data, cb)
    ESV.Events.TriggerServer('bank:deposit', data.amount)
    cb('ok')
end)

RegisterNUICallback('bank:withdraw', function(data, cb)
    ESV.Events.TriggerServer('bank:withdraw', data.amount)
    cb('ok')
end)

RegisterNUICallback('bank:transfer', function(data, cb)
    ESV.Events.TriggerServer('bank:transfer', data.targetId, data.amount)
    cb('ok')
end)


