RegisterNUICallback('shops:buyItem', function(data, cb)
    ESV.Events.TriggerServer('shops:buyItem', data.shopName, data.itemName, data.count)
    cb('ok')
end)

RegisterNUICallback('shops:sellItem', function(data, cb)
    ESV.Events.TriggerServer('shops:sellItem', data.shopName, data.itemName, data.count)
    cb('ok')
end)


