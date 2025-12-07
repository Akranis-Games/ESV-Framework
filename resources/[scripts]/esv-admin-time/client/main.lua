ESV.AdminTime = {}

RegisterNetEvent('esv:admin:time', function(hour, minute)
    NetworkOverrideClockTime(hour, minute, 0)
end)


