CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'restaurant', label = 'Restaurant', grades = {
        [0] = {name = 'waiter', label = 'Kellner', salary = 350},
        [1] = {name = 'cook', label = 'Koch', salary = 500},
        [2] = {name = 'boss', label = 'Chef', salary = 800}
    }})
end)


