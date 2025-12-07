CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'lawyer', label = 'Anwalt', grades = {
        [0] = {name = 'lawyer', label = 'Anwalt', salary = 800},
        [1] = {name = 'boss', label = 'Partner', salary = 1200}
    }})
end)


