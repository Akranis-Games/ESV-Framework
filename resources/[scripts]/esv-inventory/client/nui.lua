-- Inventory NUI callbacks
RegisterNUICallback('inventory:useItem', function(data, cb)
    TriggerEvent('esv:inventory:useItem', data.itemName)
    cb('ok')
end)

RegisterNUICallback('inventory:moveItem', function(data, cb)
    -- Handle item movement
    cb('ok')
end)


