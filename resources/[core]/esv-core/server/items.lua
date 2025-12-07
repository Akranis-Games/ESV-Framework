ESV.Items = {}

-- Register Item
function ESV.Items.Register(item)
    ESV.Database.Insert('INSERT INTO items (name, label, weight, rare, can_remove) VALUES (?, ?, ?, ?, ?) ON DUPLICATE KEY UPDATE label = ?, weight = ?, rare = ?, can_remove = ?', {
        item.name,
        item.label,
        item.weight or 0,
        item.rare and 1 or 0,
        item.can_remove ~= false and 1 or 0,
        item.label,
        item.weight or 0,
        item.rare and 1 or 0,
        item.can_remove ~= false and 1 or 0
    })
end

-- Get Item
function ESV.Items.Get(itemName)
    local result = ESV.Database.AsyncQuery('SELECT * FROM items WHERE name = ?', {itemName})
    if result and #result > 0 then
        local item = result[1]
        item.rare = item.rare == 1
        item.can_remove = item.can_remove == 1
        return item
    end
    return nil
end

-- Get All Items
function ESV.Items.GetAll()
    local result = ESV.Database.AsyncQuery('SELECT * FROM items', {})
    local items = {}
    for _, item in ipairs(result or {}) do
        item.rare = item.rare == 1
        item.can_remove = item.can_remove == 1
        items[item.name] = item
    end
    return items
end

-- Add Item to Player
function ESV.Items.AddItem(source, itemName, count, metadata)
    local player = ESV.Player.Get(source)
    if not player then return false end
    
    count = count or 1
    metadata = metadata or {}
    
    -- Check if item exists
    local item = ESV.Items.Get(itemName)
    if not item then return false end
    
    -- Add to inventory
    local found = false
    for i, invItem in ipairs(player.inventory) do
        if invItem.name == itemName then
            invItem.count = invItem.count + count
            found = true
            break
        end
    end
    
    if not found then
        table.insert(player.inventory, {
            name = itemName,
            count = count,
            metadata = metadata
        })
    end
    
    ESV.Player.Save(source)
    TriggerClientEvent('esv:inventoryUpdated', source, player.inventory)
    return true
end

-- Remove Item from Player
function ESV.Items.RemoveItem(source, itemName, count)
    local player = ESV.Player.Get(source)
    if not player then return false end
    
    count = count or 1
    
    for i, invItem in ipairs(player.inventory) do
        if invItem.name == itemName then
            if invItem.count >= count then
                invItem.count = invItem.count - count
                if invItem.count <= 0 then
                    table.remove(player.inventory, i)
                end
                ESV.Player.Save(source)
                TriggerClientEvent('esv:inventoryUpdated', source, player.inventory)
                return true
            end
            return false
        end
    end
    
    return false
end

-- Get Item Count
function ESV.Items.GetItemCount(source, itemName)
    local player = ESV.Player.Get(source)
    if not player then return 0 end
    
    for _, invItem in ipairs(player.inventory) do
        if invItem.name == itemName then
            return invItem.count
        end
    end
    
    return 0
end


