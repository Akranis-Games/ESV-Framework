CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'mechanic', label = 'Mechaniker', grades = {
        [0] = {name = 'recruit', label = 'Lehrling', salary = 400},
        [1] = {name = 'experienced', label = 'Erfahren', salary = 600},
        [2] = {name = 'advanced', label = 'Fortgeschritten', salary = 800},
        [3] = {name = 'boss', label = 'Chef', salary = 1200}
    }})
end)


