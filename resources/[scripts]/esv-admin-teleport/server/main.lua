ESV.AdminTeleport = {}

ESV.Events.RegisterServer('admin:teleport', function(source, coords)
    if ESV.Admin.IsAdmin(source) then
        ESV.Events.TriggerClient(source, 'admin:teleport', coords)
    end
end)


