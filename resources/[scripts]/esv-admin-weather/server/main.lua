ESV.AdminWeather = {}

ESV.Events.RegisterServer('admin:setWeather', function(source, weather)
    if ESV.Admin.IsAdmin(source) then
        ESV.Events.TriggerAllClients('admin:weather', weather)
    end
end)


