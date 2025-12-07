ESV.Clothing = {}

-- Open Clothing Menu
function ESV.Clothing.Open()
    ESV.Events.TriggerServer('clothing:loadOutfit')
    ESV.UI.Open('clothing', {})
end

-- Apply Clothing
function ESV.Clothing.Apply(outfit)
    local playerPed = PlayerPedId()
    -- Apply outfit to player
    -- This would use native functions to set clothing
end

RegisterNetEvent('esv:clothing:outfit', function(outfit)
    ESV.UI.Update('clothing', { outfit = outfit })
end)


