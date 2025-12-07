ESV.Shops = {}

-- Get Shop
function ESV.Shops.Get(shopName)
    for _, shop in ipairs(Config.Shops) do
        if shop.name == shopName then
            return shop
        end
    end
    return nil
end

-- Buy Item
ESV.Events.RegisterServer('shops:buyItem', function(source, shopName, itemName, count)
    local shop = ESV.Shops.Get(shopName)
    if not shop then return end
    
    local item = nil
    for _, shopItem in ipairs(shop.items) do
        if shopItem.name == itemName then
            item = shopItem
            break
        end
    end
    
    if not item then return end
    
    count = count or 1
    local totalPrice = item.price * count
    
    if ESV.Player.RemoveAccountMoney(source, 'money', totalPrice) then
        ESV.Inventory.AddItem(source, itemName, count)
        ESV.Events.TriggerClient(source, 'shops:buySuccess', itemName, count)
    else
        ESV.Events.TriggerClient(source, 'shops:buyFailed', 'Nicht genug Geld')
    end
end)

-- Sell Item
ESV.Events.RegisterServer('shops:sellItem', function(source, shopName, itemName, count)
    local shop = ESV.Shops.Get(shopName)
    if not shop then return end
    
    local item = nil
    for _, shopItem in ipairs(shop.items) do
        if shopItem.name == itemName then
            item = shopItem
            break
        end
    end
    
    if not item then return end
    
    count = count or 1
    local sellPrice = math.floor(item.price * 0.5) * count -- 50% of buy price
    
    if ESV.Inventory.RemoveItem(source, itemName, count) then
        ESV.Player.AddAccountMoney(source, 'money', sellPrice)
        ESV.Events.TriggerClient(source, 'shops:sellSuccess', itemName, count)
    else
        ESV.Events.TriggerClient(source, 'shops:sellFailed', 'Item nicht gefunden')
    end
end)


