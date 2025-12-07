ESV.Shops = {}

-- Open Shop
function ESV.Shops.Open(shopName)
    local shop = nil
    for _, s in ipairs(Config.Shops) do
        if s.name == shopName then
            shop = s
            break
        end
    end
    
    if shop then
        ESV.UI.Open('shop', { shop = shop })
    end
end

-- Check for shop proximity
CreateThread(function()
    while true do
        Wait(1000)
        local playerPed = PlayerPedId()
        local coords = GetEntityCoords(playerPed)
        
        for _, shop in ipairs(Config.Shops) do
            local distance = #(coords - shop.coords)
            if distance < 3.0 then
                -- Show help text
                if IsControlJustPressed(0, 38) then -- E key
                    ESV.Shops.Open(shop.name)
                end
            end
        end
    end
end)


