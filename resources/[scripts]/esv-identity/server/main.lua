ESV.Identity = {}

-- Create Character
ESV.Events.RegisterServer('identity:create', function(source, characterData)
    local player = ESV.Player.Get(source)
    if not player then return end
    
    -- Validate character data
    if not characterData.firstname or not characterData.lastname then
        ESV.Events.TriggerClient(source, 'identity:createFailed', 'Name fehlt')
        return
    end
    
    -- Save character to database
    ESV.Database.Update('UPDATE users SET firstname = ?, lastname = ?, dateofbirth = ?, sex = ?, height = ? WHERE identifier = ?', {
        characterData.firstname,
        characterData.lastname,
        characterData.dateofbirth,
        characterData.sex,
        characterData.height,
        player.identifier
    })
    
    player.firstname = characterData.firstname
    player.lastname = characterData.lastname
    player.dateofbirth = characterData.dateofbirth
    player.sex = characterData.sex
    player.height = characterData.height
    
    ESV.Player.Save(source)
    ESV.Events.TriggerClient(source, 'identity:created', characterData)
end)


