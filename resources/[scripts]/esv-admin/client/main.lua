ESV.Admin = {}

-- Open Admin Menu
function ESV.Admin.Open()
    ESV.Events.TriggerServer('admin:getPlayers')
    ESV.UI.Open('admin', {})
end

-- Register Command
RegisterCommand('admin', function()
    ESV.Admin.Open()
end, false)

RegisterNetEvent('esv:admin:players', function(players)
    ESV.UI.Update('admin', { players = players })
end)


