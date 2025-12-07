CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'banker', label = 'Bankangestellter', grades = {
        [0] = {name = 'employee', label = 'Angestellter', salary = 700},
        [1] = {name = 'manager', label = 'Manager', salary = 1000},
        [2] = {name = 'boss', label = 'Direktor', salary = 1500}
    }})
end)


