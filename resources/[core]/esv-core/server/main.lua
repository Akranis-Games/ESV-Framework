-- ESV Core Framework Main Server File

print('^2[ESV]^7 Core Framework starting...')

-- Initialize Framework
CreateThread(function()
    Wait(1000)
    print('^2[ESV]^7 Core Framework initialized')
    
    -- Load default jobs
    ESV.Jobs.Register({
        name = 'unemployed',
        label = 'Arbeitslos',
        grades = {
            [0] = {
                name = 'unemployed',
                label = 'Arbeitslos',
                salary = 200
            }
        }
    })
end)

-- Player Connecting
AddEventHandler('playerConnecting', function(name, setKickReason, deferrals)
    local source = source
    local identifier = ESV.Utils.GetIdentifier(source)
    
    if not identifier then
        setKickReason('Keine gültige Identifikation gefunden')
        CancelEvent()
        return
    end
    
    deferrals.defer()
    Wait(0)
    deferrals.update('Lade Charakter...')
    
    Wait(0)
    deferrals.done()
end)

-- Player Joined
AddEventHandler('playerJoining', function()
    local source = source
    local identifier = ESV.Utils.GetIdentifier(source)
    
    if identifier then
        Wait(2000) -- Wait for player to fully connect
        ESV.Player.Load(source, identifier)
    end
end)

-- Auto-save players
CreateThread(function()
    while true do
        Wait(60000) -- Save every minute
        for source, _ in pairs(ESV.Players) do
            if GetPlayerPing(source) > 0 then
                ESV.Player.Save(source)
            end
        end
    end
end)

-- Exports
exports('GetPlayer', ESV.Player.Get)
exports('GetAccountMoney', ESV.Player.GetAccount)
exports('AddAccountMoney', ESV.Player.AddAccountMoney)
exports('RemoveAccountMoney', ESV.Player.RemoveAccountMoney)
exports('SetJob', ESV.Player.SetJob)
exports('GetItemCount', ESV.Items.GetItemCount)
exports('AddItem', ESV.Items.AddItem)
exports('RemoveItem', ESV.Items.RemoveItem)


