ESV.Bank = {}

-- Open Bank
function ESV.Bank.Open()
    ESV.Events.TriggerServer('bank:getBalance')
    ESV.UI.Open('bank', {})
end

-- Check for bank proximity
CreateThread(function()
    while true do
        Wait(1000)
        local playerPed = PlayerPedId()
        local coords = GetEntityCoords(playerPed)
        
        for _, location in ipairs(Config.Bank.locations) do
            local distance = #(coords - location)
            if distance < 3.0 then
                if IsControlJustPressed(0, 38) then -- E key
                    ESV.Bank.Open()
                end
            end
        end
    end
end)

RegisterNetEvent('esv:bank:balance', function(balance)
    ESV.UI.Update('bank', { balance = balance })
end)


