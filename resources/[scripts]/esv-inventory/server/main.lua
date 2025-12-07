ESV.Inventory = {}

-- Get Player Inventory
function ESV.Inventory.Get(source)
    local player = ESV.Player.Get(source)
    if not player then return {} end
    return player.inventory or {}
end

-- Get Inventory Weight
function ESV.Inventory.GetWeight(source)
    local inventory = ESV.Inventory.Get(source)
    local weight = 0
    
    for _, item in ipairs(inventory) do
        local itemData = ESV.Items.Get(item.name)
        if itemData then
            weight = weight + (itemData.weight * item.count)
        end
    end
    
    return weight
end

-- Can Add Item
function ESV.Inventory.CanAddItem(source, itemName, count)
    local player = ESV.Player.Get(source)
    if not player then return false end
    
    local itemData = ESV.Items.Get(itemName)
    if not itemData then return false end
    
    local currentWeight = ESV.Inventory.GetWeight(source)
    local newWeight = currentWeight + (itemData.weight * count)
    
    if Config.Inventory.useWeight and newWeight > Config.Inventory.maxWeight then
        return false
    end
    
    if Config.Inventory.useSlots then
        local usedSlots = #player.inventory
        if usedSlots >= Config.Inventory.maxSlots then
            -- Check if item already exists in inventory
            local exists = false
            for _, invItem in ipairs(player.inventory) do
                if invItem.name == itemName then
                    exists = true
                    break
                end
            end
            if not exists then
                return false
            end
        end
    end
    
    return true
end

-- Add Item
function ESV.Inventory.AddItem(source, itemName, count, metadata)
    if not ESV.Inventory.CanAddItem(source, itemName, count) then
        return false
    end
    
    return ESV.Items.AddItem(source, itemName, count, metadata)
end

-- Remove Item
function ESV.Inventory.RemoveItem(source, itemName, count)
    return ESV.Items.RemoveItem(source, itemName, count)
end

-- Use Item
ESV.Events.RegisterServer('inventory:useItem', function(source, itemName)
    local player = ESV.Player.Get(source)
    if not player then return end
    
    local itemCount = ESV.Items.GetItemCount(source, itemName)
    if itemCount < 1 then return end
    
    TriggerEvent('esv:itemUsed', source, itemName)
end)

-- Open Inventory
ESV.Events.RegisterServer('inventory:open', function(source)
    local inventory = ESV.Inventory.Get(source)
    local weight = ESV.Inventory.GetWeight(source)
    
    ESV.Events.TriggerClient(source, 'inventory:open', {
        inventory = inventory,
        weight = weight,
        maxWeight = Config.Inventory.maxWeight
    })
end)


