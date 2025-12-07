ESV.Bank = {}

-- Get Balance
ESV.Events.RegisterServer('bank:getBalance', function(source)
    local balance = ESV.Player.GetAccount(source, 'bank')
    ESV.Events.TriggerClient(source, 'bank:balance', balance)
end)

-- Deposit
ESV.Events.RegisterServer('bank:deposit', function(source, amount)
    amount = tonumber(amount)
    if not amount or amount <= 0 then return end
    
    if ESV.Player.RemoveAccountMoney(source, 'money', amount) then
        ESV.Player.AddAccountMoney(source, 'bank', amount)
        local newBalance = ESV.Player.GetAccount(source, 'bank')
        ESV.Events.TriggerClient(source, 'bank:depositSuccess', amount, newBalance)
    else
        ESV.Events.TriggerClient(source, 'bank:depositFailed', 'Nicht genug Bargeld')
    end
end)

-- Withdraw
ESV.Events.RegisterServer('bank:withdraw', function(source, amount)
    amount = tonumber(amount)
    if not amount or amount <= 0 then return end
    
    if ESV.Player.RemoveAccountMoney(source, 'bank', amount) then
        ESV.Player.AddAccountMoney(source, 'money', amount)
        local newBalance = ESV.Player.GetAccount(source, 'bank')
        ESV.Events.TriggerClient(source, 'bank:withdrawSuccess', amount, newBalance)
    else
        ESV.Events.TriggerClient(source, 'bank:withdrawFailed', 'Nicht genug Geld auf dem Konto')
    end
end)

-- Transfer
ESV.Events.RegisterServer('bank:transfer', function(source, targetId, amount)
    amount = tonumber(amount)
    if not amount or amount <= 0 then return end
    
    local targetPlayer = ESV.Player.Get(targetId)
    if not targetPlayer then
        ESV.Events.TriggerClient(source, 'bank:transferFailed', 'Spieler nicht gefunden')
        return
    end
    
    if ESV.Player.RemoveAccountMoney(source, 'bank', amount) then
        ESV.Player.AddAccountMoney(targetId, 'bank', amount)
        local newBalance = ESV.Player.GetAccount(source, 'bank')
        ESV.Events.TriggerClient(source, 'bank:transferSuccess', amount, newBalance)
        ESV.Events.TriggerClient(targetId, 'bank:receivedTransfer', amount, GetPlayerName(source))
    else
        ESV.Events.TriggerClient(source, 'bank:transferFailed', 'Nicht genug Geld auf dem Konto')
    end
end)


