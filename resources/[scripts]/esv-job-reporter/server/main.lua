CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'reporter', label = 'Reporter', grades = {
        [0] = {name = 'reporter', label = 'Reporter', salary = 450},
        [1] = {name = 'boss', label = 'Chef', salary = 700}
    }})
end)


