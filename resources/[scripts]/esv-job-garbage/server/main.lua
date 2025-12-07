CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'garbage', label = 'Müllmann', grades = {
        [0] = {name = 'worker', label = 'Arbeiter', salary = 350},
        [1] = {name = 'boss', label = 'Chef', salary = 550}
    }})
end)


