-- Register default items
CreateThread(function()
    Wait(2000)
    
    -- Food items
    ESV.Items.Register({name = 'bread', label = 'Brot', weight = 200})
    ESV.Items.Register({name = 'water', label = 'Wasser', weight = 500})
    ESV.Items.Register({name = 'burger', label = 'Burger', weight = 300})
    
    -- Tools
    ESV.Items.Register({name = 'lockpick', label = 'Dietrich', weight = 100})
    ESV.Items.Register({name = 'repairkit', label = 'Reparatur-Kit', weight = 2000})
    
    -- Weapons (will be handled by weapon system)
    ESV.Items.Register({name = 'weapon_pistol', label = 'Pistole', weight = 1000, rare = true})
    
    ESV.Utils.DebugPrint('Default items registered')
end)


