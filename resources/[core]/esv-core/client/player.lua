ESV.Player = {}
ESV.PlayerData = {}

-- Get Player Data
function ESV.Player.Get()
    return ESV.PlayerData
end

-- Update Player Data
RegisterNetEvent('esv:playerLoaded', function(playerData)
    ESV.PlayerData = playerData
    ESV.Utils.DebugPrint('Player data loaded')
end)

-- Update Account
RegisterNetEvent('esv:accountUpdated', function(accountName, amount)
    if ESV.PlayerData and ESV.PlayerData.accounts then
        ESV.PlayerData.accounts[accountName] = amount
    end
end)

-- Update Job
RegisterNetEvent('esv:jobUpdated', function(jobName, grade)
    if ESV.PlayerData then
        ESV.PlayerData.job = jobName
        ESV.PlayerData.job_grade = grade
    end
end)

-- Update Inventory
RegisterNetEvent('esv:inventoryUpdated', function(inventory)
    if ESV.PlayerData then
        ESV.PlayerData.inventory = inventory
    end
end)


