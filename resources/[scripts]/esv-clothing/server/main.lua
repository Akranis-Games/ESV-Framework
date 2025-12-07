ESV.Clothing = {}

-- Save Outfit
ESV.Events.RegisterServer('clothing:saveOutfit', function(source, outfit)
    local player = ESV.Player.Get(source)
    if not player then return end
    
    -- Save outfit to database
    ESV.Database.Update('UPDATE users SET skin = ? WHERE identifier = ?', {
        json.encode(outfit),
        player.identifier
    })
    
    player.skin = outfit
    ESV.Player.Save(source)
end)

-- Load Outfit
ESV.Events.RegisterServer('clothing:loadOutfit', function(source)
    local player = ESV.Player.Get(source)
    if not player then return end
    
    ESV.Events.TriggerClient(source, 'clothing:outfit', player.skin or {})
end)


