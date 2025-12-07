CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'miner', label = 'Bergarbeiter', grades = {
        [0] = {name = 'miner', label = 'Bergarbeiter', salary = 400},
        [1] = {name = 'boss', label = 'Chef', salary = 600}
    }})
end)


