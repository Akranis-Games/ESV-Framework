ESV.Phone = {}

-- Get Phone Data
ESV.Events.RegisterServer('phone:getData', function(source)
    local player = ESV.Player.Get(source)
    if not player then return end
    
    -- Get phone data from database or player data
    local phoneData = {
        contacts = {},
        messages = {},
        calls = {}
    }
    
    ESV.Events.TriggerClient(source, 'phone:data', phoneData)
end)

-- Send Message
ESV.Events.RegisterServer('phone:sendMessage', function(source, targetId, message)
    local targetPlayer = ESV.Player.Get(targetId)
    if targetPlayer then
        ESV.Events.TriggerClient(targetId, 'phone:receiveMessage', {
            from = GetPlayerName(source),
            message = message
        })
    end
end)


