ESV.Housing = {}

-- Get Player Properties
function ESV.Housing.GetPlayerProperties()
    ESV.Events.TriggerServer('housing:getProperties')
end

RegisterNetEvent('esv:housing:properties', function(properties)
    -- Handle properties data
end)


