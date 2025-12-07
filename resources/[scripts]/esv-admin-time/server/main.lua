ESV.AdminTime = {}

ESV.Events.RegisterServer('admin:setTime', function(source, hour, minute)
    if ESV.Admin.IsAdmin(source) then
        ESV.Events.TriggerAllClients('admin:time', hour, minute)
    end
end)


