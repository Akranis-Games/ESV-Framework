ESV.Impound = {}
ESV.Impound.Vehicles = {}

ESV.Events.RegisterServer('impound:retrieve', function(source, vehicle)
    local price = Config.Impound.price
    if ESV.Player.RemoveAccountMoney(source, 'money', price) then
        ESV.Impound.Vehicles[vehicle] = nil
        ESV.Events.TriggerClient(source, 'impound:retrieved', vehicle)
    end
end)


