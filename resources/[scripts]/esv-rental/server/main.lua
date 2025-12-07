ESV.Rental = {}

ESV.Events.RegisterServer('rental:rent', function(source, model, price)
    if ESV.Player.RemoveAccountMoney(source, 'money', price) then
        ESV.Events.TriggerClient(source, 'rental:spawn', model)
    end
end)


