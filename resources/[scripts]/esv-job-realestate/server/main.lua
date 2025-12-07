CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'realestate', label = 'Immobilienmakler', grades = {
        [0] = {name = 'agent', label = 'Makler', salary = 600},
        [1] = {name = 'boss', label = 'Chef', salary = 900}
    }})
end)


