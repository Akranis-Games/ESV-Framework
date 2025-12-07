CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'farmer', label = 'Bauer', grades = {
        [0] = {name = 'farmer', label = 'Bauer', salary = 350},
        [1] = {name = 'boss', label = 'Chef', salary = 500}
    }})
end)


