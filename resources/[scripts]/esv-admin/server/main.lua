ESV.Admin = {}

-- Check if player is admin
function ESV.Admin.IsAdmin(source)
    local player = ESV.Player.Get(source)
    if not player then return false end
    
    for _, group in ipairs(Config.Admin.groups) do
        if player.group == group then
            return true
        end
    end
    
    return false
end

-- Get All Players
ESV.Events.RegisterServer('admin:getPlayers', function(source)
    if not ESV.Admin.IsAdmin(source) then return end
    
    local players = {}
    for playerSource, playerData in pairs(ESV.Players) do
        table.insert(players, {
            source = playerSource,
            name = GetPlayerName(playerSource),
            identifier = playerData.identifier
        })
    end
    
    ESV.Events.TriggerClient(source, 'admin:players', players)
end)

-- Kick Player
ESV.Events.RegisterServer('admin:kickPlayer', function(source, targetId, reason)
    if not ESV.Admin.IsAdmin(source) then return end
    
    DropPlayer(targetId, reason or 'Gekickt von Admin')
end)

-- Ban Player
ESV.Events.RegisterServer('admin:banPlayer', function(source, targetId, reason)
    if not ESV.Admin.IsAdmin(source) then return end
    
    -- Implement ban logic
    DropPlayer(targetId, reason or 'Gebannt von Admin')
end)


