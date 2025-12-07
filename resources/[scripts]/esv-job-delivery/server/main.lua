CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'delivery', label = 'Lieferant', grades = {
        [0] = {name = 'driver', label = 'Fahrer', salary = 300},
        [1] = {name = 'boss', label = 'Chef', salary = 500}
    }})
end)


