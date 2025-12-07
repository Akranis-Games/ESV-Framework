CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'trucker', label = 'LKW-Fahrer', grades = {
        [0] = {name = 'driver', label = 'Fahrer', salary = 400},
        [1] = {name = 'boss', label = 'Chef', salary = 600}
    }})
end)


