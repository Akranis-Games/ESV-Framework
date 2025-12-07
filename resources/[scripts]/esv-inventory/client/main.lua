ESV.Inventory = {}

-- Open Inventory
RegisterCommand('inventory', function()
    ESV.Events.TriggerServer('inventory:open')
end)

RegisterKeyMapping('inventory', 'Inventar öffnen', 'keyboard', 'TAB')

-- Receive Inventory Data
RegisterNetEvent('esv:inventory:open', function(data)
    ESV.UI.Open('inventory', data)
end)

-- Use Item
RegisterNetEvent('esv:inventory:useItem', function(itemName)
    ESV.Events.TriggerServer('inventory:useItem', itemName)
end)


