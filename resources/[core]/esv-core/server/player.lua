ESV.Player = {}
ESV.Players = {}

-- Get Player Data
function ESV.Player.Get(source)
    return ESV.Players[source]
end

-- Load Player
function ESV.Player.Load(source, identifier)
    local result = ESV.Database.AsyncQuery('SELECT * FROM users WHERE identifier = ?', {identifier})
    
    if result and #result > 0 then
        local userData = result[1]
        
        -- Parse JSON fields
        userData.accounts = json.decode(userData.accounts or '{}')
        userData.inventory = json.decode(userData.inventory or '[]')
        userData.loadout = json.decode(userData.loadout or '[]')
        userData.skin = json.decode(userData.skin or '{}')
        userData.status = json.decode(userData.status or '{}')
        
        ESV.Players[source] = userData
        ESV.Players[source].source = source
        
        TriggerEvent('esv:playerLoaded', source, ESV.Players[source])
        TriggerClientEvent('esv:playerLoaded', source, ESV.Players[source])
        
        return ESV.Players[source]
    else
        -- Create new user
        local defaultAccounts = {}
        for _, account in ipairs(Config.Accounts) do
            defaultAccounts[account.name] = account.default
        end
        
        local newUser = {
            identifier = identifier,
            accounts = defaultAccounts,
            group = 'user',
            inventory = {},
            job = Config.DefaultJob.name,
            job_grade = Config.DefaultJob.grade,
            loadout = {},
            position = nil,
            firstname = nil,
            lastname = nil,
            dateofbirth = nil,
            sex = nil,
            height = nil,
            skin = {},
            last_property = nil,
            status = {},
            source = source
        }
        
        ESV.Database.Insert('INSERT INTO users (identifier, accounts, `group`, inventory, job, job_grade, loadout) VALUES (?, ?, ?, ?, ?, ?, ?)', {
            identifier,
            json.encode(defaultAccounts),
            'user',
            json.encode({}),
            Config.DefaultJob.name,
            Config.DefaultJob.grade,
            json.encode({})
        })
        
        ESV.Players[source] = newUser
        
        TriggerEvent('esv:playerLoaded', source, ESV.Players[source])
        TriggerClientEvent('esv:playerLoaded', source, ESV.Players[source])
        
        return ESV.Players[source]
    end
end

-- Save Player
function ESV.Player.Save(source)
    local player = ESV.Players[source]
    if not player then return end
    
    ESV.Database.Update('UPDATE users SET accounts = ?, inventory = ?, job = ?, job_grade = ?, loadout = ?, position = ?, skin = ?, status = ? WHERE identifier = ?', {
        json.encode(player.accounts),
        json.encode(player.inventory),
        player.job,
        player.job_grade,
        json.encode(player.loadout),
        player.position,
        json.encode(player.skin),
        json.encode(player.status),
        player.identifier
    })
end

-- Get Account Money
function ESV.Player.GetAccount(source, accountName)
    local player = ESV.Players[source]
    if not player then return 0 end
    return player.accounts[accountName] or 0
end

-- Add Account Money
function ESV.Player.AddAccountMoney(source, accountName, amount)
    local player = ESV.Players[source]
    if not player then return false end
    
    if not player.accounts[accountName] then
        player.accounts[accountName] = 0
    end
    
    player.accounts[accountName] = player.accounts[accountName] + amount
    ESV.Player.Save(source)
    
    TriggerClientEvent('esv:accountUpdated', source, accountName, player.accounts[accountName])
    return true
end

-- Remove Account Money
function ESV.Player.RemoveAccountMoney(source, accountName, amount)
    local player = ESV.Players[source]
    if not player then return false end
    
    if not player.accounts[accountName] or player.accounts[accountName] < amount then
        return false
    end
    
    player.accounts[accountName] = player.accounts[accountName] - amount
    ESV.Player.Save(source)
    
    TriggerClientEvent('esv:accountUpdated', source, accountName, player.accounts[accountName])
    return true
end

-- Set Job
function ESV.Player.SetJob(source, jobName, grade)
    local player = ESV.Players[source]
    if not player then return false end
    
    player.job = jobName
    player.job_grade = grade or 0
    ESV.Player.Save(source)
    
    TriggerClientEvent('esv:jobUpdated', source, jobName, grade)
    TriggerEvent('esv:jobUpdated', source, jobName, grade)
    return true
end

-- Player Disconnect
AddEventHandler('playerDropped', function()
    local source = source
    if ESV.Players[source] then
        ESV.Player.Save(source)
        ESV.Players[source] = nil
    end
end)


