CreateThread(function()
    Wait(2000)
    ESV.Jobs.Register({name = 'fisherman', label = 'Fischer', grades = {
        [0] = {name = 'fisherman', label = 'Fischer', salary = 350},
        [1] = {name = 'boss', label = 'Chef', salary = 500}
    }})
end)


