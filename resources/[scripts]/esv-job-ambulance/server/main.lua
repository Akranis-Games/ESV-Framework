CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'ambulance', label = 'Rettungsdienst', grades = {
        [0] = {name = 'recruit', label = 'Rekrut', salary = 500},
        [1] = {name = 'paramedic', label = 'Sanitäter', salary = 750},
        [2] = {name = 'doctor', label = 'Arzt', salary = 1000},
        [3] = {name = 'chief', label = 'Chefarzt', salary = 1500}
    }})
end)


