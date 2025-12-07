ESV.Fuel = {}
ESV.Fuel.Vehicles = {}

ESV.Events.RegisterServer('fuel:buy', function(source, vehicle, amount)
    local price = amount * Config.Fuel.pricePerLiter
    if ESV.Player.RemoveAccountMoney(source, 'money', price) then
        ESV.Fuel.Vehicles[vehicle] = (ESV.Fuel.Vehicles[vehicle] or 0) + amount
        ESV.Events.TriggerClient(source, 'fuel:updated', vehicle, ESV.Fuel.Vehicles[vehicle])
    end
end)


